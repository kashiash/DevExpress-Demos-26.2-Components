using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Routing;

namespace DevExpress.Web.Demos {
    public class Global : HttpApplication {
        static Dictionary<string, string> AppRouteNamesMap { get; set; }

        void Application_Start(object sender, EventArgs e) {
            // Code that runs on application startup
            DevExpress.Web.ASPxWebControl.CallbackError += CallbackError;

            AppRouteNamesMap = new Dictionary<string, string>();
            FillAppRouteNamesMap(Utils.GetAppNames());
            RegisterRoutes(RouteTable.Routes);

            SiteModeUtils.ClearSiteModeTempFolder();
            DocumentsUtils.ClearDocumentPreviews();
        }

        void Application_End(object sender, EventArgs e) {
            //  Code that runs on application shutdown
        }

        void Application_BeginRequest(object sender, EventArgs e) {
            var segments = Request.Url.Segments;
            string lastSegment = segments.LastOrDefault();
            if(lastSegment == "Default.aspx") {
                var currentApp = string.Empty;
                for(int i = segments.Length - 2; i >= 0; i--) {
                    var segmentName = segments[i].Replace("/", string.Empty);
                    if(segmentName == "Apps")
                        break;
                    currentApp = segmentName;
                }

                string routeName = AppRouteNamesMap.ContainsKey(currentApp) ? AppRouteNamesMap[currentApp] : "default";
                Response.RedirectToRoute(routeName);
            }
            else if(lastSegment == "Viewer.aspx") {
                Response.RedirectToRoute("tabletviewer");
            }
        }

        void CallbackError(object sender, EventArgs e) {

        }

        void Application_Error(object sender, EventArgs e) {
            // Code that runs when an unhandled error occurs
        }

        void Session_Start(object sender, EventArgs e) {
            // Code that runs when a new session is started
            if(Utils.IsSiteMode)
                SiteModeUtils.EnsureTempFoldersCreated();
        }

        void Session_End(object sender, EventArgs e) {
            // Code that runs when a session ends. 
            // Note: The Session_End event is raised only when the sessionstate mode
            // is set to InProc in the Web.config file. If session mode is set to StateServer 
            // or SQLServer, the event is not raised.
            if(Utils.IsSiteMode)
                SiteModeUtils.RemoveCurrentUserTempFiles(Session);
        }

        void FillAppRouteNamesMap(IEnumerable<string> appNames) {
            foreach(var appName in appNames)
                AppRouteNamesMap[appName] = GetRouteNameByAppName(appName);
        }

        string GetRouteNameByAppName(string appName) {
            return appName.ToLower() + "-app";
        }

        void RegisterRoutes(RouteCollection routes) {
            routes.RouteExistingFiles = true;
            routes.MapPageRoute("default", "", "~/Apps/Default.aspx");
            routes.MapPageRoute("tabletviewer", "TabletViewer", "~/TabletViewer/Viewer.aspx", true);
            foreach(var pair in AppRouteNamesMap) {
                string appName = pair.Key, routeName = pair.Value;
                string appVirtualPath = VirtualPathUtility.AppendTrailingSlash(VirtualPathUtility.Combine("~/Apps/", appName));
                string pageVirtualPath = VirtualPathUtility.Combine(appVirtualPath, "Default.aspx");
                routes.MapPageRoute(routeName, appName, pageVirtualPath);
            }
        }
    }
}
