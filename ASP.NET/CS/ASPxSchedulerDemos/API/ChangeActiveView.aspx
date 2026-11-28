<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ClientSide_ChangeActiveView" Codebehind="ChangeActiveView.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script type="text/javascript">
        function OnActiveViewChanging(args) {
            var answer = confirm('Do you want to switch the current view from ' + args.oldView + ' to ' + args.newView + '?');
            if(!answer) {
                args.cancel = true;
                clientViewsCombo.SetValue(args.oldView);
            }
        }
        function OnActiveViewChanged() {
            var currType = ASPxClientScheduler1.GetActiveViewType();
            clientViewsCombo.SetValue(currType);
        }
        function OnSelectViewType(viewType) {
            var newType = clientViewsCombo.GetSelectedItem().value;
            ASPxClientScheduler1.SetActiveViewType(newType);
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbActiveView" ClientInstanceName="clientViewsCombo" runat="server" Caption="View Type"
                SelectedIndex="0" ValueType="System.String" >
                <ClientSideEvents SelectedIndexChanged="function(s, e) { OnSelectViewType(s); }" />
                <Items>
                    <dx:ListEditItem Text="Day View" Value="Day" />
                    <dx:ListEditItem Text="Week View" Value="Week" />
                    <dx:ListEditItem Text="Work Week View" Value="WorkWeek" />
                    <dx:ListEditItem Text="Month View" Value="Month" />
                    <dx:ListEditItem Text="Timeline View" Value="Timeline" />
                    <dx:ListEditItem Text="Agenda View" Value="Agenda" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" GroupType="Resource" ActiveViewType="FullWeek"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" ClientInstanceName="ASPxClientScheduler1">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <Views>
            <DayView ResourcesPerPage="3" />
            <WorkWeekView ResourcesPerPage="2" />
            <WeekView Enabled="false">
                <WeekViewStyles>
                    <DateCellBody Height="200px" />
                </WeekViewStyles>
            </WeekView>
            <FullWeekView Enabled="true" ResourcesPerPage="2" />
            <MonthView ResourcesPerPage="1">
                <MonthViewStyles>
                    <DateCellBody Height="100px" />
                </MonthViewStyles>
            </MonthView>
            <TimelineView ResourcesPerPage="2">
                <TimelineViewStyles>
                    <TimelineCellBody Height="200px" />
                </TimelineViewStyles>
            </TimelineView>
        </Views>
        <ClientSideEvents ActiveViewChanged="function(s, e) { OnActiveViewChanged(); }" ActiveViewChanging="function(s, e) { OnActiveViewChanging(e); }" />
        <Storage EnableReminders="False" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
