<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Adaptive Layout - ASP.NET CardView Control</title>
    <style>
        body, form {
            padding: 0;
            margin: 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="HomesDataSource" Width="100%" ClientInstanceName="cardView" 
            EnableCardsCache="False" KeyFieldName="ID" AutoGenerateColumns="False">
            <Settings LayoutMode="Breakpoints" VerticalScrollBarMode="Hidden" />
            <SettingsAdaptivity>
                <BreakpointsLayoutSettings CardsPerRow="6">
                    <Breakpoints>
                        <dx:CardViewBreakpoint DeviceSize="XLarge" CardsPerRow="5" />
                        <dx:CardViewBreakpoint DeviceSize="Large" CardsPerRow="4" />
                        <dx:CardViewBreakpoint DeviceSize="Medium" CardsPerRow="3" />
                        <dx:CardViewBreakpoint DeviceSize="Small" CardsPerRow="2" />
                        <dx:CardViewBreakpoint DeviceSize="Custom" MaxWidth="450" CardsPerRow="1" />
                    </Breakpoints>
                </BreakpointsLayoutSettings>
            </SettingsAdaptivity>
            <SettingsPager Mode="EndlessPaging" EndlessPagingMode="OnScroll">
                <SettingsBreakpointsLayout ItemsPerPage="18" />
            </SettingsPager>
            <Columns>
                <dx:CardViewColumn FieldName="Address" />
                <dx:CardViewColumn FieldName="Baths" />
                <dx:CardViewColumn FieldName="Beds" />
                <dx:CardViewColumn FieldName="HouseSize" />
                <dx:CardViewTextColumn FieldName="Price">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:CardViewTextColumn>
                <dx:CardViewImageColumn FieldName="PhotoUrl">
                    <PropertiesImage ImageWidth="100%" />
                </dx:CardViewImageColumn>
            </Columns>
            <CardLayoutProperties SettingsItems-ShowCaption="False">
                <Items>
                    <dx:CardViewColumnLayoutItem ColumnName="PhotoUrl" Width="100%" />
                    <dx:CardViewColumnLayoutItem ColumnName="Address">
                        <ParentContainerStyle Font-Bold="true" Font-Underline="true" />
                    </dx:CardViewColumnLayoutItem>
                    <dx:CardViewColumnLayoutItem ColumnName="HouseSize" ShowCaption="True" />
                    <dx:CardViewColumnLayoutItem ColumnName="Baths" ShowCaption="True" />
                    <dx:CardViewColumnLayoutItem ColumnName="Beds" ShowCaption="True" />
                    <dx:CardViewColumnLayoutItem ColumnName="Price" HorizontalAlign="Right">
                        <ParentContainerStyle Font-Bold="true" />
                        <Paddings PaddingTop="14px" />
                    </dx:CardViewColumnLayoutItem>
                </Items>
            </CardLayoutProperties>
            <Styles BreakpointsCard-Height="100%" />
        </dx:ASPxCardView>
        <asp:ObjectDataSource ID="HomesDataSource" runat="server" SelectMethod="SelectHomes" TypeName="DevExpress.Web.Demos.HomesDataProvider" />
    </form>
</body>
</html>
