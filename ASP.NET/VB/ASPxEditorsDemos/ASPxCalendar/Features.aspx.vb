Imports System.Web.UI
Imports System
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCalendar_Features
        Inherits Page

        Private Const AutoSelectedDatesCount As Integer = 5
        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 250, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            calendar.PickerType = DirectCast(System.Enum.Parse(GetType(DatePickerType), cbPickerType.Value.ToString()), DatePickerType)
            calendar.HighlightToday = cbHighlightToday.Checked
            calendar.HighlightWeekends = cbHighlightWeekends.Checked
            calendar.ShowClearButton = cbShowClearButton.Checked
            calendar.ShowTodayButton = cbShowTodayButton.Checked
            calendar.ShowDayHeaders = cbShowDayHeaders.Checked
            calendar.ShowHeader = cbShowHeader.Checked
            calendar.ShowWeekNumbers = cbShowWeekNumber.Checked
            Dim isDaysPickerType As Boolean = cbPickerType.Value.ToString() = "Days"
            cbHighlightWeekends.ClientEnabled = isDaysPickerType
            cbShowDayHeaders.ClientEnabled = isDaysPickerType
            cbShowWeekNumber.ClientEnabled = isDaysPickerType
            ToggleMultiSelect()
        End Sub

        Protected Sub ToggleMultiSelect()
            calendar.EnableMultiSelect = cbEnableMultiSelect.Checked
            If calendar.EnableMultiSelect Then
                Dim visibleDaysCount As Integer = (calendar.GetLastVisibleDate() - calendar.GetFirstVisibleDate()).Days
                Dim rnd = DevExpress.Data.Utils.NonCryptographicRandom.Default
                For i As Integer = 0 To AutoSelectedDatesCount - 1
                    Dim selectedDate As Date = calendar.GetFirstVisibleDate().AddDays(rnd.Next(visibleDaysCount))
                    calendar.SelectedDates.Add(selectedDate)
                Next i
            Else
                calendar.SelectedDates.Clear()
            End If
        End Sub
    End Class
End Namespace
