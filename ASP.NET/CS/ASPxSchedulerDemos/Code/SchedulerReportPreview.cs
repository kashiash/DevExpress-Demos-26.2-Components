using System.IO;
using DevExpress.XtraReports.UI;
using DevExpress.XtraReports.Web;
using DevExpress.XtraScheduler.Reporting;

namespace DevExpress.Web.Demos {
    public static class SchedulerReportPreview {
        public static void OpenReport(ASPxWebDocumentViewer viewer, XtraSchedulerReport report) {
            using(report)
            using(var stream = new MemoryStream()) {
                // Build while the page, its data sources and validation handlers are alive.
                report.CreateDocument();
                report.SaveDocument(stream);

                var document = new XtraReport();
                try {
                    // Cache only the document, without serializing the page-bound scheduler adapter.
                    document.PrintingSystem.LoadDocument(stream);
                    document.DisplayName = report.DisplayName;
                    document.ExportOptions.Assign(report.ExportOptions);
                    viewer.OpenReport(document);
                } catch {
                    document.Dispose();
                    throw;
                }
            }
        }
    }
}
