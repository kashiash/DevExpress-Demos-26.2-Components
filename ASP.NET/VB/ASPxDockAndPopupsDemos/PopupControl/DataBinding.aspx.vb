Imports DevExpress.Web.Demos
Imports System
Imports System.Drawing
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class PopupControl_DataBinding
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If DemoHelper.Instance.Theme = "Office365Dark" Then
                ASPxMenu1.ItemStyle.BackColor = ColorTranslator.FromHtml("#333333")
                ASPxMenu1.ItemStyle.Border.BorderColor = Color.Black
                ASPxPopupControl1.FooterStyle.BackColor = ColorTranslator.FromHtml("#333333")
                ASPxPopupControl1.FooterStyle.ForeColor = Color.White
                ASPxPopupControl1.FooterStyle.BackgroundImage.ImageUrl = ""
                ASPxPopupControl1.Border.BorderColor = Color.Black
            End If
        End Sub
    End Class
End Namespace
