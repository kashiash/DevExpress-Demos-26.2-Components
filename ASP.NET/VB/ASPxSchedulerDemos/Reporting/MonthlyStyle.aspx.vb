Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_MonthlyStyle
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 440, .RightBlockWidth = 460, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_LoadComplete(ByVal sender As Object, ByVal e As EventArgs)
            Dim report As New MonthlyStyleReport()
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter
            report.SchedulerAdapter.TimeInterval = New TimeInterval(SchedulerDemoUtils.BaseDate, SchedulerDemoUtils.BaseDate.AddMonths(1))

            ApplyOptions(report)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub

        Private Sub ApplyOptions(ByVal report As MonthlyStyleReport)
            report.CompressWeekEnd = chkCompressWeekend.Checked
            report.DontPrintWeekends = chkDontPrintWeekends.Checked
            report.PrintExactlyOneMonth = chkExactlyOneMonth.Checked
            report.ResourceCount = CInt((cbResourceCount.Value))
            report.ColumnCount = CInt((cbLayout.Value))

        End Sub
    End Class
End Namespace
