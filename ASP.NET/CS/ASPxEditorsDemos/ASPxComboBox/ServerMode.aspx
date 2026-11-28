<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_ServerMode" EnableSessionState="ReadOnly" Codebehind="ServerMode.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        @media (min-width: 585px) {
            .itemsContainer {
                display: table;
            }
            .labelsContainer {
                display: table-cell;
                vertical-align: middle;
            }
        }
        .combobox {
            margin-right: 12px;
        }
    </style>
    <script type="text/javascript">
        var startTime;
        function OnBeginCallback() {
            startTime = new Date();
        }
        function OnEndCallback() {
            var result = new Date() - startTime;
            time.SetText(result + " ms");
        }
        function onSelectedIndexChanged(s, e) {
            var selectedItem = s.GetSelectedItem();
            lblFirstName.SetText(selectedItem ? selectedItem.GetColumnText("FirstName") : "");
            lblLastName.SetText(selectedItem ? selectedItem.GetColumnText("LastName") : "");
            lblPhone.SetText(selectedItem ? selectedItem.GetColumnText("Phone") : "");
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedPersonTable" />
    <div runat="server" id="Demo">
        <div class="BottomPadding">
            <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text="Type to search:" AssociatedControlID="ASPxComboBox1" />
        </div>
        <div class="itemsContainer">
            <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" EnableCallbackMode="true" CallbackPageSize="10" CssClass="combobox" ValueType="System.Int32"
                ValueField="ID" TextFormatString="{0} {1} {2}" Width="287px" DropDownStyle="DropDown" DataSourceID="EntityServerModeDataSource">
                <ClientSideEvents BeginCallback="function(s, e) { OnBeginCallback(); }" EndCallback="function(s, e) { OnEndCallback(); } " SelectedIndexChanged="onSelectedIndexChanged" />
                <Columns>
                    <dx:ListBoxColumn FieldName="FirstName" />
                    <dx:ListBoxColumn FieldName="LastName" />
                    <dx:ListBoxColumn FieldName="Phone" />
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
                            <dx:LayoutItem Caption="First Name">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxLabel runat="server" ID="subjectLabel" ClientInstanceName="lblFirstName"></dx:ASPxLabel>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption="Last Name">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxLabel runat="server" ID="locationLabel" ClientInstanceName="lblLastName"></dx:ASPxLabel>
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
            <%--start highlighted block--%>
            <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" runat="server"
                ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" TableName="Persons" />
            <%--end highlighted block--%>
            <div class="labelsContainer">
                <dx:ASPxLabel ID="ASPxLabel2" runat="server" ClientInstanceName="label" Text="Time to retrieve the last data:" />
                <dx:ASPxLabel ID="ASPxLabel3" runat="server" ClientInstanceName="time" ForeColor="Red" Text="... ms" />
            </div>
        </div>
    </div>
</asp:Content>
