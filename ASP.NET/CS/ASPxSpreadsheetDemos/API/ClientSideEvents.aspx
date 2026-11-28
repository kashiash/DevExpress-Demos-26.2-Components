<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.API_ClientSideEvents" Codebehind="ClientSideEvents.aspx.cs" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="CustomTopHeadHolder">
    <script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/InitEventMonitor.js") %>"></script>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxSpreadsheet ID="Spreadsheet" Width="100%" ClientInstanceName="Spreadsheet" ShowFormulaBar="false"
        runat="server" ShowConfirmOnLosingChanges="false">
        <RibbonTabs>
            <dx:SRHomeTab>
                <Groups>
                    <dx:SRFileCommonGroup>
                        <Items>
                            <dx:SRFileNewCommand />
                            <dx:SRFilePrintCommand />
                        </Items>
                    </dx:SRFileCommonGroup>
                    <dx:SRDocumentViewsGroup>
                        <Items>
                            <dx:SRViewToggleEditingViewCommand />
                            <dx:SRViewToggleReadingViewCommand />
                        </Items>
                    </dx:SRDocumentViewsGroup>
                    <dx:SRViewGroup>
                        <Items>
                            <dx:SRFullScreenCommand />
                        </Items>
                    </dx:SRViewGroup>
                    <dx:RibbonGroup Name="Custom Ribbon Group" Text="Custom Ribbon Group">
                        <Image  IconID="scheduling_switchtimescalesto_32x32gray"></Image>
                        <Items>
                            <dx:RibbonOptionButtonItem Name="CustomOption" OptionGroupName="Group1" Size="Large" Text="Custom option">
                                <LargeImage IconID="zoom_zoom2_32x32"></LargeImage>
                                <SmallImage IconID="zoom_zoom2_16x16gray"></SmallImage>
                            </dx:RibbonOptionButtonItem>
                            <dx:RibbonButtonItem Name="CustomButton" Size="Large" Text="Custom Button">
                                <LargeImage IconID="scheduling_switchtimescalesto_32x32"></LargeImage>
                                <SmallImage IconID="scheduling_switchtimescalesto_16x16gray"></SmallImage>
                            </dx:RibbonButtonItem>
                            <dx:RibbonDropDownButtonItem Size="Large" DropDownMode="false" Text="Custom DropDown Toggle Buttons">
                                <LargeImage IconID="data_editdatasource_32x32"></LargeImage>
                                <SmallImage IconID="data_editdatasource_16x16gray"></SmallImage>
                                <Items>
                                    <dx:RibbonDropDownToggleButtonItem Name="DropDownToggleButton1" Text="DropDown Toggle Button 1">
                                    </dx:RibbonDropDownToggleButtonItem>
                                    <dx:RibbonDropDownToggleButtonItem Name="DropDownToggleButton2" Text="DropDown Toggle Button 2">
                                    <SmallImage IconID="actions_apply_16x16"></SmallImage>
                                    </dx:RibbonDropDownToggleButtonItem>
                                </Items>
                            </dx:RibbonDropDownButtonItem>
                        </Items>
                    </dx:RibbonGroup>
                </Groups>
            </dx:SRHomeTab>
            <dx:SRReadingViewTab>
                <Groups>
                    <dx:SRReadingViewGroup>
                        <Items>
                            <dx:SRViewToggleEditingViewCommand />
                            <dx:SRFilePrintCommand />
                            <dx:SREditingFindAndSelectCommand />
                        </Items>
                    </dx:SRReadingViewGroup>
                </Groups>
            </dx:SRReadingViewTab>
         </RibbonTabs>
        <ClientSideEvents Init="function(s, e) { DXEventMonitor.Trace(s, e, 'Init'); SetDefaultTrackedEvents(); }"
            SelectionChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'SelectionChanged') }" 
            HyperlinkClick="function(s, e) { DXEventMonitor.Trace(s, e, 'HyperlinkClick'); e.handled = true; }"
            CustomCommandExecuted="function(s, e) { DXEventMonitor.Trace(s, e, 'CustomCommandExecuted') }" 
            BeginSynchronization="function(s, e) { DXEventMonitor.Trace(s, e, 'BeginSynchronization') }"
            EndSynchronization="function(s, e) { DXEventMonitor.Trace(s, e, 'EndSynchronization') }"
            PopupMenuShowing="function(s, e) { DXEventMonitor.Trace(s, e, 'PopupMenuShowing') }"
            CellEndEdit="function(s, e) { DXEventMonitor.Trace(s, e, 'CellEndEdit') }"
            CellBeginEdit="function(s, e) { DXEventMonitor.Trace(s, e, 'CellBeginEdit') }"
            CellCancelEdit="function(s, e) { DXEventMonitor.Trace(s, e, 'CellCancelEdit') }" 
            ViewModeChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'ViewModeChanged') }" />
    </dx:ASPxSpreadsheet>
    <br />
    <dx:EventMonitor runat="server" ID="EventMonitor"
        EventNames="Init SelectionChanged ViewModeChanged PopupMenuShowing HyperlinkClick CustomCommandExecuted CellEndEdit CellBeginEdit CellCancelEdit BeginSynchronization EndSynchronization"
        EventLogWidth="540" />
</asp:Content>
