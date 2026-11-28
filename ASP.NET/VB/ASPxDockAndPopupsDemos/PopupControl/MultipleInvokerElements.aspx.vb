Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PopupControl_MultipleInvokerElements
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            Utils.RegisterCssLink(Me, "~/PopupControl/CSS/MultipleInvokerElements.css")
        End Sub
    End Class
End Namespace
