<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Grouping" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Grouping.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="GroupByDate">
        <dx:BootstrapScheduler ID="SchedulerGroupByDate" runat="server" ActiveViewType="WorkWeek" 
            GroupType="Date" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2">
                </DayView>
                <WorkWeekView ResourcesPerPage="2">
                </WorkWeekView>
                <WeekView Enabled="false" />
                <MonthView ResourcesPerPage="2" ShowWeekend="false">
                    <AppointmentDisplayOptions StartTimeVisibility="Never" EndTimeVisibility="Never" StatusDisplayType="Bounds" ShowRecurrence="true"/>
                </MonthView>
                <TimelineView ResourcesPerPage="2" IntervalCount="5">
                    <CellAutoHeightOptions Mode="FitToContent" />
                </TimelineView>
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="GroupByResource">
        <dx:BootstrapScheduler ID="SchedulerGroupByResource" runat="server" ActiveViewType="WorkWeek"
            GroupType="Resource" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2">
                </DayView>
                <WorkWeekView ResourcesPerPage="2">
                </WorkWeekView>
                <WeekView Enabled="false" />
                <MonthView ResourcesPerPage="2" ShowWeekend="false">
                    <AppointmentDisplayOptions StartTimeVisibility="Never" EndTimeVisibility="Never" StatusDisplayType="Bounds" ShowRecurrence="true"/>
                </MonthView>
                <TimelineView ResourcesPerPage="2" IntervalCount="5">
                    <CellAutoHeightOptions Mode="FitToContent" />
                </TimelineView>
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NoGrouping">
        <dx:BootstrapScheduler ID="SchedulerNoGrouping" runat="server" ActiveViewType="WorkWeek"
            GroupType="None" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <%--BeginCollapse--%>
                <DayView DayCount="2">
                </DayView>
                <WorkWeekView>
                </WorkWeekView>
                <WeekView Enabled="false" />
                <MonthView ShowWeekend="false">
                    <AppointmentDisplayOptions StartTimeVisibility="Never" EndTimeVisibility="Never" StatusDisplayType="Bounds" ShowRecurrence="true"/>
                </MonthView>
                <TimelineView IntervalCount="5">
                    <CssClasses TimelineCellBody="ctrl-fixed-height-lg"  />
                    <CellAutoHeightOptions Mode="None" />
                </TimelineView>
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
