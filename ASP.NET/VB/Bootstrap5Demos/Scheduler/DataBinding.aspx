<%@ Page Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_DataBinding" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="DataBinding.aspx.vb" %>
<%@ Register assembly="DevExpress.Web.ASPxScheduler.v26.2" namespace="DevExpress.Web.ASPxScheduler" tagprefix="dxwschs" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="AppointmentsDataBinding">
        <dx:BootstrapScheduler ID="SchedulerAppointmentsDataBinding" runat="server" ActiveViewType="Day"
            AppointmentDataSourceID="AppointmentDataBindingDataSource" Start="10.10.2016">
            <Storage>
                <Appointments AutoRetrieveId="true">
                    <Mappings AppointmentId = "ID" Start = "StartTime" End = "EndTime" Subject = "Subject"
                        Description = "Description" Location = "Location" AllDay = "AllDay" />
                </Appointments>
            </Storage>
            <%--BeginCollapse--%>
            <Views>
                <DayView DayCount="3" ShowWorkTimeOnly="true">
                    <AppointmentDisplayOptions StatusDisplayType="Never" />
                    <WorkTime Start="8:00" End="19:00" />
                </DayView>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
            <%--EndCollapse--%>
        </dx:BootstrapScheduler>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataBindingDataSource" DataSourceID="efAppointmentDataBindingDataSource" IsSiteMode="True">
        </demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentDataBindingDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            EntitySetName="MedicalAppointments" EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false"
            Where="it.MedicId == @medicId">
            <WhereParameters>
                <asp:Parameter Name="medicId" Type="Int16" DefaultValue="1" />
            </WhereParameters>
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="StatusesAndLabels">
        <dx:BootstrapScheduler ID="SchedulerStatusesAndLabels" runat="server" ActiveViewType="Day"
            AppointmentDataSourceID="AppointmentStatusesAndLabelsDataSource" Start="10.10.2016">
            <Storage>
                <Appointments AutoRetrieveId="true">
                    <Mappings AppointmentId = "ID" Start = "StartTime" End = "EndTime" Subject = "Subject"
                        Description = "Description" Location = "Location" AllDay = "AllDay"
                        Label = "Label" Status = "Status"/>
                    <Labels>
                        <dx:BootstrapAppointmentLabel Text="None"
                            BackgroundCssClass="bg-light" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Routine"
                            BackgroundCssClass="bg-primary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Follow-Up"
                            BackgroundCssClass="bg-success" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Urgent"
                            BackgroundCssClass="bg-danger" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Lab Testing"
                            BackgroundCssClass="bg-warning" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Service"
                            BackgroundCssClass="bg-secondary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                    </Labels>
                    <Statuses>
                        <dx:BootstrapAppointmentStatus Text="NotSet"
                            Type="Custom" CssClass="bg-white"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Confirmed"
                            Type="Custom" CssClass="bg-success"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Awaiting Confirmation"
                            Type="Custom" CssClass="bg-danger"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Cancelled"
                            Type="Custom" CssClass="bg-secondary"></dx:BootstrapAppointmentStatus>
                    </Statuses>
                </Appointments>
            </Storage>
            <%--BeginCollapse--%>
            <Views>
                <DayView DayCount="3" ShowWorkTimeOnly="true">
                    <WorkTime Start="8:00" End="19:00" />
                </DayView>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
            <%--EndCollapse--%>
        </dx:BootstrapScheduler>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentStatusesAndLabelsDataSource" DataSourceID="efAppointmentStatusesAndLabelsDataSource" IsSiteMode="True">
        </demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentStatusesAndLabelsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            EntitySetName="MedicalAppointments" EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false"
            Where="it.MedicId == @medicId">
            <WhereParameters>
                <asp:Parameter Name="medicId" Type="Int16" DefaultValue="1" />
            </WhereParameters>
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RecurenceInfo">
        <dx:BootstrapScheduler ID="SchedulerRecurenceInfo" runat="server" ActiveViewType="Day"
            AppointmentDataSourceID="AppointmentSchedulerRecurenceInfoDataSource" Start="10.10.2016">
            <Storage>
                <Appointments AutoRetrieveId="true">
                    <Mappings AppointmentId = "ID" Start = "StartTime" End = "EndTime" Subject = "Subject"
                        Description = "Description" Location = "Location" AllDay = "AllDay"
                        Type = "EventType" RecurrenceInfo = "RecurrenceInfo"
                        Label = "Label" Status = "Status" />
                    <%--BeginCollapse--%>
                    <Labels>
                        <dx:BootstrapAppointmentLabel Text="None"
                            BackgroundCssClass="bg-light" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Routine"
                            BackgroundCssClass="bg-primary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Follow-Up"
                            BackgroundCssClass="bg-success" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Urgent"
                            BackgroundCssClass="bg-danger" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Lab Testing"
                            BackgroundCssClass="bg-warning" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Service"
                            BackgroundCssClass="bg-secondary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                    </Labels>
                    <Statuses>
                        <dx:BootstrapAppointmentStatus Text="NotSet"
                            Type="Custom" CssClass="bg-white"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Confirmed"
                            Type="Custom" CssClass="bg-success"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Awaiting Confirmation"
                            Type="Custom" CssClass="bg-danger"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Cancelled"
                            Type="Custom" CssClass="bg-secondary"></dx:BootstrapAppointmentStatus>
                    </Statuses>
                    <%--EndCollapse--%>
                </Appointments>
            </Storage>
            <%--BeginCollapse--%>
            <Views>
                <DayView DayCount="3" ShowWorkTimeOnly="true">
                    <WorkTime Start="8:00" End="19:00" />
                </DayView>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
            <%--EndCollapse--%>
        </dx:BootstrapScheduler>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentSchedulerRecurenceInfoDataSource" DataSourceID="efAppointmentSchedulerRecurenceInfoDataSource" IsSiteMode="True">
        </demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentSchedulerRecurenceInfoDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            EntitySetName="MedicalAppointments" EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false"
            Where="it.MedicId == @medicId">
            <WhereParameters>
                <asp:Parameter Name="medicId" Type="Int16" DefaultValue="1" />
            </WhereParameters>
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ResourcesDataBinding">
        <dx:BootstrapScheduler ID="SchedulerResourcesDataBinding" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentResourcesDataBindingDataSource" ResourceDataSourceID="efResourcesDataBindingDataSource" Start="10.10.2016">
            <Storage>
                <Appointments AutoRetrieveId="true">
                    <Mappings AppointmentId = "ID" Start = "StartTime" End = "EndTime" Subject = "Subject"
                        Description = "Description" Location = "Location" AllDay = "AllDay"
                        Type = "EventType" RecurrenceInfo = "RecurrenceInfo" Label = "Label" Status = "Status" ResourceId = "MedicId" />
                    <%--BeginCollapse--%>
                    <Labels>
                        <dx:BootstrapAppointmentLabel Text="None"
                            BackgroundCssClass="bg-light" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Routine"
                            BackgroundCssClass="bg-primary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Follow-Up"
                            BackgroundCssClass="bg-success" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Urgent"
                            BackgroundCssClass="bg-danger" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Lab Testing"
                            BackgroundCssClass="bg-warning" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Service"
                            BackgroundCssClass="bg-secondary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                    </Labels>
                    <Statuses>
                        <dx:BootstrapAppointmentStatus Text="NotSet"
                            Type="Custom" CssClass="bg-white"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Confirmed"
                            Type="Custom" CssClass="bg-success"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Awaiting Confirmation"
                            Type="Custom" CssClass="bg-danger"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Cancelled"
                            Type="Custom" CssClass="bg-secondary"></dx:BootstrapAppointmentStatus>
                    </Statuses>
                    <%--EndCollapse--%>
                </Appointments>
                <Resources>
                    <Mappings ResourceId = "ID" Caption = "DisplayName" />
                </Resources>
            </Storage>
            <%--BeginCollapse--%>
            <Views>
                <DayView DayCount="2" ResourcesPerPage="2" ShowWorkTimeOnly="true">
                    <WorkTime Start="8:00" End="19:00" />
                </DayView>
            </Views>
            <OptionsBehavior ShowViewSelector="false" />
            <%--EndCollapse--%>
        </dx:BootstrapScheduler>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentResourcesDataBindingDataSource" DataSourceID="efAppointmentResourcesDataBindingDataSource" IsSiteMode="True">
        </demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentResourcesDataBindingDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            EntitySetName="MedicalAppointments" EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
        <ef:EntityDataSource ID="efResourcesDataBindingDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            EntitySetName="Medics" EnableFlattening="false" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="FetchAppointments">
        <script runat="server">
            Protected Sub SchedulerFetchAppointments_FetchAppointments(ByVal sender As Object, ByVal e As DevExpress.XtraScheduler.FetchAppointmentsEventArgs)
                efAppointmentFetchAppointmentsDataSource.WhereParameters("startTime").DefaultValue = e.Interval.Start.ToString()
                efAppointmentFetchAppointmentsDataSource.WhereParameters("endTime").DefaultValue = e.Interval.End.ToString()
                e.ForceReloadAppointments = True
            End Sub
        </script>
        <dx:BootstrapScheduler ID="SchedulerFetchAppointments" runat="server" ActiveViewType="Day" GroupType="Resource"
            AppointmentDataSourceID="AppointmentFetchAppointmentsDataSource" ResourceDataSourceID="efResourceFetchAppointmentsDataSource" Start="10.10.2016"
            OnFetchAppointments="SchedulerFetchAppointments_FetchAppointments">
            <Storage>
                <%--BeginCollapse--%>
                <Appointments AutoRetrieveId="true">
                    <Mappings AppointmentId = "ID" Start = "StartTime" End = "EndTime" Subject = "Subject"
                        Description = "Description" Location = "Location" AllDay = "AllDay" Type = "EventType"
                        RecurrenceInfo = "RecurrenceInfo" Label = "Label" Status = "Status" ResourceId = "MedicId" />
                    <Labels>
                        <dx:BootstrapAppointmentLabel Text="None"
                            BackgroundCssClass="bg-light" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Routine"
                            BackgroundCssClass="bg-primary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Follow-Up"
                            BackgroundCssClass="bg-success" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Urgent"
                            BackgroundCssClass="bg-danger" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Lab Testing"
                            BackgroundCssClass="bg-warning" TextCssClass="text-dark"></dx:BootstrapAppointmentLabel>
                        <dx:BootstrapAppointmentLabel Text="Service"
                            BackgroundCssClass="bg-secondary" TextCssClass="text-white"></dx:BootstrapAppointmentLabel>
                    </Labels>
                    <Statuses>
                        <dx:BootstrapAppointmentStatus Text="NotSet"
                            Type="Custom" CssClass="bg-white"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Confirmed"
                            Type="Custom" CssClass="bg-success"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Awaiting Confirmation"
                            Type="Custom" CssClass="bg-danger"></dx:BootstrapAppointmentStatus>
                        <dx:BootstrapAppointmentStatus Text="Cancelled"
                            Type="Custom" CssClass="bg-secondary"></dx:BootstrapAppointmentStatus>
                    </Statuses>
                </Appointments>
                <Resources>
                    <Mappings ResourceId = "ID" Caption = "DisplayName" />
                </Resources>
                <%--EndCollapse--%>
            </Storage>
            <Views>
                <%--BeginCollapse--%>
                <DayView ResourcesPerPage="3" ShowWorkTimeOnly="true">
                    <WorkTime Start="8:00" End="19:00" />
                </DayView>
                <WorkWeekView ResourcesPerPage="2" ShowWorkTimeOnly="true">
                    <WorkTime Start="8:00" End="19:00" />
                </WorkWeekView>
                <FullWeekView ResourcesPerPage="2" Enabled="true" ShowWorkTimeOnly="true">
                    <WorkTime Start="8:00" End="19:00" />
                </FullWeekView>
                <WeekView ResourcesPerPage="2">
                </WeekView>
                <MonthView ResourcesPerPage="1">
                </MonthView>
                <TimelineView ResourcesPerPage="2" IntervalCount="5">
                </TimelineView>
                <AgendaView ScrollAreaHeight="600">
                </AgendaView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <demo:SchedulerDemoDataSource runat="server" ID="AppointmentFetchAppointmentsDataSource" DataSourceID="efAppointmentFetchAppointmentsDataSource" IsSiteMode="True">
        </demo:SchedulerDemoDataSource>
        <ef:EntityDataSource ID="efAppointmentFetchAppointmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            Where="((it.StartTime >= @startTime) && (it.EndTime <= @endTime)) || ((it.StartTime >= @startTime) && (it.StartTime <= @endTime)) || ((it.EndTime >= @startTime) && (it.EndTime <= @endTime)) || ((it.StartTime < @startTime) && (it.EndTime > @endTime)) || (it.EventType <> 0)"
            EntitySetName="MedicalAppointments" EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false">
            <WhereParameters>
                <asp:Parameter Name="startTime" Type="DateTime"  />
                <asp:Parameter Name="endTime" Type="DateTime" />
            </WhereParameters>
        </ef:EntityDataSource>
        <ef:EntityDataSource ID="efResourceFetchAppointmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContextSL"
            EntitySetName="Medics" EnableFlattening="false" />
    </demo:BootstrapDemoItem>
</asp:Content>