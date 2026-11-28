using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class CallbackPanel_CustomJavaScriptProperties : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
        protected void Page_Load(object sender, EventArgs e) {
            btPrev.Theme = DemoHelper.Instance.Theme;
            btNext.Theme = DemoHelper.Instance.Theme;
        }
        protected void CallbackPanel_Callback(object sender, CallbackEventArgsBase e) {
            string[] parameters = e.Parameter.Split(':');
            int currentPageIndex = int.Parse(parameters[0]);
            if(parameters[1] == "next")
                currentPageIndex++;
            else
                currentPageIndex--;
            MultiView.ActiveViewIndex = currentPageIndex;

            // Intentionally pauses server-side processing,
            // to demonstrate the Loading Panel functionality.    
            System.Threading.Thread.Sleep(1000);
        }

        protected void rpFilmCollection_CustomJSProperties(object sender,
            CustomJSPropertiesEventArgs e) {
            e.Properties["cpPageIndex"] = MultiView.ActiveViewIndex;
            e.Properties["cpPageCount"] = MultiView.Views.Count;
        }
    }
}
