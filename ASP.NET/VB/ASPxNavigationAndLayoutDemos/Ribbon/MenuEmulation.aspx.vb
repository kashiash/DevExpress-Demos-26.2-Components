Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Ribbon_MenuEmulation
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(720)
            AdaptiveLayoutCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
