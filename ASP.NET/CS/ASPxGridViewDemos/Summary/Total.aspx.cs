using System;
using System.Web.UI;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Summary_Total : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }
        protected void grid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e) {
            if(e.Column.FieldName == "Total") {
                decimal price = (decimal)e.GetListSourceFieldValue("UnitPrice");
                int quantity = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"));
                e.Value = price * quantity;
            }
        }

    }
}
