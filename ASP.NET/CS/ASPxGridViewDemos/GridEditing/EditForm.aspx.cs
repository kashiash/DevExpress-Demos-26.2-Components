using System;
using System.Web.UI;
using System.Linq;
using DevExpress.Web;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class GridEditing_EditForm : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(!IsPostBack)
                grid.StartEdit(2);

            chkNewRowLocation.Theme = DemoHelper.Instance.Theme;
            chkMemoLocation.Theme = DemoHelper.Instance.Theme;
        }
        protected void chkMemoLocation_CheckedChanged(object sender, EventArgs e) {
            var layoutItem = FindNotesLayoutItem();
            if(chkMemoLocation.Checked) {
                layoutItem.VisibleIndex = 5;
                layoutItem.Width = Unit.Percentage(100);
            } else {
                layoutItem.VisibleIndex = 2;
                layoutItem.Width = Unit.Empty;
            }
        }
        GridViewColumnLayoutItem FindNotesLayoutItem() {
            return grid.EditFormLayoutProperties.Items.OfType<GridViewColumnLayoutItem>().First(item => item.ColumnName == "Notes");
        }
        protected void chkNewRowLocation_CheckedChanged(object sender, EventArgs e) {
            grid.SettingsEditing.NewItemRowPosition = chkNewRowLocation.Checked ? GridViewNewItemRowPosition.Bottom : GridViewNewItemRowPosition.Top;
        }
    }
}
