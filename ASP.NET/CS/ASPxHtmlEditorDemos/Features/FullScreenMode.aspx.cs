using System;
using System.IO;

namespace DevExpress.Web.Demos {
    public partial class Features_FullScreenMode : System.Web.UI.Page {

        public string GetFullScreenModeStandardUILinkUrl() {
            return GetFullscreenViewerUrl("~/Features/FullScreenModeStandardUI.aspx");
        }
        public string GetFullScreenModeRibbonUILinkUrl() {
            return GetFullscreenViewerUrl("~/Features/FullScreenModeRibbonUI.aspx");
        }
        string GetFullscreenViewerUrl(string url) {
            return ResolveClientUrl("~/UserControls/FullScreenViewer.aspx") + "?url=" + ResolveUrl(url);
        }

    }
}
