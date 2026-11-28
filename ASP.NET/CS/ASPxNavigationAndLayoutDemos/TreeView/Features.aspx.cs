using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class TreeView_Features : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(360);

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });

            if(!IsPostBack)
                treeView.ExpandToDepth(0);
            else {
                treeView.AllowSelectNode = cbAllowSelectNode.Checked;
                treeView.AutoPostBack = cbAutoPostBack.Checked;
                treeView.EnableAnimation = cbEnableAnimation.Checked;
                treeView.EnableHotTrack = cbEnableHotTrack.Checked;
                treeView.ShowTreeLines = cbShowTreeLines.Checked;
                treeView.ShowExpandButtons = cbShowExpandButtons.Checked;
                treeView.AllowCheckNodes = cbAllowCheckNodes.Checked;
                treeView.CheckNodesRecursive = cbCheckNodesRecursive.Checked;
            }
            cbShowTreeLines.Enabled = Utils.CanChangeTreeControlTreeLines();
            infoPanel.Visible = !Utils.CanChangeTreeControlTreeLines();
            infoPanel.InnerHtml = Utils.GetInfoMessageForTreeControlNoTreeLinesThemes();
        }
        protected void CheckNodesRecursiveChanged(object sender, EventArgs e) {
            RefreshTreeView(treeView.RootNode);
        }
        protected void RefreshTreeView(TreeViewNode node) {
            node.Checked = false;
            node.Nodes.ForEach(RefreshTreeView);
        }
    }
}
