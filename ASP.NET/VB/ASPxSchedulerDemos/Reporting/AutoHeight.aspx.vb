Imports System
Imports System.Web.UI
Imports DevExpress.XtraScheduler
Imports DevExpress.XtraScheduler.Reporting
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_AutoHeight
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_LoadComplete(ByVal sender As Object, ByVal e As EventArgs)
            InitializeControlValues()

            Dim report As XtraSchedulerReport = CreateReport()
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter
            report.SchedulerAdapter.TimeInterval = New TimeInterval(New Date(2016, 10, 10), TimeSpan.FromDays(14))
            ApplyOptions(report)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub
        Private Sub InitializeControlValues()
            If Not IsPostBack Then
                Me.rbView.Value = 0
            End If
        End Sub
        Private Function CreateReport() As XtraSchedulerReport
            If CInt((rbView.Value)) = 0 Then
                Return New AutoHeightMonth()
            Else
                Return New AutoHeightTimeline()
            End If
        End Function
        Private Sub ApplyOptions(ByVal report As XtraSchedulerReport)
            Dim autoHeightReport As IAutoHeightReport = DirectCast(report, IAutoHeightReport)
            autoHeightReport.CellsCanGrow = chkCanGrow.Checked
            autoHeightReport.CellsCanShrink = chkCanShrink.Checked
            autoHeightReport.CellsHeight = CSng(spinHeight.Number)
        End Sub
    End Class
End Namespace
