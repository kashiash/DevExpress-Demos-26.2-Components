using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxComboBox_Features : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            CustomImageCheckBox.CssPostfix = GrayedCustomImageCheckBox.CssPostfix = "CustomImage";
            ToggleCheckBox.ToggleSwitchDisplayMode = (ToggleSwitchDisplayMode)Enum.Parse(typeof(ToggleSwitchDisplayMode), ToggleSwitchDisplayModeComboBox.Text);
            GrayedToggleCheckBox.ToggleSwitchDisplayMode = (ToggleSwitchDisplayMode)Enum.Parse(typeof(ToggleSwitchDisplayMode), GrayedToggleSwitchDisplayModeComboBox.Text);
        }
    }
}
