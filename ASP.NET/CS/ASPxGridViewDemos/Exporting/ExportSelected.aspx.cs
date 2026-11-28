using System;
using DevExpress.Data;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Exporting_ExportSelected: System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }
        protected void grid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e) {
            if(e.Column.FieldName != "Total") return;
            decimal price = (decimal)e.GetListSourceFieldValue("UnitPrice");
            int quantity = Convert.ToInt32(e.GetListSourceFieldValue("UnitsInStock"));
            e.Value = price * quantity;
        }
        protected void grid_CustomSummaryCalculate(object sender, CustomSummaryEventArgs e) {
            if(object.Equals(e.Item, grid.TotalSummary["ProductName"])) {
                e.TotalValue = grid.Selection.Count;
                e.TotalValueReady = true;
            }
            if(object.Equals(e.Item, grid.TotalSummary["Total"])) {
                if(e.SummaryProcess == DevExpress.Data.CustomSummaryProcess.Start) {
                    e.TotalValue = 0;
                }
                if(e.SummaryProcess == DevExpress.Data.CustomSummaryProcess.Calculate) {
                    object keyValue = e.GetValue("ProductID");
                    if(grid.Selection.IsRowSelectedByKey(keyValue)) {
                        e.TotalValue = Convert.ToDecimal(e.TotalValue) + Convert.ToDecimal(e.FieldValue);
                    }
                }
            }
        }
        protected void grid_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e) {
            if(e.Parameters == "Refresh")
                grid.DataBind();
        }
    }
}
