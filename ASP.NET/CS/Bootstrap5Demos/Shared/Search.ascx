<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Search" Codebehind="Search.ascx.cs" %>
<dx:BootstrapButtonEdit runat="server" ID="searchEditor" NullText="Search" ClientIDMode="Static">
    <ClearButton DisplayMode="Always" />
    <CssClasses Control="search" NullText="null-text" IconClearButton="icon icon-x" />
    <Buttons>
        <dx:BootstrapEditButton IconCssClass="icon icon-search" />
    </Buttons>
    <ClientSideEvents 
        LostFocus="function(s, e) { dxbsDemo.search.onSearchBoxLostFocus(s, e); }"
        GotFocus="function(s, e) { dxbsDemo.search.onSearchBoxGotFocus(s, e); }" />
</dx:BootstrapButtonEdit>
<dx:BootstrapCallbackPanel runat="server" ID="searchResults" ClientInstanceName="searchResults" ClientIDMode="Static" OnCallback="searchResults_Callback">
    <ClientSideEvents BeginCallback="function(s, e) { dxbsDemo.search.onSearchPopupBeginCallback(s, e); }" EndCallback="function(s, e) { dxbsDemo.search.onSearchPopupEndCallback(s, e); }" />
    <SettingsLoadingPanel Text="SEARCHING..." />
    <ContentCollection>
        <dx:ContentControl>
            <ul runat="server" id="resultsContainer">
                <asp:Repeater runat="server" ID="resultsRepeater" EnableViewState="false">
                    <ItemTemplate>
                        <li>
                            <a href='<%# GetSearchItemUrl(Container.DataItem) %>'><%# GetSearchItemTitle(Container.DataItem) %></a>
                            <asp:PlaceHolder runat="server" Visible="<%# GetSearchItemAdditionalInfoVisible(Container.DataItem) %>">                                
                                <a href='<%# GetSearchItemDemoGroupUrl(Container.DataItem) %>'><%# GetSearchItemDemoGroupTitle(Container.DataItem) %></a>
                                <span class="icon icon-right_arr"></span>
                                <a href='<%# GetSearchItemDemoUrl(Container.DataItem) %>'><%# GetSearchItemDemoTitle(Container.DataItem) %></a>
                            </asp:PlaceHolder>
                        </li>
                    </ItemTemplate>
                </asp:Repeater>
            </ul>
            <div id="noResultsContainer" runat="server">
                No results found for <b runat="server" id="requestText"></b>.
            </div>
        </dx:ContentControl>
    </ContentCollection>
</dx:BootstrapCallbackPanel>
