Imports System
Imports System.Web.UI
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ReportTemplates
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ASPxDateEdit2.Theme = DemoHelper.Instance.Theme
            ASPxDateEdit1.Theme = DemoHelper.Instance.Theme
            ReportTemplateCombo.Theme = DemoHelper.Instance.Theme
            btnPreview.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            DataHelper.SetupCustomEventsMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, DataSource1.AppointmentDataSource)
            DataSource1.AttachTo(ASPxScheduler1)

            If Not IsPostBack Then
                Dim interval As TimeInterval = ASPxScheduler1.ActiveView.GetVisibleIntervals().Interval
                ASPxDateEdit1.Date = interval.Start
                ASPxDateEdit2.Date = interval.End
            End If

        End Sub
        Protected Sub ASPxCallbackPanel1_Callback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
            PreviewPanel.Visible = True
            PrepareReportPreview(PreviewPanel)
        End Sub
        Private Sub PrepareReportPreview(ByVal cp As Control)
            ASPxSchedulerControlPrintAdapter1.TimeInterval = GetPrintTimeInterval()

            Dim reportPreview As Reporting_ReportPreview = CType(Page.LoadControl("ReportPreview.ascx"), Reporting_ReportPreview)
            reportPreview.ControlAdapter = ASPxSchedulerControlPrintAdapter1
            Dim reportName As String = ReportTemplateCombo.Text
            reportPreview.ReportTemplateFileName = reportName


            ASPxSchedulerControlPrintAdapter1.EnableSmartSync = reportName.ToLower().Contains("trifold")

            cp.Controls.Clear()
            cp.Controls.Add(reportPreview)
        End Sub
        Private Function GetPrintTimeInterval() As TimeInterval
            Dim start As Date = ASPxDateEdit1.Date
            Dim [end] As Date = ASPxDateEdit2.Date
            Return If(start <= [end], New TimeInterval(start, [end]), New TimeInterval([end], start))
        End Function

    End Class
End Namespace
