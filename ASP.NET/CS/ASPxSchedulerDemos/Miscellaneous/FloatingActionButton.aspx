<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Miscellaneous_FloatingActionButton" Codebehind="FloatingActionButton.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <%--start highlighted block--%>
    <link href="../Content/FAB/styles.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript">
        function OnInit(s, e) {
            ASPxClientUtils.AttachEventToElement(s.GetMainElement(), "click", OnMainElementClick);
        }
        function OnCellClick(s, e) {
            SwitchToTimeCellContext();
        }
        function OnSelectionChanged(s, e) {
            SwitchToTimeCellContext();
        }
        function SwitchToTimeCellContext() {
            ClearTimeRulerSelection();
        }
        function OnMainElementClick(e) {
            if(IsTimeRulerCell(e)) {
                $(DemoScheduler.GetMainElement()).addClass('timeRulerSelected');
                DemoScheduler.GetFloatingActionButton().SetActionContext("Scale", true);
            }
        }
        function IsTimeRulerCell(e) {
            return /timeRulerHour|timeRulerMinute/.test(e.srcElement.className); 
        }
        function ClearTimeRulerSelection(s, e) {
            $(DemoScheduler.GetMainElement()).removeClass('timeRulerSelected');
        }
        function OnActionItemClick(s, e) {
            if(/Scale/i.test(e.actionName)) {
                DemoScheduler.PerformCallback(e.actionName);
            }
        }
    </script>
    <%--end highlighted block--%>
    <dx:ASPxScheduler ID="DemoScheduler" runat="server" Width="100%" ClientInstanceName="DemoScheduler" ActiveViewType="FullWeek" GroupType="Resource"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" OnCustomCallback="DemoScheduler_CustomCallback">
        <ClientSideEvents
            SelectionChanged="OnSelectionChanged"
            CellClick="OnCellClick"
            Init="OnInit"
        />
        <OptionsToolTips ShowAppointmentToolTip="false" />
        <FloatingActionButton>
            <ClientSideEvents ActionItemClick="OnActionItemClick" />
            <Items>
                <dx:FABCreateAppointmentActionGroup></dx:FABCreateAppointmentActionGroup>
                <dx:FABEditAppointmentActionGroup></dx:FABEditAppointmentActionGroup>
                <dx:FABActionGroup ContextName="Scale">
                    <ExpandImage Url="../Content/FAB/TimeRulerContext.svg" Width="24px" Height="24px"></ExpandImage>
                    <Items>
                        <dx:FABActionItem ActionName="Scale15Minutes">
                            <Image Url="../Content/FAB/15m.svg" Width="32px" Height="32px"></Image>
                        </dx:FABActionItem>
                        <dx:FABActionItem ActionName="Scale30Minutes">
                            <Image Url="../Content/FAB/30m.svg" Width="32px" Height="32px"></Image>
                        </dx:FABActionItem>
                        <dx:FABActionItem ActionName="Scale1Hour">
                            <Image Url="../Content/FAB/1h.svg" Width="32px" Height="32px"></Image>
                        </dx:FABActionItem>
                    </Items>
                </dx:FABActionGroup>
            </Items>
        </FloatingActionButton>
        <Views>
            <DayView ResourcesPerPage="3">
                <VisibleTime Start="08:00" End="19:00" />
                <DayViewStyles>
                    <TimeRulerHoursItem CssClass="timeRulerHour" />
                    <TimeRulerMinuteItem CssClass="timeRulerMinute" />
                </DayViewStyles>
            </DayView>
            <WorkWeekView Enabled="false">
            </WorkWeekView>
            <FullWeekView Enabled="true" ResourcesPerPage="1">
                <VisibleTime Start="08:00" End="19:00" />
                <FullWeekViewStyles>
                    <TimeRulerHoursItem CssClass="timeRulerHour" />
                    <TimeRulerMinuteItem CssClass="timeRulerMinute" />
                </FullWeekViewStyles>
            </FullWeekView>
            <WeekView Enabled="false" />
            <MonthView Enabled="false" />
            <TimelineView ResourcesPerPage="2" DisplayedIntervalCount="5" />
            <AgendaView DayCount="7">
                <AgendaViewStyles ScrollAreaHeight="550px"></AgendaViewStyles>
            </AgendaView>
        </Views>
        <Storage EnableReminders="false" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
