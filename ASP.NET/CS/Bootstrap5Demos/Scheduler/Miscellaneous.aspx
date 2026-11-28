<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Miscellaneous" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Miscellaneous.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="TimeZones">
        <script runat="server">
            protected void Page_PreRender(object sender, EventArgs e) {
                UpdateTimeRulers(SchedulerTimeZones);
            }
            protected void SchedulerTimeZones_AfterExecuteCallbackCommand(object sender, SchedulerCallbackCommandEventArgs e) {
                if(e.CommandId == SchedulerCallbackCommandId.ChangeTimeZone)
                    UpdateTimeRulers(SchedulerTimeZones);
            }
            void UpdateTimeRulers(BootstrapScheduler scheduler) {
                scheduler.BeginUpdate();
                try {
                    UpdateClientTimeRuler(scheduler, scheduler.DayView);
                    UpdateClientTimeRuler(scheduler, scheduler.WorkWeekView);
                    UpdateClientTimeRuler(scheduler, scheduler.FullWeekView);
                    UpdateServerTimeRuler(scheduler, scheduler.DayView);
                    UpdateServerTimeRuler(scheduler, scheduler.WorkWeekView);
                    UpdateServerTimeRuler(scheduler, scheduler.FullWeekView);
                } finally {
                    scheduler.EndUpdate();
                }
            }
            void UpdateClientTimeRuler(BootstrapScheduler scheduler, DevExpress.Web.ASPxScheduler.DayView view) {
                TimeRuler ruler = view.TimeRulers[2];
                string tzId = scheduler.OptionsBehavior.ClientTimeZoneId;
                TimeZoneInfo tzi = TimeZoneInfo.FindSystemTimeZoneById(tzId);
                ruler.TimeZoneId = tzId;
                ruler.Caption = String.Format("Client: {0}", tzi.DisplayName);
            }
            void UpdateServerTimeRuler(BootstrapScheduler scheduler, DevExpress.Web.ASPxScheduler.DayView view) {
                TimeRuler ruler = view.TimeRulers[1];
                ruler.TimeZoneId = TimeZoneInfo.Local.Id;
            }
        </script>
        <dx:BootstrapSchedulerTimeZoneEdit ID="TimeZoneEdit" runat="server" MasterControlID="SchedulerTimeZones">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg mb-3" />
            <%--EndHide--%>
        </dx:BootstrapSchedulerTimeZoneEdit>
        <dx:BootstrapScheduler ID="SchedulerTimeZones" runat="server" ActiveViewType="Workweek" 
            GroupType="Resource" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource"
            OnAfterExecuteCallbackCommand="SchedulerTimeZones_AfterExecuteCallbackCommand">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <DayView ResourcesPerPage="2" DayCount="2">
                    <TimeRulers>
                        <dx:TimeRuler TimeZoneId="Greenwich Standard Time" Caption="Greenwich" ShowMinutes="True" />
                        <dx:TimeRuler Caption="Server" ShowMinutes="True" />
                        <dx:TimeRuler ShowMinutes="True" />
                    </TimeRulers>
                </DayView>
                <WorkWeekView ResourcesPerPage="1">
                    <TimeRulers>
                        <dx:TimeRuler TimeZoneId="Greenwich Standard Time" Caption="Greenwich" ShowMinutes="True"  />
                        <dx:TimeRuler Caption="Server" ShowMinutes="True" />
                        <dx:TimeRuler ShowMinutes="True" />
                    </TimeRulers>
                </WorkWeekView>
                <FullWeekView Enabled="true" ResourcesPerPage="1">
                     <TimeRulers>
                        <dx:TimeRuler TimeZoneId="Greenwich Standard Time" Caption="Greenwich" ShowMinutes="True" />
                        <dx:TimeRuler Caption="Server" ShowMinutes="True" />
                        <dx:TimeRuler ShowMinutes="True" />
                    </TimeRulers>
                </FullWeekView>
                <WeekView Enabled="false" />
                <MonthView ResourcesPerPage="1" WeekCount="4" ShowWeekend="false">
                    <AppointmentDisplayOptions ShowRecurrence="true" />
                </MonthView>
                <TimelineView ResourcesPerPage="2">
                    <Scales>
                        <dx:TimeScaleMonth />
                        <dx:TimeScaleDay />
                    </Scales>
                </TimelineView>
                <AgendaView Enabled="false" />
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Reminders">
        <script runat="server">
            protected void SchedulerReminders_CustomCallback(object sender, DevExpress.Web.CallbackEventArgsBase e) {
                if(e.Parameter != "CREATAPTWR")
                    return;
                DateTime nowTime = DateTime.Now;
                DateTime now = new DateTime(nowTime.Year, nowTime.Month, nowTime.Day, nowTime.Hour, nowTime.Minute, nowTime.Second);
                now = now + TimeSpan.FromMinutes(5) + TimeSpan.FromSeconds(5);
                Appointment apt = SchedulerReminders.Storage.CreateAppointment(AppointmentType.Normal);
                apt.Start = now;
                apt.Duration = TimeSpan.FromHours(2);
                apt.Subject = string.Format("Appointment with Reminder ({0})", now.ToLongTimeString());
                apt.HasReminder = true;
                apt.Reminder.TimeBeforeStart = TimeSpan.FromMinutes(5);
                apt.ResourceId = EmptyResourceId.Id;
                apt.StatusKey = (int)AppointmentStatusType.Busy;
                apt.LabelKey = 1;
                SchedulerReminders.Storage.Appointments.Add(apt);
                SchedulerReminders.Start = DateTime.Today;
            }
        </script>
        <dx:BootstrapButton ID="ButtonCreateApt" runat="server" Text="Create Appointment With Reminder" AutoPostBack="false">
            <ClientSideEvents Click="function(s, e) { schedulerReminders.PerformCallback('CREATAPTWR'); }" />
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapButton>
        <dx:BootstrapScheduler ID="SchedulerReminders" ClientInstanceName="schedulerReminders" runat="server" ActiveViewType="Agenda"
            OnCustomCallback="SchedulerReminders_CustomCallback">
            <Storage EnableReminders="true" />
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" ScrollAreaHeight="400">
                </DayView>
                <WorkWeekView Enabled="false">
                </WorkWeekView>
                <WeekView Enabled="false">
                </WeekView>
                <FullWeekView Enabled="false">
                </FullWeekView>
                <MonthView Enabled="false">
                </MonthView>
                <TimelineView Enabled="false">
                </TimelineView>
                <AgendaView Enabled="true">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>            
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:DefaultDataSources runat="server" ID="DataSourceReminders" InitAppointments="false" UniqueSessionPrefix="Reminders" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ResourceSharing">
        <dx:BootstrapScheduler ID="SchedulerResourceSharing" runat="server" ActiveViewType="Day" GroupType="Resource">
            <OptionsAppearance UseResourceColorSchemas="true"></OptionsAppearance>
            <OptionsView ResourceColorFillArea="ResourceHeader"></OptionsView>
            <OptionsResourceNavigator Mode="Tokens">
                <SettingsTokens ShowResourceColor="true" />
            </OptionsResourceNavigator>
            <Storage>
                <Appointments ResourceSharing="true">
                </Appointments>
            </Storage>            
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="5" ScrollAreaHeight="500" >
                </DayView>
                <WorkWeekView ResourcesPerPage="2" ScrollAreaHeight="500">
                </WorkWeekView>
                <WeekView ResourcesPerPage="2" Enabled="false">
                </WeekView>
                <FullWeekView Enabled="true" ResourcesPerPage="2" ScrollAreaHeight="500">
                </FullWeekView>
                <MonthView Enabled="false">
                </MonthView>
                <TimelineView ResourcesPerPage="2">
                </TimelineView>
                <AgendaView Enabled="false">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:DefaultDataSources runat="server" ID="DataSourceResourceSharing" UniqueSessionPrefix="ResourceSharing" ResourceSharing="true" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="FloatingActionButton">
        <script type="text/javascript">
            function OnActionItemClick(s, e) { 
                SchedulerFloatingActionButton.SetActiveViewType(e.actionName);
            }
            function OnActionExpanding(s, e) {
                s.GetAction("ViewSelection").actions.forEach(function (item) {
                    item.visible = item.actionName != SchedulerFloatingActionButton.GetActiveViewType();
                });
            }
        </script>
        <dx:BootstrapScheduler ID="SchedulerFloatingActionButton" runat="server" ActiveViewType="Workweek" GroupType="Resource" 
            ClientInstanceName="SchedulerFloatingActionButton" AppointmentDataSourceID="AppointmentDataSource" 
            ResourceDataSourceID="efResourceDataSource">
            <OptionsFloatingActionButton InitialActionContext="ViewSelection">
                <ClientSideEvents ActionItemClick="OnActionItemClick" ActionExpanding="OnActionExpanding" />
                <Items>
                    <dx:BootstrapFABActionGroup ContextName="ViewSelection" ExpandIconCssClass="fas fa-ellipsis-v">
                        <Items>
                            <dx:BootstrapFABActionItem ActionName="Day" Text="Day View" IconCssClass="icon icon-day_v" /> 
                            <dx:BootstrapFABActionItem ActionName="WorkWeek" Text="WorkWeek View" IconCssClass="icon icon-week_v" />
                            <dx:BootstrapFABActionItem ActionName="Month" Text="Month View" IconCssClass="icon icon-mo_v" />
                        </Items>
                    </dx:BootstrapFABActionGroup>
                </Items>
            </OptionsFloatingActionButton>
            <%--BeginCollapse--%>
            <OptionsBehavior ShowViewSelector="False" />
            <Views>
                <DayView ResourcesPerPage="2" DayCount="2">
                </DayView>
                <WorkWeekView ResourcesPerPage="1">
                </WorkWeekView>
                <FullWeekView Enabled="false">
                </FullWeekView>
                <WeekView Enabled="false" />
                <MonthView ResourcesPerPage="1" WeekCount="4" ShowWeekend="false">
                    <AppointmentDisplayOptions ShowRecurrence="true" />
                </MonthView>
                <TimelineView Enabled="false" />
                <AgendaView Enabled="false" />
            </Views>
            <%--EndCollapse--%>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
