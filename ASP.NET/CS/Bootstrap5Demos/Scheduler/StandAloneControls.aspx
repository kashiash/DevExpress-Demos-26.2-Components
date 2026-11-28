<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_StandAloneControls" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="StandAloneControls.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DateNavigator">
        <%--BeginHide--%>
        <div class="d-xl-flex">
        <%--EndHide--%>
            <dx:BootstrapSchedulerDateNavigator runat="server" ID="ControlDateNavigator" MasterControlID="SchedulerDateNavigator">
                <Properties AppointmentDatesHighlightMode="Labels"></Properties>
                <%--BeginHide--%>
                <CssClasses Control="mr-xl-3 mb-3" />
                <%--EndHide--%>
                <Properties Rows="2" />
            </dx:BootstrapSchedulerDateNavigator>
            <dx:BootstrapScheduler ID="SchedulerDateNavigator" runat="server" ActiveViewType="Day" GroupType="Resource"
                AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" Width="70%">
                <Views>
                    <DayView ResourcesPerPage="1">
                    </DayView>
                </Views>
                <OptionsBehavior ShowViewSelector="false" />
                <OptionsResourceNavigator>
                    <SettingsPager EnableResourceComboBox="false" EnableIncreaseDecrease="false" />
                </OptionsResourceNavigator>
            </dx:BootstrapScheduler>
        <%--BeginHide--%>
        </div>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ResourceNavigator">
        <dx:BootstrapSchedulerResourceNavigator runat="server" ID="ControlResourceNavigator" MasterControlID="SchedulerResourceNavigator">
            <%--BeginHide--%>
            <CssClassesTokens Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapSchedulerResourceNavigator>
        <dx:BootstrapScheduler ID="SchedulerResourceNavigator" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <DayView ResourcesPerPage="3">
                </DayView>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
            <OptionsResourceNavigator Visibility="Never" Mode="Tokens" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ViewNavigator">
        <dx:BootstrapSchedulerViewNavigator runat="server" ID="ControlViewNavigator" MasterControlID="SchedulerViewNavigator">
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapSchedulerViewNavigator>
        <dx:BootstrapScheduler ID="SchedulerViewNavigator" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsViewNavigator ShowTodayButton="true" ShowGotoDateButton="true" />
            <Views>
                <DayView ResourcesPerPage="1">
                </DayView>
            </Views>
            <OptionsBehavior ShowViewSelector="false" ShowViewNavigator="false" />
            <OptionsResourceNavigator>
                <SettingsPager EnableResourceComboBox="false" EnableIncreaseDecrease="false" />
            </OptionsResourceNavigator>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ViewSelector">
        <dx:BootstrapSchedulerViewSelector runat="server" ID="ControlViewSelector" MasterControlID="SchedulerViewSelector">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm w-auto mr-xl-3 mb-3" />
            <%--EndHide--%>
        </dx:BootstrapSchedulerViewSelector>
        <dx:BootstrapScheduler ID="SchedulerViewSelector" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2">
                </DayView>
                <WorkWeekView ResourcesPerPage="1">
                </WorkWeekView>
                <FullWeekView ResourcesPerPage="1" Enabled="true">
                </FullWeekView>
                <WeekView ResourcesPerPage="1">
                </WeekView>
                <MonthView ResourcesPerPage="1">
                </MonthView>
                <TimelineView ResourcesPerPage="2" IntervalCount="5">
                </TimelineView>
                <AgendaView ScrollAreaHeight="600">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
            <OptionsResourceNavigator>
                <SettingsPager EnableResourceComboBox="false" EnableIncreaseDecrease="false" />
            </OptionsResourceNavigator>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
