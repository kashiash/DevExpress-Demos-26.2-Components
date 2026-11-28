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
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1516);
            cbShowAddDataSourceColumns.Theme = DemoHelper.Instance.Theme;
            cbEnableTextTab.Theme = DemoHelper.Instance.Theme;
            cbAllowHierarchicalColumns.Theme = DemoHelper.Instance.Theme;
            VerticalGrid.SettingsFilterControl.ViewMode = cbEnableTextTab.Checked ? FilterControlViewMode.VisualAndText : FilterControlViewMode.Visual;
            VerticalGrid.SettingsFilterControl.AllowHierarchicalColumns = cbAllowHierarchicalColumns.Checked;
            VerticalGrid.SettingsFilterControl.ShowAllDataSourceColumns = cbShowAddDataSourceColumns.Checked;

            if(!IsPostBack)
                VerticalGrid.FilterExpression = "UnitsInStock > 40";
        }
        protected void VerticalGrid_FilterControlColumnsCreated(object source, FilterControlColumnsCreatedEventArgs e) {
            foreach(string col in columnsToRemove)
                e.Columns.Remove(col);
        }
    }
}
