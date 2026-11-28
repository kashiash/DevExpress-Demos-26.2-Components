using System;
using System.Web;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            DemoUtils.ImageLoader.EnsureImages();
            DevExpress.Web.ASPxWebControl.CallbackError += new EventHandler(CallbackError);
        }

        void CallbackError(object sender, EventArgs e)
        {
            // Logging exceptions occur on callback events of DevExpress ASP.NET controls. 
            // To learn more, see https://supportcenter.devexpress.com/ticket/details/e2398/
        }
    }
}
