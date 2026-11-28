using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_TreeView : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                TreeViewSelection.SelectedNode = TreeViewSelection.Nodes.FindByText("News");
            if(TreeViewCallbacks.IsCallback)
                Thread.Sleep(1000);
            string clientTreeView = TreeViewClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Expand all nodes", CodeSnippet = string.Format("{0}.ExpandAll()", clientTreeView) },
                new { Scenario = "Toggle a node's expanded state", CodeSnippet = string.Format("{0}.GetNode(1).SetExpanded(!{0}.GetNode(1).GetExpanded())", clientTreeView) },
                new { Scenario = "Toggle a node's visibility", CodeSnippet = string.Format("{0}.GetNode(2).SetVisible(!{0}.GetNode(2).GetVisible())", clientTreeView) },
                new { Scenario = "Select a node", CodeSnippet = string.Format("{0}.SetSelectedNode({0}.GetNode(0))", clientTreeView) },
                new { Scenario = "Change a node's icon", CodeSnippet = string.Format("{0}.GetNode(1).SetIconCssClass('fa fa-cog')", clientTreeView) },
                new { Scenario = "Change a node's text", CodeSnippet = string.Format("{0}.GetNode(0).SetText('node text')", clientTreeView) }
            });
        }
    }

}
