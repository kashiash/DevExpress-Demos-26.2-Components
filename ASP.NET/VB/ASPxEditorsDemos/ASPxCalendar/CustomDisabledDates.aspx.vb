Imports System
Imports System.Collections.Generic
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCalendar_CustomDisabledDates
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ASPxCalendar2.DisabledDates.AddRange(GetDisabledDates())
        End Sub
        Public Function GetDisabledDates() As IEnumerable(Of Date)
            Dim disabledDates As New List(Of Date)()

            disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 7))
            disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 11))
            disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 13))
            disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 17))
            disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 19))

            Return disabledDates
        End Function
        Protected Sub ASPxCalendar1_CustomDisabledDate(ByVal sender As Object, ByVal e As CalendarCustomDisabledDateEventArgs)
            If e.Date.DayOfWeek = DayOfWeek.Wednesday Then
                e.IsDisabled = True
            End If
        End Sub
    End Class
End Namespace
