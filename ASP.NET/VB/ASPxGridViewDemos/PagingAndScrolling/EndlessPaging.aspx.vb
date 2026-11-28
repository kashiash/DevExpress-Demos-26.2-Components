Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_EndlessPaging
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(GridView)
        End Sub
    End Class
End Namespace
