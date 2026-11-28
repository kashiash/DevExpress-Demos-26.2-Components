using System;
using DevExpress.XtraScheduler;
using DevExpress.XtraScheduler.Reporting;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Reporting_SmartSyncPrinting : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1040);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 360,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_LoadComplete(object sender, EventArgs e) {
            SchedulerPrintAdapter adapter = ReportsDataSource1.SchedulerStorageAdapter;
            adapter.TimeInterval = new TimeInterval(SchedulerDemoUtils.BaseDate.AddDays(17), TimeSpan.FromDays(4));
            adapter.EnableSmartSync = true;
            adapter.ValidateResources += new ResourcesValidationEventHandler(SchedulerPrintAdapter_ValidateResources);

            SmartSyncPrintingReport report = new SmartSyncPrintingReport();
            report.SchedulerAdapter = adapter;

            InitializeControlValues(adapter);

            ApplyOptions(adapter);
            SchedulerReportPreview.OpenReport(DocumentViewer, report);
        }
        void InitializeControlValues(SchedulerPrintAdapter adapter) {
            if(!IsPostBack) {
                this.rbGroupType.Value = Convert.ToInt32(adapter.SmartSyncOptions.GroupType);
            }
        }
        void ApplyOptions(SchedulerPrintAdapter adapter) {
            adapter.SmartSyncOptions.GroupType = (SchedulerGroupType)rbGroupType.Value;
        }
        void SchedulerPrintAdapter_ValidateResources(object sender, ResourcesValidationEventArgs e) {
            if(e.Resources.Count == 0)
                return;

            Resource r1 = e.Resources[0];
            Resource r2 = e.Resources[2];
            e.Resources.BeginUpdate();
            try {
                e.Resources.Clear();
                e.Resources.Add(r1);
                e.Resources.Add(r2);
            } finally {
                e.Resources.EndUpdate();
            }
        }
    }
}
