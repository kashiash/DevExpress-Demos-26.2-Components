using System;
using DevExpress.XtraScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Reporting_MonthlyStyle : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 440,
                RightBlockWidth = 460,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_LoadComplete(object sender, EventArgs e) {
            MonthlyStyleReport report = new MonthlyStyleReport();
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter;
            report.SchedulerAdapter.TimeInterval = new TimeInterval(SchedulerDemoUtils.BaseDate, SchedulerDemoUtils.BaseDate.AddMonths(1));

            ApplyOptions(report);
            SchedulerReportPreview.OpenReport(DocumentViewer, report);
        }

        void ApplyOptions(MonthlyStyleReport report) {
            report.CompressWeekEnd = chkCompressWeekend.Checked;
            report.DontPrintWeekends = chkDontPrintWeekends.Checked;
            report.PrintExactlyOneMonth = chkExactlyOneMonth.Checked;
            report.ResourceCount = (int)cbResourceCount.Value;
            report.ColumnCount = (int)cbLayout.Value;

        }
    }
}
