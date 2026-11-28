Imports System
Imports DevExpress.XtraScheduler.Reporting

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class ReportPreview
        Inherits System.Web.UI.UserControl

        Public Property Report() As XtraSchedulerReport

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Report.CreateDocument()
            DocumentViewer.OpenReport(Report)
        End Sub
    End Class
End Namespace
