<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_SmartSyncPrinting" Codebehind="SmartSyncPrinting.aspx.cs" %>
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
            <dx:LayoutGroup Caption="Group Type Options">
                <Items>
                    <dx:LayoutItem ShowCaption="False" Caption="Resource Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList ID="rbGroupType" runat="server" ValueType="System.Int32"
                                    SelectedIndex="1" RepeatDirection="Horizontal" TextWrap="False"
                                    ItemSpacing="2px" EnableClientSideAPI="True">
                                    <Border BorderStyle="None" />
                                    <Items>
                                        <dx:ListEditItem Text="None" Value="0" />
                                        <dx:ListEditItem Text="Date" Value="1" />
                                        <dx:ListEditItem Text="Resource" Value="2" />
                                    </Items>
                                    <Paddings Padding="0px" />
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxRadioButtonList>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
