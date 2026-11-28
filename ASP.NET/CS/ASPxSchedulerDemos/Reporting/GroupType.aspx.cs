using System;
using DevExpress.XtraScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Reporting_GroupType : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 360,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_LoadComplete(object sender, EventArgs e) {
            GroupTypeReport report = new GroupTypeReport();
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter;
            report.SchedulerAdapter.TimeInterval = new TimeInterval(SchedulerDemoUtils.BaseDate, SchedulerDemoUtils.BaseDate.AddMonths(2));

            ApplyOptions(report);
            SchedulerReportPreview.OpenReport(DocumentViewer, report);
        }

        void ApplyOptions(GroupTypeReport report) {
            report.GroupType = (SchedulerGroupType)rbGroupType.Value;
        }
    }
}
