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
            InitializeDocumentViewer()

            AddHandler DevExpress.Web.ASPxWebControl.CallbackError, AddressOf CallbackError
        End Sub

        Private Sub InitializeDocumentViewer()
            DevExpress.XtraReports.Web.WebDocumentViewer.Native.WebDocumentViewerBootstrapper.SessionState = System.Web.SessionState.SessionStateBehavior.Required

            Dim cacheCleanerSettings = New DevExpress.XtraReports.Web.WebDocumentViewer.CacheCleanerSettings(TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(10))
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.RegisterSingleton(Of DevExpress.XtraReports.Web.WebDocumentViewer.CacheCleanerSettings)(cacheCleanerSettings)
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.DisableCachedDocumentSource()

            DevExpress.Security.Resources.AccessSettings.DataResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Allow(Server.MapPath("~/App_Data/")), DevExpress.Security.Resources.UrlAccessRule.Deny())
            ' Invoice pictures and rating images are loaded through XRPictureBox.ImageUrl.
            DevExpress.Security.Resources.AccessSettings.StaticResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Allow(Server.MapPath("~/Content/Report/"), Server.MapPath("~/Content/Pictures/"), Server.MapPath("~/Content/Images/")), DevExpress.Security.Resources.UrlAccessRule.Deny())
            DevExpress.Security.Resources.AccessSettings.ReportingSpecificResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Deny(), DevExpress.Security.Resources.UrlAccessRule.Deny())

            DevExpress.XtraReports.Web.ASPxWebDocumentViewer.StaticInitialize()
        End Sub

        Private Sub CallbackError(ByVal sender As Object, ByVal e As EventArgs)
            ' Logging exceptions occur on callback events of DevExpress ASP.NET controls. 
            ' To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/      
        End Sub
    End Class
End Namespace
