Imports System
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Appearance_GridLines
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            treeList.Settings.GridLines = DirectCast(System.Enum.Parse(GetType(GridLines), cmbGridLines.Text), GridLines)
            treeList.Settings.ShowTreeLines = chkTreeLines.Checked
            treeList.Border.BorderStyle = If(chkBorder.Checked, BorderStyle.Solid, BorderStyle.None)
            treeList.Settings.SuppressOuterGridLines = chkBorder.Checked

            infoPanelTreeLines.Visible = Not Utils.CanChangeTreeControlTreeLines()
            infoPanelGridLines.Visible = Not Utils.CanChangeTreeListGridLines()
            infoPanelTreeLines.InnerHtml = Utils.GetInfoMessageForTreeControlNoTreeLinesThemes()
            infoPanelGridLines.InnerHtml = Utils.GetInfoMessageForTreeListNoGridLinesThemes()
            cmbGridLines.Enabled = Utils.CanChangeTreeListGridLines()
            chkTreeLines.Enabled = Utils.CanChangeTreeControlTreeLines()

            cmbGridLines.Theme = DemoHelper.Instance.Theme
            chkTreeLines.Theme = DemoHelper.Instance.Theme
            chkBorder.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
