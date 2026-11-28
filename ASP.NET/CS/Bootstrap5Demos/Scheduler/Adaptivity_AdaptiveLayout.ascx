<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Adaptivity_AdaptiveLayout" Codebehind="Adaptivity_AdaptiveLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapScheduler ID="SchedulerAdaptiveLayout" runat="server" ActiveViewType="Agenda" GroupType="Resource"
    AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
    <%--BeginHide--%>
    <CssClasses Control="scheduler-borderless" />
    <%--EndHide--%>
    <OptionsAdaptivity Enabled="true" />
    <Views>
        <%--BeginCollapse--%>
        <DayView Enabled="true" DayCount="2" ResourcesPerPage="2" />
        <WorkWeekView Enabled="true" ResourcesPerPage="1" />
        <WeekView Enabled="true" ResourcesPerPage="1" />
        <MonthView Enabled="true" ResourcesPerPage="1" />
        <TimelineView Enabled="true" ResourcesPerPage="1" IntervalCount="10" DisplayedIntervalCount="4">
            <CellAutoHeightOptions Mode="FitToContent" MinHeight="500" />
        </TimelineView>
        <AgendaView Enabled="true" DayCount="4">
            <AppointmentDisplayOptions ShowResource="true" />
        </AgendaView>
        <%--EndCollapse--%>
    </Views>    
</dx:BootstrapScheduler>
<%--BeginHide--%>
<demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
<ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
    EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
<ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
<%--EndHide--%>
