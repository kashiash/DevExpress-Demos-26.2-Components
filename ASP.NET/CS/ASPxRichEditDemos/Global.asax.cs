using System;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using DevExpress.Security.Resources;
using DevExpress.Web;
using DevExpress.Web.ASPxRichEdit;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public class Global : HttpApplication {
        void Application_Start(object sender, EventArgs e) {
            Utils.EnsureRequestValidationMode();
            Utils.PrepareSecurityProtocol();
            DevExpress.Web.ASPxWebControl.CallbackError += new EventHandler(CallbackError);
            AccessSettings.UriValidated += AccessSettings_UriValidated;
        }

        void AccessSettings_UriValidated(object sender, AccessSettings.UriValidatedEventArgs e) {
            if(e.ValidationContext is ASPxRichEditUriValidationContext) {
                e.Valid = e.Valid || new Uri(HttpContext.Current.Request.Url, "/Content/ui.png") == e.Uri;
            }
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

        static Page CurrentPage {
            get { return HttpContext.Current.CurrentHandler as Page; }
        }

        static void Page_PreInit(object sender, EventArgs e) {
            Utils.RegisterCurrentWebFormsDemo(CurrentPage);
            Utils.InjectDescriptionMeta(CurrentPage.Master);
        }
    }
}
