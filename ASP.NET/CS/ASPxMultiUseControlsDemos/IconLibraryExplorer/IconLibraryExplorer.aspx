<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_IconLibraryExplorer" Codebehind="IconLibraryExplorer.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .cardViewIcons .mainTable td {
            padding: 4px;
        }
        .cardViewIcons .searchPanel > table {
            width: 100%;
            max-width: none;
        }
        .cardViewIcons .emptyCard {
            border: none;
            width: 100%;
            background: none;
        }
        .cardViewIcons .cardIcon {
            width: 100px;
            height: 100px;
            padding: 0;
            border: none;
            margin: 4px 0 0 4px;
            border-radius: 3px;
        }
        @media(min-width: 420px) {
            .cardViewIcons .cardIcon:hover {
                cursor: pointer;
                transform: translate(0, -4px);
                transition: all .2s ease-out;
                box-shadow: 0 0.15rem 0.25rem 2px rgb(0 0 0 / 10%) !important;
            }
        }
        .cardViewIcons .cardIcon .verticalContent {
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .cardViewIcons .cardIcon .iconContainer {
            width: 100px;
            height: 40px;
            padding-top: 8px;
        }
            .cardViewIcons .cardIcon .iconContainer .iconContainerGrayBackground {
                background-color: #bbbbbb;
            }
        .cardViewIcons .cardIcon .iconText {
            text-align: center;
            word-break: break-word;
            padding: 8px 10px 0px 10px;
            text-decoration: underline;
        }
        @media(min-width: 420px) {
            .popupIconDetails {
                width: 420px;
            }
        }
        .popupIconDetails .listBoxItemRow {
            display: flex;
            width: 400px;
        }
        .popupIconDetails .listBoxItemColumn {
            display: flex;
            justify-content: center;
            align-items: center;
            flex: 1;
        }
        .popupIconDetails .lbItemText {
            min-width: 300px;
        }
        .popupIconDetails .listBoxIconDetails .dxlbd {
            overflow: hidden;
        }
        @media(max-width: 420px) {
            .popupIconDetails .lbItemText {
                min-width: calc(100vw - 140px);
            }
            .popupIconDetails .listBoxItemRow {
                display: flex;
                width: calc(100vw - 22px);
            }
            .popupIconDetails .listBoxIconItem {
                padding-left: 0px;
                padding-right: 0px;
            }
        }
        .popupIconDetails .iconContainerGrayBackground {
            background-color: #bbbbbb;
        }
        .popupIconDetails .height16 {
            height: 16px;
        }
        .popupIconDetails .height32 {
            height: 32px;
        }
        .iconCopyHint {
            font: 12px "Segoe UI", Helvetica, "Droid Sans", Tahoma, Geneva, sans-serif;
        }
    </style>
</asp:Content>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script type="text/javascript">
        showInitialLoadingPanel();
        function onCardIconClick(s, e) {
            try {
                popupIconDetails.Show();
                listBoxIconDetails.PerformCallback(e.visibleIndex);
            }
            catch {
                console.log("Please wait until a page is completely loaded.....");
            }
        }
        function onlistBoxIconDetailsEndCallback(s, e) {
            var listBoxHeight = 0;
            for (var i = 0; i < s.GetItemCount(); i++) {
                var itemHtmlElement = s.GetItemElement(i);
                if (itemHtmlElement) listBoxHeight += itemHtmlElement.clientHeight;
            }
            s.SetHeight(listBoxHeight + 12);
        }
        function hidePopupWindow() {
            var controlArea = document.getElementsByClassName("control-area")[0];
            var controlAreaClientRect = controlArea.getBoundingClientRect();
            popupIconDetails.Hide();
            ASPxClientHint.Show({
                content: 'Copied successfully....',
                showTitle: 'false',
                animation: 'true',
                x: controlAreaClientRect.width / 2 - 90 + controlAreaClientRect.left,
                y: controlAreaClientRect.height / 2 - 50 + controlAreaClientRect.top,
                disappearAfter: 1000,
                className: "iconCopyHint"
            });
            setTimeout(function () { ASPxClientHint.HideAll(); }, 1000);
        }
        function onIconTextBoxInit(s, e) {
            ASPxClientUtils.AttachEventToElement(s.GetMainElement(), "mousedown", function (evt) {
                ASPxClientUtils.PreventEventAndBubble(evt);
                setTimeout(function (tb) {
                    tb.SetFocus();
                }, 10, s);
            });
        }
        function showInitialLoadingPanel() {
            var controlAreaBlock = document.getElementById("ControlAreaBlock");
            var isInitialLoad = true;
            ASPxClientUtils.AttachEventToElement(controlAreaBlock, "load", function (evt) {
                if (isInitialLoad) {
                    isInitialLoad = false;
                    var cardViewContainer = document.getElementsByClassName("cardViewIcons");
                    if (cardViewContainer.length > 0)
                        loadingPanel.ShowInElement(cardViewContainer[0]);
                    else
                        loadingPanel.Show();
                }
            });
        }
    </script>
    <dx:ASPxGlobalEvents runat="server" ID="ge">
        <ClientSideEvents ControlsInitialized="function(s, e) { if(loadingPanel) loadingPanel.Hide(); }" />
    </dx:ASPxGlobalEvents>
    <dx:ASPxLoadingPanel runat="server" ID="loadingPanel" ClientInstanceName="loadingPanel" Modal="true"></dx:ASPxLoadingPanel>
    <dx:ASPxCardView runat="server" ID="cardViewIcons" ClientInstanceName="cardView" CssClass="cardViewIcons" OnDataBinding="cardViewIcons_DataBinding"
        KeyFieldName="FullIconID" Width="100%">
        <SettingsPager Mode="EndlessPaging" EndlessPagingMode="OnScroll">
            <SettingsFlowLayout ItemsPerPage="80" />
        </SettingsPager>
        <Settings ShowHeaderPanel="false" VerticalScrollableHeight="500" VerticalScrollBarMode="Visible" ShowHeaderFilterButton="true" LayoutMode="Flow" />
        <SettingsSearchPanel Visible="true" />
        <ClientSideEvents CardClick="onCardIconClick" />
        <Styles>
            <Table CssClass="mainTable" />
            <FlowCard CssClass="cardIcon" />
            <SearchPanel CssClass="searchPanel" />
            <EmptyCard CssClass="emptyCard" />
        </Styles>
        <Columns>
            <dx:CardViewColumn FieldName="FullIconID">
                <Settings AllowHeaderFilter="False" />
            </dx:CardViewColumn>
            <dx:CardViewColumn FieldName="IconName">
                <Settings AllowHeaderFilter="False" />
            </dx:CardViewColumn>
        </Columns>
        <Templates>
            <Card>
                <div class="iconContainer verticalContent">
                    <div class="verticalContent" runat="server" id="cardViewIconContainer" oninit="cardViewIconContainer_Init">
                        <dx:ASPxImage ID="cardViewIconID" runat="server" OnLoad="cardViewIconID_Load" />
                    </div>
                </div>
                <div class="iconText">
                    <dx:ASPxHyperLink runat="server" ID="hyperLinkIconName" Text='<%# Eval("IconName") %>' Font-Size="12px" NavigateUrl="javascript:void(0)" />
                </div>
            </Card>
        </Templates>
    </dx:ASPxCardView>
    <dx:ASPxPopupControl runat="server" ID="popupIconDetail" ClientInstanceName="popupIconDetails" CloseOnEscape="true" Modal="true"
        CssClass="popupIconDetails" HeaderText="Details" AllowDragging="True" PopupAnimationType="Fade" PopupAction="None" PopupElementID="ControlAreaBlock"
        AutoUpdatePosition="true" PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" ShowHeader="true">
        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="420" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxListBox runat="server" ID="listBoxIconDetails" ClientInstanceName="listBoxIconDetails" OnCallback="listBoxIconDetails_Callback" CssClass="listBoxIconDetails" Border-BorderStyle="None" ClientEnabled="false" ReadOnly="true">
                    <ClientSideEvents EndCallback="onlistBoxIconDetailsEndCallback" />
                    <ItemStyle CssClass="listBoxIconItem" />
                    <ItemTemplate>
                        <div class="listBoxItemRow">
                            <div class="listBoxItemColumn">
                                <div runat="server" id="imageContainer">
                                    <dx:ASPxImage ID="listBoxItemIcon" runat="server" OnLoad="listBoxItemIcon_Load" />
                                </div>
                            </div>
                            <div class="listBoxItemColumn">
                                <dx:ASPxTextBox ID="listBoxItemText" runat="server" OnLoad="listBoxItemText_Load" ReadOnly="true" CssClass="lbItemText" />
                            </div>
                            <div class="listBoxItemColumn">
                                <dx:ASPxButton ID="listBoxItemCopyButton" runat="server" OnLoad="listBoxItemCopyButton_Load" AutoPostBack="false" Text="Copy" RenderMode="Link" />
                            </div>
                        </div>
                    </ItemTemplate>
                </dx:ASPxListBox>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <ContentStyle Paddings-Padding="0">
        </ContentStyle>
        <HeaderStyle Paddings-PaddingBottom="8" Paddings-PaddingTop="8" />
    </dx:ASPxPopupControl>
</asp:Content>
