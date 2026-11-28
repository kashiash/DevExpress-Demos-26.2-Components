Imports System
Imports System.Threading
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCaptcha_CustomAppearance
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            If IsPostBack Then
                Dim isCaptchaValid As Boolean = Captcha.Code = Request("TbCode")
                ValidateCodeMessage.InnerText = String.Format("The submitted code is {0}",If(isCaptchaValid, "correct", "incorrect"))
                ValidateCodeMessage.Style.Add(HtmlTextWriterStyle.Color,If(isCaptchaValid, "green", "red"))
            End If
            If IsCallback Then
                Thread.Sleep(500) ' Intentionally pauses server-side processing, to demonstrate the RefreshButton animation.
            End If
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(250)
        End Sub
    End Class
End Namespace
