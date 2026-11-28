Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_TwoWayBinding
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not IsPostBack Then
                grid.StartEdit(2)
            End If
        End Sub
    End Class
End Namespace
