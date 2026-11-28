using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Threading;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class MSAjax_UpdatePanel : Page {

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(IsPostBack)
                Thread.Sleep(1500);

            cbYear.Theme = DemoHelper.Instance.Theme;
            cbCountry.Theme = DemoHelper.Instance.Theme;
        }

        protected void grid_CustomUnboundColumnData(object sender, DevExpress.Web.ASPxGridViewColumnDataEventArgs e) {
            if(e.Column.FieldName == "Total") {
                decimal price = (decimal)e.GetListSourceFieldValue("UnitPrice");
                int quantity = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"));
                e.Value = price * quantity;
            }
        }
        protected void cbCountry_DataBound(object sender, EventArgs e) {
            if(!IsPostBack)
                FillYears();
        }
        protected void cbCountry_SelectedIndexChanged(object sender, EventArgs e) {
            Session["Country"] = (string)cbCountry.SelectedItem.Value;
            FillYears();
            grid.Selection.UnselectAll();
            grid.PageIndex = 0;
            grid.DataBind();
        }
        protected void cbYear_SelectedIndexChanged(object sender, EventArgs e) {
            int year = 1995;
            Session["AllYears"] = !int.TryParse((string)cbYear.SelectedItem.Value, out year);
            Session["Year"] = year;
            grid.Selection.UnselectAll();
            grid.PageIndex = 0;
            grid.DataBind();
        }
        public string GetSelectedAmount() {
            double result = 0;
            List<object> totals = grid.GetSelectedFieldValues("Total");
            for(int i = 0; i < totals.Count; i++) {
                if(totals[i] == null || totals[i] == DBNull.Value) continue;
                result += (double)totals[i];
            }
            return string.Format("{0:c}", result);
        }
        void FillYears() {
            using(var context = new NorthwindContext()) {
                var countryName = (string)cbCountry.SelectedItem.Value;
                var years = context.Orders.Where(o => o.ShipCountry == countryName).Select(o => o.OrderDate.Value.Year.ToString()).Distinct().ToList();
                years.Insert(0, "All");
                cbYear.DataSource = years;
                cbYear.DataBind();
            }
        }
    }
}
