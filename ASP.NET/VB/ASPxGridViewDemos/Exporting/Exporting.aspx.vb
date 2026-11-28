Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_Exporting
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
            If Not IsPostBack Then
                grid.ExpandAll()
            End If
        End Sub
    End Class
End Namespace
