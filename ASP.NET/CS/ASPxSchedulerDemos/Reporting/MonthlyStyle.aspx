<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_MonthlyStyle" Codebehind="MonthlyStyle.aspx.cs" %>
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
            <dx:LayoutGroup Caption="Monthly Style Options">
                <Items>
                    <dx:LayoutItem Caption="Resource Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbResourceCount" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="1" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2" Value="2"></dx:ListEditItem>
                                        <dx:ListEditItem Text="3" Value="3"></dx:ListEditItem>
                                        <dx:ListEditItem Text="4" Value="4"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Layout">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLayout" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="1 page/week" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2 pages/week" Value="2"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Don't print weekends">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkDontPrintWeekends" runat="server" Checked="False">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Print exactly one month per page">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkExactlyOneMonth" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Compress weekend">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkCompressWeekend" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
