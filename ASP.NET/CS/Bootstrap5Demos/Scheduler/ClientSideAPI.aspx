<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_ClientSideAPI" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="ClientSideAPI.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <dx:BootstrapScheduler ID="SchedulerClientSideEvents" runat="server" ActiveViewType="Timeline" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <ClientSideEvents
                AppointmentClick="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentClick'); }"
                AppointmentDrag="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentDrag'); }"
                AppointmentDrop="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentDrop'); }"
                AppointmentResize="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentResize'); }"
                AppointmentResizing="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentResizing'); }"
                AppointmentDeleting="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentDeleting'); }"
                AppointmentsSelectionChanged="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentsSelectionChanged'); }"
                AppointmentDoubleClick="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'AppointmentDoubleClick'); }"
                ActiveViewChanged="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'ActiveViewChanged'); }"
                ActiveViewChanging="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'ActiveViewChanging'); }"
                SelectionChanged="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'SelectionChanged'); }"
                SelectionChanging="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'SelectionChanging'); }"
                VisibleIntervalChanged="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'VisibleIntervalChanged'); }"
                MenuItemClicked="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'MenuItemClicked'); }"
                MoreButtonClicked="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'MoreButtonClicked'); }"
                MouseUp="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'MouseUp'); }"
                BeginCallback="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'BeginCallback'); }"
                CallbackError="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'CallbackError'); }"
                EndCallback="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'EndCallback'); }"
                Init="function(s, e) { dxbsDemo.eventMonitor.trace(s, e, 'Init'); }" />
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2" />
                <WorkWeekView ResourcesPerPage="1" />
                <WeekView Enabled="false"/>
                <MonthView Enabled="false"/>
                <TimelineView ResourcesPerPage="1" IntervalCount="5" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" CssClass="scheduler" EventNames="Init AppointmentClick AppointmentDrag AppointmentDrop AppointmentResize AppointmentResizing AppointmentDeleting AppointmentsSelectionChanged AppointmentDoubleClick ActiveViewChanged ActiveViewChanging SelectionChanged SelectionChanging VisibleIntervalChanged MenuItemClicked MoreButtonClicked MouseUp BeginCallback CallbackError EndCallback" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AppointmentSelectionAPI">
        <script type="text/javascript">
            function OnAppointmentsSelectionChanged(scheduler, appointmentIds) {
                if(appointmentIds != null && appointmentIds.length == 1) {
                    scheduler.GetAppointmentProperties(appointmentIds[0], 'Subject;Location;Start;End;Description', OnGetAppointmentProps);
                } else
                    OnGetAppointmentProps(null);
            }
            function OnGetAppointmentProps(values) {
                var formatter = new ASPx.DateFormatter();
                formatter.SetFormatString("dd.MM.yyyy HH:mm");
                $("#infoSubject").html(values ? values[0] : "");
                $("#infoLocation").html(values ? values[1] : "");
                $("#infoStartTime").html(values ? formatter.Format(values[2]) : "");
                $("#infoEndTime").html(values ? formatter.Format(values[3]) : "");
                $("#infoDescription").html(values ? values[4] : "");
            }
        </script>
        <%--BeginHide--%>
        <strong>Subject:&nbsp;<span id="infoSubject"></span></strong><br />
        <strong>Location:&nbsp;<span id="infoLocation"></span></strong><br />
        <strong>Start time:&nbsp;<span id="infoStartTime"></span></strong><br />
        <strong>End time:&nbsp;<span id="infoEndTime"></span></strong><br />
        <strong>Description:&nbsp;<span id="infoDescription"></span></strong><br />
        <br />
        <%--EndHide--%>
        <dx:BootstrapScheduler ID="SchedulerAppointmentSelectionAPI" runat="server" ActiveViewType="Timeline" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <ClientSideEvents AppointmentsSelectionChanged="function(s, e) { OnAppointmentsSelectionChanged(s, e.appointmentIds); }" />
            <Views>
                <%--BeginCollapse--%>
                <DayView Enabled="false" />
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <FullWeekView Enabled="true" ResourcesPerPage="1"/>
                <MonthView Enabled="false" />
                <TimelineView ResourcesPerPage="1" IntervalCount="5">
                    <Scales>
                        <dx:TimeScaleMonth />
                        <dx:TimeScaleDay />
                    </Scales>
                </TimelineView>
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>            
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ActiveViewChangingAPI">
        <script type="text/javascript">
            function OnActiveViewChanging(args) {
                var answer = confirm('Do you want to switch the current view from ' + args.oldView + ' to ' + args.newView + '?');
                if(!answer) {
                    args.cancel = true;
                    radioButtonListViews.SetValue(args.oldView);
                }
            }
            function OnActiveViewChanged() {
                var currType = schedulerActiveViewChangingAPI.GetActiveViewType();
                radioButtonListViews.SetValue(currType);
            }
            function OnSelectViewType(viewType) {
                var newType = radioButtonListViews.GetSelectedItem().value;
                schedulerActiveViewChangingAPI.SetActiveViewType(newType);
            }
        </script>
        <dx:BootstrapRadioButtonList ID="RadioButtonListViews" ClientInstanceName="radioButtonListViews" 
            runat="server" SelectedIndex="0" ValueType="System.String" RepeatDirection="Horizontal">
            <ClientSideEvents SelectedIndexChanged="function(s, e) { OnSelectViewType(s); }" />
            <Items>
                <dx:BootstrapListEditItem Text="Day View" Value="Day" />
                <dx:BootstrapListEditItem Text="Work Week View" Value="WorkWeek" />
                <dx:BootstrapListEditItem Text="Full Week View" Value="FullWeek" />
                <dx:BootstrapListEditItem Text="Week View" Value="Week" />
                <dx:BootstrapListEditItem Text="Month View" Value="Month" />
                <dx:BootstrapListEditItem Text="Timeline View" Value="Timeline" />
                <dx:BootstrapListEditItem Text="Agenda View" Value="Agenda" />
            </Items>
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapRadioButtonList>
        <dx:BootstrapScheduler ID="SchedulerActiveViewChangingAPI" ClientInstanceName="schedulerActiveViewChangingAPI" runat="server" 
            GroupType="Resource" ActiveViewType="FullWeek"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <ClientSideEvents ActiveViewChanged="function(s, e) { OnActiveViewChanged(); }" ActiveViewChanging="function(s, e) { OnActiveViewChanging(e); }" />
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2" />
                <WorkWeekView ResourcesPerPage="1" />
                <WeekView Enabled="true" ResourcesPerPage="1">
                </WeekView>
                <FullWeekView Enabled="true" ResourcesPerPage="1" />
                <MonthView ResourcesPerPage="1">
                </MonthView>
                <TimelineView ResourcesPerPage="2">
                </TimelineView>
                <AgendaView ScrollAreaHeight="500" DayCount="3">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>            
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
