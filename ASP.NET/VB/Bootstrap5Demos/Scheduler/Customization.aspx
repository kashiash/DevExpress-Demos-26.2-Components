<%@ Page Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Customization" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Customization.aspx.vb" %>
<%@ Import Namespace="DevExpress.Web.Demos.Bootstrap" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="CustomEditForm">
        <script runat="server">
            Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
                Dim dialog = SchedulerCustomEditForm.OptionsDialogs.AppointmentDialog.UseViewModel(Function() New DevExpress.Web.Demos.Bootstrap.CustomAppointmentEditDialogViewModel(SchedulerCustomEditForm))
                SchedulerDataHelper.SetupDefaultMappings(SchedulerCustomEditForm)
                dialog.GenerateDefaultLayoutElements()
                Dim resourceContainerGroup = dialog.LayoutElements.CreateGroup("resourceContainer", Sub(g)
                    g.ColSpanXl = 12
                    g.LayoutElements.CreateGroup("resourceGroup", Sub(resourceGroup)
                        Dim resourceIds = dialog.FindLayoutElement("ResourceIds")
                        resourceIds.ColSpanXl = 12
                        resourceGroup.ColSpanXl = 6
                        resourceGroup.LayoutElements.Add(resourceIds)
                    End Sub)
                    g.LayoutElements.CreateGroup("resourceDetailGroup", Sub(detailGroup)
                        detailGroup.ColSpanXl = 6
                        detailGroup.LayoutElements.CreateField(Function(m) m.Phone).ColSpanXl = 12
                        detailGroup.LayoutElements.CreateField(Function(m) m.Photo).ColSpanXl = 12
                    End Sub)
                End Sub)
                dialog.InsertAfter(resourceContainerGroup, dialog.FindLayoutElement("StatusKey"))
            End Sub
        </script>
        <dx:BootstrapScheduler ID = "SchedulerCustomEditForm" runat="server" 
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" 
            ActiveViewType="WorkWeek" GroupType="Resource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Storage>
                <Resources>
                    <CustomFieldMappings>
                        <dx:ASPxResourceCustomFieldMapping Name="Phone" Member="Phone" />
                        <dx:ASPxResourceCustomFieldMapping Name="Photo" Member="PhotoBytes" />
                    </CustomFieldMappings>
                </Resources>
            </Storage>
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2" />
                <WorkWeekView ResourcesPerPage="1" />
                <FullWeekView Enabled="true" ResourcesPerPage="1"/>
                <WeekView Enabled="false"/>
                <MonthView ResourcesPerPage="1" />
                <TimelineView ResourcesPerPage="2" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomAppointments">
        <script runat="server">
            Protected Sub SchedulerCustomAppointments_InitAppointmentDisplayText(ByVal sender As Object, ByVal e As AppointmentDisplayTextEventArgs)
                Dim apt As Appointment = e.Appointment
                e.Text = String.Format("[{0}] {1}", apt.Location, apt.Subject)
                e.Description = String.Format("Details: {0}", apt.Description)
            End Sub
            Protected Sub SchedulerCustomAppointments_InitAppointmentImages(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxScheduler.AppointmentImagesEventArgs)
                Dim apt As Appointment = e.Appointment
                Dim c As AppointmentImageInfoCollection = e.ImageInfoList
                c.Clear()
                c.Images = CustomAppointmentsHelper.CustomImages
                If e.Appointment.IsRecurring Then
                    CustomAppointmentsHelper.AddRecurrentAppointmentImages(c, e.Appointment.IsException)
                Else
                    CustomAppointmentsHelper.AddNotRecurrentAppointmentImages(c)
                End If
            End Sub
        </script>
        <dx:BootstrapScheduler ID="SchedulerCustomAppointments" ClientInstanceName="schedulerCustomAppointments"
            runat="server" ActiveViewType="WorkWeek" GroupType="Resource"
            OnInitAppointmentDisplayText="SchedulerCustomAppointments_InitAppointmentDisplayText"
            OnInitAppointmentImages="SchedulerCustomAppointments_InitAppointmentImages" 
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2" />
                <WorkWeekView ResourcesPerPage="1" />
                <FullWeekView Enabled="true" ResourcesPerPage="1" />
                <WeekView Enabled="false" />
                <MonthView ResourcesPerPage="1" />
                <TimelineView ResourcesPerPage="2" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomContextMenu">
        <script runat="server">
            Protected Sub SchedulerCustomContextMenu_PopupMenuShowing(ByVal sender As Object, ByVal e As BootstrapSchedulerPopupMenuShowingEventArgs)
                Dim menu = e.Menu
                Dim menuItems = menu.Items
                If menu.MenuId.Equals(SchedulerMenuItemId.DefaultMenu) Then
                    CustomMenuHelper.ClearUnusedDefaultMenuItems(menu)
                    CustomMenuHelper.AddScheduleNewEventSubMenu(menu, "Schedule New Event", "NewEvent")
                ElseIf menu.MenuId.Equals(SchedulerMenuItemId.AppointmentMenu) Then
                    menu.Items.Clear()
                    CustomMenuHelper.AddScheduleNewEventSubMenu(menu, "Change Event", "ChangeEvent")
                    Dim deleteItem = New BootstrapMenuItem("Delete", "CustomItem_Delete")
                    deleteItem.BeginGroup = True
                    menuItems.Add(deleteItem)
                End If
            End Sub
            Protected Sub SchedulerCustomContextMenu_CustomCallback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
                Dim scheduler = DirectCast(sender, BootstrapScheduler)
                Dim callbackParams() As String = e.Parameter.Split(New Char() { "_"c }, StringSplitOptions.RemoveEmptyEntries)
                Dim command = callbackParams(0)
                Dim label = DirectCast(System.Enum.Parse(GetType(CustomLabel), callbackParams(1)), CustomLabel)
                If command = "ChangeEvent" Then
                    Dim apt As Appointment = scheduler.SelectedAppointments(0)
                    CustomMenuHelper.UpdateAppointment(label, apt)
                ElseIf command = "NewEvent" Then
                    CustomMenuHelper.CreateAppointment(label, scheduler)
                End If
            End Sub
        </script>
        <script type="text/javascript">
            function OnMenuItemClicked(s, e) {
                var menuParameters = e.itemName.split("_");
                if (menuParameters[0] === "CustomItem") {
                    e.handled = true;
                    if (menuParameters[1] === "Delete" && confirm("Delete this appointment?")) {
                        var selectedAppointment = s.GetAppointmentById(s.GetSelectedAppointmentIds()[0]);
                        s.DeleteAppointment(selectedAppointment);
                    }
                    if (menuParameters.length > 2) 
                        s.PerformCallback(menuParameters[1] + "_" + menuParameters[2]);
                }
            }
        </script>
        <dx:BootstrapScheduler ID="SchedulerCustomContextMenu" runat="server" GroupType="Resource" ActiveViewType="WorkWeek"
            OnPopupMenuShowing="SchedulerCustomContextMenu_PopupMenuShowing" 
            OnCustomCallback="SchedulerCustomContextMenu_CustomCallback"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <ClientSideEvents MenuItemClicked="OnMenuItemClicked" />
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2" />
                <WorkWeekView ResourcesPerPage="1" />
                <FullWeekView Enabled="true" ResourcesPerPage="1" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <TimelineView ResourcesPerPage="2" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>