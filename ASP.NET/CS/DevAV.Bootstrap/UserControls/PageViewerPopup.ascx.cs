using System;
using System.Linq;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_PageViewerPopup : System.Web.UI.UserControl {
        const string ReportArgsKey = "ReportArgs";

        protected void Page_Load(object sender, EventArgs e) {
            SetDocumentViewerReport();
        }
        protected void PageViewerPopup_CustomJSProperties(object sender, CustomJSPropertiesEventArgs e) {
            var reportTypes = Enum.GetValues(typeof(ReportType)).OfType<ReportType>();
            e.Properties["cpReportDisplayNames"] = reportTypes.ToDictionary(r => r.ToString(), r => DemoUtils.GetReportDisplayName(r));
        }

        protected void PageViewerPopup_Callback(object sender, CallbackEventArgsBase e) {
            Session[ReportArgsKey] = e.Parameter;
            SetDocumentViewerReport();
        }
        protected void SetDocumentViewerReport() {
            if(Session[ReportArgsKey] != null) {
                var report = DemoUtils.CreateReport(Session[ReportArgsKey].ToString());
                if(report != null)
                    DocumentViewerControl.OpenReport(report);
            }
        }
    }
}
