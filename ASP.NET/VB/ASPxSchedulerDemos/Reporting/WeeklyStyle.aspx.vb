Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_WeeklyStyle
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
            Dim report As New WeeklyStyleReport()
            report.SchedulerAdapter = ReportsDataSource1.SchedulerStorageAdapter

            InitializeControlValues()
            ApplyOptions(report)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub
        Private Sub InitializeControlValues()
            If Not IsPostBack Then
                Me.edtStart.Value = SchedulerDemoUtils.BaseDate
                Me.edtEnd.Value = SchedulerDemoUtils.BaseDate.AddDays(14)
            End If
        End Sub
        Private Sub ApplyOptions(ByVal report As WeeklyStyleReport)
            report.SchedulerAdapter.TimeInterval = New TimeInterval(Start, [End])
            report.ResourceCount = CInt((cbResourceCount.Value))
            report.ColumnCount = CInt((cbLayout.Value))
        End Sub
    End Class
End Namespace
