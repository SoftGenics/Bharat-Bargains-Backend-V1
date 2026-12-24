const SELLER_STATE = 'Out Of State';
const ALLOWED_GST_RATES = [3, 5, 18];

const round2 = (n) => Math.round((n + Number.EPSILON) * 100) / 100;

// gst calculation for a single item
function calculateGST(taxableValue, gstRate, customerState) {
    const totalGst = round2((taxableValue * gstRate) / 100);
    const sameState =
        String(customerState).trim().toLowerCase() === SELLER_STATE.toLowerCase();

    if (sameState) {
        const cgst = round2(totalGst / 2);
        const sgst = round2(totalGst - cgst);
        return { cgst, sgst, igst: 0, totalGst };
    }
    return { cgst: 0, sgst: 0, igst: totalGst, totalGst };
}

// Delivery charge: 0 if total >= 500, else 60
const getDeliveryCharge = (itemsTotal) => (itemsTotal >= 500 ? 0 : 60);

// Poora order
function calculateOrder(items, customerState) {
    // items: [{ price, discount_percent, gst_rate, qty }]
    const total = { taxableValue: 0, cgst: 0, sgst: 0, igst: 0, totalGst: 0 };

    // Har item
    for (const it of items) {
        const unitPrice = it.price - (it.price * (it.discount_percent || 0)) / 100;
        const taxable = round2(unitPrice * it.qty);
        const gst = calculateGST(taxable, it.gst_rate, customerState);

        total.taxableValue += taxable;
        total.cgst += gst.cgst;
        total.sgst += gst.sgst;
        total.igst += gst.igst;
        total.totalGst += gst.totalGst;
    }

    // Delivery (cart ka sabse high rate lagta hai)
    const deliveryTaxable = getDeliveryCharge(total.taxableValue);
    const deliveryRate = Math.max(...items.map((i) => i.gst_rate));
    const dGst = calculateGST(deliveryTaxable, deliveryRate, customerState);

    total.taxableValue += deliveryTaxable;
    total.cgst += dGst.cgst;
    total.sgst += dGst.sgst;
    total.igst += dGst.igst;
    total.totalGst += dGst.totalGst;

    // Final rounding
    for (const k in total) total[k] = round2(total[k]);

    return {
        ...total,
        deliveryCharge: deliveryTaxable,
        deliveryGst: dGst.totalGst,
        grandTotal: round2(total.taxableValue + total.totalGst),
    };
}

module.exports = { calculateGST, calculateOrder, ALLOWED_GST_RATES };
