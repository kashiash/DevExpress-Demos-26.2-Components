using System;
using System.Text.RegularExpressions;
using System.Web;
using DevExpress.Web;
using DevExpress.Web.Demos;
using DevExpress.Web.Demos.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap
{
    public class Global : HttpApplication
    {
        static System.Web.UI.Page CurrentPage
        {
            get { return HttpContext.Current.CurrentHandler as System.Web.UI.Page; }
        }

        void Application_Start(object sender, EventArgs e)
        {
            Utils.EnsureRequestValidationMode();
            Utils.PrepareSecurityProtocol();
            DevExpress.Web.ASPxWebControl.CallbackError += new EventHandler(CallbackError);
        }

        void CallbackError(object sender, EventArgs e)
        {
            // Logging exceptions occur on callback events of DevExpress ASP.NET controls. 
            // To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/

            var exception = HttpContext.Current.Server.GetLastError();
            if (exception is DemoException)
            {
                DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(exception.Message);
            }
            if (exception.GetType().FullName == "System.Data.Entity.Core.UpdateException")
            {
                if (exception.InnerException != null)
                {
                    string errorText = ProcessEntityUpdateExceptionMessage(exception.InnerException.Message);
                    DevExpress.Web.ASPxWebControl.SetCallbackErrorMessage(errorText);
                }
            }
        }

        string ProcessEntityUpdateExceptionMessage(string message)
        {
            string pattern = @"'(?<path>[^']*mdf\.)([^']*)'";
            var match = Regex.Match(message, pattern, RegexOptions.IgnoreCase);
            var group = match.Groups["path"];
            if (group.Success)
                return message.Replace(group.ToString(), String.Empty);
            return message;
        }

        void Application_PreRequestHandlerExecute(object sender, EventArgs e)
        {
            if (CurrentPage != null)
                CurrentPage.PreInit += Page_PreInit;
        }

        void Application_BeginRequest(object sender, EventArgs e)
        {
            string relativePath = Request.Path.Substring(Request.ApplicationPath.Length).Trim('/');
            if (relativePath.EndsWith("axd"))
                return;
            if (DemoUtils.CurrentResolution == Resolution.FullScreen)
                return;
            if (DemoUtils.IsFrame || DemoUtils.IsFrameContainer)
                return;
#pragma warning disable DX0025 // not a file system path (and no traversal here)
            string redirectPath = string.Format("~/Shared/DemoViewer.aspx?url={0}&resolution={1}&hash={2}",
                Request.Url.LocalPath, DemoUtils.CurrentResolution.ToString(), Request.QueryString["hash"]);
#pragma warning restore DX0025
            Server.Transfer(redirectPath, false);
        }

        static void Page_PreInit(object sender, EventArgs e)
        {
            DevExpress.Web.Demos.BootstrapUtils.RegisterCurrentDemo(CurrentPage);
        }
    }
}
