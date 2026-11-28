Imports DevExpress.Web
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxButton_Appearance
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ASPxButton4.Image.IconID = If(ASPxWebControl.GlobalTheme <> "Office365Dark", "actions_additem_16x16gray", "actions_additem_16x16")
        End Sub
    End Class
End Namespace
