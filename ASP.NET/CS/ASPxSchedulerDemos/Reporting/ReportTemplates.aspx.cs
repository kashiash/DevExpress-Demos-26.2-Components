using System;
using System.Web.UI;
using DevExpress.XtraScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ReportTemplates : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            ASPxDateEdit2.Theme = DemoHelper.Instance.Theme;
            ASPxDateEdit1.Theme = DemoHelper.Instance.Theme;
            ReportTemplateCombo.Theme = DemoHelper.Instance.Theme;
            btnPreview.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            DataHelper.SetupCustomEventsMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, DataSource1.AppointmentDataSource);
            DataSource1.AttachTo(ASPxScheduler1);

            if(!IsPostBack) {
                TimeInterval interval = ASPxScheduler1.ActiveView.GetVisibleIntervals().Interval;
                ASPxDateEdit1.Date = interval.Start;
                ASPxDateEdit2.Date = interval.End;
            }

        }
        protected void ASPxCallbackPanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e) {
            PreviewPanel.Visible = true;
            PrepareReportPreview(PreviewPanel);
        }
        void PrepareReportPreview(Control cp) {
            ASPxSchedulerControlPrintAdapter1.TimeInterval = GetPrintTimeInterval();

            Reporting_ReportPreview reportPreview = (Reporting_ReportPreview)Page.LoadControl("ReportPreview.ascx");
            reportPreview.ControlAdapter = ASPxSchedulerControlPrintAdapter1;
            string reportName = ReportTemplateCombo.Text;
            reportPreview.ReportTemplateFileName = reportName;


            ASPxSchedulerControlPrintAdapter1.EnableSmartSync = reportName.ToLower().Contains("trifold");

            cp.Controls.Clear();
            cp.Controls.Add(reportPreview);
        }
        TimeInterval GetPrintTimeInterval() {
            DateTime start = ASPxDateEdit1.Date;
            DateTime end = ASPxDateEdit2.Date;
            return (start <= end) ? new TimeInterval(start, end) : new TimeInterval(end, start);
        }

    }
}
