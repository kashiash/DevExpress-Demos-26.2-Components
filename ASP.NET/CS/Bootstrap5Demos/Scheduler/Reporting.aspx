<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Reporting" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Reporting.aspx.cs" %>
<%@ Register Src="~/Scheduler/UserControls/ReportPreview.ascx" TagName="ReportPreview" TagPrefix="demo" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DailyStyle">
        <script runat="server">
            protected void PopupControlDailyStyle_Callback(object sender, CallbackEventArgsBase e) {
                var reportPreview = (ReportPreview)Page.LoadControl("UserControls/ReportPreview.ascx");
                reportPreview.Report = CreateDailyStyleReport(SchedulerDailyStyle.ActiveView);
                PopupControlDailyStyle.Controls.Clear();
                PopupControlDailyStyle.Controls.Add(reportPreview);
            }
            protected DevExpress.XtraScheduler.Reporting.XtraSchedulerReport CreateDailyStyleReport(DevExpress.Web.ASPxScheduler.SchedulerViewBase view) {
                SchedulerPrintAdapterDailyStyle.TimeInterval = view.GetVisibleIntervals().Interval;
                var dayView = view as DevExpress.Web.ASPxScheduler.DayView;
                if(dayView != null)
                    SchedulerPrintAdapterDailyStyle.WorkTime = dayView.WorkTime;
                var report = new DevExpress.Web.Demos.Bootstrap.DailyStyleReport();
                report.SchedulerAdapter = SchedulerPrintAdapterDailyStyle.SchedulerAdapter;
                report.PrintAllAppointments = true;
                return report;
            }
        </script>
        <dx:BootstrapButton ID="ButtonDailyStyle" runat="server" Text="Show report" AutoPostBack="False">
            <ClientSideEvents Click="function(s, e) {
                popupControlDailyStyle.Show(); 
                popupControlDailyStyle.PerformCallback(); 
            }" />
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapButton>
        <dx:BootstrapScheduler ID="SchedulerDailyStyle" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource"> 
            <OptionsAppearance UseResourceColorSchemas="true" DefaultAppointmentColorsMode="Internal"></OptionsAppearance>
            <OptionsResourceNavigator>
                <SettingsPager EnableIncreaseDecrease="false" />
            </OptionsResourceNavigator>
            <Views>
                <%--BeginCollapse--%>
                <DayView DayCount="2" ResourcesPerPage="2">
                </DayView>
                <WorkWeekView ResourcesPerPage="1">
                </WorkWeekView>
                <WeekView Enabled="true" ResourcesPerPage="1">
                </WeekView>
                <MonthView Enabled="true" ResourcesPerPage="1">
                </MonthView>
                <TimelineView Enabled="false">
                </TimelineView>
                <AgendaView Enabled="false">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
         <dx:BootstrapPopupControl ID="PopupControlDailyStyle" runat="server" ClientInstanceName="popupControlDailyStyle" 
            HeaderText="Print Preview" OnCallback="PopupControlDailyStyle_Callback">
            <SettingsBootstrap Sizing="Large" />
            <SettingsAdaptivity Mode="Always" />
            <ContentCollection>
                <dx:ContentControl runat="server">
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <dx:ASPxSchedulerControlPrintAdapter ID="SchedulerPrintAdapterDailyStyle" runat="server" ClientIDMode="AutoID" 
            SchedulerControlID="SchedulerDailyStyle">
        </dx:ASPxSchedulerControlPrintAdapter>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WeeklyStyle">
        <script runat="server">
            protected void PopupControlWeeklyStyle_Callback(object sender, CallbackEventArgsBase e) {
                var reportPreview = (ReportPreview)Page.LoadControl("UserControls/ReportPreview.ascx");
                reportPreview.Report = CreateWeeklyStyleReport(SchedulerWeeklyStyle.ActiveView);
                PopupControlWeeklyStyle.Controls.Clear();
                PopupControlWeeklyStyle.Controls.Add(reportPreview);
            }
            protected DevExpress.XtraScheduler.Reporting.XtraSchedulerReport CreateWeeklyStyleReport(DevExpress.Web.ASPxScheduler.SchedulerViewBase view) {
                SchedulerPrintAdapterWeeklyStyle.TimeInterval = view.GetVisibleIntervals().Interval;
                var report = new WeeklyStyleReport();
                report.SchedulerAdapter = SchedulerPrintAdapterWeeklyStyle.SchedulerAdapter;
                return report;
            }
        </script>
        <dx:BootstrapButton ID="ButtonWeeklyStyle" runat="server" Text="Show report" AutoPostBack="False">
            <ClientSideEvents Click="function(s, e) {
                popupControlWeeklyStyle.Show(); 
                popupControlWeeklyStyle.PerformCallback(); 
            }" />
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapButton>
        <dx:BootstrapScheduler ID="SchedulerWeeklyStyle" runat="server" ActiveViewType="Week" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource"> 
            <OptionsAppearance UseResourceColorSchemas="true" DefaultAppointmentColorsMode="Internal"></OptionsAppearance>
            <OptionsResourceNavigator>
                <SettingsPager EnableIncreaseDecrease="false" />
            </OptionsResourceNavigator>
            <Views>
                <%--BeginCollapse--%>
                <DayView Enabled="false">
                </DayView>
                <WorkWeekView Enabled="false">
                </WorkWeekView>
                <WeekView Enabled="true" ResourcesPerPage="1">
                </WeekView>
                <MonthView Enabled="true" ResourcesPerPage="1">
                </MonthView>
                <TimelineView Enabled="false">
                </TimelineView>
                <AgendaView Enabled="false">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
         <dx:BootstrapPopupControl ID="PopupControlWeeklyStyle" runat="server" ClientInstanceName="popupControlWeeklyStyle" 
            HeaderText="Print Preview" OnCallback="PopupControlWeeklyStyle_Callback">
            <SettingsBootstrap Sizing="Large" />
            <SettingsAdaptivity Mode="Always" />
            <ContentCollection>
                <dx:ContentControl runat="server">
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <dx:ASPxSchedulerControlPrintAdapter ID="SchedulerPrintAdapterWeeklyStyle" runat="server" ClientIDMode="AutoID" 
            SchedulerControlID="SchedulerWeeklyStyle">
        </dx:ASPxSchedulerControlPrintAdapter>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MonthlyStyle">
        <script runat="server">
            protected void PopupControlMonthlyStyle_Callback(object sender, CallbackEventArgsBase e) {
                var reportPreview = (ReportPreview)Page.LoadControl("UserControls/ReportPreview.ascx");
                reportPreview.Report = CreateMonthlyStyleReport(SchedulerMonthlyStyle.ActiveView);
                PopupControlMonthlyStyle.Controls.Clear();
                PopupControlMonthlyStyle.Controls.Add(reportPreview);
            }
            protected DevExpress.XtraScheduler.Reporting.XtraSchedulerReport CreateMonthlyStyleReport(DevExpress.Web.ASPxScheduler.SchedulerViewBase view) {
                SchedulerPrintAdapterMonthlyStyle.TimeInterval = view.GetVisibleIntervals().Interval;
                var report = new MonthlyStyleReport();
                report.SchedulerAdapter = SchedulerPrintAdapterMonthlyStyle.SchedulerAdapter;
                return report;
            }
        </script>
        <dx:BootstrapButton ID="ButtonMonthlyStyle" runat="server" Text="Show report" AutoPostBack="False">
            <ClientSideEvents Click="function(s, e) {
                popupControlMonthlyStyle.Show(); 
                popupControlMonthlyStyle.PerformCallback(); 
            }" />
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapButton>
        <dx:BootstrapScheduler ID="SchedulerMonthlyStyle" runat="server" ActiveViewType="Month" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource"> 
            <OptionsAppearance UseResourceColorSchemas="true" DefaultAppointmentColorsMode="Internal"></OptionsAppearance>
            <OptionsResourceNavigator>
                <SettingsPager EnableIncreaseDecrease="false" />
            </OptionsResourceNavigator>
            <OptionsBehavior ShowViewSelector="false" />
            <Views>
                <%--BeginCollapse--%>
                <DayView Enabled="false">
                </DayView>
                <WorkWeekView Enabled="false">
                </WorkWeekView>
                <WeekView Enabled="false">
                </WeekView>
                <MonthView Enabled="true" ResourcesPerPage="1">
                </MonthView>
                <TimelineView Enabled="false">
                </TimelineView>
                <AgendaView Enabled="false">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
         <dx:BootstrapPopupControl ID="PopupControlMonthlyStyle" runat="server" ClientInstanceName="popupControlMonthlyStyle" 
            HeaderText="Print Preview" OnCallback="PopupControlMonthlyStyle_Callback">
            <SettingsBootstrap Sizing="Large" />
            <SettingsAdaptivity Mode="Always" />
            <ContentCollection>
                <dx:ContentControl runat="server">
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <dx:ASPxSchedulerControlPrintAdapter ID="SchedulerPrintAdapterMonthlyStyle" runat="server" ClientIDMode="AutoID" 
            SchedulerControlID="SchedulerMonthlyStyle">
        </dx:ASPxSchedulerControlPrintAdapter>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
