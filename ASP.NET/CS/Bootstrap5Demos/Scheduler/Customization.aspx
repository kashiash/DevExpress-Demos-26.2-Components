<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Customization" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Customization.aspx.cs" %>
<%@ Import Namespace="DevExpress.Web.Demos.Bootstrap" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="CustomEditForm">
        <script runat="server">
            protected void Page_Init(object sender, EventArgs e) {
                var dialog = SchedulerCustomEditForm.OptionsDialogs.AppointmentDialog.UseViewModel(() => new DevExpress.Web.Demos.Bootstrap.CustomAppointmentEditDialogViewModel(SchedulerCustomEditForm));
                SchedulerDataHelper.SetupDefaultMappings(SchedulerCustomEditForm);
                dialog.GenerateDefaultLayoutElements();
                var resourceContainerGroup = dialog.LayoutElements.CreateGroup("resourceContainer", (g) => {
                    g.ColSpanXl = 12;
                    g.LayoutElements.CreateGroup("resourceGroup", (resourceGroup) => {
                        var resourceIds = dialog.FindLayoutElement("ResourceIds");
                        resourceIds.ColSpanXl = 12;
                        resourceGroup.ColSpanXl = 6;
                        resourceGroup.LayoutElements.Add(resourceIds);
                    });
                    g.LayoutElements.CreateGroup("resourceDetailGroup", (detailGroup) => {
                        detailGroup.ColSpanXl = 6;
                        detailGroup.LayoutElements.CreateField(m => m.Phone).ColSpanXl = 12;
                        detailGroup.LayoutElements.CreateField(m => m.Photo).ColSpanXl = 12;
                    });
                });
                dialog.InsertAfter(resourceContainerGroup, dialog.FindLayoutElement("StatusKey"));
            }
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
            protected void SchedulerCustomAppointments_InitAppointmentDisplayText(object sender, AppointmentDisplayTextEventArgs e) {
                Appointment apt = e.Appointment;
                e.Text = String.Format("[{0}] {1}", apt.Location, apt.Subject);
                e.Description = String.Format("Details: {0}", apt.Description);
            }
            protected void SchedulerCustomAppointments_InitAppointmentImages(object sender, DevExpress.Web.ASPxScheduler.AppointmentImagesEventArgs e) {
                Appointment apt = e.Appointment;
                AppointmentImageInfoCollection c = e.ImageInfoList;
                c.Clear();
                c.Images = CustomAppointmentsHelper.CustomImages;
                if(e.Appointment.IsRecurring)
                    CustomAppointmentsHelper.AddRecurrentAppointmentImages(c, e.Appointment.IsException);
                else
                    CustomAppointmentsHelper.AddNotRecurrentAppointmentImages(c);
            }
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
            protected void SchedulerCustomContextMenu_PopupMenuShowing(object sender, BootstrapSchedulerPopupMenuShowingEventArgs e) {
                var menu = e.Menu;
                var menuItems = menu.Items;
                if(menu.MenuId.Equals(SchedulerMenuItemId.DefaultMenu)) {
                    CustomMenuHelper.ClearUnusedDefaultMenuItems(menu);
                    CustomMenuHelper.AddScheduleNewEventSubMenu(menu, "Schedule New Event", "NewEvent");
                }
                else if(menu.MenuId.Equals(SchedulerMenuItemId.AppointmentMenu)) {
                    menu.Items.Clear();
                    CustomMenuHelper.AddScheduleNewEventSubMenu(menu, "Change Event", "ChangeEvent");
                    var deleteItem = new BootstrapMenuItem("Delete", "CustomItem_Delete");
                    deleteItem.BeginGroup = true;
                    menuItems.Add(deleteItem);
                }
            }
            protected void SchedulerCustomContextMenu_CustomCallback(object sender, CallbackEventArgsBase e) {
                var scheduler = (BootstrapScheduler)sender;
                string[] callbackParams = e.Parameter.Split(new char[] { '_' }, StringSplitOptions.RemoveEmptyEntries);
                var command = callbackParams[0];
                var label = (CustomLabel)Enum.Parse(typeof(CustomLabel), callbackParams[1]);
                if(command == "ChangeEvent") {
                    Appointment apt = scheduler.SelectedAppointments[0];
                    CustomMenuHelper.UpdateAppointment(label, apt);
                }
                else if(command == "NewEvent")
                    CustomMenuHelper.CreateAppointment(label, scheduler);
            }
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
