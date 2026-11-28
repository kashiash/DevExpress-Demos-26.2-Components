<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_LargeDataSource" EnableSessionState="ReadOnly" Codebehind="LargeDataSource.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        .containerSettings {
            max-width: 240px;
            display: table;
            width: 100%;
        }
        .cell {
            display: table-cell;
        }
        @media(max-width:570px) {
            .containerSettings {
                max-width: 287px;
            }
        }
    </style>
    <script type="text/javascript">
        var startTime;
        function OnBeginCallback() {
            startTime = new Date();
        }
        function OnEndCallback() {
            var result = new Date() - startTime;
            result /= 1000;
            result = result.toString();
            if (result.length > 4)
                result = result.substr(0, 4);
            time.SetText(result.toString() + " sec");
            label.SetText("Time to retrieve the last data:");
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
        <div style="float: left; padding-bottom: 16px; padding-right: 2%">
            <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" EnableCallbackMode="true" CallbackPageSize="10"
                ValueType="System.String" ValueField="ID"
                OnItemsRequestedByFilterCondition="ASPxComboBox_OnItemsRequestedByFilterCondition_SQL"
                OnItemRequestedByValue="ASPxComboBox_OnItemRequestedByValue_SQL" TextFormatString="{0} {1} {2}"
                Width="287px" DropDownStyle="DropDown">
                <Columns>
                    <dx:ListBoxColumn FieldName="FirstName" />
                    <dx:ListBoxColumn FieldName="LastName" />
                    <dx:ListBoxColumn FieldName="Phone" />
                </Columns>
                <ClientSideEvents BeginCallback="function(s, e) { OnBeginCallback(); }" EndCallback="function(s, e) { OnEndCallback(); } " SelectedIndexChanged="onSelectedIndexChanged" />
            </dx:ASPxComboBox>
            <dx:ASPxFormLayout runat="server" ID="formLayoutDetails" Width="287px" AlignItemCaptions="true" UseDefaultPaddings="false" Paddings-PaddingTop="20">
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
        </div>
        <div>
            <div class="containerSettings">
                <div class="cell" style="vertical-align: middle;">
                    FilterMinLength: &nbsp;
                </div>
                <div class="cell" style="text-align: right; text-align: -webkit-right;">
                    <dx:ASPxSpinEdit ID="FilterMinLengthSpinEdit" runat="server" Number="0" MinValue="0" MaxValue="5" OnValueChanged="FilterMinLengthSpinEdit_ValueChanged" AutoPostBack="true" Width="100px" ValueChangedDelay="500" AllowNull="false" />
                </div>
            </div>
            <div class="TopPadding">
                <dx:ASPxLabel ID="ASPxLabel2" runat="server" ClientInstanceName="label" />
                <dx:ASPxLabel ID="ASPxLabel3" runat="server" ClientInstanceName="time" ForeColor="Red" />
            </div>
        </div>
    </div>
</asp:Content>
