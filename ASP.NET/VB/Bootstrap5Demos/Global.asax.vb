Imports System
Imports System.Text.RegularExpressions
Imports System.Web
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Demos.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class [Global]
        Inherits HttpApplication

        Private Shared ReadOnly Property CurrentPage() As System.Web.UI.Page
            Get
                Return TryCast(HttpContext.Current.CurrentHandler, System.Web.UI.Page)
            End Get
        End Property

        Private Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
            Utils.EnsureRequestValidationMode()
            Utils.PrepareSecurityProtocol()
            AddHandler DevExpress.Web.ASPxWebControl.CallbackError, AddressOf CallbackError
        End Sub

        Private Sub CallbackError(ByVal sender As Object, ByVal e As EventArgs)
            ' Logging exceptions occur on callback events of DevExpress ASP.NET controls. 
            ' To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/

            Dim exception = HttpContext.Current.Server.GetLastError()
            If TypeOf exception Is DemoException Then
                DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(exception.Message)
            End If
            If exception.GetType().FullName = "System.Data.Entity.Core.UpdateException" Then
                If exception.InnerException IsNot Nothing Then
                    Dim errorText As String = ProcessEntityUpdateExceptionMessage(exception.InnerException.Message)
                    DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(errorText)
                End If
            End If
        End Sub

        Private Function ProcessEntityUpdateExceptionMessage(ByVal message As String) As String
            Dim pattern As String = "'(?<path>[^']*mdf\.)([^']*)'"
            Dim match = Regex.Match(message, pattern, RegexOptions.IgnoreCase)
            Dim group = match.Groups("path")
            If group.Success Then
                Return message.Replace(group.ToString(), String.Empty)
            End If
            Return message
        End Function

        Private Sub Application_PreRequestHandlerExecute(ByVal sender As Object, ByVal e As EventArgs)
            If CurrentPage IsNot Nothing Then
                AddHandler CurrentPage.PreInit, AddressOf Page_PreInit
            End If
        End Sub

        Private Sub Application_BeginRequest(ByVal sender As Object, ByVal e As EventArgs)
            Dim relativePath As String = Request.Path.Substring(Request.ApplicationPath.Length).Trim("/"c)
            If relativePath.EndsWith("axd") Then
                Return
            End If
            If DemoUtils.CurrentResolution = Resolution.FullScreen Then
                Return
            End If
            If DemoUtils.IsFrame OrElse DemoUtils.IsFrameContainer Then
                Return
            End If
'#pragma warning disable DX0025 ' not a file system path (and no traversal here)
            Dim redirectPath As String = String.Format("~/Shared/DemoViewer.aspx?url={0}&resolution={1}&hash={2}", Request.Url.LocalPath, DemoUtils.CurrentResolution.ToString(), Request.QueryString("hash"))
'#pragma warning restore DX0025
            Server.Transfer(redirectPath, False)
        End Sub

        Private Shared Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            DevExpress.Web.Demos.BootstrapUtils.RegisterCurrentDemo(CurrentPage)
        End Sub
    End Class
End Namespace
