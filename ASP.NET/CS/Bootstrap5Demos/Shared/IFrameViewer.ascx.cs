using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Shared_IFrameViewer : UserControl {
        public Shared_IFrameViewer() {
            Orientation = Orientation.Vertical;
        }
        protected override void OnLoad(EventArgs e) {
            base.OnLoad(e);
            QrcodeLink.Attributes["href"] = ResolveUrl(IFrameSrc);
            QrcodeImg.Attributes["src"] = string.Format("{0}?url={1}", ResolveUrl("~/Shared/FullScreenViewerQRCode.aspx"), ResolveUrl(IFrameSrc));

            DataBind();
        }

        public string IFrameSrc {
            get { return ResolveClientUrl("~/Shared/IFrameDocument.aspx") + "?demoUrl=" + DemoUrl; }
        }
        public string DemoUrl { get; set; }
        public Orientation Orientation { get; set; }
        public bool Large { get; set; }

        public string GetDeviceOrientationSelector() {
            return (Orientation == Orientation.Horizontal ? "horizontal" : "") + (Large ? " large" : "");
        }
        public string GetButtonOrientationSelector(Orientation orientation) {
            return Orientation == orientation ? "active" : "";
        }
    }
}
