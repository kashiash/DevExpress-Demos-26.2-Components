using System;
using System.Linq;
using System.Web.UI;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Shared_IFrameDocument : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            var url = DemoUrl;
            if(url.StartsWith("~/")) {
                var urlSegments = url.Split(new char[] { '/' }, StringSplitOptions.RemoveEmptyEntries);
                if(urlSegments.Length == 3) {
                    var groupName = urlSegments[1];
                    var demoNameSegments = urlSegments[2].Split('_');
                    var group = BootstrapDemosModel.Instance.FindGroup(groupName);
                    if(group != null && demoNameSegments.Length == 2) {
                        var demoName = demoNameSegments[0];
                        var sectionName = demoNameSegments[1].Split('.').FirstOrDefault();
                        var demo = group.FindDemo(demoName);
                        var section = demo != null ? demo.FindSection(sectionName) : null;
                        if(demo != null && section != null) {
#pragma warning disable DX0025 // uses model/const data to build path
                            Control ctrl = LoadControl(string.Format("~/{0}/{1}_{2}.ascx", group.Key, demo.Key, section.Key));
#pragma warning restore DX0025
                            form1.Controls.Add(ctrl);
                        }   
                    }
                }
            }
        }
        protected void Page_Load(object sender, EventArgs e) {
            body.Attributes["class"] = string.Format("theme-{0}", DemoUtils.CurrentTheme.ToLower().Replace("/", "-"));
            themeLink.Attributes["href"] = string.Format("../Content/{0}bootstrap.min.css", DemoUtils.CurrentTheme.Equals(DemoUtils.DefaultTheme, StringComparison.InvariantCultureIgnoreCase) ? "" : (DemoUtils.CurrentTheme + "/"));
        }
        public string DemoUrl {
            get { return Request.QueryString["demoUrl"]; }
        }
    }
}
