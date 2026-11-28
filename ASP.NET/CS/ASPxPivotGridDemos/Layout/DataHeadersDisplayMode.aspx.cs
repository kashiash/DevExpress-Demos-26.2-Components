using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Appearance_DataHeadersDisplayMode : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            pivotGrid.OptionsView.DataHeadersDisplayMode = (DevExpress.Web.ASPxPivotGrid.PivotDataHeadersDisplayMode)ddlDataHeadersStyle.SelectedIndex;
            pivotGrid.OptionsView.DataHeadersPopupMinCount = Convert.ToInt32(seDataHeadersLimit.Value);
            seDataHeadersLimit.Theme = DemoHelper.Instance.Theme;
            ddlDataHeadersStyle.Theme = DemoHelper.Instance.Theme;
        }
    }
}
