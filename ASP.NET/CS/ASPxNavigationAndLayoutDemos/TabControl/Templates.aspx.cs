using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class TabControl_Templates : Page {
        const string htmlLocation = "~/App_Data/Html";
        public string GetHtml(string htmlFileName) {
            string resolvedPath = MapPath(Path.Combine(htmlLocation, htmlFileName));
            return File.ReadAllText(resolvedPath);
        }
        public string GetImageUrl(string name) {
#pragma warning disable DX0025 // not a path (and no traversal here)
            return "../TabControl/Images/" + name + ".jpg";
#pragma warning restore DX0025
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
