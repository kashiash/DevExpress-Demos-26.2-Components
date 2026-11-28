<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../Content/Menu/ResponsiveLayout.css" rel="stylesheet" />
    <style type="text/css">
        body {
            margin: 0;
            padding: 8px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dx-menu-container">
            <%--start highlighted block--%>
            <dx:ASPxMenu ID="Menu" runat="server" Width="100%" ItemAutoWidth="true" ShowPopOutImages="True" AllowSelectItem="true">
                <RootItemSubMenuOffset LastItemX="8" />
                <SettingsAdaptivity Enabled="true" EnableAutoHideRootItems="true"
                    EnableCollapseToSideMenu="true" CollapseToSideMenuAtWindowInnerWidth="300"
                    EnableCollapseRootItemsToIcons="true" CollapseRootItemsToIconsAtWindowInnerWidth="700" />
                <ItemStyle CssClass="dxm-menuItem" />
                <SubMenuStyle CssClass="subMenu" />
                <Items>
                    <dx:MenuItem Text="Meat & Poultry" ToolTip="Meat & Poultry">
                        <Image>
                            <SpriteProperties CssClass="MeatAndPoultry" HottrackedCssClass="MeatAndPoultry_Hovered" />
                        </Image>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Fast Food" ToolTip="Fast Food">
                        <Image>
                            <SpriteProperties CssClass="FastFood" HottrackedCssClass="FastFood_Hovered" />
                        </Image>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Healthy Food" ToolTip="Healthy Food">
                        <Image>
                            <SpriteProperties CssClass="HealthyFood" HottrackedCssClass="HealthyFood_Hovered" />
                        </Image>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Baking" ToolTip="Baking">
                        <Image>
                            <SpriteProperties CssClass="Baking" HottrackedCssClass="Baking_Hovered" />
                        </Image>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Fruits" ToolTip="Fruits" Selected="true">
                        <Image>
                            <SpriteProperties CssClass="Fruit" HottrackedCssClass="Fruit_Hovered" />
                        </Image>
                        <Items>
                            <dx:MenuItem Text="Apples" ToolTip="Apples" />
                            <dx:MenuItem Text="Bananas" ToolTip="Bananas" />
                            <dx:MenuItem Text="Kiwis" ToolTip="Kiwis" />
                            <dx:MenuItem Text="Oranges" ToolTip="Oranges" />
                        </Items>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Beverages" ToolTip="Beverages">
                        <Image>
                            <SpriteProperties CssClass="Beverages" HottrackedCssClass="Beverages_Hovered" />
                        </Image>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Juice" ToolTip="Juice">
                        <Image>
                            <SpriteProperties CssClass="Juice" HottrackedCssClass="Juice_Hovered" />
                        </Image>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Wine" ToolTip="Wine">
                        <Image>
                            <SpriteProperties CssClass="Wine" HottrackedCssClass="Wine_Hovered" />
                        </Image>
                    </dx:MenuItem>
                </Items>
            </dx:ASPxMenu>
            <%--end highlighted block--%>
        </div>
    </form>
</body>
</html>
