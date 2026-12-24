require('dotenv').config();   // .env ke DB details ke liye

const { DataTypes } = require('sequelize');
const { database } = require('./servises/connection/database');
const bagsDetails = require('./servises/models/bagsDetailsModels/bagsDetails');

const columns = {
    price_with_gst:      { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    final_display_price: { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    taxable_price:       { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    discount_amount:     { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    gst_rate:            { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    cgst_rate:           { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    sgst_rate:           { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    igst_rate:           { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    product_gst:         { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    cgst:                { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    sgst:                { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    igst:                { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
    seller_state:        { type: DataTypes.STRING, allowNull: true },
    delevery_charge:     { type: DataTypes.FLOAT, allowNull: false, defaultValue: 0 },
};

(async () => {
    try {
        const qi = database.getQueryInterface();
        const tableName = bagsDetails.getTableName();
        console.log('Table:', tableName);

        const existing = await qi.describeTable(tableName);

        for (const [name, definition] of Object.entries(columns)) {
            if (existing[name]) {
                console.log(`SKIP  ${name} (already exists)`);
                continue;
            }
            await qi.addColumn(tableName, name, definition);
            console.log(`ADDED ${name}`);
        }

        console.log('Done');
    } catch (err) {
        console.error('Error:', err.message);
    } finally {
        await database.close();
    }
})();