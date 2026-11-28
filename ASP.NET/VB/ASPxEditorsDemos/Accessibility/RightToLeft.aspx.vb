Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Accessibility_RightToLeft
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(464)
        End Sub
    End Class
End Namespace
