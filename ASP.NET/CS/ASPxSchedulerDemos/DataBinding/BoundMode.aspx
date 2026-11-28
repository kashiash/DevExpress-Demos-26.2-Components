<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DataBinding_BoundMode" Codebehind="BoundMode.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="ResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" /> 
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" GroupType="Resource"
        ResourceDataSourceID="ResourceDataSource" AppointmentDataSourceID="AppointmentDataSource" ActiveViewType="WorkWeek">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <Storage EnableReminders="false">
            <Appointments CommitIdToDataSource="false">               
                <Mappings AppointmentId="ID" End="EndTime" Start="StartTime" Subject="Subject" Description="Description"
                    Location="Location" AllDay="AllDay" Type="EventType" RecurrenceInfo="RecurrenceInfo"
                    ReminderInfo="ReminderInfo" Label="Label" Status="Status" ResourceId="MedicId" />
            </Appointments>
            <Resources>
                <Mappings ResourceId="ID" Caption="DisplayName" />
            </Resources>
        </Storage>
        <Views>
            <DayView ResourcesPerPage="1" ShowWorkTimeOnly="true">
                <WorkTime Start="07:00:00" End="20:00:00" />
            </DayView>
            <WorkWeekView ResourcesPerPage="1" ShowWorkTimeOnly="true">
                <WorkTime Start="07:00:00" End="20:00:00" />
            </WorkWeekView>
            <WeekView Enabled="false"/>
            <MonthView Enabled="false" />
            <TimelineView ResourcesPerPage="1" />
        </Views>
    </dx:ASPxScheduler>
</asp:Content>
