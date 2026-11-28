Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCalendar_InlineFastNavigation
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 370, .RightBlockWidth = 420, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim maxView As DatePickerType = DirectCast(System.Enum.Parse(GetType(DatePickerType), maxViewComboBox.Value.ToString()), DatePickerType)
            Dim enablePeriodNavigation As Boolean = enablePeriodNavigationCheckBox.Checked
            Dim showFastNavHeaderBackElement As Boolean = showFastNavHeaderBackElementCheckBox.Checked

            calendar.FastNavProperties.MaxView = maxView
            calendar.EnablePeriodNavigation = enablePeriodNavigation
            calendar.FastNavProperties.ShowFastNavHeaderBackElement = showFastNavHeaderBackElement
        End Sub
    End Class
End Namespace
