const { DataTypes } = require("sequelize");
const { database } = require("../../connection/database");

const footwearDetails = database.define("footwearDetails", {
  product_id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true
  },

  // 🔥 FOREIGN KEY
  admin_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: "admin_users", // table name EXACT hona chahiye
      key: "admin_id"
    },
    onDelete: "CASCADE"
  },

  main_category: {
    type: DataTypes.STRING,
    allowNull: false
  },
  sub_category: {
    type: DataTypes.STRING,
    allowNull: false
  },
  product_name: {
    type: DataTypes.STRING,
    allowNull: false
  },
  product_type: {
    type: DataTypes.STRING,
    allowNull: false
  },
  product_variant: {
    type: DataTypes.STRING,
    allowNull: false
  },
  brand_name: {
    type: DataTypes.STRING,
    allowNull: false
  },
  color: {
    type: DataTypes.STRING,
    allowNull: false
  },
  price: {
    type: DataTypes.FLOAT,
    allowNull: false
  },
  discount_percent: {
    type: DataTypes.FLOAT,
    allowNull: false
  },
  description: {
    type: DataTypes.TEXT,
    allowNull: false
  },
  images: {
    type: DataTypes.JSON,
    allowNull: false
  },
  thumbnail_url: {
    type: DataTypes.STRING,
    allowNull: false
  },
  video_url: {
    type: DataTypes.STRING
  },
  video_thumbnail_url: {
    type: DataTypes.STRING
  },
  stock_status: {
    type: DataTypes.STRING,
    allowNull: false
  },
  rating: {
    type: DataTypes.FLOAT
  },
  total_reviews: {
    type: DataTypes.INTEGER
  },

  Flipkart: {
    type: DataTypes.STRING,
  },
  Amazon: {
    type: DataTypes.STRING,
  },
  Flipkart_btn_name: {
    type: DataTypes.STRING,
  },
  Amazon_btn_name: {
    type: DataTypes.STRING,
  },


  // gst related fields
  price_with_gst: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  final_display_price: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  taxable_price: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  discount_amount: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },

  gst_rate: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  cgst_rate: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  sgst_rate: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  igst_rate: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },

  product_gst: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  cgst: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  sgst: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },
  igst: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },

  seller_state: {
    type: DataTypes.STRING,
    allowNull: true,        // only this field can be null
  },

  delevery_charge: {
    type: DataTypes.FLOAT,
    allowNull: false,
    defaultValue: 0,
  },

  //------------------------------------


  material_type: {
    type: DataTypes.STRING,
    allowNull: false
  },
  weight: {
    type: DataTypes.STRING
  },
  sole_type: {
    type: DataTypes.STRING,
    allowNull: false
  },
  size_type: {
    type: DataTypes.STRING,
    allowNull: false
  },
  closure_type: {
    type: DataTypes.STRING,
    allowNull: false
  },
  same_color_type: {
    type: DataTypes.STRING,
    allowNull: false
  },
  heel_height: {
    type: DataTypes.STRING,
    allowNull: false
  }
});

// 🔥 ASSOCIATION
footwearDetails.associate = (db) => {
  footwearDetails.belongsTo(db.admin_users, {
    foreignKey: "admin_id",
    as: "admin",
    onDelete: "CASCADE",
    hooks: true // 🔥 IMPORTANT for cascade
  });
};

module.exports = footwearDetails;
