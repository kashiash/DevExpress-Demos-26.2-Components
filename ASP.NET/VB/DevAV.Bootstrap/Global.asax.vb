Imports System
Imports System.Web
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class [Global]
        Inherits HttpApplication

        Private Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
            DemoUtils.ImageLoader.EnsureImages()
            AddHandler DevExpress.Web.ASPxWebControl.CallbackError, AddressOf CallbackError
        End Sub

        Private Sub CallbackError(ByVal sender As Object, ByVal e As EventArgs)
            ' Logging exceptions occur on callback events of DevExpress ASP.NET controls. 
            ' To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/
        End Sub
    End Class
End Namespace
