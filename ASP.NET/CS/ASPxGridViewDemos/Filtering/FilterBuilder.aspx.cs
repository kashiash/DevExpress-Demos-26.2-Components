using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections.Generic;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_FilterBuilder : Page {

        List<string> columnsToRemove = new List<string>() { 
            "CategoryID",
            "ProductID",
            "SupplierID",
            "Supplier.SupplierID",
            "Supplier.HomePage",
            "Category.CategoryID",
            "EAN13"
        };

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1400);
            grid.SettingsFilterControl.ViewMode = cbEnableTextTab.Checked ? FilterControlViewMode.VisualAndText : FilterControlViewMode.Visual;
            grid.SettingsFilterControl.AllowHierarchicalColumns = cbAllowHierarchicalColumns.Checked;
            grid.SettingsFilterControl.ShowAllDataSourceColumns = cbShowAddDataSourceColumns.Checked;

            if(!IsPostBack)
                grid.FilterExpression = "Category.CategoryName = 'Beverages'";

            cbEnableTextTab.Theme = DemoHelper.Instance.Theme;
            cbAllowHierarchicalColumns.Theme = DemoHelper.Instance.Theme;
            cbShowAddDataSourceColumns.Theme = DemoHelper.Instance.Theme;
        }

        protected void grid_FilterControlColumnsCreated(object source, FilterControlColumnsCreatedEventArgs e) {
            foreach(string col in columnsToRemove)
                e.Columns.Remove(col);
        }
    }
}
