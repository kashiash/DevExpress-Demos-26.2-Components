Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class Columns_TextEllipsis
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
        End Sub
    End Class
End Namespace
