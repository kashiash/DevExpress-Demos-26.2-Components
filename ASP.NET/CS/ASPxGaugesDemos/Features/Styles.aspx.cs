using System;
using System.IO;
using System.Web;
using System.Web.UI;
using DevExpress.Security;
using DevExpress.XtraGauges.Base;

namespace DevExpress.Web.Demos {
    public partial class StylesPage : Page {
        protected IGaugeContainer GaugeContainer {
            get { return gaugeControl; }
        }
        protected void Page_Load(object sender, EventArgs e) {
            GaugeContainer.ForceClearOnRestore = true;
            string stylesDir = MapPath("~/App_Data/Styles");
            string stylePath = MapPath(VirtualPathUtility.Combine("~/App_Data/Styles/", (string)style.Value));
            if(SafePath.IsRooted(stylesDir, stylePath) && File.Exists(stylePath))
                GaugeContainer.RestoreLayoutFromXml(stylePath);
            style.Theme = DemoHelper.Instance.Theme;
        }
    }
}
