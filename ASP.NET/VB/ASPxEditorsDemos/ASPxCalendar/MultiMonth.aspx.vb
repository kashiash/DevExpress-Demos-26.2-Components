Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCalendar_MultiMonth
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ddlColumnsPerRows.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub ddlDayNameFormat_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs)
            Select Case ddlColumnsPerRows.SelectedItem.Value.ToString()
                Case "2x2"
                    calendar.Rows = 2
                    calendar.Columns = 2
                Case "1x3"
                    calendar.Columns = 1
                    calendar.Rows = 3
                Case "2x1"
                    calendar.Columns = 2
                    calendar.Rows = 1
            End Select
        End Sub
    End Class
End Namespace
