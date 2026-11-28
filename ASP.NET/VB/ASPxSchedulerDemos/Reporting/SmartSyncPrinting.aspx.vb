Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.XtraScheduler.Reporting
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_SmartSyncPrinting
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1040)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 360, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_LoadComplete(ByVal sender As Object, ByVal e As EventArgs)

            Dim adapter_Renamed As SchedulerPrintAdapter = ReportsDataSource1.SchedulerStorageAdapter
            adapter_Renamed.TimeInterval = New TimeInterval(SchedulerDemoUtils.BaseDate.AddDays(17), TimeSpan.FromDays(4))
            adapter_Renamed.EnableSmartSync = True
            AddHandler adapter_Renamed.ValidateResources, AddressOf SchedulerPrintAdapter_ValidateResources

            Dim report As New SmartSyncPrintingReport()
            report.SchedulerAdapter = adapter_Renamed

            InitializeControlValues(adapter_Renamed)

            ApplyOptions(adapter_Renamed)
            SchedulerReportPreview.OpenReport(DocumentViewer, report)
        End Sub
        Private Sub InitializeControlValues(ByVal adapter As SchedulerPrintAdapter)
            If Not IsPostBack Then
                Me.rbGroupType.Value = Convert.ToInt32(adapter.SmartSyncOptions.GroupType)
            End If
        End Sub
        Private Sub ApplyOptions(ByVal adapter As SchedulerPrintAdapter)
            adapter.SmartSyncOptions.GroupType = CType(rbGroupType.Value, SchedulerGroupType)
        End Sub
        Private Sub SchedulerPrintAdapter_ValidateResources(ByVal sender As Object, ByVal e As ResourcesValidationEventArgs)
            If e.Resources.Count = 0 Then
                Return
            End If

            Dim r1 As Resource = e.Resources(0)
            Dim r2 As Resource = e.Resources(2)
            e.Resources.BeginUpdate()
            Try
                e.Resources.Clear()
                e.Resources.Add(r1)
                e.Resources.Add(r2)
            Finally
                e.Resources.EndUpdate()
            End Try
        End Sub
    End Class
End Namespace
