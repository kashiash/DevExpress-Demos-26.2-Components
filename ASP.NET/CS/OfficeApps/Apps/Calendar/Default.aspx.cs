using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Internal;
using DevExpress.Web.ASPxScheduler;
using DevExpress.XtraScheduler;
using DevExpress.Web.ASPxScheduler.Services;

namespace DevExpress.Web.Demos {
    public partial class Apps_Calendar_Default : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText = "Search in Calendar";
            var loadingContainer = Master.GetLoadingContainer();
            loadingContainer.ImageUrl = "~/Content/Icons/bar-calendar-selected.svg";
            loadingContainer.Title = "Calendar";
            Title = Utils.GetPageTitle("Calendar");

            if(!IsPostBack) {
                FillCalendarListBox(Scheduler.Storage.Appointments.Labels);
                CalendarListBox.SelectAll();
            }
        }
        protected void Page_Load(object sender, EventArgs e) {
        }

        protected void FillCalendarListBox(IEnumerable<IAppointmentLabel> calendars) {
            var calendarColors = new List<string>();

            foreach(var calendar in calendars) {
                var color = System.Drawing.ColorTranslator.FromHtml(calendar.NamedColorValue);
                calendarColors.Add(string.Format("rgba({0}, {1}, {2}, {3})", color.R, color.G, color.B, 0.5));
                CalendarListBox.Items.Add(calendar.DisplayName, calendar.Id);
            }

            CalendarListBox.JSProperties["cpCalendarColors"] = calendarColors;
        }

        private void PrepareAppointmentViewFormField(string fieldName, string fieldValue) {
            if(string.IsNullOrEmpty(fieldValue))
                AppointmentViewForm.FindItemByFieldName(fieldName).Visible = false;
        }

        private void HideAppointmentViewFormEmptyFields() {
            AppointmentViewForm.ForEach(itemBase => {
                var layoutItem = itemBase as LayoutItem;
                if(layoutItem == null)
                    return;

                var label = layoutItem.GetNestedControl() as ASPxLabel;
                if(label != null && string.IsNullOrEmpty(label.Text))
                    layoutItem.ClientVisible = false;
            });
        }

        protected void AppointmentViewCallbackPanel_Callback(object sender, CallbackEventArgsBase e) {
            var appointment = Scheduler.LookupAppointmentByIdString(e.Parameter);
            var appointmentViewInfo = new AppointmentViewInfo(Scheduler, appointment);

            AppointmentViewForm.DataSource = appointmentViewInfo;
            AppointmentViewForm.DataBind();

            HideAppointmentViewFormEmptyFields();
        }

        protected void Scheduler_Init(object sender, EventArgs e) {
            var scheduler = (ASPxScheduler.ASPxScheduler)sender;

            IAgendaHorizontalDateHeaderCaptionService defaultCaptionService = (IAgendaHorizontalDateHeaderCaptionService)scheduler.GetService(typeof(IAgendaHorizontalDateHeaderCaptionService));
            CustomAgendaDateCellCaptionService customCaptionService = new CustomAgendaDateCellCaptionService(defaultCaptionService);
            scheduler.RemoveService(typeof(IAgendaHorizontalDateHeaderCaptionService));
            scheduler.AddService(typeof(IAgendaHorizontalDateHeaderCaptionService), customCaptionService);

            SchedulerHelper.SetupLabels(scheduler);
            new DataSourceControlRowInsertionProvider().ProvideRowInsertion(Scheduler, AppointmentDataSource); // TODO disable SiteMode, ResourceDataSource - should use objects from Session
            scheduler.OptionsForms.DialogLayoutSettings.AppointmentDialog.ViewModel = new AppointmentEditDialogViewModel();
            scheduler.DataBind();

            UpdateSchedulerCurrentTime(scheduler);
            scheduler.WorkWeekView.VisibleTime.Start = new TimeSpan(0, 0, 0);        
            scheduler.OptionsBehavior.ClientTimeZoneId = "UTC-11";

            scheduler.ActiveViewType = RenderUtils.Browser.Platform.IsMobileUI ? SchedulerViewType.Day : SchedulerViewType.WorkWeek;
        }

        private void UpdateSchedulerCurrentTime(ASPxScheduler.ASPxScheduler scheduler) {

            var currentTime = GetCurrentTime(Scheduler);

            Scheduler.DayView.TopRowTime = currentTime;
            Scheduler.WorkWeekView.TopRowTime = currentTime;
            Scheduler.FullWeekView.TopRowTime = currentTime;

        }

        private TimeSpan GetCurrentTime(ASPxScheduler.ASPxScheduler scheduler) {
            return new TimeSpan(8, 0, 0);
        }

        private TimeIntervalCollection GetVisibleIntervalsByActiveViewType(ASPxScheduler.ASPxScheduler scheduler) {
            switch(scheduler.ActiveViewType) {
                case SchedulerViewType.Day:
                    return scheduler.DayView.GetVisibleIntervals();
                case SchedulerViewType.WorkWeek:
                    return scheduler.WorkWeekView.GetVisibleIntervals();
                case SchedulerViewType.FullWeek:
                    return scheduler.FullWeekView.GetVisibleIntervals();
                default:
                    return null;
            }
        }

        protected void Scheduler_FilterAppointment(object sender, PersistentObjectCancelEventArgs e) {
            if(!IsPostBack)
                return;

            var appointment = (Appointment)e.Object;
            e.Cancel = true;

            foreach(ListEditItem selectedItem in CalendarListBox.SelectedItems)
                if((long)selectedItem.Value == (long)appointment.LabelKey) {
                    e.Cancel = false;
                    break;
                }

            var searchBox = Master.GetSearchBox();
            var mobileSearchBox = Master.GetMobileSearchBox();
            var value = string.IsNullOrWhiteSpace(mobileSearchBox.Text) ? searchBox.Text : mobileSearchBox.Text;
            if(string.IsNullOrWhiteSpace(value))
                return;

            value = value.ToLower();
            if(!appointment.Subject.ToLower().Contains(value))
                e.Cancel = true;
        }

        protected void Scheduler_PrepareAppointmentFormPopupContainer(object sender, ASPxSchedulerPrepareFormPopupContainerEventArgs e) {
            e.Popup.ClientSideEvents.Shown = "ControlHandlers.onSchedulerAppointmentFormPopupContainerShown";
            e.Popup.ClientSideEvents.Closing = "ControlHandlers.onSchedulerAppointmentFormPopupContainerClosing";
            e.Popup.ContentStyle.CssClass = "appointment-edit-form";
        }

        protected void Scheduler_AfterExecuteCallbackCommand(object sender, SchedulerCallbackCommandEventArgs e) {
            var scheduler = (ASPxScheduler.ASPxScheduler)sender;
            UpdateSchedulerCurrentTime(scheduler);
        }

        protected void Scheduler_ActiveViewChanged(object sender, EventArgs e) {
            var scheduler = (ASPxScheduler.ASPxScheduler)sender;
            if(scheduler.ActiveViewType == SchedulerViewType.Month)
                scheduler.Start = new DateTime(scheduler.Start.Year, scheduler.Start.Month, 1);
        }

        protected void Scheduler_BeforeExecuteCallbackCommand(object sender, SchedulerCallbackCommandEventArgs e) {
            var scheduler = sender as ASPxScheduler.ASPxScheduler;
            if(scheduler.ActiveViewType == SchedulerViewType.Month) {
                if(e.CommandId == SchedulerCallbackCommandId.NavigateForward) {
                    e.Command = new CustomNavigateForwardCallbackCommand(sender as ASPxScheduler.ASPxScheduler);
                }
                if(e.CommandId == SchedulerCallbackCommandId.NavigateBackward) {
                    e.Command = new CustomNavigateBackwardCallbackCommand(sender as ASPxScheduler.ASPxScheduler);
                }
                if(e.CommandId == SchedulerCallbackCommandId.GotoToday) {
                    e.Command = new CustomGotoTodayCallbackCommand(sender as ASPxScheduler.ASPxScheduler);
                }
                if(e.CommandId == SchedulerCallbackCommandId.GotoDateForm) {
                    e.Command = new CustomGotoDateDialogCommand(sender as ASPxScheduler.ASPxScheduler);
                }
                if(e.CommandId == SchedulerCallbackCommandId.GotoDate) {
                    e.Command = new CustomGotoDateCallbackCommand(sender as ASPxScheduler.ASPxScheduler);
                }
                if(e.CommandId == SchedulerCallbackCommandId.OffsetVisibleIntervals) {
                    e.Command = new CustomOffsetVisibleIntervalsCallbackCommand(sender as ASPxScheduler.ASPxScheduler);
                }
            }
            if(e.CommandId == SchedulerCallbackCommandId.SwitchView) {
                e.Command = new CustomSwitchViewCallbackCommand(sender as ASPxScheduler.ASPxScheduler);
            }
        }
        protected void Scheduler_DateNavigatorQueryActiveViewType(object sender, DateNavigatorQueryActiveViewTypeEventArgs e) {
            var scheduler = sender as ASPxScheduler.ASPxScheduler;
            if(e.OldViewType == SchedulerViewType.Month) {
                e.NewViewType = SchedulerViewType.Month;
                DateTime monthStart = new DateTime(e.SelectedDays.Start.Year, e.SelectedDays.Start.Month, 1);
                scheduler.Start = monthStart;
                scheduler.MonthView.WeekCount = MonthViewHelper.CalculateWeekCount(scheduler, monthStart);
                e.SelectedDays.Clear();
                e.SelectedDays.Add(new TimeInterval(monthStart, monthStart.AddMonths(1)));
            }
            else if (e.NewViewType == SchedulerViewType.Agenda) {
                var startDate = e.SelectedDays.Start;
                e.SelectedDays.Clear();
                e.SelectedDays.Add(new TimeInterval(startDate, startDate.AddMonths(1)));
            }
        }
    }

    public class AppointmentViewInfo {
        public readonly DevExpress.XtraScheduler.Appointment appointment;
        public AppointmentViewInfo(ASPxScheduler.ASPxScheduler scheduler, DevExpress.XtraScheduler.Appointment appointment) {
            this.appointment = appointment;
            var calendar = scheduler.Storage.Appointments.Labels.GetById(appointment.LabelKey);
            if(calendar != null)
                Calendar = calendar.DisplayName;
        }
        public string Subject { get { return appointment.Subject; } }
        public string When { get { return string.Format("{0} - {1}", appointment.Start, appointment.End); } }
        public string Where { get { return appointment.Location; } }
        public string Calendar { get; private set; }
        public string Attendees { get; private set; }
        public string Reminder {
            get {
                if(appointment.Reminder != null)
                    return appointment.Reminder.AlertTime.ToString();
                return string.Empty;
            }
        }
    }

    public class AppointmentEditDialogViewModel : DevExpress.Web.ASPxScheduler.Dialogs.AppointmentEditDialogViewModel {
        [DialogFieldViewSettings(Caption = "Calendar", EditorType = DialogFieldEditorType.ComboBox)]
        public override object LabelKey { get { return base.LabelKey; } set { base.LabelKey = value; } }
        [DialogFieldViewSettings(Caption = "Attendees", EditorType = DialogFieldEditorType.ComboBox)]
        public override List<object> ResourceIds { get { return base.ResourceIds; } }
    }

    public class CustomAgendaDateCellCaptionService : AgendaHorizontalDateHeaderCaptionServiceWrapper {
        public CustomAgendaDateCellCaptionService(IAgendaHorizontalDateHeaderCaptionService service)
            : base(service) {
        }
        public override string GetYearCaption(DateTime date) {
            return " ";
        }
    }
}
