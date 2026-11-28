Imports System
Imports System.Linq
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_PageViewerPopup
        Inherits System.Web.UI.UserControl

        Private Const ReportArgsKey As String = "ReportArgs"

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SetDocumentViewerReport()
        End Sub
        Protected Sub PageViewerPopup_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            Dim reportTypes = System.Enum.GetValues(GetType(ReportType)).OfType(Of ReportType)()
            e.Properties("cpReportDisplayNames") = reportTypes.ToDictionary(Function(r) r.ToString(), Function(r) DemoUtils.GetReportDisplayName(r))
        End Sub

        Protected Sub PageViewerPopup_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Session(ReportArgsKey) = e.Parameter
            SetDocumentViewerReport()
        End Sub
        Protected Sub SetDocumentViewerReport()
            If Session(ReportArgsKey) IsNot Nothing Then
                Dim report = DemoUtils.CreateReport(Session(ReportArgsKey).ToString())
                If report IsNot Nothing Then
                    DocumentViewerControl.OpenReport(report)
                End If
            End If
        End Sub
    End Class
End Namespace
