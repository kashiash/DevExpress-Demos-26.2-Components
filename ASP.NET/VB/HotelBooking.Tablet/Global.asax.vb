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

            RegisterRoutes(System.Web.Routing.RouteTable.Routes)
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
        Private Sub Application_End(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Private Sub Application_Error(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Private Sub Session_Start(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Private Sub Session_End(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Private Sub RegisterRoutes(ByVal routes As System.Web.Routing.RouteCollection)
            Dim pages = New String() { "ShowHotels", "ShowDetails", "ShowRooms", "Booking", "PrintInvoice", "SpecialOffers" }

            For Each page_Renamed In pages
                RegisterRoute(routes, page_Renamed, page_Renamed, "~/Default.aspx")
            Next page_Renamed
        End Sub
        Private Sub RegisterRoute(ByVal routes As System.Web.Routing.RouteCollection, ByVal key As String, ByVal url As String, ByVal path As String)
            Dim route = routes.MapPageRoute(key, url, path)
            route.DataTokens = New System.Web.Routing.RouteValueDictionary()
            route.DataTokens("Key") = key
        End Sub
    End Class
End Namespace
