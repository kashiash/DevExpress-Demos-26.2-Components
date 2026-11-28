<%@ Page Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Templates" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Templates.aspx.vb" %>
<%@ Register Src="~/Scheduler/UserControls/VerticalAppointment.ascx" TagName="VerticalAppointment" TagPrefix="demo" %>
<%@ Register Src="~/Scheduler/UserControls/HorizontalAppointment.ascx" TagName="HorizontalAppointment" TagPrefix="demo" %>
<%@ Register Src="~/Scheduler/UserControls/HorizontalSameDayAppointment.ascx" TagName="HorizontalSameDayAppointment" TagPrefix="demo" %>
<%@ Register Src="~/Scheduler/UserControls/HorizontalAlldayAreaAppointment.ascx" TagName="HorizontalAlldayAreaAppointment" TagPrefix="demo" %>
<%@ Register Src="~/Scheduler/UserControls/ResourceHeader.ascx" TagName="ResourceHeader" TagPrefix="demo" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="AppointmentTemplate">
        <dx:BootstrapScheduler ID="SchedulerAppointmentTemplate" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <OptionsResourceNavigator EnableIncreaseDecrease="false" />
            <Views>
                <DayView ResourcesPerPage="2" DayCount="2">
                    <AppointmentDisplayOptions AppointmentAutoHeight="false" AppointmentHeight="50" />
                    <Templates>
                        <VerticalAppointmentTemplate>
                            <demo:VerticalAppointment runat="server" />
                        </VerticalAppointmentTemplate>
                        <HorizontalAppointmentTemplate>
                            <demo:HorizontalAlldayAreaAppointment ID="HorizontalAppointment2" runat="server" />
                        </HorizontalAppointmentTemplate>
                    </Templates>
                </DayView>
                <WorkWeekView ResourcesPerPage="1">
                    <AppointmentDisplayOptions AppointmentAutoHeight="false" AppointmentHeight="50" />
                    <Templates>
                        <HorizontalAppointmentTemplate>
                            <demo:HorizontalAlldayAreaAppointment ID="HorizontalAppointment1" runat="server" />
                        </HorizontalAppointmentTemplate>
                        <VerticalAppointmentTemplate>
                            <demo:VerticalAppointment runat="server" />
                        </VerticalAppointmentTemplate>
                    </Templates>
                </WorkWeekView>
                <WeekView Enabled="false" />
                <MonthView ResourcesPerPage="1" >
                    <AppointmentDisplayOptions AppointmentAutoHeight="false" AppointmentHeight="120" />
                    <CellAutoHeightOptions Mode="LimitHeight" MinHeight=" 150" MaxHeight="320" />
                    <Templates>
                        <HorizontalAppointmentTemplate>
                            <demo:HorizontalSameDayAppointment runat="server" />
                        </HorizontalAppointmentTemplate>
                        <HorizontalSameDayAppointmentTemplate>
                            <demo:HorizontalSameDayAppointment runat="server" />
                        </HorizontalSameDayAppointmentTemplate>
                    </Templates>
                </MonthView>
                <TimelineView ResourcesPerPage="2" IntervalCount="4">
                    <AppointmentDisplayOptions AppointmentAutoHeight="false" AppointmentHeight="50" />
                    <Templates>
                        <HorizontalAppointmentTemplate>
                            <demo:HorizontalAppointment runat="server" />
                        </HorizontalAppointmentTemplate>
                    </Templates>
                </TimelineView>
                <AgendaView Enabled="false" />
            </Views>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DateHeaderTemplate">
        <script runat="server">
            Public Function GetDateText(ByVal container As DateHeaderTemplateContainer) As String
                Return container.Interval.Start.ToLongDateString()
            End Function
            Function GetJsDate(ByVal [date] As Date) As String
                Return String.Format("new Date({0}, {1}, {2})", [date].Year, [date].Month - 1, [date].Day)
            End Function
            Public Function GetPrevDate(ByVal container As DateHeaderTemplateContainer) As String
                Return GetJsDate(container.Interval.Start.AddDays(-1))
            End Function
            Public Function GetNextDate(ByVal container As DateHeaderTemplateContainer) As String
                Return GetJsDate(container.Interval.Start.AddDays(1))
            End Function
        </script>
        <dx:BootstrapScheduler ID="SchedulerDateHeaderTemplate" runat="server" ActiveViewType="Day" GroupType="Date"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" ClientInstanceName="schedulerDateHeaderTemplate">
            <Views>
                <DayView ResourcesPerPage="4" DayCount="1">
                    <Templates>
                        <DateHeaderTemplate>
                            <div class="btn-group text-white scheduler-date-header">
                                <a class="btn btn-secondary fa fa-arrow-left" href="javascript:;" onclick="schedulerDateHeaderTemplate.GotoDate(<%#GetPrevDate(Container)%>)"></a>
                                <span class="bg-secondary"><%#GetDateText(Container)%></span>
                                <a class="btn btn-secondary fa fa-arrow-right" href="javascript:;" onclick="schedulerDateHeaderTemplate.GotoDate(<%#GetNextDate(Container)%>)"></a>
                            </div>
                        </DateHeaderTemplate>
                    </Templates>
                </DayView>
                <%--BeginCollapse--%>
                <WorkWeekView Enabled="False" />
                <WeekView Enabled="False" />
                <MonthView Enabled="False" />
                <TimelineView Enabled="False" />
                <AgendaView Enabled="False" />
                <%--EndCollapse--%>
            </Views>
            <OptionsBehavior ShowViewSelector="False" ShowViewNavigator="false" ShowViewVisibleInterval="false" />
            <OptionsResourceNavigator Visibility="Never" />
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ResourceHeaderTemplate">
        <dx:BootstrapScheduler ID="SchedulerResourceHeaderTemplate" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="2" DayCount="2" ScrollAreaHeight="400" />
                <WorkWeekView ResourcesPerPage="2" ScrollAreaHeight="400" />
                <MonthView ResourcesPerPage="1" />
                <TimelineView ResourcesPerPage="2" />
                <AgendaView Enabled="false" />
                <%--EndCollapse--%>
            </Views>
            <Templates>
                <HorizontalResourceHeaderTemplate>
                    <demo:ResourceHeader runat="server" />
                </HorizontalResourceHeaderTemplate>
                <VerticalResourceHeaderTemplate>
                    <demo:ResourceHeader runat="server" />
                </VerticalResourceHeaderTemplate>
            </Templates>
        </dx:BootstrapScheduler>
    </demo:BootstrapDemoItem>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>