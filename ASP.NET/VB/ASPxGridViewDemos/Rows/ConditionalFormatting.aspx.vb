Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Rows_ConditionalFormatting
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
        End Sub
    End Class
End Namespace
