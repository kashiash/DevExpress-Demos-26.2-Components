<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.StandaloneControls_DateNavigator" Codebehind="DateNavigator.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbAppointmentDatesHighlightMode" runat="server" SelectedIndex="2" ValueType="System.Int32" Caption="Appointment Dates Highlight Mode">
                <ClientSideEvents SelectedIndexChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
                <Items>
                    <dx:ListEditItem Text="None" Value="0" />
                    <dx:ListEditItem Text="Bold" Value="1" />
                    <dx:ListEditItem Text="Labels" Value="2" />
                    <dx:ListEditItem Text="Custom" Value="3" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkShowTodayButton" runat="server" Checked="True" Text="Show Today Button">
                <ClientSideEvents CheckedChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
            </dx:ASPxCheckBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkShowWeekNumbers" runat="server" Checked="True" Text="Show Week Numbers">
                <ClientSideEvents CheckedChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
            </dx:ASPxCheckBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <link href="../Content/StandaloneControls/styles.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript">
        var skipEvent = false;
        function OnDayCellCustomHighlight(s, e) {
            if(e.appointments.length > 0)
                e.htmlElement.className = e.htmlElement.className + " customStyle";
        }
        function OnSelectionChanged(s, e) {
            scheduler.GotoDate(e.selectedDates[0]);
            skipEvent = true;
        }
        function OnSchedulerEndCallback(s, e) {
            if(!skipEvent)
                callbackPanel.PerformCallback();
            skipEvent = false;
        }
    </script>
    <div style="float: left; padding-right: 33px">
        <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" runat="server" ClientInstanceName="callbackPanel">
            <PanelCollection>
                <dx:PanelContent runat="server">
                    <dx:ASPxDateNavigator runat="server" ID="ASPxDateNavigator1" MasterControlID="ASPxSchedulerStorageControl1" SelectedDate="2016, 10, 17" ClientInstanceName="dateNavigator">
                        <ClientSideEvents DayCellCustomHighlight="OnDayCellCustomHighlight" SelectionChanged="OnSelectionChanged" />
                        <Properties Columns="2" DayNameFormat="FirstLetter" />
                    </dx:ASPxDateNavigator>
                    <dx:ASPxSchedulerStorageControl ID="ASPxSchedulerStorageControl1" runat="server" ClientInstanceName="storage" 
                        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
                        <Storage Appointments-AutoRetrieveId="true"></Storage>
                    </dx:ASPxSchedulerStorageControl>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>
    <div class="agenda-demo" style="float: left;">
        <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="400px" ActiveViewType="Agenda" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" 
            ClientInstanceName="scheduler" Start="2016, 10, 17">
            <OptionsBehavior ShowFloatingActionButton="false" />
            <OptionsToolTips ShowAppointmentToolTip="false" />
            <ViewVisibleInterval RenderMode="Text"></ViewVisibleInterval>
            <ClientSideEvents EndCallback="OnSchedulerEndCallback" />
            <Storage Appointments-AutoRetrieveId="true" EnableReminders="false"></Storage>
            <Views>
                <DayView Enabled="false" />
                <WorkWeekView Enabled="false" />
                <WeekView Enabled="false" />
                <MonthView Enabled="false" />
                <TimelineView Enabled="false" />
                <AgendaView Enabled="true" />
            </Views>
            <OptionsBehavior ShowViewSelector="false" ShowViewNavigator="false" ShowViewVisibleInterval="true" />
        </dx:ASPxScheduler>
    </div>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" Where="it.ID < 2" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
