using System.Collections.Generic;
using DevExpress.Web.Bootstrap;
using DevExpress.Web.ASPxScheduler.Internal;
using DevExpress.XtraScheduler;

namespace DevExpress.Web.Demos.Bootstrap {
    public enum CustomLabel { Routine = 1, FollowUp = 2, Urgent = 3, LabTesting = 4, Service = 5 }
    public enum CustomStatus { Confirmed = 1, AwaitingConfirmation = 2, Cancelled = 3 }

    public static class CustomMenuHelper {
        public static void AddScheduleNewEventSubMenu(BootstrapSchedulerPopupMenu menu, string caption, string subMenuName) {
            var newWithTemplateItem = new BootstrapMenuItem(caption, "TemplateEvents");
            newWithTemplateItem.BeginGroup = true;
            menu.Items.Insert(0, newWithTemplateItem);
            AddTemplatesSubMenuItems(newWithTemplateItem, subMenuName);
        }
        static void AddTemplatesSubMenuItems(BootstrapMenuItem parentMenuItem, string subMenuName) {
            parentMenuItem.Items.Add(new BootstrapMenuItem("Routine", string.Format("CustomItem_{0}_Routine", subMenuName)));
            parentMenuItem.Items.Add(new BootstrapMenuItem("Follow-Up", string.Format("CustomItem_{0}_FollowUp", subMenuName)));
            parentMenuItem.Items.Add(new BootstrapMenuItem("Urgent", string.Format("CustomItem_{0}_Urgent", subMenuName)));
            parentMenuItem.Items.Add(new BootstrapMenuItem("Lab Testing", string.Format("CustomItem_{0}_LabTesting", subMenuName)));
            parentMenuItem.Items.Add(new BootstrapMenuItem("Service", string.Format("CustomItem_{0}_Service", subMenuName)));
        }
        public static void ClearUnusedDefaultMenuItems(BootstrapSchedulerPopupMenu menu) {
            RemoveMenuItem(menu, "NewAppointment");
            RemoveMenuItem(menu, "NewAllDayEvent");
            RemoveMenuItem(menu, "NewRecurringAppointment");
            RemoveMenuItem(menu, "NewRecurringEvent");
            RemoveMenuItem(menu, "GotoToday");
            RemoveMenuItem(menu, "GotoDate");
        }
        static void RemoveMenuItem(BootstrapSchedulerPopupMenu menu, string menuItemName) {
            var item = menu.Items.FindByName(menuItemName);
            if(item != null)
                menu.Items.Remove(item);
        }

        public static void UpdateAppointment(CustomLabel label, Appointment apt) {
            if(label.Equals(CustomLabel.Service)) {
                apt.Subject = "Routine Maintenance";
                apt.Description = string.Empty;
                apt.StatusKey = (int)CustomStatus.Cancelled;
            }
            else if(label.Equals(CustomLabel.LabTesting)) {
                apt.Subject = "Lab Testing";
                apt.Description = string.Empty;
                apt.StatusKey = (int)CustomStatus.Confirmed;
            }
            else {
                apt.Subject = "Name";
                apt.Description = "Contact info:";
                apt.StatusKey = (int)CustomStatus.AwaitingConfirmation;
            }
            apt.LabelKey = (int)label;
        }
        public static void CreateAppointment(CustomLabel label, BootstrapScheduler scheduler) {
            Appointment apt = scheduler.Storage.CreateAppointment(AppointmentType.Normal);
            UpdateAppointment(label, apt);
            apt.Start = scheduler.SelectedInterval.Start;
            apt.End = scheduler.SelectedInterval.End;
            apt.ResourceId = scheduler.SelectedResource.Id;
            scheduler.Storage.Appointments.Add(apt);
        }
    }
}
