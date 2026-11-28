using System;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public class Global : HttpApplication {
        void Application_Start(object sender, EventArgs e) {
            Utils.EnsureRequestValidationMode();
            Utils.PrepareSecurityProtocol();
            ConfigureReporting();
            DevExpress.Web.ASPxWebControl.CallbackError += new EventHandler(CallbackError);
        }

        void CallbackError(object sender, EventArgs e) {
            // Logging exceptions occur on callback events of DevExpress ASP.NET controls.
            // To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/

            var exception = HttpContext.Current.Server.GetLastError();
            if(exception is DemoException) {
                DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(exception.Message);
            }
            if(exception.GetType().FullName == "System.Data.Entity.Core.UpdateException") {
                if(exception.InnerException != null) {
                    string errorText = ProcessEntityUpdateExceptionMessage(exception.InnerException.Message);
                    DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(errorText);
                }
            }
        }

        string ProcessEntityUpdateExceptionMessage(string message) {
            string pattern = @"'(?<path>[^']*mdf\.)([^']*)'";
            var match = Regex.Match(message, pattern, RegexOptions.IgnoreCase);
            var group = match.Groups["path"];
            if(group.Success)
                return message.Replace(group.ToString(), String.Empty);
            return message;
        }

        void Application_PreRequestHandlerExecute(object sender, EventArgs e) {
            if(CurrentPage != null)
                CurrentPage.PreInit += Page_PreInit;

            if(Utils.IsPageRequest) {
                if(!Utils.IsIntro) {
                    DevExpress.Web.ASPxWebControl.GlobalTheme = Utils.CurrentTheme;
                    Utils.ResolveThemeParametes();
                }

                if(Utils.IsAccessibilityDemo)
                    DevExpress.Web.ASPxWebControl.GlobalAccessibilityCompliant = true;
            }
        }

        void ConfigureReporting() {
            DevExpress.XtraReports.Web.WebDocumentViewer.Native.WebDocumentViewerBootstrapper.SessionState = System.Web.SessionState.SessionStateBehavior.Required;

            var cacheCleanerSettings = new DevExpress.XtraReports.Web.WebDocumentViewer.CacheCleanerSettings(TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(10));
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.RegisterSingleton(cacheCleanerSettings);
            var storageCleanerSettings = new DevExpress.XtraReports.Web.WebDocumentViewer.StorageCleanerSettings(TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(2), TimeSpan.FromMinutes(1), TimeSpan.FromMinutes(10), TimeSpan.FromMinutes(1));
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.RegisterSingleton(storageCleanerSettings);
            DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.DisableCachedDocumentSource();

            DevExpress.Security.Resources.AccessSettings.DataResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Allow(Server.MapPath("~/App_Data/")), DevExpress.Security.Resources.UrlAccessRule.Deny());
            DevExpress.Security.Resources.AccessSettings.StaticResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Deny(), DevExpress.Security.Resources.UrlAccessRule.Deny());
            DevExpress.Security.Resources.AccessSettings.ReportingSpecificResources.SetRules(DevExpress.Security.Resources.DirectoryAccessRule.Deny(), DevExpress.Security.Resources.UrlAccessRule.Deny());

            DevExpress.XtraReports.Web.ASPxWebDocumentViewer.StaticInitialize();
        }

        static Page CurrentPage {
            get { return HttpContext.Current.CurrentHandler as Page; }
        }

        static void Page_PreInit(object sender, EventArgs e) {
            Utils.RegisterCurrentWebFormsDemo(CurrentPage);
            Utils.InjectDescriptionMeta(CurrentPage.Master);
        }
    }
}
