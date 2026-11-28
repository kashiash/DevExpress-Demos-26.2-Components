using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class TotalsLocationDemo : Page {

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            pivotGrid.OptionsView.SetBothTotalsLocation((DevExpress.XtraPivotGrid.PivotTotalsLocation)ddlTotalsLocation.SelectedIndex);
            ddlTotalsLocation.Theme = DemoHelper.Instance.Theme;
        }
    }
}
