const round2 = (n) => Math.round((n + Number.EPSILON) * 100) / 100;
const clean = (s) => String(s || '').trim().toLowerCase();

/* =========================================================
   1. PRODUCT GST
   ========================================================= */
class ProductGST {
    // Fixed rates (keys must be lowercase because clean() lowercases the category)
    // Clothing / footwear are here too: used when SLAB_LIMIT is not set
    // Confirm final rates and HSN codes with the GST portal / your CA
    static FIXED_RATES = {
        jewellery: 3,
        eyewear: 18,        // corrective spectacles are 5%, sunglasses / fashion frames are usually 18%
        pursendbags: 18,    // handicraft bags can be 5%
        purse: 10,
        bags: 18,
        clothing: 18,
        clothings: 18,
        footwear: 18,
    };

    // ----- Price slab settings (optional) -----
    // SLAB_LIMIT = null  -> slab OFF, fixed rate from FIXED_RATES is used
    // SLAB_LIMIT = 2500  -> slab ON: price up to 2500 uses LOW rate, above uses HIGH rate
    static SLAB_LIMIT = null;
    static SLAB_LOW_RATE = 5;
    static SLAB_HIGH_RATE = 18;
    static SLAB_CATEGORIES = ['clothing', 'clothings', 'footwear'];

    constructor({ price, discount_percent = 0, main_category, qty = 1, seller_state = null }) {
        this.price = Number(price);
        this.discount = Number(discount_percent) || 0;
        this.qty = Number(qty) || 1;
        this.category = clean(main_category);
        this.seller_state = seller_state;

        if (!this.price || this.price <= 0) throw new Error('Valid price is required');
        if (this.discount < 0 || this.discount > 100) throw new Error('Discount must be between 0 and 100');
    }

    get gstRate() {
        const limit = Number(ProductGST.SLAB_LIMIT);
        const slabOn = limit > 0;   // null, undefined, 0, "" all mean OFF

        if (slabOn && ProductGST.SLAB_CATEGORIES.includes(this.category)) {
            // Rate is decided from the discounted price of ONE piece / pair
            const unitSellingPrice = this.price - (this.price * this.discount) / 100;
            return unitSellingPrice <= limit
                ? ProductGST.SLAB_LOW_RATE
                : ProductGST.SLAB_HIGH_RATE;
        }

        const rate = ProductGST.FIXED_RATES[this.category];
        if (rate === undefined) throw new Error(`GST rate not found for category "${this.category}"`);
        return rate;
    }

    calculate() {
        const rate = this.gstRate;

        const basePrice = round2(this.price * this.qty);                    // before discount
        const discountAmount = round2((basePrice * this.discount) / 100);
        const taxablePrice = round2(basePrice - discountAmount);            // after discount, before GST
        const productGst = round2((taxablePrice * rate) / 100);

        // Reference split (same-state case). The real split is decided at checkout.
        const cgst = round2(productGst / 2);
        const sgst = round2(productGst - cgst);

        return {
            // For showing on the website
            price_with_gst: round2(basePrice + (basePrice * rate) / 100),   // struck-through price
            final_display_price: round2(taxablePrice + productGst),         // customer's final price
            discount_percent: this.discount,

            // Breakup
            base_price: basePrice,
            discount_amount: discountAmount,
            taxable_price: taxablePrice,

            gst_rate: rate,
            cgst_rate: rate / 2,
            sgst_rate: rate / 2,
            igst_rate: rate,

            product_gst: productGst,
            cgst,
            sgst,
            igst: productGst,
            seller_state: this.seller_state,
        };
    }

    // Use at checkout: decides CGST + SGST or IGST from seller and customer state
    static splitByState({ productGst, rate, seller_state, customer_state }) {
        if (clean(seller_state) === clean(customer_state)) {
            const cgst = round2(productGst / 2);
            const sgst = round2(productGst - cgst);
            return { cgst, sgst, igst: 0, cgst_rate: rate / 2, sgst_rate: rate / 2, igst_rate: 0 };
        }
        return { cgst: 0, sgst: 0, igst: productGst, cgst_rate: 0, sgst_rate: 0, igst_rate: rate };
    }

    // calling function to calculate GST for a product with given data
    // const split = ProductGST.splitByState({
    //     productGst: gst.product_gst,       // key: value
    //     rate: gst.gst_rate,
    //     seller_state: product.seller_state,
    //     customer_state: address.state,
    // });



    static calculate(data) {
        return new ProductGST(data).calculate();
    }
}

/* =========================================================
   2. DELIVERY CHARGE (up to 500gm = Rs 70 + 18% GST)
   ========================================================= */
class DeliveryCharge {
    static GST_RATE = 18;
    static BASE_WEIGHT_GM = 500;
    static BASE_CHARGE = 70;
    static EXTRA_PER_SLAB = 70;   // charge for every extra 500gm (set your own rate)

    constructor(weightInGm) {
        // If weight is missing / 0 / invalid, assume 500gm
        const w = Number(weightInGm);
        this.weight = w > 0 ? w : DeliveryCharge.BASE_WEIGHT_GM;
    }

    getTaxableCharge() {
        if (this.weight <= DeliveryCharge.BASE_WEIGHT_GM) return DeliveryCharge.BASE_CHARGE;

        const extraSlabs = Math.ceil(
            (this.weight - DeliveryCharge.BASE_WEIGHT_GM) / DeliveryCharge.BASE_WEIGHT_GM
        );
        return DeliveryCharge.BASE_CHARGE + extraSlabs * DeliveryCharge.EXTRA_PER_SLAB;
    }

    calculate() {
        const taxableValue = this.getTaxableCharge();
        const deliveryGst = round2((taxableValue * DeliveryCharge.GST_RATE) / 100);

        // Reference split (same-state case), same approach as the product
        const cgst = round2(deliveryGst / 2);
        const sgst = round2(deliveryGst - cgst);

        return {
            weight: this.weight,
            taxable_value: taxableValue,
            gst_rate: DeliveryCharge.GST_RATE,
            cgst,
            sgst,
            igst: deliveryGst,
            delivery_gst: deliveryGst,
            delivery_charge: round2(taxableValue + deliveryGst),   // GST included
        };
    }
}

module.exports = { ProductGST, DeliveryCharge, round2 };