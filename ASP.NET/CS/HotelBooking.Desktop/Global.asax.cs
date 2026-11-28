using System;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public class Global : HttpApplication {
        void Application_Start(object sender, EventArgs e) {
            InitializeDocumentViewer();

            DevExpress.Web.ASPxWebControl.CallbackError += new EventHandler(CallbackError);
        }

        void InitializeDocumentViewer() {
            DevExpress.XtraReports.Web.WebDocumentViewer.Native.WebDocumentViewerBootstrapper.SessionState = System.Web.SessionState.SessionStateBehavior.Required;

            var cacheCleanerSettings = new DevExpress.XtraReports.Web.WebDocumentViewer.CacheCleanerSettings(TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(10));
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.RegisterSingleton<DevExpress.XtraReports.Web.WebDocumentViewer.CacheCleanerSettings>(cacheCleanerSettings);
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.DisableCachedDocumentSource();

            DevExpress.Security.Resources.AccessSettings.DataResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Allow(Server.MapPath("~/App_Data/")), DevExpress.Security.Resources.UrlAccessRule.Deny());
            // Invoice pictures and rating images are loaded through XRPictureBox.ImageUrl.
            DevExpress.Security.Resources.AccessSettings.StaticResources.SetRules(
                DevExpress.Security.Resources.DirectoryAccessRule.Allow(Server.MapPath("~/Content/Report/"), Server.MapPath("~/Content/Pictures/"), Server.MapPath("~/Content/Images/")),
                DevExpress.Security.Resources.UrlAccessRule.Deny()
            );
            DevExpress.Security.Resources.AccessSettings.ReportingSpecificResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Deny(), DevExpress.Security.Resources.UrlAccessRule.Deny());

            DevExpress.XtraReports.Web.ASPxWebDocumentViewer.StaticInitialize();
        }

        void CallbackError(object sender, EventArgs e) {
            // Logging exceptions occur on callback events of DevExpress ASP.NET controls. 
            // To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/      
        }
    }
}
