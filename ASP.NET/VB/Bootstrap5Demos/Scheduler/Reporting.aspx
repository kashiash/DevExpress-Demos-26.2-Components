<%@ Page Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Reporting" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Reporting.aspx.vb" %>
<%@ Register Src="~/Scheduler/UserControls/ReportPreview.ascx" TagName="ReportPreview" TagPrefix="demo" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DailyStyle">
        <script runat="server">
            Protected Sub PopupControlDailyStyle_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
                Dim reportPreview = CType(Page.LoadControl("UserControls/ReportPreview.ascx"), ReportPreview)
                reportPreview.Report = CreateDailyStyleReport(SchedulerDailyStyle.ActiveView)
                PopupControlDailyStyle.Controls.Clear()
                PopupControlDailyStyle.Controls.Add(reportPreview)
            End Sub
            Protected Function CreateDailyStyleReport(ByVal view As DevExpress.Web.ASPxScheduler.SchedulerViewBase) As DevExpress.XtraScheduler.Reporting.XtraSchedulerReport
                SchedulerPrintAdapterDailyStyle.TimeInterval = view.GetVisibleIntervals().Interval
                Dim dayView = TryCast(view, DevExpress.Web.ASPxScheduler.DayView)
                If dayView IsNot Nothing Then
                    SchedulerPrintAdapterDailyStyle.WorkTime = dayView.WorkTime
                End If
                Dim report = New DevExpress.Web.Demos.Bootstrap.DailyStyleReport()
                report.SchedulerAdapter = SchedulerPrintAdapterDailyStyle.SchedulerAdapter
                report.PrintAllAppointments = True
                Return report
            End Function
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
            Protected Sub PopupControlWeeklyStyle_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
                Dim reportPreview = CType(Page.LoadControl("UserControls/ReportPreview.ascx"), ReportPreview)
                reportPreview.Report = CreateWeeklyStyleReport(SchedulerWeeklyStyle.ActiveView)
                PopupControlWeeklyStyle.Controls.Clear()
                PopupControlWeeklyStyle.Controls.Add(reportPreview)
            End Sub
            Protected Function CreateWeeklyStyleReport(ByVal view As DevExpress.Web.ASPxScheduler.SchedulerViewBase) As DevExpress.XtraScheduler.Reporting.XtraSchedulerReport
                SchedulerPrintAdapterWeeklyStyle.TimeInterval = view.GetVisibleIntervals().Interval
                Dim report = New WeeklyStyleReport()
                report.SchedulerAdapter = SchedulerPrintAdapterWeeklyStyle.SchedulerAdapter
                Return report
            End Function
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
            Protected Sub PopupControlMonthlyStyle_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
                Dim reportPreview = CType(Page.LoadControl("UserControls/ReportPreview.ascx"), ReportPreview)
                reportPreview.Report = CreateMonthlyStyleReport(SchedulerMonthlyStyle.ActiveView)
                PopupControlMonthlyStyle.Controls.Clear()
                PopupControlMonthlyStyle.Controls.Add(reportPreview)
            End Sub
            Protected Function CreateMonthlyStyleReport(ByVal view As DevExpress.Web.ASPxScheduler.SchedulerViewBase) As DevExpress.XtraScheduler.Reporting.XtraSchedulerReport
                SchedulerPrintAdapterMonthlyStyle.TimeInterval = view.GetVisibleIntervals().Interval
                Dim report = New MonthlyStyleReport()
                report.SchedulerAdapter = SchedulerPrintAdapterMonthlyStyle.SchedulerAdapter
                Return report
            End Function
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