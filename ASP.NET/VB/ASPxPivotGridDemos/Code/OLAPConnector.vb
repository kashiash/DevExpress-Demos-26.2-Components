Imports System.Text
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Data.Internal
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web
Imports DevExpress.XtraPivotGrid.Data

Namespace DevExpress.Web.Demos
    Public Class OLAPConnector
        Private Const OLAPInfoURL As String = "https://docs.devexpress.com/AspNet/7257/aspnet-webforms-controls/pivot-grid/binding-to-data/olap-data-source/binding-to-olap-data-sources#olapproviders", NoProviderErrorString As String = "To run this demo, you should have data providers used for Analysis Services connections installed on your system.<br />" & "See  <a href=""" & OLAPInfoURL & """>OLAP Requirements and Limitations</a> for details.", ExceptionErrorString As String = "Unfortunately, an unexpected exception was raised when trying to connect to the OLAP datasource:"

        Shared Sub New()
            OLAPMetaGetter.Initialize(New OLAPProviderEnumerator())
        End Sub

        Public Shared Function TryConnect(ByVal pivot As ASPxPivotGrid.ASPxPivotGrid) As String
            If Not OLAPMetaGetter.IsProviderAvailable Then
                pivot.OLAPConnectionString = Nothing
                Return NoProviderErrorString
            End If
            Try
                pivot.DataBind()
            Catch exception As OLAPConnectionException
                pivot.OLAPConnectionString = Nothing
                Return ExceptionErrorString & "<br />" & exception.Message
            End Try
            Return Nothing
        End Function

        Public Shared Function CreateErrorPanel(ByVal [error] As String) As Control
            Dim panel As New ASPxRoundPanel()
            panel.ShowHeader = False
            panel.Style("margin-bottom") = "10px"
            Dim table As New Table()
            table.Rows.Add(New TableRow())
            table.Rows(0).Cells.Add(New TableCell())
            table.Rows(0).Cells.Add(New TableCell())
            panel.Controls.Add(table)
            Dim errorIcon As New Image()
            errorIcon.ImageUrl = "~/Content/Demo/Error.gif"
            errorIcon.AlternateText = "Error"
            table.Rows(0).Cells(0).Controls.Add(errorIcon)
            table.Rows(0).Cells(1).Text = [error]
            Return panel
        End Function
    End Class
End Namespace
