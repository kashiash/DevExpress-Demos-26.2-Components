Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class DemoViewer
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Request.QueryString("url") Is Nothing Then
                Response.Redirect("../")
            End If
            DataBind()
        End Sub
    End Class
End Namespace
