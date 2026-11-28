Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class TreeView_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(360)

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            If Not IsPostBack Then
                treeView.ExpandToDepth(0)
            Else
                treeView.AllowSelectNode = cbAllowSelectNode.Checked
                treeView.AutoPostBack = cbAutoPostBack.Checked
                treeView.EnableAnimation = cbEnableAnimation.Checked
                treeView.EnableHotTrack = cbEnableHotTrack.Checked
                treeView.ShowTreeLines = cbShowTreeLines.Checked
                treeView.ShowExpandButtons = cbShowExpandButtons.Checked
                treeView.AllowCheckNodes = cbAllowCheckNodes.Checked
                treeView.CheckNodesRecursive = cbCheckNodesRecursive.Checked
            End If
            cbShowTreeLines.Enabled = Utils.CanChangeTreeControlTreeLines()
            infoPanel.Visible = Not Utils.CanChangeTreeControlTreeLines()
            infoPanel.InnerHtml = Utils.GetInfoMessageForTreeControlNoTreeLinesThemes()
        End Sub
        Protected Sub CheckNodesRecursiveChanged(ByVal sender As Object, ByVal e As EventArgs)
            RefreshTreeView(treeView.RootNode)
        End Sub
        Protected Sub RefreshTreeView(ByVal node As TreeViewNode)
            node.Checked = False
            node.Nodes.ForEach(AddressOf RefreshTreeView)
        End Sub
    End Class
End Namespace
