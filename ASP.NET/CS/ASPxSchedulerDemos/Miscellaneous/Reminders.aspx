<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Miscellaneous_Reminders" Codebehind="Reminders.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script type="text/javascript">
        function OnBtnCreateAptClick() {
            scheduler.RaiseCallback("CREATAPTWR|");
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxButton ID="btnCreateApt" runat="server" Text="Create Appointment With Reminder"
                AutoPostBack="false">
                <ClientSideEvents Click="function(s, e) { OnBtnCreateAptClick(); }" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="100%" ActiveViewType="Agenda"
        ClientInstanceName="scheduler" OnBeforeExecuteCallbackCommand="SPxScheduler1_OnBeforeExecuteCallbackCommand">
        <OptionsBehavior ShowFloatingActionButton="false" />
        <Views>
            <DayView ResourcesPerPage="2">
                <DayViewStyles ScrollAreaHeight="400px" />
            </DayView>
            <WorkWeekView ResourcesPerPage="2">
                <TimeRulers>
                    <dx:TimeRuler />
                </TimeRulers>
                <WorkWeekViewStyles ScrollAreaHeight="400px" />
            </WorkWeekView>
            <WeekView ResourcesPerPage="2" Enabled="false">
                <WeekViewStyles>
                    <DateCellBody Height="200px" />
                </WeekViewStyles>
            </WeekView>
            <FullWeekView Enabled="true" ResourcesPerPage="2">
                <FullWeekViewStyles ScrollAreaHeight="400px" />
            </FullWeekView>
            <MonthView ResourcesPerPage="2">
                <MonthViewStyles>
                    <DateCellBody Height="100px" />
                </MonthViewStyles>
            </MonthView>
            <TimelineView ResourcesPerPage="2">
                <TimelineViewStyles>
                    <TimelineCellBody Height="500px" />
                </TimelineViewStyles>
            </TimelineView>
        </Views>
    </dx:ASPxScheduler>
    <demo:DefaultDataSources runat="server" ID="schedulerDataSource" InitAppointments="false" UniqueSessionPrefix="Reminders" />
</asp:Content>
