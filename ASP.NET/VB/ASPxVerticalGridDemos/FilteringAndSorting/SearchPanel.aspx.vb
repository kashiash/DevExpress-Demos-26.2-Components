Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_SearchPanel
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1275)
            VerticalGrid.Settings.HeaderAreaWidth = If(Utils.IsLargeTheme, 210, 150)
            If Not IsPostBack Then
                VerticalGrid.SearchPanelFilter = "an"
            End If
        End Sub
    End Class
End Namespace
