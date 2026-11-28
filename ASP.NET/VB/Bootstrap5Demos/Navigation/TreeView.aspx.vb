Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_TreeView
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                TreeViewSelection.SelectedNode = TreeViewSelection.Nodes.FindByText("News")
            End If
            If TreeViewCallbacks.IsCallback Then
                Thread.Sleep(1000)
            End If
            Dim clientTreeView As String = TreeViewClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Expand all nodes", Key .CodeSnippet = String.Format("{0}.ExpandAll()", clientTreeView)},
                New With {Key .Scenario = "Toggle a node's expanded state", Key .CodeSnippet = String.Format("{0}.GetNode(1).SetExpanded(!{0}.GetNode(1).GetExpanded())", clientTreeView)},
                New With {Key .Scenario = "Toggle a node's visibility", Key .CodeSnippet = String.Format("{0}.GetNode(2).SetVisible(!{0}.GetNode(2).GetVisible())", clientTreeView)},
                New With {Key .Scenario = "Select a node", Key .CodeSnippet = String.Format("{0}.SetSelectedNode({0}.GetNode(0))", clientTreeView)},
                New With {Key .Scenario = "Change a node's icon", Key .CodeSnippet = String.Format("{0}.GetNode(1).SetIconCssClass('fa fa-cog')", clientTreeView)},
                New With {Key .Scenario = "Change a node's text", Key .CodeSnippet = String.Format("{0}.GetNode(0).SetText('node text')", clientTreeView)}
            })
        End Sub
    End Class

End Namespace
