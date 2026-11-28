Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_DailyStyle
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
            Dim report As New DailyStyleReport()
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter

            InitializeControlValues()
            ApplyOptions(report)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub
        Private Sub InitializeControlValues()
            If Not IsPostBack Then
                Me.edtStart.Value = SchedulerDemoUtils.BaseDate
                Me.edtEnd.Value = SchedulerDemoUtils.BaseDate.AddDays(10)
            End If
        End Sub
        Private Sub ApplyOptions(ByVal report As DailyStyleReport)
            report.SchedulerAdapter.TimeInterval = New TimeInterval(Start, [End])

            report.DayCount = CInt((cbDayCount.Value))
            report.ResourceCount = CInt((cbResourceCount.Value))
            report.TimeScale = TimeSpan.FromMinutes(CInt((cbTimeScale.Value)))
            report.PrintAllAppointments = chkPrintAllAppointments.Checked
        End Sub
    End Class
End Namespace
