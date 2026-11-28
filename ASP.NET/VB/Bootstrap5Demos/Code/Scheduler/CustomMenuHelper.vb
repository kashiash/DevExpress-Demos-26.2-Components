Imports System.Collections.Generic
Imports DevExpress.Web.Bootstrap
Imports DevExpress.Web.ASPxScheduler.Internal
Imports DevExpress.XtraScheduler

Namespace DevExpress.Web.Demos.Bootstrap
    Public Enum CustomLabel
        Routine = 1
        FollowUp = 2
        Urgent = 3
        LabTesting = 4
        Service = 5
    End Enum
    Public Enum CustomStatus
        Confirmed = 1
        AwaitingConfirmation = 2
        Cancelled = 3
    End Enum

    Public NotInheritable Class CustomMenuHelper

        Private Sub New()
        End Sub

        Public Shared Sub AddScheduleNewEventSubMenu(ByVal menu As BootstrapSchedulerPopupMenu, ByVal caption As String, ByVal subMenuName As String)
            Dim newWithTemplateItem = New BootstrapMenuItem(caption, "TemplateEvents")
            newWithTemplateItem.BeginGroup = True
            menu.Items.Insert(0, newWithTemplateItem)
            AddTemplatesSubMenuItems(newWithTemplateItem, subMenuName)
        End Sub
        Private Shared Sub AddTemplatesSubMenuItems(ByVal parentMenuItem As BootstrapMenuItem, ByVal subMenuName As String)
            parentMenuItem.Items.Add(New BootstrapMenuItem("Routine", String.Format("CustomItem_{0}_Routine", subMenuName)))
            parentMenuItem.Items.Add(New BootstrapMenuItem("Follow-Up", String.Format("CustomItem_{0}_FollowUp", subMenuName)))
            parentMenuItem.Items.Add(New BootstrapMenuItem("Urgent", String.Format("CustomItem_{0}_Urgent", subMenuName)))
            parentMenuItem.Items.Add(New BootstrapMenuItem("Lab Testing", String.Format("CustomItem_{0}_LabTesting", subMenuName)))
            parentMenuItem.Items.Add(New BootstrapMenuItem("Service", String.Format("CustomItem_{0}_Service", subMenuName)))
        End Sub
        Public Shared Sub ClearUnusedDefaultMenuItems(ByVal menu As BootstrapSchedulerPopupMenu)
            RemoveMenuItem(menu, "NewAppointment")
            RemoveMenuItem(menu, "NewAllDayEvent")
            RemoveMenuItem(menu, "NewRecurringAppointment")
            RemoveMenuItem(menu, "NewRecurringEvent")
            RemoveMenuItem(menu, "GotoToday")
            RemoveMenuItem(menu, "GotoDate")
        End Sub
        Private Shared Sub RemoveMenuItem(ByVal menu As BootstrapSchedulerPopupMenu, ByVal menuItemName As String)
            Dim item = menu.Items.FindByName(menuItemName)
            If item IsNot Nothing Then
                menu.Items.Remove(item)
            End If
        End Sub

        Public Shared Sub UpdateAppointment(ByVal label As CustomLabel, ByVal apt As Appointment)
            If label.Equals(CustomLabel.Service) Then
                apt.Subject = "Routine Maintenance"
                apt.Description = String.Empty
                apt.StatusKey = CInt(CustomStatus.Cancelled)
            ElseIf label.Equals(CustomLabel.LabTesting) Then
                apt.Subject = "Lab Testing"
                apt.Description = String.Empty
                apt.StatusKey = CInt(CustomStatus.Confirmed)
            Else
                apt.Subject = "Name"
                apt.Description = "Contact info:"
                apt.StatusKey = CInt(CustomStatus.AwaitingConfirmation)
            End If
            apt.LabelKey = CInt(label)
        End Sub
        Public Shared Sub CreateAppointment(ByVal label As CustomLabel, ByVal scheduler As BootstrapScheduler)
            Dim apt As Appointment = scheduler.Storage.CreateAppointment(AppointmentType.Normal)
            UpdateAppointment(label, apt)
            apt.Start = scheduler.SelectedInterval.Start
            apt.End = scheduler.SelectedInterval.End
            apt.ResourceId = scheduler.SelectedResource.Id
            scheduler.Storage.Appointments.Add(apt)
        End Sub
    End Class
End Namespace
