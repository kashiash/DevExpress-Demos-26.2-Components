<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Responsive Layout - ASP.NET Panel Control</title>
    <link rel="stylesheet" type="text/css" href="Css/ResponsiveLayoutWithScrolling.css" />
    <script type="text/javascript">
        function updateHeaderMenuOrientation() {
            var orientation = TopPanel.IsExpandable() ? 'Vertical' : 'Horizontal';
            if(orientation !== HeaderMenu.GetOrientation())
                HeaderMenu.SetOrientation(orientation);
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxPanel ID="TopPanel" runat="server" FixedPosition="WindowTop" ClientInstanceName="TopPanel" CssClass="topPanel" Collapsible="true">
            <SettingsAdaptivity CollapseAtWindowInnerWidth="624" />
            <Styles>
                <ExpandButton CssClass="btn"></ExpandButton>
                <ExpandedPanel CssClass="expandedPanel"></ExpandedPanel>
            </Styles>
            <PanelCollection>
                <dx:PanelContent runat="server" SupportsDisabledAttribute="True">
                    <div class="titleContainer">
                        <div class="title">Contacts</div>
                        <dx:ASPxMenu ID="HeaderMenu" ClientInstanceName="HeaderMenu" runat="server" CssClass="mainMenu">
                            <Items>
                                <dx:MenuItem Text="Data" NavigateUrl="javascript:void(0)"></dx:MenuItem>
                                <dx:MenuItem Text="Settings" NavigateUrl="javascript:void(1)"></dx:MenuItem>
                                <dx:MenuItem Text="Profile" NavigateUrl="javascript:void(2)"></dx:MenuItem>
                                <dx:MenuItem Text="Help" NavigateUrl="javascript:void(3)"></dx:MenuItem>
                            </Items>
                        </dx:ASPxMenu>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
            <ExpandBarTemplate>
                <div class="title">Contacts</div>
            </ExpandBarTemplate>
        </dx:ASPxPanel>
        <dx:ASPxDataView ID="DataView" runat="server" DataSourceID="ContactsDataSource" ClientInstanceName="DataView" CssClass="dataView" Layout="Flow">
            <SettingsFlowLayout ItemsPerPage="6"></SettingsFlowLayout>
            <PagerSettings EndlessPagingMode="OnScroll"></PagerSettings>
            <ItemStyle CssClass="dateViewItem" />
            <ContentStyle CssClass="dateViewContent" />
            <ItemTemplate>
                <dx:ASPxImage ID="imgCover" runat="server" ImageUrl='<%# Eval("PhotoUrl") %>' Width="200"
                    Height="200" ShowLoadingImage="true" />
                <table>
                    <tr>
                        <td>
                            <b>Name:</b>
                        </td>
                        <td>
                            <dx:ASPxLabel ID="NameLabel" runat="server" Text='<%# Eval("Name") %>' />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>Address:</b>
                        </td>
                        <td>
                            <dx:ASPxLabel ID="AddressLabel" runat="server" Text='<%# Eval("Address") %>' />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>Phone:</b>
                        </td>
                        <td>
                            <dx:ASPxLabel ID="PriceLabel" runat="server" Text='<%# Eval("Phone") %>' />
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </dx:ASPxDataView>
        <asp:XmlDataSource ID="ContactsDataSource" runat="server" DataFile="~/App_Data/Contacts.xml"
            XPath="//Contact" />
    </form>
    <dx:ASPxGlobalEvents ID="GlobalEvents" runat="server">
        <ClientSideEvents ControlsInitialized="updateHeaderMenuOrientation" BrowserWindowResized="updateHeaderMenuOrientation" />
    </dx:ASPxGlobalEvents>
</body>
</html>
