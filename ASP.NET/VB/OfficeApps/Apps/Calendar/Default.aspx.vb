Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Internal
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.ASPxScheduler.Services

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Calendar_Default
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Master.GetMobileSearchBox().NullText = "Search in Calendar"
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText
            Dim loadingContainer = Master.GetLoadingContainer()
            loadingContainer.ImageUrl = "~/Content/Icons/bar-calendar-selected.svg"
            loadingContainer.Title = "Calendar"
            Title = Utils.GetPageTitle("Calendar")

            If Not IsPostBack Then
                FillCalendarListBox(Scheduler.Storage.Appointments.Labels)
                CalendarListBox.SelectAll()
            End If
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub

        Protected Sub FillCalendarListBox(ByVal calendars As IEnumerable(Of IAppointmentLabel))
            Dim calendarColors = New List(Of String)()

            For Each calendar In calendars
                Dim color = System.Drawing.ColorTranslator.FromHtml(calendar.NamedColorValue)
                calendarColors.Add(String.Format("rgba({0}, {1}, {2}, {3})", color.R, color.G, color.B, 0.5))
                CalendarListBox.Items.Add(calendar.DisplayName, calendar.Id)
            Next calendar

            CalendarListBox.JSProperties("cpCalendarColors") = calendarColors
        End Sub

        Private Sub PrepareAppointmentViewFormField(ByVal fieldName As String, ByVal fieldValue As String)
            If String.IsNullOrEmpty(fieldValue) Then
                AppointmentViewForm.FindItemByFieldName(fieldName).Visible = False
            End If
        End Sub

        Private Sub HideAppointmentViewFormEmptyFields()
            AppointmentViewForm.ForEach(Sub(itemBase)
                Dim layoutItem = TryCast(itemBase, LayoutItem)
                If layoutItem Is Nothing Then
                    Return
                End If
                Dim label = TryCast(layoutItem.GetNestedControl(), ASPxLabel)
                If label IsNot Nothing AndAlso String.IsNullOrEmpty(label.Text) Then
                    layoutItem.ClientVisible = False
                End If
            End Sub)
        End Sub

        Protected Sub AppointmentViewCallbackPanel_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Dim appointment = Scheduler.LookupAppointmentByIdString(e.Parameter)
            Dim appointmentViewInfo = New AppointmentViewInfo(Scheduler, appointment)

            AppointmentViewForm.DataSource = appointmentViewInfo
            AppointmentViewForm.DataBind()

            HideAppointmentViewFormEmptyFields()
        End Sub

        Protected Sub Scheduler_Init(ByVal sender As Object, ByVal e As EventArgs)

            Dim scheduler_Renamed = DirectCast(sender, ASPxScheduler.ASPxScheduler)

            Dim defaultCaptionService As IAgendaHorizontalDateHeaderCaptionService = DirectCast(scheduler_Renamed.GetService(GetType(IAgendaHorizontalDateHeaderCaptionService)), IAgendaHorizontalDateHeaderCaptionService)
            Dim customCaptionService As New CustomAgendaDateCellCaptionService(defaultCaptionService)
            scheduler_Renamed.RemoveService(GetType(IAgendaHorizontalDateHeaderCaptionService))
            scheduler_Renamed.AddService(GetType(IAgendaHorizontalDateHeaderCaptionService), customCaptionService)

            SchedulerHelper.SetupLabels(scheduler_Renamed)
            CType(New DataSourceControlRowInsertionProvider(), DataSourceControlRowInsertionProvider).ProvideRowInsertion(Scheduler, AppointmentDataSource) ' TODO disable SiteMode, ResourceDataSource - should use objects from Session
            scheduler_Renamed.OptionsForms.DialogLayoutSettings.AppointmentDialog.ViewModel = New AppointmentEditDialogViewModel()
            scheduler_Renamed.DataBind()

            UpdateSchedulerCurrentTime(scheduler_Renamed)
            scheduler_Renamed.WorkWeekView.VisibleTime.Start = New TimeSpan(0, 0, 0)
            scheduler_Renamed.OptionsBehavior.ClientTimeZoneId = "UTC-11"

            scheduler_Renamed.ActiveViewType = If(RenderUtils.Browser.Platform.IsMobileUI, SchedulerViewType.Day, SchedulerViewType.WorkWeek)
        End Sub

        Private Sub UpdateSchedulerCurrentTime(ByVal scheduler As ASPxScheduler.ASPxScheduler)

            Dim currentTime = GetCurrentTime(Me.Scheduler)

            Me.Scheduler.DayView.TopRowTime = currentTime
            Me.Scheduler.WorkWeekView.TopRowTime = currentTime
            Me.Scheduler.FullWeekView.TopRowTime = currentTime

        End Sub

        Private Function GetCurrentTime(ByVal scheduler As ASPxScheduler.ASPxScheduler) As TimeSpan
            Return New TimeSpan(8, 0, 0)
        End Function

        Private Function GetVisibleIntervalsByActiveViewType(ByVal scheduler As ASPxScheduler.ASPxScheduler) As TimeIntervalCollection
            Select Case scheduler.ActiveViewType
                Case SchedulerViewType.Day
                    Return scheduler.DayView.GetVisibleIntervals()
                Case SchedulerViewType.WorkWeek
                    Return scheduler.WorkWeekView.GetVisibleIntervals()
                Case SchedulerViewType.FullWeek
                    Return scheduler.FullWeekView.GetVisibleIntervals()
                Case Else
                    Return Nothing
            End Select
        End Function

        Protected Sub Scheduler_FilterAppointment(ByVal sender As Object, ByVal e As PersistentObjectCancelEventArgs)
            If Not IsPostBack Then
                Return
            End If

            Dim appointment = CType(e.Object, Appointment)
            e.Cancel = True

            For Each selectedItem As ListEditItem In CalendarListBox.SelectedItems
                If CLng((selectedItem.Value)) = CLng((appointment.LabelKey)) Then
                    e.Cancel = False
                    Exit For
                End If
            Next selectedItem

            Dim searchBox = Master.GetSearchBox()
            Dim mobileSearchBox = Master.GetMobileSearchBox()
            Dim value = If(String.IsNullOrWhiteSpace(mobileSearchBox.Text), searchBox.Text, mobileSearchBox.Text)
            If String.IsNullOrWhiteSpace(value) Then
                Return
            End If

            value = value.ToLower()
            If Not appointment.Subject.ToLower().Contains(value) Then
                e.Cancel = True
            End If
        End Sub

        Protected Sub Scheduler_PrepareAppointmentFormPopupContainer(ByVal sender As Object, ByVal e As ASPxSchedulerPrepareFormPopupContainerEventArgs)
            e.Popup.ClientSideEvents.Shown = "ControlHandlers.onSchedulerAppointmentFormPopupContainerShown"
            e.Popup.ClientSideEvents.Closing = "ControlHandlers.onSchedulerAppointmentFormPopupContainerClosing"
            e.Popup.ContentStyle.CssClass = "appointment-edit-form"
        End Sub

        Protected Sub Scheduler_AfterExecuteCallbackCommand(ByVal sender As Object, ByVal e As SchedulerCallbackCommandEventArgs)

            Dim scheduler_Renamed = DirectCast(sender, ASPxScheduler.ASPxScheduler)
            UpdateSchedulerCurrentTime(scheduler_Renamed)
        End Sub

        Protected Sub Scheduler_ActiveViewChanged(ByVal sender As Object, ByVal e As EventArgs)

            Dim scheduler_Renamed = DirectCast(sender, ASPxScheduler.ASPxScheduler)
            If scheduler_Renamed.ActiveViewType = SchedulerViewType.Month Then
                scheduler_Renamed.Start = New Date(scheduler_Renamed.Start.Year, scheduler_Renamed.Start.Month, 1)
            End If
        End Sub

        Protected Sub Scheduler_BeforeExecuteCallbackCommand(ByVal sender As Object, ByVal e As SchedulerCallbackCommandEventArgs)

            Dim scheduler_Renamed = TryCast(sender, ASPxScheduler.ASPxScheduler)
            If scheduler_Renamed.ActiveViewType = SchedulerViewType.Month Then
                If e.CommandId = SchedulerCallbackCommandId.NavigateForward Then
                    e.Command = New CustomNavigateForwardCallbackCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
                End If
                If e.CommandId = SchedulerCallbackCommandId.NavigateBackward Then
                    e.Command = New CustomNavigateBackwardCallbackCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
                End If
                If e.CommandId = SchedulerCallbackCommandId.GotoToday Then
                    e.Command = New CustomGotoTodayCallbackCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
                End If
                If e.CommandId = SchedulerCallbackCommandId.GotoDateForm Then
                    e.Command = New CustomGotoDateDialogCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
                End If
                If e.CommandId = SchedulerCallbackCommandId.GotoDate Then
                    e.Command = New CustomGotoDateCallbackCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
                End If
                If e.CommandId = SchedulerCallbackCommandId.OffsetVisibleIntervals Then
                    e.Command = New CustomOffsetVisibleIntervalsCallbackCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
                End If
            End If
            If e.CommandId = SchedulerCallbackCommandId.SwitchView Then
                e.Command = New CustomSwitchViewCallbackCommand(TryCast(sender, ASPxScheduler.ASPxScheduler))
            End If
        End Sub
        Protected Sub Scheduler_DateNavigatorQueryActiveViewType(ByVal sender As Object, ByVal e As DateNavigatorQueryActiveViewTypeEventArgs)

            Dim scheduler_Renamed = TryCast(sender, ASPxScheduler.ASPxScheduler)
            If e.OldViewType = SchedulerViewType.Month Then
                e.NewViewType = SchedulerViewType.Month
                Dim monthStart As New Date(e.SelectedDays.Start.Year, e.SelectedDays.Start.Month, 1)
                scheduler_Renamed.Start = monthStart
                scheduler_Renamed.MonthView.WeekCount = MonthViewHelper.CalculateWeekCount(scheduler_Renamed, monthStart)
                e.SelectedDays.Clear()
                e.SelectedDays.Add(New TimeInterval(monthStart, monthStart.AddMonths(1)))
            ElseIf e.NewViewType = SchedulerViewType.Agenda Then
                Dim startDate = e.SelectedDays.Start
                e.SelectedDays.Clear()
                e.SelectedDays.Add(New TimeInterval(startDate, startDate.AddMonths(1)))
            End If
        End Sub
    End Class

    Public Class AppointmentViewInfo
        Public ReadOnly appointment As DevExpress.XtraScheduler.Appointment
        Public Sub New(ByVal scheduler As ASPxScheduler.ASPxScheduler, ByVal appointment As DevExpress.XtraScheduler.Appointment)
            Me.appointment = appointment

            Dim calendar_Renamed = scheduler.Storage.Appointments.Labels.GetById(appointment.LabelKey)
            If calendar_Renamed IsNot Nothing Then
                Calendar = calendar_Renamed.DisplayName
            End If
        End Sub
        Public ReadOnly Property Subject() As String
            Get
                Return appointment.Subject
            End Get
        End Property
        Public ReadOnly Property [When]() As String
            Get
                Return String.Format("{0} - {1}", appointment.Start, appointment.End)
            End Get
        End Property
        Public ReadOnly Property Where() As String
            Get
                Return appointment.Location
            End Get
        End Property
        Private privateCalendar As String
        Public Property Calendar() As String
            Get
                Return privateCalendar
            End Get
            Private Set(ByVal value As String)
                privateCalendar = value
            End Set
        End Property
        Private privateAttendees As String
        Public Property Attendees() As String
            Get
                Return privateAttendees
            End Get
            Private Set(ByVal value As String)
                privateAttendees = value
            End Set
        End Property
        Public ReadOnly Property Reminder() As String
            Get
                If appointment.Reminder IsNot Nothing Then
                    Return appointment.Reminder.AlertTime.ToString()
                End If
                Return String.Empty
            End Get
        End Property
    End Class

    Public Class AppointmentEditDialogViewModel
        Inherits DevExpress.Web.ASPxScheduler.Dialogs.AppointmentEditDialogViewModel

        <DialogFieldViewSettings(Caption := "Calendar", EditorType := DialogFieldEditorType.ComboBox)>
        Public Overrides Property LabelKey() As Object
            Get
                Return MyBase.LabelKey
            End Get
            Set(ByVal value As Object)
                MyBase.LabelKey = value
            End Set
        End Property
        <DialogFieldViewSettings(Caption := "Attendees", EditorType := DialogFieldEditorType.ComboBox)>
        Public Overrides ReadOnly Property ResourceIds() As List(Of Object)
            Get
                Return MyBase.ResourceIds
            End Get
        End Property
    End Class

    Public Class CustomAgendaDateCellCaptionService
        Inherits AgendaHorizontalDateHeaderCaptionServiceWrapper

        Public Sub New(ByVal service As IAgendaHorizontalDateHeaderCaptionService)
            MyBase.New(service)
        End Sub
        Public Overrides Function GetYearCaption(ByVal [date] As Date) As String
            Return " "
        End Function
    End Class
End Namespace
