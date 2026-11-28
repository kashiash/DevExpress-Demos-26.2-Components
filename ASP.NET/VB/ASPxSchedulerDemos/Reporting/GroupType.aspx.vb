Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_GroupType
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 360, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_LoadComplete(ByVal sender As Object, ByVal e As EventArgs)
            Dim report As New GroupTypeReport()
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter
            report.SchedulerAdapter.TimeInterval = New TimeInterval(SchedulerDemoUtils.BaseDate, SchedulerDemoUtils.BaseDate.AddMonths(2))

            ApplyOptions(report)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub

        Private Sub ApplyOptions(ByVal report As GroupTypeReport)
            report.GroupType = CType(rbGroupType.Value, SchedulerGroupType)
        End Sub
    End Class
End Namespace
