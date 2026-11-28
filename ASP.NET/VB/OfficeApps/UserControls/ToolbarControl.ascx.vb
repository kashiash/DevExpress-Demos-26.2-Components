Imports System
Imports System.Linq
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class UserControls_WebUserControl
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub

        Protected Sub ToolbarMenu_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim menu = DirectCast(sender, ASPxMenu)
            Dim appNames = Utils.GetAppNames()

            For Each item As DevExpress.Web.MenuItem In menu.Items
                If appNames.Contains(item.Name) Then
                    item.NavigateUrl = GetRouteUrl(item.Name.ToLower() & "-app", Nothing)
                End If
            Next item
        End Sub
    End Class
End Namespace
