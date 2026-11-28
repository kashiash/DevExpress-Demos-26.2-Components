<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.StandaloneControls_ResourceNavigator" Codebehind="ResourceNavigator.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" runat="server" ClientInstanceName="callbackPanel">
        <PanelCollection>
            <dx:PanelContent runat="server">
                <dx:ASPxResourceNavigator ID="ASPxResourceNavigator1" runat="server" MasterControlID="ASPxScheduler1">
                    <Properties>
                        <SettingsTokens ShowResourceColor="true" ShowExpandButton="true" />
                    </Properties>
                </dx:ASPxResourceNavigator>
                <br /><br />
                <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="100%" ClientInstanceName="ASPxClientScheduler1" GroupType="Resource" EnableClientRender="true"
                    AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource" ActiveViewType="Day">
                    <ResourceNavigator Visibility="Always" Mode="Tokens"  >
                        <SettingsTokens ShowResourceColor="true" />
                    </ResourceNavigator>
                    <Views>
                        <DayView Enabled="true">
                        </DayView>
                        <WorkWeekView ResourcesPerPage="1" Enabled="false">
                            <WorkWeekViewStyles ScrollAreaHeight="400px" />
                        </WorkWeekView>
                        <FullWeekView Enabled="false" ResourcesPerPage="1">
                        </FullWeekView>
                        <MonthView ResourcesPerPage="1" Enabled="true">
                        </MonthView>
                        <TimelineView ResourcesPerPage="1" Enabled="true">
                        </TimelineView>
                        <AgendaView Enabled="false"></AgendaView>
                    </Views>
                    <OptionsBehavior ShowViewNavigator="true" ShowViewSelector="false" />
                    <Storage EnableReminders="false"/>
                </dx:ASPxScheduler>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="cbMode" runat="server" SelectedIndex="1" ValueType="System.Int32">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Pager" Value="0" />
                                        <dx:ListEditItem Text="Tokens" Value="1" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visibility">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="cbVisibility" runat="server" SelectedIndex="1" ValueType="System.Int32">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Always" Value="0" />
                                        <dx:ListEditItem Text="Never" Value="1" />
                                        <dx:ListEditItem Text="Auto" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Tokens Mode Options">
                <Items>
                    <dx:LayoutItem Caption="Show Resource Color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="chShowResourceColor" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Expand Button">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="chShowExpandButton" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { callbackPanel.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
