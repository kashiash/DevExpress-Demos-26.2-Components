<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Miscellaneous_TimeZones" Codebehind="TimeZones.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <div style="padding-bottom: 10px;">
                <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text="Choose the Client Time Zone:" />
            </div>
            <dx:ASPxTimeZoneEdit ID="timeZoneEdit1" runat="server" MasterControlID="ASPxScheduler1" Width="350px" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" ClientInstanceName="ASPxClientScheduler1" runat="server" Width="100%" ActiveViewType="Workweek" GroupType="Resource"
        OnAfterExecuteCallbackCommand="ASPxScheduler1_AfterExecuteCallbackCommand" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <Views>
            <DayView ResourcesPerPage="1">
                <TimeRulers>
                    <dx:TimeRuler TimeZoneId="Greenwich Standard Time" Caption="Greenwich" ShowMinutes="True" />
                    <dx:TimeRuler Caption="Server" ShowMinutes="True" />
                    <dx:TimeRuler ShowMinutes="True" />
                </TimeRulers>
            </DayView>
            <WorkWeekView ResourcesPerPage="1">
                <TimeRulers>
                    <dx:TimeRuler TimeZoneId="Greenwich Standard Time" Caption="Greenwich" ShowMinutes="True" />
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
                <MonthViewStyles>
                    <DateCellBody Height="100px" />
                </MonthViewStyles>
            </MonthView>
            <TimelineView ResourcesPerPage="1">
                <Scales>
                    <dx:TimeScaleMonth />
                    <dx:TimeScaleDay />
                </Scales>
                <TimelineViewStyles>
                    <TimelineCellBody Height="300px" />
                </TimelineViewStyles>
            </TimelineView>
            <AgendaView Enabled="false" />
        </Views>
        <Storage EnableReminders="false" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
