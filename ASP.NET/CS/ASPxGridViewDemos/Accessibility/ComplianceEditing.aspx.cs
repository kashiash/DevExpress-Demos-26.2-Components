using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Accessibility_ComplianceEditing : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200);
            rblEditMode.Theme = DemoHelper.Instance.Theme;
        }

        protected void rblEditMode_SelectedIndexChanged(object sender, EventArgs e) {
            grid.SettingsEditing.Mode = (GridViewEditingMode)Enum.Parse(typeof(GridViewEditingMode), rblEditMode.SelectedItem.Text);
        }

        protected override void OnPreRender(EventArgs e) {
            base.OnPreRender(e);
            var commandColumn = grid.Columns[0] as GridViewCommandColumn;
            commandColumn.Visible = !object.Equals(grid.SettingsEditing.Mode, GridViewEditingMode.Batch);
            grid.StartEdit(1);
        }
    }
}
