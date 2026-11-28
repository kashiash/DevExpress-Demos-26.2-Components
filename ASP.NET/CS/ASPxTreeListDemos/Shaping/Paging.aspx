<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Shaping_Paging" Codebehind="Paging.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function prevButton_Click(s, e) {
            treeList.PrevPage();
        }
        function nextButton_Click(s, e) {
            treeList.NextPage();
        }
        function treeList_Init(s, e) {
            CheckButtonsEnabled();
        }
        function treeList_EndCallback(s, e) {
            CheckButtonsEnabled();
        }
        function CheckButtonsEnabled() {
            var pageIndex = treeList.GetPageIndex();
            var pageCount = treeList.GetPageCount();
            prevButton.SetEnabled(pageIndex != 0);
            nextButton.SetEnabled(pageIndex != pageCount - 1);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
             <dx:ASPxButton ID="prevButton" runat="server" Text="&lt; Prev" UseSubmitBehavior="False"
                    AutoPostBack="False" EnableClientSideAPI="True" Wrap="false" ClientInstanceName="prevButton">
                <ClientSideEvents Click="prevButton_Click" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxButton ID="nextButton" runat="server" Text="Next &gt;" UseSubmitBehavior="False"
                    AutoPostBack="False" EnableClientSideAPI="True" Wrap="false" ClientInstanceName="nextButton">
                <ClientSideEvents Click="nextButton_Click" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" DataSourceID="XmlDataSource1" Width="100%" ClientInstanceName="treeList">
        <Columns>
            <dx:TreeListDataColumn FieldName="title" />
        </Columns>
        <Settings ShowColumnHeaders="False" GridLines="Both" SuppressOuterGridLines="true" />
        <SettingsPager Mode="ShowPager" EnableAdaptivity="true">
            <PageSizeItemSettings Items="10, 20, 50" Visible="true" />
        </SettingsPager>
        <SettingsBehavior AutoExpandAllNodes="True" ExpandCollapseAction="NodeDblClick" />
        <Border BorderStyle="Solid" />
        <Styles>
            <PagerTopPanel>
                <BorderBottom BorderStyle="Solid" />
            </PagerTopPanel>
            <PagerBottomPanel>
                <BorderTop BorderStyle="Solid" />
            </PagerBottomPanel>
            <AlternatingNode Enabled="True" />
        </Styles>
        <ClientSideEvents Init="treeList_Init" EndCallback="treeList_EndCallback" />
    </dx:ASPxTreeList>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/SiteMap.xml" XPath="/*/*/*" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Pager settings">
                <Items>
                    <dx:LayoutItem Caption="Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer1" runat="server">
                                <dx:ASPxComboBox SelectedIndex="0" ID="cmbPosition" runat="server" AutoPostBack="True"
                                    Width="120px">
                                    <Items>
                                        <dx:ListEditItem Value="Bottom" Text="Bottom" />
                                        <dx:ListEditItem Value="Top" Text="Top" />
                                        <dx:ListEditItem Value="TopAndBottom" Text="TopAndBottom" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="PageSizeItem position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer3" runat="server">
                                <dx:ASPxComboBox SelectedIndex="1" ID="cmbPageSizeItemPosition" runat="server" AutoPostBack="True"
                                    Width="120px">
                                    <Items>
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowDisabledButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer2" runat="server">
                                <dx:ASPxCheckBox ID="cbShowDisabledButtons" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowNumericButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer4" runat="server">
                                <dx:ASPxCheckBox ID="cbShowNumericButtons" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show PageSizeItem">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer5" runat="server">
                                <dx:ASPxCheckBox ID="cbShowPageSizeItem" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowSeparators">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer6" runat="server">
                                <dx:ASPxCheckBox ID="cbShowSeparators" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Summary">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer ID="LayoutItemNestedControlContainer7" runat="server">
                                <dx:ASPxCheckBox ID="cbShowSummary" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
