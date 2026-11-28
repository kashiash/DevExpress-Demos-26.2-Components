using System;
using DevExpress.XtraScheduler.Reporting;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class ReportPreview : System.Web.UI.UserControl {
        public XtraSchedulerReport Report { get; set; }

        protected void Page_Init(object sender, EventArgs e) {
            Report.CreateDocument();
            DocumentViewer.OpenReport(Report);
        }
    }
}
