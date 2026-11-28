using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PopupControl_HeaderButtons : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 250,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
            if(IsPostBack){
                Popup.ShowPinButton = cbShowPinButton.Checked;
                Popup.ShowRefreshButton = cbShowRefreshButton.Checked;
                Popup.ShowCollapseButton = cbShowCollapseButton.Checked;
                Popup.ShowMaximizeButton = cbShowMaximizeButton.Checked;
                Popup.ShowCloseButton =  cbShowCloseButton.Checked;
            }
        }
    }
}
