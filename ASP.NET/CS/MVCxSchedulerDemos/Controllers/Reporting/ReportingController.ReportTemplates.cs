using System;
using System.IO;
using System.Linq;
using System.Web.Mvc;
using DevExpress.Security;
using DevExpress.Web.Mvc;
using DevExpress.XtraReports.UI;
using DevExpress.XtraReports.Web.WebDocumentViewer;
using DevExpress.XtraScheduler;
using DevExpress.XtraScheduler.Reporting;

namespace DevExpress.Web.Demos {
    public partial class ReportingController: DemoController {
        public ActionResult ReportTemplates() {
            return DemoView("ReportTemplates", SchedulerDataHelper.DataObject);
        }
        public ActionResult ReportTemplatesPartial() {
            return PartialView("ReportTemplatesPartial", SchedulerDataHelper.DataObject);
        }
        public ActionResult ReportTemplatesViewerPartial(string reportTemplateFileName, DateTime? startDate, DateTime? endDate) {
            WebDocumentViewerModel model = null;
            if(!string.IsNullOrEmpty(reportTemplateFileName)) {
                if(!SchedulerDemoHelper.ReportTemplateFileNames.Contains(reportTemplateFileName) || !startDate.HasValue || !endDate.HasValue)
                    return new HttpStatusCodeResult(400);

                var options = new SchedulerReportTemplatesDemoOptions {
                    ReportTemplateFileName = reportTemplateFileName,
                    StartDate = startDate.Value,
                    EndDate = endDate.Value
                };
                using(var report = CreateSchedulerReport(options))
                using(var stream = new MemoryStream())
                using(var document = new XtraReport()) {
                    // The scheduler adapter needs the current request and cannot be restored from a report layout.
                    report.CreateDocument();
                    report.SaveDocument(stream);
                    document.PrintingSystem.LoadDocument(stream);
                    document.DisplayName = report.DisplayName;
                    document.ExportOptions.Assign(report.ExportOptions);
                    model = WebDocumentViewerExtension.GetModel(document);
                }
            }
            return PartialView("ReportTemplatesViewerPartial", model);
        }

        XtraSchedulerReport CreateSchedulerReport(SchedulerReportTemplatesDemoOptions options) {
            if(string.IsNullOrEmpty(options.ReportTemplateFileName))
                return null;

            XtraSchedulerReport report = new XtraSchedulerReport();
            var printAdapter = SchedulerExtension.GetPrintAdapter(SchedulerDemoHelper.ReportTemplatesSchedulerSettings,
                SchedulerDataHelper.DataObject.Appointments, SchedulerDataHelper.DataObject.Resources);
            printAdapter.TimeInterval = GetPrintTimeInterval(options.StartDate, options.EndDate);
            printAdapter.EnableSmartSync = options.ReportTemplateFileName.ToLower().Contains("trifold");
            report.SchedulerAdapter = printAdapter.SchedulerAdapter;
            string appDataDir = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data/SchedulerReportTemplates");
            string pathToLayout = Path.Combine(appDataDir, options.ReportTemplateFileName);
            if(!SafePath.IsRooted(appDataDir, pathToLayout))
                throw new UnauthorizedAccessException("Path escapes App_Data directory");
            report.LoadLayout(pathToLayout);
            return report;
        }
        static TimeInterval GetPrintTimeInterval(DateTime startDate, DateTime endDate) {
            return (startDate <= endDate) ? new TimeInterval(startDate, endDate) : new TimeInterval(endDate, startDate);
        }
    }
}
