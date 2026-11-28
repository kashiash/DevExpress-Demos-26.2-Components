<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Templates_TimeRulerHeaderTemplate" Codebehind="TimeRulerHeaderTemplate.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos.ASPxScheduler" TagPrefix="demo" Assembly="ASPxSchedulerDemos" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <script type="text/javascript" src="../Templates/ASPxTimeZoneEditEx.js"></script>
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" ActiveViewType="Day" GroupType="Date"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource"
        ClientInstanceName="ASPxClientScheduler1" OnBeforeExecuteCallbackCommand="ASPxScheduler1_BeforeExecuteCallbackCommand">
        <Views>
            <DayView ResourcesPerPage="2" DayCount="3">
                <TimeRulers>
                    <dx:TimeRuler TimeZoneId="Greenwich" />
                    <dx:TimeRuler ShowMinutes="True" />
                </TimeRulers>
                <DayViewStyles>
                    <TimeRulerHoursItem Width="90px" />
                    <LeftTopCorner>
                        <Paddings Padding="2px" />
                    </LeftTopCorner>
                </DayViewStyles>
                <Templates>
                    <TimeRulerHeaderTemplate>
                        <demo:ASPxTimeZoneEditEx runat="server" MasterControlID="ASPxScheduler1" TimeRuler='<%# Container.TimerRuler %>'
                            Width="100%" />
                    </TimeRulerHeaderTemplate>
                </Templates>
            </DayView>
            <WorkWeekView Enabled="False" />
            <WeekView Enabled="False" />
            <MonthView Enabled="False" />
            <TimelineView Enabled="False" />
            <AgendaView Enabled="False" />
        </Views>
        <OptionsBehavior ShowViewSelector="False" />
        <Storage EnableReminders="false" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
