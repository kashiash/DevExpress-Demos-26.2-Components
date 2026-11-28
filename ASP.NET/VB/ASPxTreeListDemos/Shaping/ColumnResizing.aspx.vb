Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Shaping_ColumnResizing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            treeList.SettingsResizing.ColumnResizeMode = DirectCast(System.Enum.Parse(GetType(ColumnResizeMode), ddlResizingMode.Text, True), ColumnResizeMode)
            treeList.SettingsResizing.Visualization = DirectCast(System.Enum.Parse(GetType(ResizingMode), ddlResizingVisualization.Text, True), ResizingMode)
            ddlResizingVisualization.Theme = DemoHelper.Instance.Theme
            ddlResizingMode.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
