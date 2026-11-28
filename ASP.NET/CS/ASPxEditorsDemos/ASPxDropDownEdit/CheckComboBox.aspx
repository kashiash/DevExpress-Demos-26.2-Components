<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxDropDownEdit_CheckComboBox" Codebehind="CheckComboBox.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        var textSeparator = ";";
        function updateText() {
            var selectedItems = checkListBox.GetSelectedItems();
            checkComboBox.SetText(getSelectedItemsText(selectedItems));
        }
        function synchronizeListBoxValues(dropDown, args) {
            checkListBox.UnselectAll();
            var texts = dropDown.GetText().split(textSeparator);
            var values = getValuesByTexts(texts);
            checkListBox.SelectValues(values);
            updateText();  // for remove non-existing texts
        }
        function getSelectedItemsText(items) {
            var texts = [];
            for (var i = 0; i < items.length; i++)                
                    texts.push(items[i].text);
            return texts.join(textSeparator);
        }
        function getValuesByTexts(texts) {
            var actualValues = [];
            var item;
            for(var i = 0; i < texts.length; i++) {
                item = checkListBox.FindItemByText(texts[i]);
                if(item != null)
                    actualValues.push(item.value);
            }
            return actualValues;
        }
    </script>
    <%--end highlighted block--%>
    <style>
        .dropDownWindow {
            background-color: #EDEDED;
        }
        .listBox {
            border-bottom-color: #DCDCDC;
        }
        .dxTheme-Office365Dark .dropDownWindow {
            background-color: #222222;
        }
        .dxTheme-Office365Dark .listBox {
            border-bottom-color: black;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server" >
    <%--start highlighted block--%>
    <dx:ASPxDropDownEdit ClientInstanceName="checkComboBox" ID="ASPxDropDownEdit1" Width="285px" runat="server" AnimationType="None">
        <DropDownWindowStyle CssClass="dropDownWindow" />
        <DropDownWindowTemplate>
            <dx:ASPxListBox Width="100%" ID="listBox" ClientInstanceName="checkListBox" SelectionMode="CheckColumn" CssClass="listBox"
                runat="server" Height="200" EnableSelectAll="true">
                <FilteringSettings ShowSearchUI="true"/>
                <Border BorderStyle="None" />
                <BorderBottom BorderStyle="Solid" BorderWidth="1px" />
                <Items>                    
                    <dx:ListEditItem Text="Chrome" Value="0" Selected="true"/>
                    <dx:ListEditItem Text="Firefox" Value="1" />
                    <dx:ListEditItem Text="IE" Value="2" />
                    <dx:ListEditItem Text="Opera" Value="3" />
                    <dx:ListEditItem Text="Safari" Value="4" Selected="true"/>
                </Items>
                <ClientSideEvents SelectedIndexChanged="updateText" Init="updateText" />
            </dx:ASPxListBox>
            <table style="width: 100%">
                <tr>
                    <td style="padding: 4px">
                        <dx:ASPxButton ID="ASPxButton1" AutoPostBack="False" runat="server" Text="Close" style="float: right">
                            <ClientSideEvents Click="function(s, e){ checkComboBox.HideDropDown(); }" />
                        </dx:ASPxButton>
                    </td>
                </tr>
            </table>
        </DropDownWindowTemplate>
        <ClientSideEvents TextChanged="synchronizeListBoxValues" DropDown="synchronizeListBoxValues" />
    </dx:ASPxDropDownEdit>
    <%--end highlighted block--%>
</asp:Content>
