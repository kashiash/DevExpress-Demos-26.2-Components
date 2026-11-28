Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class GroupingSorting_Sorting
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
        End Sub
    End Class
End Namespace
