using Microsoft.AspNetCore.Mvc;

using DevExtreme.NETCore.Demos.Models.SampleData;
using DevExtreme.NETCore.Demos.Models.Scheduler.MultilevelGrouping;
using DevExtreme.NETCore.Demos.Models.Scheduler.ResolveTimeConflicts;
using DevExtreme.NETCore.Demos.ViewModels;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class SchedulerController : Controller {
        public ActionResult SimpleArray() {
            return View(SampleData.SimpleArrayAppointments);
        }

        public ActionResult VirtualScrolling() {
            return View();
        }

        public ActionResult Adaptability() {
            return View(new AdaptabilityAppointmentViewModel {
                Appointments = SampleData.AdaptabilityAppointments,
                Priorities = SampleData.PriorityResources
            });
        }

        public ActionResult WebAPIService() {
            return View();
        }

        public ActionResult Overview() {
            return View(SampleData.Workouts);
        }

        public ActionResult BasicViews() {
            return View(SampleData.Appointments);
        }

        public ActionResult Agenda() {
            return View(new SchedulerResourcesViewModel {
                Appointments = SampleData.AgendaTasks,
                Assignees = SampleData.AssigneeResources,
                Priorities = SampleData.PriorityResources
            });
        }

        public ActionResult RecurringAppointments() {
            return View(new RecurringAppointmentsViewModel {
                Appointments = SampleData.RecurringAppointments,
                Resources = SampleData.RecurringAppointmentsResources
            });
        }

        public ActionResult GroupingByResources() {
            return View(SampleData.Tasks);
        }

        public ActionResult GroupByDate() {
            return View(SampleData.GroupByDateTasks);
        }

        public ActionResult MultilevelGrouping() {
            return View(new MultilevelGroupingViewModel {
                Appointments = MultilevelGroupingData.Appointments,
                Assignees = MultilevelGroupingData.Assignees
            });
        }

        public ActionResult Timelines() {
            return View(SampleData.TimelineTasks);
        }

        public ActionResult GoogleCalendarIntegration() {
            return View();
        }

        public ActionResult Templates() {
            return View(new SchedulerViewModel {
                CinemaData = SampleData.CinemaData,
                Movies = SampleData.Movies,
                Theatres = SampleData.Theatres
            });
        }

        public ActionResult TimeZonesSupport() {
            return View(SampleData.Events);
        }

        public ActionResult Resources() {
            return View(new SchedulerResourcesViewModel {
                Appointments = SampleData.AppointmentsWithResources,
                Assignees = SampleData.AssigneeResources,
                Rooms = SampleData.RoomResources,
                Priorities = SampleData.PriorityResources
            });
        }

        public ActionResult Toolbar() {
            return View(new SchedulerResourcesViewModel {
                Appointments = SampleData.GetAppointmentsDuringTheMonth(),
                CurrentDate = SampleData.Get30DaysInFutureDate(),
                Assignees = SampleData.AssigneeResources,
            });
        }

        public ActionResult Editing() {
            return View(SampleData.Appointments);
        }

        public ActionResult CellTemplates() {
            return View(SampleData.AppointmentsWorkHours);
        }

        public ActionResult DragAndDrop() {
            return View(SampleData.DragAndDropAppointments);
        }

        public ActionResult IndividualViewsCustomization() {
            return View(SampleData.JobAppointments);
        }

        public ActionResult CustomViewDuration() {
            return View(SampleData.IncreaseViewDurationAppointments);
        }

        public ActionResult AppointmentCountPerCell() {
            return View(new LimitAppointmentCountPerCellModel {
                Appointments = SampleData.LimitAppointmentCountPerCellAppointments,
                Resources = SampleData.AdaptiveAppointmentsResources
            });
        }

        public ActionResult CurrentTimeIndicator() {
            return View(new DynamicAppointmentsViewModel {
                Appointments = SampleData.DynamicAppointments,
                Resources = SampleData.DynamicAppointmentsResources
            });
        }

        public ActionResult ContextMenu() {
            return View(new RecurringAppointmentsViewModel {
                Appointments = SampleData.RecurringAppointments,
                Resources = SampleData.RecurringAppointmentsResources,
            });
        }

        public ActionResult SignalRService() {
            return View();
        }

        public ActionResult AllDayPanelMode() {
            return View();
        }

        public ActionResult WorkShifts() {
            return View(new WorkShiftsViewModel {
                Appointments = SampleData.WorkShiftsAppointments,
                WorkShifts = SampleData.WorkShifts
            });
        }

        public ActionResult HiddenDays() {
            return View(SampleData.Appointments);
        }

        public ActionResult CreateFromSelection() {
            return View(SampleData.CreateFromSelectionAppointments);
        }

        public ActionResult ResolveTimeConflicts() {
            return View(new SchedulerResourcesViewModel {
                Appointments = ResolveTimeConflictsData.Appointments,
                Assignees = ResolveTimeConflictsData.AssigneeResources,
            });
        }
    }
}
