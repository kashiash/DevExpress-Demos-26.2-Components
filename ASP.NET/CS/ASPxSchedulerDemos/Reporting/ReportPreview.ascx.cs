using System;
using System.IO;
using DevExpress.Security;
using DevExpress.Web.ASPxScheduler.Reporting;
using DevExpress.XtraScheduler.Reporting;

namespace DevExpress.Web.Demos {
    public partial class Reporting_ReportPreview : System.Web.UI.UserControl {
        string reportTemplateFileName;
        ASPxSchedulerControlPrintAdapter controlAdapter;

        public string ReportTemplateFileName { get { return reportTemplateFileName; } set { reportTemplateFileName = value; } }
        public ASPxSchedulerControlPrintAdapter ControlAdapter { get { return controlAdapter; } set { controlAdapter = value; } }

        protected void Page_Load(object sender, EventArgs e) {
            XtraSchedulerReport rpt = new XtraSchedulerReport();
            string appDataDir = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data/SchedulerReportTemplates");
            string pathToLayout = Path.Combine(appDataDir, ReportTemplateFileName);
            if(!SafePath.IsRooted(appDataDir, pathToLayout))
                throw new UnauthorizedAccessException("Path escapes App_Data directory");
            rpt.LoadLayout(pathToLayout);
            rpt.SchedulerAdapter = ControlAdapter.SchedulerAdapter;
            SchedulerReportPreview.OpenReport(DocumentViewer, rpt);
        }
    }
}
