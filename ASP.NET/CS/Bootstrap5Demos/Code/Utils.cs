using System;
using System.ComponentModel;
using System.Reflection;
using System.Text;
using System.Web;
using DevExpress.Web.Bootstrap;
using DevExpress.Web.Bootstrap.Internal;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public enum Resolution {
        [Description("Full Screen")]
        FullScreen,
        [Description("Large")]
        Large,
        [Description("Medium")]
        Medium,
        [Description("Small")]
        Small,
        [Description("Xtra Small")]
        XtraSmall
    }

    public static class DemoUtils {
        public const string DefaultTheme = "default";
        static string GetCurrentThemeCookieKey() { return BootstrapRenderUtils.BootstrapMode == BootstrapMode.Bootstrap5 ? "DXBS5CurrentTheme" : "DXBS41CurrentTheme"; }
        public const string ReadOnlyMessage = "Data modifications are not allowed in the online demo.\n" +
            "If you need to test data editing functionality, please install \n" +
            "DevExpress Bootstrap controls on your machine and run the demo locally.";

        public static string CurrentTheme {
            get {
                string currentThemeCookieKey = GetCurrentThemeCookieKey();
                if(HttpContext.Current.Request.Cookies[currentThemeCookieKey] != null)
                    return HttpContext.Current.Request.Cookies[currentThemeCookieKey].Value;
                return DefaultTheme;
            }
        }

        public static bool NeedCollapseNav {
            get {
                return HttpContext.Current.Request.Cookies["collapse-nav"] != null;
            }
        }

        public static Resolution CurrentResolution {
            get {
                var res = HttpContext.Current.Request.QueryString["resolution"];
                if(string.IsNullOrEmpty(res))
                    return Resolution.FullScreen;
                return (Resolution)Enum.Parse(typeof(Resolution), res);
            }
        }

        public static string BuyUrl {
            get { return "https://www.devexpress.com/buy"; }
        }

        public static string TryUrl {
            get { return "https://go.devexpress.com/DevExpressDownload_UniversalTrial.aspx"; }
        }

        public static string GetResolutionDescription(Resolution res) {
            FieldInfo fi = typeof(Resolution).GetField(res.ToString());
            DescriptionAttribute[] attributes = (DescriptionAttribute[])fi.GetCustomAttributes(typeof(DescriptionAttribute), false);
            if(attributes != null && attributes.Length > 0)
                return attributes[0].Description;
            return res.ToString();
        }

        public static bool IsMobileDevice {
            get {
                return HttpContext.Current.Request.Browser["IsMobileDevice"] == "true";
            }
        }

        public static bool IsFrame {
            get {
                return !string.IsNullOrEmpty(HttpContext.Current.Request.QueryString["frame"]);
            }
        }
        public static bool IsFrameContainer {
            get {
                return !string.IsNullOrEmpty(HttpContext.Current.Request.QueryString["url"]);
            }
        }

        public static string StartDemoUrl {
            get { return "GridView"; }
        }

        public static string FrameUrl {
            get {
                var url = AddQuery(HttpContext.Current.Request.QueryString["url"], "frame=true&resolution=" + CurrentResolution.ToString());
                if(HttpContext.Current.Request.QueryString["hash"] != null)
                    url += "#" + HttpContext.Current.Request.QueryString["hash"];
                return url;
            }
        }

        public static void ShowToast(BootstrapDemoItem demoItem, string message) {
            StringBuilder sb = new StringBuilder();
            sb.AppendLine("<script type=\"text/javascript\">");
            sb.AppendLine("    ASPxClientControl.GetControlCollection().ControlsInitialized.AddHandler(function() {");
            sb.AppendLine("        window.location.hash = '" + demoItem.HeaderID + "';");
            sb.AppendLine("        dxbsDemo.showToast(\"" + message.Replace("\"", "\\\"") + "\")");
            sb.AppendLine("    });");
            sb.AppendLine("</script>");
            demoItem.Page.ClientScript.RegisterStartupScript(demoItem.GetType(), demoItem.HeaderID, sb.ToString());
        }

        static string AddQuery(string url, string query) {
            return url + (url.Contains("?") ? "&" : "?") + query;
        }
    }
}
