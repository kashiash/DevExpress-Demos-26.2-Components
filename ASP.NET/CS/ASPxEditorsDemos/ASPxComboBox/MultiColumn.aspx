<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_MultiColumn" Codebehind="MultiColumn.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        function onSelectedIndexChanged(s, e) {
            var selectedItem = s.GetSelectedItem();
            lblContactName.SetText(selectedItem.GetColumnText("ContactName"));
            lblCompanyName.SetText(selectedItem.GetColumnText("CompanyName"));
            lblCountry.SetText(selectedItem.GetColumnText("Country"));
            lblPhone.SetText(selectedItem.GetColumnText("Phone"));
        }
    </script>
    <dx:ASPxComboBox ID="CmbCustomers" runat="server" Width="285px" DropDownWidth="550"
        DropDownStyle="DropDownList" DataSourceID="CustomersDataSource" ValueField="CustomerID"
        ValueType="System.String" TextFormatString="{0}" EnableCallbackMode="true" IncrementalFilteringMode="StartsWith"
        CallbackPageSize="30">
        <ClientSideEvents SelectedIndexChanged="onSelectedIndexChanged" />
        <Columns>
            <dx:ListBoxColumn FieldName="ContactName" Width="130px" />
            <dx:ListBoxColumn FieldName="CompanyName" Width="100%" />
            <dx:ListBoxColumn FieldName="Country" Width="70px" />
            <dx:ListBoxColumn FieldName="Phone" Width="100px" />
        </Columns>
    </dx:ASPxComboBox>
    <dx:ASPxFormLayout runat="server" ID="formLayoutDetails" Width="285px" AlignItemCaptions="true" UseDefaultPaddings="false" Paddings-PaddingTop="20">
        <Styles>
            <LayoutGroupBox Caption-Font-Bold="true" />
        </Styles>
        <SettingsItemCaptions VerticalAlign="Middle" />
        <Items>
            <dx:LayoutGroup Caption="Customer Details">
                <Items>
                    <dx:LayoutItem Caption="Contact Name">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="subjectLabel" ClientInstanceName="lblContactName"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Company Name">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="locationLabel" ClientInstanceName="lblCompanyName"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Country">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="startTimeLabel" ClientInstanceName="lblCountry"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Phone">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ID="endTimeLabel" ClientInstanceName="lblPhone"></dx:ASPxLabel>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" OrderBy="it.ContactName, it.CompanyName" />
</asp:Content>
