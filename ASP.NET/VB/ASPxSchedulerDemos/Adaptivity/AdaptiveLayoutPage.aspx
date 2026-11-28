<%@ Page Language="vb"  AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ViewTypes_AdaptiveLayoutPage" Codebehind="AdaptiveLayoutPage.aspx.vb" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Adaptive Layout - ASP.NET Scheduler Control</title>
    <style type="text/css">
        body, form
        {
            padding: 0;
            margin: 0;
            overflow: hidden;
        }
    </style>
    <script type="text/javascript">
        function UpdateSchedulerHeight() {
            scheduler.SetHeight(1);
            var containerHeight = ASPxClientUtils.GetDocumentClientHeight();
            if(document.body.scrollHeight > containerHeight)
                containerHeight = document.body.scrollHeight;
            scheduler.SetHeight(containerHeight);
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="100%" ActiveViewType="Agenda" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" 
            ClientInstanceName="scheduler" Start="2016, 10, 17">
            <OptionsView VerticalScrollBarMode="Auto"></OptionsView>
            <OptionsToolTips AppointmentToolTipMode="InfoSheet" />
            <ViewVisibleInterval>
                <OptionsCalendar AppointmentDatesHighlightMode="Labels">
                </OptionsCalendar>
            </ViewVisibleInterval>
            <Views>
                <DayView Enabled="true" />
                <WorkWeekView Enabled="true" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <TimelineView Enabled="true" IntervalCount="10" DisplayedIntervalCount="4">
                    <CellAutoHeightOptions Mode="FitToContent" MinHeight="300" />
                </TimelineView>
                <AgendaView Enabled="true" DayCount="4">
                    <AppointmentDisplayOptions ShowResource="true" />
                </AgendaView>
            </Views>
            <OptionsAdaptivity Enabled="true" />
            <Storage EnableReminders="false"  />
        </dx:ASPxScheduler>
        <script type="text/javascript">
            ASPxClientControl.GetControlCollection().ControlsInitialized.AddHandler(function(s,e){
                UpdateSchedulerHeight();
            });
            ASPxClientControl.GetControlCollection().BrowserWindowResized.AddHandler(function(s,e){
                UpdateSchedulerHeight();
            });
            ASPxClientControl.GetControlCollection().EndCallback.AddHandler(function(s,e){
                UpdateSchedulerHeight();
            });
        </script>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
            EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
        <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" Where="it.ID < 3" EnableFlattening="false" />
    </form>
</body>
</html>