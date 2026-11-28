<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Customization_Toolbar" Codebehind="Toolbar.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            e.processOnServer = true;
        }
        function OnSortingValueChanged(s, e) {
            shopList.PerformCallback(s.GetValue());
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCardView ID="ShopList" ClientInstanceName="shopList" runat="server" DataSourceID="HeadphonesDataSource" Width="100%" EnableCardsCache="false" OnToolbarItemClick="ShopList_ToolbarItemClick" OnCustomCallback="ShopList_CustomCallback">
        <Columns>
            <dx:CardViewImageColumn FieldName="PhotoUrl" Caption="Photo" />
            <dx:CardViewTextColumn FieldName="Brand" />
            <dx:CardViewSpinEditColumn FieldName="Price" Caption="Old price">
                <PropertiesSpinEdit DisplayFormatString="c" />
            </dx:CardViewSpinEditColumn>
            <dx:CardViewSpinEditColumn FieldName="Discount">
                <PropertiesSpinEdit DisplayFormatString="{0}%" />
            </dx:CardViewSpinEditColumn>
            <dx:CardViewSpinEditColumn FieldName="Total" Caption="New Price" UnboundType="Decimal" UnboundExpression="[Price]- [Price] * [Discount] / 100">
                <PropertiesSpinEdit DisplayFormatString="c" />
            </dx:CardViewSpinEditColumn>
            <dx:CardViewSpinEditColumn FieldName="Sensitivity" Caption="Sensitivity, dB" />
            <dx:CardViewSpinEditColumn FieldName="Power" Caption="Power, MW" />
            <dx:CardViewSpinEditColumn FieldName="MinFrequency" Caption="Min Frequency, Hz" />
            <dx:CardViewSpinEditColumn FieldName="MaxFrequency" Caption="Max Frequency, Hz" />
            <dx:CardViewSpinEditColumn FieldName="Impedance" Caption="Impendance, ohms" />
            <dx:CardViewTextColumn FieldName="Fit" />
        </Columns>
        <CardLayoutProperties>
            <Items>
                <dx:CardViewColumnLayoutItem ColumnName="PhotoUrl" ShowCaption="False" HorizontalAlign="Center" />
                <dx:CardViewLayoutGroup Name="Common" Caption="Common">
                    <Items>
                        <dx:CardViewColumnLayoutItem ColumnName="Brand" />
                        <dx:CardViewColumnLayoutItem ColumnName="Fit" />
                        <dx:CardViewColumnLayoutItem ColumnName="Price" />
                        <dx:CardViewColumnLayoutItem ColumnName="Discount" />
                        <dx:CardViewColumnLayoutItem ColumnName="Total" />
                    </Items>
                </dx:CardViewLayoutGroup>
                <dx:CardViewLayoutGroup Name="Specifications" Caption="Specifications" GroupBoxDecoration="HeadingLine">
                    <Items>
                        <dx:CardViewColumnLayoutItem ColumnName="Sensitivity" />
                        <dx:CardViewColumnLayoutItem ColumnName="Power" />
                        <dx:CardViewColumnLayoutItem ColumnName="MinFrequency" />
                        <dx:CardViewColumnLayoutItem ColumnName="MaxFrequency" />
                        <dx:CardViewColumnLayoutItem ColumnName="Impedance" />
                    </Items>
                </dx:CardViewLayoutGroup>
            </Items>
        </CardLayoutProperties>
        <Toolbars>
            <dx:CardViewToolbar Position="Top" ItemAlign="Justify">
                <Items>
                    <dx:CardViewToolbarItem ItemStyle-Width="100%">
                        <Template>
                            <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" Caption="Sort by" Width="180px">
                                <Items>
                                    <dx:ListEditItem Value="Recomended" Text="Recomended" Selected="true" />
                                    <dx:ListEditItem Value="Discount" Text="Discount" />
                                    <dx:ListEditItem Value="AscPrice" Text="Low Price » High Price" />
                                    <dx:ListEditItem Value="DescPrice" Text="High Price » Low Price" />
                                </Items>
                                <ClientSideEvents ValueChanged="OnSortingValueChanged" />
                            </dx:ASPxComboBox>
                        </Template>
                    </dx:CardViewToolbarItem>
                    <dx:CardViewToolbarItem Name="ListView" ToolTip="Details View" BeginGroup="true" Image-IconID="grid_grid_16x16" GroupName="Layout" />
                    <dx:CardViewToolbarItem Name="CardView" Checked="true" ToolTip="Thumbnails View" Image-IconID="grid_cards_16x16" GroupName="Layout" />
                </Items>
            </dx:CardViewToolbar>
        </Toolbars>
        <SettingsPager EnableAdaptivity="true" />
        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
    </dx:ASPxCardView>
    <asp:ObjectDataSource ID="HeadphonesDataSource" runat="server" SelectMethod="SelectHeadphones" TypeName="DevExpress.Web.Demos.HeadphonesDataProvider" />
</asp:Content>
