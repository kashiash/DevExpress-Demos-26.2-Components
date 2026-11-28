Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Selection_Selection
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
        End Sub
    End Class
End Namespace
