Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PopupControl_Templates
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            Utils.RegisterCssLink(Me, "~/PopupControl/CSS/Templates.css")
            Utils.RegisterCssLink(Me, "~/PopupControl/CSS/Colors/GrayColor.css", "lColorCSS")
        End Sub
    End Class
End Namespace
