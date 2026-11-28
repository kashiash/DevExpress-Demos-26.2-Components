using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class FilterPopup : Page {
        protected void Page_Load(object sender, EventArgs e) {
            ASPxPivotGrid1.OptionsCustomization.FilterPopupWindowMinWidth = 400;
            ASPxPivotGrid1.OptionsCustomization.FilterPopupWindowMinHeight = 300;

            if(!IsPostBack) {
                fieldCategory.FilterValues.SetValues(new object[] { "Beverages" }, DevExpress.XtraPivotGrid.PivotFilterType.Included, false);
            }
            ASPxPivotGrid1.ReloadData();
            cbShowListBoxSearchUI.Theme = DemoHelper.Instance.Theme;
            cbShowOnlyAvailableItems.Theme = DemoHelper.Instance.Theme;
        }

        protected void cbShowListBoxSearchUI_CheckedChanged(object sender, EventArgs e) {
            ASPxPivotGrid1.OptionsFilter.ShowListBoxSearchUI = cbShowListBoxSearchUI.Checked;
        }
        protected void cbShowOnlyAvailableItems_CheckedChanged(object sender, EventArgs e) {
            ASPxPivotGrid1.OptionsFilter.ShowOnlyAvailableItems = cbShowOnlyAvailableItems.Checked;
        }

    }
}
