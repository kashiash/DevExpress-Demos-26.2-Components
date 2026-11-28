Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_SearchPanel
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1450)
            If Not IsPostBack Then
                Grid.SearchPanelFilter = "an"
            End If
        End Sub
    End Class
End Namespace
