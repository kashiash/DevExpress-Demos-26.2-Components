Imports DevExpress.Web
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Menu_ItemLinkMode
        Inherits Page

        Protected Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            If ASPxWebControl.GlobalTheme <> "Office365Dark" Then
                ASPxMenu2.SkinID = "None"
            End If
        End Sub
    End Class
End Namespace
