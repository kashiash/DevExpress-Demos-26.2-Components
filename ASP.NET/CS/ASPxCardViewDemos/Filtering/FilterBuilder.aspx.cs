using System;
using DevExpress.Web;
using System.Web.UI;
using System.Collections.Generic;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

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
            CardView.SettingsFilterControl.ViewMode = cbEnableTextTab.Checked ? FilterControlViewMode.VisualAndText : FilterControlViewMode.Visual;
            CardView.SettingsFilterControl.AllowHierarchicalColumns = cbAllowHierarchicalColumns.Checked;
            CardView.SettingsFilterControl.ShowAllDataSourceColumns = cbShowAddDataSourceColumns.Checked;

            if(!IsPostBack)
                CardView.FilterExpression = "Category.CategoryName = 'Beverages'";
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            cbShowAddDataSourceColumns.Theme = DemoHelper.Instance.Theme;
            cbEnableTextTab.Theme = DemoHelper.Instance.Theme;
            cbAllowHierarchicalColumns.Theme = DemoHelper.Instance.Theme;
        }
        protected void CardView_FilterControlColumnsCreated(object source, FilterControlColumnsCreatedEventArgs e) {
            foreach(string col in columnsToRemove)
                e.Columns.Remove(col);
        }
    }
}
