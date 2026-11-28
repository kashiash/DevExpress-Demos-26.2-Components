Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_VirtualPaging
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(ASPxGridView1)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1080)
        End Sub
    End Class
End Namespace
