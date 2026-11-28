using System;
using System.Linq;
using System.Collections.Generic;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class MapsIntegration : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(IsPostBack && !IsCallback)
                pivotGrid.DataBind();
        }
        protected void pivotGrid_CustomJsProperties(object sender, DevExpress.Web.CustomJSPropertiesEventArgs e) {
            e.Properties.Add("cpCountrySales", GetCountrySales());
        }
        List<object> GetCountrySales() {
            List<object> res = new List<object>();
            bool isColumn = fieldCountry.IsColumn;
            foreach (string country in fieldCountry.GetVisibleValues()) {
                decimal quantity = 0;
                if (fieldCountry.IsColumn) 
                    quantity = Convert.ToDecimal(pivotGrid.GetCellValue(new object[] { country }, new object[0], fieldQuantity));
                else
                    quantity = Convert.ToDecimal(pivotGrid.GetCellValue( new object[0], new object[] { country }, fieldQuantity));
                res.Add(new { Country = country, Quantity = quantity });
            }
            return res;
        }
    }
}
