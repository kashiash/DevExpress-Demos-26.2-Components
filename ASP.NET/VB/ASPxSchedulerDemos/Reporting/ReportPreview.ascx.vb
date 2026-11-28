Imports System
Imports System.IO
Imports DevExpress.Security
Imports DevExpress.Web.ASPxScheduler.Reporting
Imports DevExpress.XtraScheduler.Reporting

Namespace DevExpress.Web.Demos
    Partial Public Class Reporting_ReportPreview
        Inherits System.Web.UI.UserControl


        Private reportTemplateFileName_Renamed As String

        Private controlAdapter_Renamed As ASPxSchedulerControlPrintAdapter

        Public Property ReportTemplateFileName() As String
            Get
                Return reportTemplateFileName_Renamed
            End Get
            Set(ByVal value As String)
                reportTemplateFileName_Renamed = value
            End Set
        End Property
        Public Property ControlAdapter() As ASPxSchedulerControlPrintAdapter
            Get
                Return controlAdapter_Renamed
            End Get
            Set(ByVal value As ASPxSchedulerControlPrintAdapter)
                controlAdapter_Renamed = value
            End Set
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim rpt As New XtraSchedulerReport()
            Dim appDataDir As String = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data/SchedulerReportTemplates")
            Dim pathToLayout As String = Path.Combine(appDataDir, ReportTemplateFileName)
            If Not SafePath.IsRooted(appDataDir, pathToLayout) Then
                Throw New UnauthorizedAccessException("Path escapes App_Data directory")
            End If
            rpt.LoadLayout(pathToLayout)
            rpt.SchedulerAdapter = ControlAdapter.SchedulerAdapter
            SchedulerReportPreview.OpenReport(DocumentViewer, rpt)
        End Sub
    End Class
End Namespace
