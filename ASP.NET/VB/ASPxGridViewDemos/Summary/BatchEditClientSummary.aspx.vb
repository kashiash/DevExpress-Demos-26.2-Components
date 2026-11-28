Imports System
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.Data
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Summary_BatchEditClientSummary
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
        End Sub
    End Class
End Namespace
