<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_DateFormatting" Codebehind="DateFormatting.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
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
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Horizontal Appointments Format">
                <Items>
                    <dx:LayoutItem Caption="Start">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbHorzAptStart" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbHorzAptEnd" runat="server" ValueType="System.Int32">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Vertical Appointments Format">
                <Items>
                    <dx:LayoutItem Caption="Start">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbVertAptStart" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbVertAptEnd" runat="server" ValueType="System.String">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
