<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_ViewTypes" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="ViewTypes.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DayView">
        <dx:BootstrapScheduler ID="SchedulerDayView" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <DayView ResourcesPerPage="2" />
                <%--BeginCollapse--%>
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <TimelineView Enabled="false" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WorkWeekView">
        <dx:BootstrapScheduler ID="SchedulerWorkWeekView" runat="server" ActiveViewType="WorkWeek" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <WorkWeekView ResourcesPerPage="1" />
                <%--BeginCollapse--%>
                <DayView Enabled="False"/>
                <WeekView Enabled="False" />
                <MonthView Enabled="False" />
                <TimelineView Enabled="False" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="False" />
        </dx:BootstrapScheduler>    
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="FullWeekView">
        <dx:BootstrapScheduler ID="SchedulerFullWeekView" runat="server" ActiveViewType="FullWeek" GroupType="Resource" 
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />            
            <Views>
                <FullWeekView ResourcesPerPage="1" />
                <%--BeginCollapse--%>
                <DayView Enabled="false" />
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <TimelineView Enabled="false" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WeekView">
        <dx:BootstrapScheduler ID="SchedulerWeekView" runat="server" ActiveViewType="Week" GroupType="Resource" 
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>            
                <WeekView ResourcesPerPage="2" />
                <%--BeginCollapse--%>
                <DayView Enabled="false"/>
                <WorkWeekView Enabled="false"/>                
                <MonthView Enabled="false" />
                <TimelineView Enabled="false" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MonthView">
        <dx:BootstrapScheduler ID="SchedulerMonthView" runat="server" GroupType="Resource" AppointmentDataSourceID="AppointmentDataSource" 
            ResourceDataSourceID="efResourceDataSource" ActiveViewType="Month" Start="2016, 10, 17">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <MonthView ResourcesPerPage="1">
                    <AppointmentDisplayOptions StartTimeVisibility="Never" EndTimeVisibility="Never" StatusDisplayType="Bounds" ShowRecurrence="true"/>
                    <CellAutoHeightOptions Mode="LimitHeight" MinHeight="140" />
                </MonthView>
                <%--BeginCollapse--%>
                <DayView Enabled="false" />
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <TimelineView Enabled="false" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TimelineView">
        <dx:BootstrapScheduler ID="SchedulerTimelineView" runat="server" GroupType="Resource" ActiveViewType="Timeline"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <TimelineView ResourcesPerPage="3" IntervalCount="5">
                    <Scales>
                        <dx:TimeScaleMonth />
                        <dx:TimeScaleDay />
                    </Scales>
                </TimelineView>
                <%--BeginCollapse--%>
                <DayView Enabled="false" />
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AgendaView">
        <dx:BootstrapScheduler ID="SchedulerAgendaView" runat="server" ActiveViewType="Agenda" Start="2016, 10, 17"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <AgendaView Enabled="true" ScrollAreaHeight="600">
                    <AppointmentDisplayOptions ShowResource="true" />
                </AgendaView>
                <%--BeginCollapse--%>
                <DayView Enabled="false" />
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <TimelineView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
