using System;
using DevExpress.XtraScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Reporting_DailyStyle : System.Web.UI.Page {
        DateTime Start { get { return (DateTime)edtStart.Value; } }
        DateTime End { get { return (DateTime)edtEnd.Value; } }

        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 380,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_LoadComplete(object sender, EventArgs e) {
            DailyStyleReport report = new DailyStyleReport();
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter;

            InitializeControlValues();
            ApplyOptions(report);
            SchedulerReportPreview.OpenReport(DocumentViewer, report);
        }
        void InitializeControlValues() {
            if (!IsPostBack) {            
                this.edtStart.Value = SchedulerDemoUtils.BaseDate;
                this.edtEnd.Value = SchedulerDemoUtils.BaseDate.AddDays(10);
            }
        }    
        void ApplyOptions(DailyStyleReport report) {
            report.SchedulerAdapter.TimeInterval = new TimeInterval(Start, End);

            report.DayCount = (int)cbDayCount.Value;
            report.ResourceCount = (int)cbResourceCount.Value;
            report.TimeScale = TimeSpan.FromMinutes((int)cbTimeScale.Value);
            report.PrintAllAppointments = chkPrintAllAppointments.Checked;
        }
    }
}
