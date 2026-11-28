<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Overview" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <dx:BootstrapScheduler ID="SchedulerOverview" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <CssClasses Control="overview-scheduler" />
            <Views>
                <DayView ResourcesPerPage="3">
                </DayView>
                <WorkWeekView ResourcesPerPage="2">
                </WorkWeekView>
                <FullWeekView ResourcesPerPage="2" Enabled="true">
                </FullWeekView>
                <WeekView ResourcesPerPage="2">
                </WeekView>
                <MonthView ResourcesPerPage="1">
                </MonthView>
                <TimelineView ResourcesPerPage="2" IntervalCount="5">
                </TimelineView>
                <AgendaView ScrollAreaHeight="600">
                    <AppointmentDisplayOptions ShowResource="true" /> 
                </AgendaView>
            </Views>
        </dx:BootstrapScheduler>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
            EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
        <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
