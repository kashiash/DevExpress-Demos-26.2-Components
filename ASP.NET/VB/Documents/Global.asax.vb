Imports System
Imports System.Web
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Public Class [Global]
        Inherits HttpApplication

        Private ReadOnly Property DXDocsApp() As DocumentsApp
            Get
                Return DocumentsApp.Instance
            End Get
        End Property
        Private ReadOnly Property IsWebPageHandler() As Boolean
            Get
                Return Context.Handler IsNot Nothing AndAlso TypeOf Context.Handler Is Page
            End Get
        End Property

        Private Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
            AddHandler DevExpress.Web.ASPxWebControl.CallbackError, AddressOf CallbackError
            If Not DemoUtils.IsSiteMode Then
                DXDocsApp.Start()
            End If
        End Sub

        Private Sub Application_End(ByVal sender As Object, ByVal e As EventArgs)
            If Not DemoUtils.IsSiteMode Then
                DXDocsApp.End()
            End If
        End Sub

        Private Sub CallbackError(ByVal sender As Object, ByVal e As EventArgs)
            If HttpContext.Current IsNot Nothing Then
                Dim exception = TryCast(HttpContext.Current.Server.GetLastError(), DocumentsException)
                If exception IsNot Nothing Then
                    DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(exception.Message)
                End If
            End If
        End Sub

        Private Sub Application_AcquireRequestState(ByVal sender As Object, ByVal e As EventArgs)
            If IsWebPageHandler Then
                DXDocsApp.User.LogUserActivity()
            End If
        End Sub

        Private Sub Application_PostRequestHandlerExecute(ByVal sender As Object, ByVal e As EventArgs)
            If IsWebPageHandler Then
                DXDocsApp.Data.CloseUnitOfWork()
            End If
        End Sub
    End Class
End Namespace
