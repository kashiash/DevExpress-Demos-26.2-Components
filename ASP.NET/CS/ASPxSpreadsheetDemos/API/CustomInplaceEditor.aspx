<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.API_CustomInplaceEditor" Codebehind="CustomInplaceEditor.aspx.cs" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="CustomTopHeadHolder">
    <script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/CustomInplaceEditor.js") %>"></script>
    <script type="text/javascript">
        function onSpreadsheetCellBeginEdit(spreadsheet, args) {
            var isDateEditCell = args.columnIndex === 1 && args.rowIndex > 4,
                isDropDownEditCell = args.columnIndex === 4 && args.rowIndex > 4;
            if(isDateEditCell)
                ASPxClientSpreadsheetInplaceEditorHelper.AssignEditor(spreadsheet, CustomDateEditor, args);
            else if(isDropDownEditCell)
                ASPxClientSpreadsheetInplaceEditorHelper.AssignEditor(spreadsheet, VehiclePartsCustomComboBox, args);
        }
    </script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" Runat="Server">
            <dx:ASPxDateEdit ID="CustomDateEditor" runat="server"
                ClientInstanceName="CustomDateEditor" ClientVisible="false">
            </dx:ASPxDateEdit>
            <dx:ASPxComboBox ID="VehiclePartsCustomComboBox" runat="server" ClientInstanceName="VehiclePartsCustomComboBox"
                ClientVisible="false" IncrementalFilteringMode="Contains" AllowNull="true">
                <Items>
                    <dx:ListEditItem Text="Dealer" />
                    <dx:ListEditItem Text="Tire Shop" />
                    <dx:ListEditItem Text="Body Shop" />
                </Items>
            </dx:ASPxComboBox>
            <dx:ASPxSpreadsheet ID="Spreadsheet" runat="server" WorkDirectory="~/App_Data/WorkDirectory" ShowConfirmOnLosingChanges="false"
                Width="100%" ClientInstanceName="spreadsheet" ShowFormulaBar="false" RibbonMode="OneLineRibbon" ActiveTabIndex="0" Height="580px">
                <ClientSideEvents CellBeginEdit="onSpreadsheetCellBeginEdit" />
            </dx:ASPxSpreadsheet>
</asp:Content>
