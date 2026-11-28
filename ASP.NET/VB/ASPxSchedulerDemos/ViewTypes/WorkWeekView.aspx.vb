Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.ASPxScheduler
Imports System.Threading
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ViewTypes_WorkWeekView
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)

            ApplyWorkDays()
            ApplyCommonOptions()
            ApplyViewLayoutOptions()

            ASPxScheduler1.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged)
            ASPxScheduler1.DataBind()
        End Sub

        Private Sub ApplyWorkDays()
            Dim weekDays As WeekDays = CType(0, WeekDays)

            If chkSunday.Checked Then
                weekDays = weekDays Or WeekDays.Sunday
            End If
            If chkMonday.Checked Then
                weekDays = weekDays Or WeekDays.Monday
            End If
            If chkTuesday.Checked Then
                weekDays = weekDays Or WeekDays.Tuesday
            End If
            If chkWednesday.Checked Then
                weekDays = weekDays Or WeekDays.Wednesday
            End If
            If chkThursday.Checked Then
                weekDays = weekDays Or WeekDays.Thursday
            End If
            If chkFriday.Checked Then
                weekDays = weekDays Or WeekDays.Friday
            End If
            If chkSaturday.Checked Then
                weekDays = weekDays Or WeekDays.Saturday
            End If

            ASPxScheduler1.BeginUpdate()
            Try
                Dim workDays As WorkDaysCollection = ASPxScheduler1.WorkDays
                workDays.Clear()
                workDays.Add(weekDays)
            Finally
                ASPxScheduler1.EndUpdate()
            End Try

        End Sub
        Private Sub ApplyViewLayoutOptions()
            Dim workWeekView As DevExpress.Web.ASPxScheduler.WorkWeekView = ASPxScheduler1.WorkWeekView

            workWeekView.ShowWorkTimeOnly = chkShowWorkTimeOnly.Checked
            workWeekView.ShowAllDayArea = chkShowAllDayArea.Checked
            workWeekView.ShowDayHeaders = chkShowDayHeaders.Checked
        End Sub
        Private Sub ApplyCommonOptions()
            ASPxScheduler1.OptionsBehavior.HighlightSelectionHeaders = HighlightSelectionCheckBox.Checked
            ASPxScheduler1.OptionsView.AppointmentSelectionAppearanceMode = CType(SelectionAppearanceModeComboBox.Value, AppointmentSelectionAppearanceMode)
            ASPxScheduler1.OptionsBehavior.ShowViewNavigator = ShowViewNavigatorCheckBox.Checked
            ASPxScheduler1.OptionsBehavior.ShowViewVisibleInterval = ShowViewVisibleIntervalCheckBox.Checked
            ASPxScheduler1.ViewVisibleInterval.OptionsCalendar.AppointmentDatesHighlightMode = CType(DatesHighlightModeComboBox.Value, AppointmentDatesHighlightMode)
        End Sub
    End Class
End Namespace
