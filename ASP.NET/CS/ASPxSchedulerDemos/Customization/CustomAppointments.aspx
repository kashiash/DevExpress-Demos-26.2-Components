<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Customization_CustomAppointments" Codebehind="CustomAppointments.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" ClientInstanceName="schedulerClientControl1"
        runat="server" ActiveViewType="WorkWeek" OnInitAppointmentDisplayText="ASPxSchedulerControl1_InitAppointmentDisplayText"
        OnInitAppointmentImages="ASPxSchedulerControl1_InitAppointmentImages" OnActiveViewChanged="ASPxScheduler1_ActiveViewChanged"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" GroupType="Resource">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <Views>
            <DayView ResourcesPerPage="3" />
            <WorkWeekView ResourcesPerPage="1" />
            <FullWeekView Enabled="true" ResourcesPerPage="1" />
            <WeekView Enabled="false" />
            <MonthView ResourcesPerPage="1">
                <MonthViewStyles>
                    <DateCellBody Height="100px" />
                </MonthViewStyles>
            </MonthView>
            <TimelineView ResourcesPerPage="1">
                <TimelineViewStyles>
                    <TimelineCellBody Height="500px" />
                </TimelineViewStyles>
            </TimelineView>
        </Views>
        <Storage EnableReminders="false" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Appointment Display Options">
                <Items>
                    <dx:LayoutItem Caption="Start Time">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbStartTime" runat="server" SelectedIndex="0" ValueType="System.Int32">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { schedulerClientControl1.Refresh(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="Always" Value="1" />
                                        <dx:ListEditItem Text="Never" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End Time">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbEndTime" runat="server" SelectedIndex="0" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="Always" Value="1" />
                                        <dx:ListEditItem Text="Never" Value="2" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { schedulerClientControl1.Refresh(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Status">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbStatus" runat="server" SelectedIndex="1" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="Never" Value="0" />
                                        <dx:ListEditItem Text="Time" Value="1" />
                                        <dx:ListEditItem Text="Bounds" Value="2" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { schedulerClientControl1.Refresh();	}" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Time">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTime" runat="server" SelectedIndex="0" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="Auto" Value="0" />
                                        <dx:ListEditItem Text="Clock" Value="1" />
                                        <dx:ListEditItem Text="Text" Value="2" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { schedulerClientControl1.Refresh(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Continue Arrow">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbContinueArrow" runat="server" SelectedIndex="2" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="Never" Value="0" />
                                        <dx:ListEditItem Text="Arrow" Value="1" />
                                        <dx:ListEditItem Text="ArrowWithText" Value="2" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { schedulerClientControl1.Refresh();	}" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Images">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="rbListCustomImages" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { schedulerClientControl1.Refresh(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Default" Value="0" />
                                        <dx:ListEditItem Text="External" Value="1" />
                                        <dx:ListEditItem Text="Custom" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Recurrence">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkRecurrence" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { schedulerClientControl1.Refresh(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Custom text">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkCustomText" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { schedulerClientControl1.Refresh(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
