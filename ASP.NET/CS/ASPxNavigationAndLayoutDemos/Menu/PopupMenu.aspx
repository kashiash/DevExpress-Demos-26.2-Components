<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PopupMenu" Codebehind="PopupMenu.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function InitPopupMenuHandler(s, e) {
            var grid = document.querySelector('.grid');
            grid.addEventListener('contextmenu', OnGridContextMenu)
            var imgButton = document.getElementsByClassName('arrange')[0];
            imgButton.addEventListener('contextmenu', function(evt) { ASPxClientUtils.PreventEventAndBubble(evt) });
        }
        function OnGridContextMenu(evt) {
            ASPxPopupMenuClientControl.ShowAtPos(evt.clientX + ASPxClientUtils.GetDocumentScrollLeft(), evt.clientY + ASPxClientUtils.GetDocumentScrollTop());
            return ASPxClientUtils.PreventEventAndBubble(evt);
        }
    </script>
    <%--end highlighted block--%>
    <style>
        .arrange
        {
            float: right;
            margin-bottom: 2px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxButton ID="ImgButton1" runat="server" Text="Arrange by" CssClass="arrange" AutoPostBack="false">
    </dx:ASPxButton>
    <div class="grid">
        <dx:ASPxGridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="CountriesDataSource"
            KeyFieldName="ID" Width="100%" OnBeforeGetCallbackResult="GridView1_PreRender"
            OnPreRender="GridView1_PreRender">
            <Columns>
                <dx:GridViewDataColumn FieldName="ID" Caption="ID" ReadOnly="True" />
                <dx:GridViewDataColumn FieldName="Name" Caption="Country Name" />
                <dx:GridViewDataColumn FieldName="Capital" Caption="Capital" Visible="False" />
                <dx:GridViewDataColumn FieldName="Continent" Caption="Continent" Visible="False" />
                <dx:GridViewDataColumn FieldName="Area" Caption="Area" />
                <dx:GridViewDataColumn FieldName="Population" Caption="Population" />
            </Columns>
        </dx:ASPxGridView>
    </div>
    <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.DataContext" EntitySetName="countries" />
    <dx:ASPxPopupMenu ID="ASPxPopupMenu1" runat="server" ClientInstanceName="ASPxPopupMenuClientControl"
        PopupElementID="ImgButton1" ShowPopOutImages="True" AutoPostBack="True" OnItemClick="ASPxPopupMenu1_ItemClick"
        PopupHorizontalAlign="OutsideRight" PopupVerticalAlign="TopSides" PopupAction="LeftMouseClick">
        <Items>
            <dx:MenuItem GroupName="Sort" Text="Country Name" Name="Name">
            </dx:MenuItem>
            <dx:MenuItem Visible="False" GroupName="Sort" Text="Capital" Name="Capital">
            </dx:MenuItem>
            <dx:MenuItem Visible="False" GroupName="Sort" Text="Continent" Name="Continent">
            </dx:MenuItem>
            <dx:MenuItem GroupName="Sort" Text="Area" Name="Area">
            </dx:MenuItem>
            <dx:MenuItem GroupName="Sort" Text="Population" Name="Population">
            </dx:MenuItem>
        </Items>
        <ClientSideEvents Init="InitPopupMenuHandler" />
    </dx:ASPxPopupMenu>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="PopupAction:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlPopupAction" runat="server" SelectedIndex="0" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Text="LeftMouseClick" Value="LeftMouseClick" />
                                        <dx:ListEditItem Text="RightMouseClick" Value="RightMouseClick" />
                                        <dx:ListEditItem Text="MouseOver" Value="MouseOver" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="HorizontalAlign:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlHorizontalAlign" runat="server" SelectedIndex="4" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Text="NotSet" Value="NotSet" />
                                        <dx:ListEditItem Text="OutsideLeft" Value="OutsideLeft" />
                                        <dx:ListEditItem Text="LeftSides" Value="LeftSides" />
                                        <dx:ListEditItem Text="RightSides" Value="RightSides" />
                                        <dx:ListEditItem Text="OutsideRight" Value="OutsideRight" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="VerticalAlign:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlVerticalAlign" runat="server" SelectedIndex="2" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Text="NotSet" Value="NotSet" />
                                        <dx:ListEditItem Text="Above" Value="Above" />
                                        <dx:ListEditItem Text="TopSides" Value="TopSides" />
                                        <dx:ListEditItem Text="BottomSides" Value="BottomSides" />
                                        <dx:ListEditItem Text="Below" Value="Below" />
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
