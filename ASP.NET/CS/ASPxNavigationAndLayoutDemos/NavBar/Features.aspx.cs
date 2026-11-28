using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class NavBar_Features : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(450);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 332,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });

            if(IsPostBack) {
                nbMain.AllowExpanding = cbAllowExpanding.Checked;
                nbMain.AllowSelectItem = cbAllowSelectItem.Checked;
                nbMain.AutoCollapse = cbAutoCollapse.Checked;
                nbMain.AutoPostBack = cbAutoPostBack.Checked;
                nbMain.EnableHotTrack = cbEnableHotTrack.Checked;
                nbMain.EnableAnimation = cbEnableAnimation.Checked;
            }
        }
    }
}
