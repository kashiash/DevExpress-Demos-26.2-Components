using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Templates_DataCell : System.Web.UI.Page {

        const string ProductTagFormat = "<span class='categoryProduct'>{0}</span>";

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1506);
            VerticalGrid.Settings.HeaderAreaWidth = Utils.IsLargeTheme ? 140 : 120;
        }

        protected string GetProductsHtml(VerticalGridDataItemTemplateContainer container) {
            int categoryID = Convert.ToInt32(container.KeyValue);
            var productNames = GetProductNames(categoryID);
            return string.Join(string.Empty, productNames.Select(p => string.Format(ProductTagFormat, HttpUtility.HtmlEncode(p))));
        }

        protected List<string> GetProductNames(int categoryID) {
            using(var context = new DevExpress.Web.Demos.NorthwindContext()) {
                return context.Products
                 .Where(p => p.CategoryID == categoryID)
                 .Select(p => p.ProductName)
                 .ToList();
            }
        }
    }
}
