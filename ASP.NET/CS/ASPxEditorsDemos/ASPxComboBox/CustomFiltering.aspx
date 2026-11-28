<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_CustomFiltering" Codebehind="CustomFiltering.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">    
    <script type="text/javascript">
        <%--start highlighted block--%>
        function onItemFiltering(s, e) {
            if (!e.isFit)
                e.isFit = toLatin(e.item.text).indexOf(toLatin(e.filter)) > -1;
        }
        function onCustomHighlighting(s, e) {
            e.highlighting = new RegExp(toLatin(e.filter)
                .replace(/u/gi, "(u|\u00fc)")
                .replace(/a/gi, "(a|\u00e4)")
                .replace(/o/gi, "(o|\u00f6)")
            , "gi");
        }
        function toLatin(text) {
            return text
                .replace(/\u00fc/gi, "u")
                .replace(/\u00e4/gi, "a")
                .replace(/\u00f6/gi, "o")
                .toLowerCase();
        }
        <%--end highlighted block--%>
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxFormLayout runat="server" ID="FormLayout" UseDefaultPaddings="false">
        <SettingsItems ShowCaption="False" />
        <Items>
            <dx:LayoutGroup UseDefaultPaddings="false" ColumnCount="2" GroupBoxDecoration="None" ShowCaption="False">
                <GridSettings>
                    <Breakpoints>
                        <dx:LayoutBreakpoint ColumnCount="1" MaxWidth="525" Name="S" />
                    </Breakpoints>
                </GridSettings>
                <Items>
                    <dx:LayoutItem Paddings-PaddingBottom="16">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <%--start highlighted block--%>
                                <dx:ASPxComboBox ID="CmbWithServerFiltering" runat="server" Width="100%"
                                    DropDownStyle="DropDownList" DataSourceID="CustomersDataSource" ValueField="CustomerID"
                                    ValueType="System.String" TextFormatString="{0}" EnableCallbackMode="true" IncrementalFilteringMode="Contains"
                                    OnCustomFiltering="CmbWithServerFiltering_CustomFiltering">
                                    <Columns>
                                        <dx:ListBoxColumn FieldName="CompanyName" Width="250" />
                                        <dx:ListBoxColumn FieldName="Country" Width="100" />
                                    </Columns>
                                </dx:ASPxComboBox>
                                <%--end highlighted block--%>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Paddings-PaddingBottom="30">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <div class="defaultFont">
                                    Server-Side Event Handler
                                </div>
                                <div class="TopPadding defaultFont">
                                    Multi-Column Search
                                </div>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Paddings-PaddingBottom="16">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <%--start highlighted block--%>
                                <dx:ASPxComboBox ID="CmbWithClientFiltering" runat="server" Width="100%"
                                    DropDownStyle="DropDownList" ValueField="Name" TextField="Name" DataSourceID="GermanCitiesDataSource" IncrementalFilteringMode="Contains">
                                    <ClientSideEvents ItemFiltering="onItemFiltering" CustomHighlighting="onCustomHighlighting" />
                                </dx:ASPxComboBox>
                                <%--end highlighted block--%>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem>
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <div class="defaultFont">
                                    Client-Side Event Handler
                                </div>
                                <div class="TopPadding defaultFont">
                                    "Umlaut Insensitive" Search
                                </div>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" OrderBy="it.ContactName, it.CompanyName" />
    <asp:XmlDataSource runat="server" ID="GermanCitiesDataSource" DataFile="~/App_Data/GermanCities.xml"
        XPath="//City"></asp:XmlDataSource>
</asp:Content>
