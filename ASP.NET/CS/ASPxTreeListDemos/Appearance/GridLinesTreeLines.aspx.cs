using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Appearance_GridLines : Page {
        protected void Page_Load(object sender, EventArgs e) {        
            treeList.Settings.GridLines = (GridLines)Enum.Parse(typeof(GridLines), cmbGridLines.Text);
            treeList.Settings.ShowTreeLines = chkTreeLines.Checked;
            treeList.Border.BorderStyle = chkBorder.Checked ? BorderStyle.Solid : BorderStyle.None;
            treeList.Settings.SuppressOuterGridLines = chkBorder.Checked;

            infoPanelTreeLines.Visible = !Utils.CanChangeTreeControlTreeLines();
            infoPanelGridLines.Visible = !Utils.CanChangeTreeListGridLines();
            infoPanelTreeLines.InnerHtml = Utils.GetInfoMessageForTreeControlNoTreeLinesThemes();
            infoPanelGridLines.InnerHtml = Utils.GetInfoMessageForTreeListNoGridLinesThemes();
            cmbGridLines.Enabled = Utils.CanChangeTreeListGridLines();
            chkTreeLines.Enabled = Utils.CanChangeTreeControlTreeLines();

            cmbGridLines.Theme = DemoHelper.Instance.Theme;
            chkTreeLines.Theme = DemoHelper.Instance.Theme;
            chkBorder.Theme = DemoHelper.Instance.Theme;
        }
    }
}
