Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Columns_ColumnResizing
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal args As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            grid.SettingsResizing.ColumnResizeMode = DirectCast(System.Enum.Parse(GetType(ColumnResizeMode), ddlResizingMode.Text, True), ColumnResizeMode)
            grid.SettingsResizing.Visualization = DirectCast(System.Enum.Parse(GetType(ResizingMode), ddlResizingVisualization.Text, True), ResizingMode)

            ddlResizingVisualization.Theme = DemoHelper.Instance.Theme
            ddlResizingMode.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
