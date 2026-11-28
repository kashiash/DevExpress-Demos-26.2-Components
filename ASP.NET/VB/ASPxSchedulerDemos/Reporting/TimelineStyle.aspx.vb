Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_TimelineStyle
        Inherits System.Web.UI.Page

        Private ReadOnly Property Start() As Date
            Get
                Return CDate(edtStart.Value)
            End Get
        End Property
        Private ReadOnly Property [End]() As Date
            Get
                Return CDate(edtEnd.Value)
            End Get
        End Property

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_LoadComplete(ByVal sender As Object, ByVal e As EventArgs)
            Dim report As New TimelineStyleReport()
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter

            InitializeControlValues(report)
            ApplyOptions(report)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub
        Private Sub InitializeControlValues(ByVal report As TimelineStyleReport)
            InitializeTimeIntervalControls()
        End Sub
        Private Sub InitializeTimeIntervalControls()
            If Not IsPostBack Then
                Me.edtStart.Value = SchedulerDemoUtils.BaseDate
                Me.edtEnd.Value = SchedulerDemoUtils.BaseDate.AddMonths(1)
            End If
        End Sub
        Private Sub ApplyOptions(ByVal report As TimelineStyleReport)
            report.SchedulerAdapter.TimeInterval = New TimeInterval(Start, [End])
            report.TimeIntervalCount = CInt((cbIntervalCount.Value))
            report.ResourceCount = CInt((cbResourceCount.Value))

            Select Case CInt((cbTimeScale.Value))
                Case 0
                        report.FirstLevelTimeScale = "Year"
                        report.SecondLevelTimeScale = "Month"
                        Exit Select
                Case 1
                        report.FirstLevelTimeScale = "Month"
                        report.SecondLevelTimeScale = "Week"
                        Exit Select
                Case 2
                        report.FirstLevelTimeScale = "Week"
                        report.SecondLevelTimeScale = "Day"
                        Exit Select
            End Select
        End Sub
    End Class
End Namespace
