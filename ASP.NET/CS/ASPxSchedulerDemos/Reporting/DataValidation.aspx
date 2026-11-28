<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_DataValidation" Codebehind="DataValidation.aspx.cs" %>
<asp:content id="Content1" contentplaceholderid="ContentHolder" runat="server">
   <demo:ReportsDataSource runat="server" ID="ReportsDataSource1" />
   <dx:ASPxCallbackPanel ID="ReportCallbackPanel" runat="server" ClientInstanceName="ClientReportCallbackPanel" Width="100%">
        <ClientSideEvents BeginCallback="function(s, e) { if(window.ClientDocumentViewer) ClientDocumentViewer.Close(); }" />
        <PanelCollection>
            <dx:PanelContent runat="server">
                <dx:ASPxWebDocumentViewer ID="DocumentViewer" runat="server" ClientInstanceName="ClientDocumentViewer" Width="100%" Height="600px">
                    <ClientSideEvents CustomizeMenuActions="function(s, e) { DevExpress.Reporting.Viewer.Settings.EditablePreviewEnabled(false); }" />
                </dx:ASPxWebDocumentViewer>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Data Validation Options">
                <Items>
                    <dx:LayoutItem Caption="Resources">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbResources" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="All" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="Top 3" Value="2"></dx:ListEditItem>
                                        <dx:ListEditItem Text="A-Z Order" Value="3"></dx:ListEditItem>
                                        <dx:ListEditItem Text="Z-A Order" Value="4"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Appointments">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbAppointments" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="All" Value="4"></dx:ListEditItem>
                                        <dx:ListEditItem Text="Recurring" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="NonRecurring" Value="2"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Days">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDays" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Every day" Value="127"></dx:ListEditItem>
                                        <dx:ListEditItem Text="Work Days" Value="62"></dx:ListEditItem>
                                        <dx:ListEditItem Text="Weekend Days" Value="65"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
