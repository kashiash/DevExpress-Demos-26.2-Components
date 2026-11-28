Imports System.IO
Imports DevExpress.XtraReports.UI
Imports DevExpress.XtraReports.Web
Imports DevExpress.XtraScheduler.Reporting

Namespace DevExpress.Web.Demos
    Public NotInheritable Class SchedulerReportPreview

        Private Sub New()
        End Sub

        Public Shared Sub OpenReport(ByVal viewer As ASPxWebDocumentViewer, ByVal report As XtraSchedulerReport)
            Using report
            Using stream = New MemoryStream()
                ' Build while the page, its data sources and validation handlers are alive.
                report.CreateDocument()
                report.SaveDocument(stream)

                Dim document = New XtraReport()
                Try
                    ' Cache only the document, without serializing the page-bound scheduler adapter.
                    document.PrintingSystem.LoadDocument(stream)
                    document.DisplayName = report.DisplayName
                    document.ExportOptions.Assign(report.ExportOptions)
                    viewer.OpenReport(document)
                Catch
                    document.Dispose()
                    Throw
                End Try
            End Using
            End Using
        End Sub
    End Class
End Namespace
