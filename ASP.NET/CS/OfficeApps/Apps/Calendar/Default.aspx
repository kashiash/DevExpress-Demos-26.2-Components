<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Layouts/App.master" Inherits="DevExpress.Web.Demos.Apps_Calendar_Default" Codebehind="Default.aspx.cs" %>
<%@ MasterType TypeName="DevExpress.Web.Demos.Layout_App" %>
<%@ Reference Control="~/UserControls/LoadingContainer.ascx" %>
<asp:Content runat="server" ContentPlaceHolderID="AppStylesPlaceHolder">
    <link rel="stylesheet" type="text/css" href='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Calendar/calendar.css")) %>' />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppScriptsPlaceHolder">
    <script src='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Calendar/Calendar.js")) %>'></script>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppHeaderTitlePlaceHolder">
    <div class="view-visible-interval-wrapper">
        <dx:ASPxViewVisibleInterval ID="ASPxViewVisibleInterval" runat="server" MasterControlID="Scheduler" CssClass="view-visible-interval">
            <OptionsAdaptivity Enabled="true" />
        </dx:ASPxViewVisibleInterval>
    </div>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppLeftPanelContentPlaceholder">
    <div class="date-navigator-wrapper">
        <dx:ASPxDateNavigator runat="server" ID="ASPxDateNavigator1" MasterControlID="Scheduler" Width="100%">
            <Properties ShowWeekNumbers="false" ShowTodayButton="false" EnableYearNavigation="false" FastNavProperties-DisplayMode="Inline">
                <HeaderStyle CssClass="date-navigator-header" />
            </Properties>
        </dx:ASPxDateNavigator>
    </div>
    <dx:ASPxMenu runat="server" Orientation="Vertical" Width="100%" CssClass="view-selector" SelectParentItem="true" AllowSelectItem="true" SelectedIndex="0" ClientInstanceName="mobileViewSelector" SeparatorCssClass="view-selector-separator">
        <ClientSideEvents ItemClick="ControlHandlers.onMobileViewSelector" />
        <ItemStyle CssClass="view-selector-item" />
        <Items>
            <dx:MenuItem Text="Day" Name="Day"></dx:MenuItem>
            <dx:MenuItem Text="Work Week" Name="WorkWeek"></dx:MenuItem>
            <dx:MenuItem Text="Week" Name="FullWeek"></dx:MenuItem>
            <dx:MenuItem Text="Month" Name="Month"></dx:MenuItem>
            <dx:MenuItem Text="Agenda" Name="Agenda"></dx:MenuItem>
        </Items>
    </dx:ASPxMenu>
    <dx:ASPxLabel runat="server" Text="Calendars" CssClass="calendars-title" />
    <dx:ASPxListBox runat="server" ID="CalendarListBox" CssClass="resource-selector" ClientInstanceName="calendarListBox" ValueType="System.Int64" SelectionMode="CheckColumn" Width="100%" Height="300px">
        <CheckBoxUncheckedImage Url="~/Content/Icons/documents/check-unchecked.svg" Width="26" Height="26" />
        <CheckBoxCheckedImage Url="~/Content/Icons/documents/check.svg" Width="26" Height="26" />
        <ItemStyle CssClass="resource-selector-item" SelectedStyle-CssClass="resource-selector-item-selected" />
        <ClientSideEvents SelectedIndexChanged="ControlHandlers.onResourcesListBoxItemClick" />
    </dx:ASPxListBox>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentToolbarPlaceholder">
    <dx:ASPxMenu runat="server" ClientInstanceName="appContentMenu" CssClass="content-menu" AutoPostBack="false" SeparatorCssClass="menu-separator">
        <ClientSideEvents ItemClick="ControlHandlers.onContentMenuItemClick" />
        <ItemStyle CssClass="item">
            <HoverStyle CssClass="item-hover" />
        </ItemStyle>
        <ItemImage Width="20px" Height="20px" />
        <Items>
            <dx:MenuItem Name="new" Text="New Appointment" Image-Url="~/Content/Icons/new-menu.svg" />
            <dx:MenuItem Name="open" Text="Open Appointment" Image-Url="~/Content/Icons/calendar/open-appointment.svg" ClientVisible="false" />
            <dx:MenuItem Name="delete" Text="Delete" Image-Url="~/Content/Icons/mail/del.svg" ClientVisible="false" />
        </Items>
    </dx:ASPxMenu>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentPlaceholder">
    <div class="mobile-date-navigator-wrapper">
        <dx:ASPxDateNavigator runat="server" ID="ASPxDateNavigator2" MasterControlID="Scheduler" Width="100%">
            <Properties ShowWeekNumbers="false" ShowTodayButton="false" EnableYearNavigation="false" FastNavProperties-DisplayMode="Inline">
            </Properties>
        </dx:ASPxDateNavigator>
    </div>
    <dx:ASPxCallbackPanel ID="AppointmentViewCallbackPanel" runat="server" CssClass="mobile-appointment-view-form-wrapper" ClientVisible="false" ClientInstanceName="appointmentViewCallbackPanel" OnCallback="AppointmentViewCallbackPanel_Callback" >
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxFormLayout runat="server" ID="AppointmentViewForm" CssClass="mobile-appointment-view-form">
                    <Items>
                        <dx:LayoutItem ShowCaption="False" FieldName="Subject" CssClass="subject-wrapper">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxLabel runat="server" Text="title" CssClass="subject" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutGroup GroupBoxDecoration="None" CssClass="additional-info">
                            <Items>
                                <dx:LayoutItem Caption="When" FieldName="When">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Where" FieldName="Where">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Label" FieldName="Label">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Reminder" FieldName="Reminder">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Calendar" FieldName="Calendar">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <div class="appointment-edit-form-background" style="display: none">
    </div>
    <div class="scheduler-wrapper">
        <dx:ASPxScheduler runat="server" ID="Scheduler" ClientInstanceName="scheduler" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="ResourceDataSource" GroupType="None" EnablePagingGestures="Auto" CssClass="scheduler" Border-BorderStyle="None" OnInit="Scheduler_Init" OnAfterExecuteCallbackCommand="Scheduler_AfterExecuteCallbackCommand" OnFilterAppointment="Scheduler_FilterAppointment" OnActiveViewChanged="Scheduler_ActiveViewChanged" OnPrepareAppointmentFormPopupContainer="Scheduler_PrepareAppointmentFormPopupContainer"
            OnDateNavigatorQueryActiveViewType="Scheduler_DateNavigatorQueryActiveViewType" OnBeforeExecuteCallbackCommand="Scheduler_BeforeExecuteCallbackCommand">
            <ResourceNavigator EnableIncreaseDecrease="false" Visibility="Never" EnableResourceComboBox="false" />
            <ClientSideEvents ActiveViewChanged="ControlHandlers.onSchedulerActiveViewChanged" EndCallback="ControlHandlers.onSchedulerEndCallback" AppointmentsSelectionChanged="ControlHandlers.onSchedulerAppointmentsSelectionChanged" AppointmentClick="ControlHandlers.onSchedulerAppointmentClick" AppointmentDoubleClick="ControlHandlers.onSchedulerAppointmentDoubleClick" AppointmentDrag="ControlHandlers.onSchedulerAppointmentDrag" AppointmentResize="ControlHandlers.onSchedulerAppointmentResize" AppointmentToolTipShowing="ControlHandlers.onSchedulerAppointmentToolTipShowing"
                AppointmentDeleting="ControlHandlers.onSchedulerAppointmentDeleting" />
            <Views>
                <AgendaView DayCount="30">
                </AgendaView>
                <DayView DayCount="1">
                    <DayViewStyles TimeRulerHoursItem-CssClass="time-ruler-hours-item" />
                </DayView>
                <WorkWeekView>
                    <WorkWeekViewStyles TimeRulerHoursItem-CssClass="time-ruler-hours-item" />
                </WorkWeekView>
                <FullWeekView Enabled="true">
                    <FullWeekViewStyles TimeRulerHoursItem-CssClass="time-ruler-hours-item" />
                </FullWeekView>
                <MonthView Enabled="true">
                </MonthView>
                <WeekView Enabled="false">
                </WeekView>
                <TimelineView Enabled="false"></TimelineView>
            </Views>
            <Storage TimeZoneId="UTC">
                <Appointments ResourceSharing="true">
                    <Mappings AppointmentId="ID" ResourceId="AttendeeIds" Label="CalendarId" Status="Status" Subject="Subject" Location="Location" Start="StartDate" End="EndDate" AllDay="AllDay" Description="Description" RecurrenceInfo="RecurrenceInfo" ReminderInfo="ReminderInfo" Type="EventType" />
                </Appointments>
                <Resources>
                    <Mappings ResourceId="ID" Caption="FullName" />
                </Resources>
            </Storage>
            <OptionsAdaptivity Enabled="true" />
            <OptionsCustomization AllowInplaceEditor="None" />
            <OptionsBehavior ShowViewSelector="true" ShowViewNavigator="true" ShowViewVisibleInterval="true" ShowViewNavigatorGotoDateButton="false" RecurrentAppointmentEditAction="Ask" />
            <OptionsToolTips ShowSelectionToolTip="false" ShowAppointmentToolTip="true" ShowAppointmentDragToolTip="false" />
        </dx:ASPxScheduler>
    </div>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="OfficeApps.Model.OfficeAppsDb" EntitySetName="Appointments"
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="ResourceDataSource" runat="server" ContextTypeName="OfficeApps.Model.OfficeAppsDb" EntitySetName="Contacts" EnableFlattening="false" />
</asp:Content>
