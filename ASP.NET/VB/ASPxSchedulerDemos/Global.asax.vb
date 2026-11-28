Imports System
Imports System.Text.RegularExpressions
Imports System.Web
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Public Class [Global]
        Inherits HttpApplication

        Private Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
            Utils.EnsureRequestValidationMode()
            Utils.PrepareSecurityProtocol()
            ConfigureReporting()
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

            If Utils.IsPageRequest Then
                If Not Utils.IsIntro Then
                    DevExpress.Web.ASPxWebControl.GlobalTheme = Utils.CurrentTheme
                    Utils.ResolveThemeParametes()
                End If

                If Utils.IsAccessibilityDemo Then
                    DevExpress.Web.ASPxWebControl.GlobalAccessibilityCompliant = True
                End If
            End If
        End Sub

        Private Sub ConfigureReporting()
            DevExpress.XtraReports.Web.WebDocumentViewer.Native.WebDocumentViewerBootstrapper.SessionState = System.Web.SessionState.SessionStateBehavior.Required

            Dim cacheCleanerSettings = New DevExpress.XtraReports.Web.WebDocumentViewer.CacheCleanerSettings(TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(10))
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.RegisterSingleton(cacheCleanerSettings)
            Dim storageCleanerSettings = New DevExpress.XtraReports.Web.WebDocumentViewer.StorageCleanerSettings(TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(2), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(10), TimeSpan.FromMinutes(1))
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.RegisterSingleton(storageCleanerSettings)
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.DisableCachedDocumentSource()

            DevExpress.Security.Resources.AccessSettings.DataResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Allow(Server.MapPath("~/App_Data/")), DevExpress.Security.Resources.UrlAccessRule.Deny())
            DevExpress.Security.Resources.AccessSettings.StaticResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Deny(), DevExpress.Security.Resources.UrlAccessRule.Deny())
            DevExpress.Security.Resources.AccessSettings.ReportingSpecificResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Deny(), DevExpress.Security.Resources.UrlAccessRule.Deny())

            DevExpress.XtraReports.Web.ASPxWebDocumentViewer.StaticInitialize()
        End Sub

        Private Shared ReadOnly Property CurrentPage() As Page
            Get
                Return TryCast(HttpContext.Current.CurrentHandler, Page)
            End Get
        End Property

        Private Shared Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            Utils.RegisterCurrentWebFormsDemo(CurrentPage)
            Utils.InjectDescriptionMeta(CurrentPage.Master)
        End Sub
    End Class
End Namespace
