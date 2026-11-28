using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class RoundPanel_Features: Page {
        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(360);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 380,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            UpdateSettings();
        }
        protected void UpdateSettings() {
            bool collapsingEnabled = IsCollapsingEnabled;
            rpShowCollapseButton.Enabled = collapsingEnabled;
            rpEnableAnimation.Enabled = collapsingEnabled;
            rpAllowCollapsingByHeaderClick.Enabled = IsCollapsingEnabled;

            OptionsFormLayout.FindItemOrGroupByName("CollapsingSettingsGroup").Visible = View.Equals(View.Standard);

            ASPxRoundPanel1.ShowHeader = rpShowHeader.Checked;
            ASPxRoundPanel1.ShowCollapseButton = rpShowCollapseButton.Checked;
            ASPxRoundPanel1.View = View;
            ASPxRoundPanel1.EnableAnimation = rpEnableAnimation.Checked;
            ASPxRoundPanel1.AllowCollapsingByHeaderClick = rpAllowCollapsingByHeaderClick.Checked;
        }
        protected bool IsCollapsingEnabled {
            get { return View.Equals(View.Standard) && rpShowHeader.Checked; }
        }
        protected View View {
            get { return (View)rpView.Value; }
        }
    }
}
