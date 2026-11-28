<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_ClientAPI" Codebehind="ClientAPI.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        var lastCountry = null;
        function OnCountryChanged(cmbCountry) {
            if (cmbCity.InCallback())
                lastCountry = cmbCountry.GetValue().toString();
            else
                cmbCity.PerformCallback(cmbCountry.GetValue().toString());
        }
        function OnEndCallback(s, e) {
            if (lastCountry) {
                cmbCity.PerformCallback(lastCountry);
                lastCountry = null;
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxFormLayout runat="server" ID="FL" UseDefaultPaddings="false" Width="100%">
        <Items>
            <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" ColumnCount="2" UseDefaultPaddings="false">
                <GridSettings>
                    <BreakPoints>
                        <dx:LayoutBreakPoint MaxWidth="520" ColumnCount="1" Name="XS" />
                    </BreakPoints>
                </GridSettings>
                <Items>
                    <dx:LayoutItem Caption="Country">
                        <Paddings PaddingBottom="0"/>
                        <ParentContainerStyle>
                            <Paddings PaddingLeft="0" PaddingBottom="20"/>
                        </ParentContainerStyle>
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="CmbCountry" DropDownStyle="DropDownList" IncrementalFilteringMode="StartsWith"
                                    TextField="CountryName" ValueField="CountryName" Width="100%" DataSourceID="CountriesDataSource"
                                    EnableSynchronization="False">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { OnCountryChanged(s); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="City">
                        <Paddings PaddingTop="0"/>                        
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="CmbCity" ClientInstanceName="cmbCity" OnCallback="CmbCity_Callback"
                                    DropDownStyle="DropDown" TextField="CityName" Width="100%"
                                    ValueField="CityName" IncrementalFilteringMode="StartsWith" EnableSynchronization="False">
                                    <ClientSideEvents EndCallback=" OnEndCallback" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContext"
        CommandText="SELECT cr.CountryName, c.CityName as Capital FROM Cities AS c INNER JOIN Countries AS cr ON c.CityId = cr.CapitalId order by cr.CountryName" />
</asp:Content>
