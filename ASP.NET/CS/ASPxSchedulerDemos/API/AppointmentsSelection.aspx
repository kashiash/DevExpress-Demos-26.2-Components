<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ClientSide_AppointmentSelection" Codebehind="AppointmentsSelection.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <script type="text/javascript">
        function OnAppointmentsSelectionChanged(scheduler, appointmentIds) {
            if(appointmentIds != null && appointmentIds.length == 1) {
                scheduler.GetAppointmentProperties(appointmentIds[0], 'Subject;Location;Start;End;Description', OnGetAppointmentProps);
            } else
                OnGetAppointmentProps(null);
        }
        function OnGetAppointmentProps(values) {
            if(values != null) {
                subjectLabel.SetText(values[0]);
                locationLabel.SetText(values[1]);
                var formatter = new ASPx.DateFormatter();
                formatter.SetFormatString("dd.MM.yyyy HH:mm");
                startTimeLabel.SetText(formatter.Format(values[2]));
                endTimeLabel.SetText(formatter.Format(values[3]));
                descriptionLabel.SetText(values[4]);
            } else {
                subjectLabel.SetText("");
                locationLabel.SetText("");
                startTimeLabel.SetText("");
                endTimeLabel.SetText("");
                descriptionLabel.SetText("");
            }
        }
    </script>
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="100%" ActiveViewType="Timeline" GroupType="Resource"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" ClientInstanceName="ASPxClientScheduler1">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <Views>
            <DayView Enabled="false" />
            <WorkWeekView Enabled="false" />
            <WeekView Enabled="false" />
            <FullWeekView Enabled="true" ResourcesPerPage="1"/>
            <MonthView Enabled="false" />
            <TimelineView ResourcesPerPage="1">
                <Scales>
                    <dx:TimeScaleMonth />
                    <dx:TimeScaleDay />
                </Scales>
                <TimelineViewStyles>
                    <TimelineCellBody Height="250px" />
                </TimelineViewStyles>
            </TimelineView>
            <AgendaView Enabled="false" />
        </Views>
        <ClientSideEvents AppointmentsSelectionChanged="function(s, e) { OnAppointmentsSelectionChanged(s, e.appointmentIds); }" />
        <Storage EnableReminders="false">
            <Appointments>
                <CustomFieldMappings>
                    <dx:ASPxAppointmentCustomFieldMapping Member="ContactInfo" Name="ContactInfo" />
                </CustomFieldMappings>
            </Appointments>
        </Storage>
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Appointment Details">
                <Items>
                    <dx:LayoutItem Caption="Subject">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="subjectLabel" ClientInstanceName="subjectLabel"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Location">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="locationLabel" ClientInstanceName="locationLabel"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Start time">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="startTimeLabel" ClientInstanceName="startTimeLabel"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End time">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="endTimeLabel" ClientInstanceName="endTimeLabel"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Description">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="descriptionLabel" ClientInstanceName="descriptionLabel"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
