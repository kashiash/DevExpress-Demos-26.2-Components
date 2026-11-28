<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FileManager_MultipleFileSelection" Codebehind="MultipleFileSelection.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .OptionsAlignRight 
        {
            float: right;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function fileManager_SelectionChanged(s, e) {
            filesList.ClearItems();
            var selectedFiles = s.GetSelectedItems();
            for(var i = 0; i < selectedFiles.length; i++) {
                filesList.AddItem(selectedFiles[i].name);
            }
            document.getElementById("filesCount").innerHTML = selectedFiles.length;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <dx:ASPxFileManager ID="ASPxFileManager1" ClientInstanceName="fileManager" runat="server">
        <Settings EnableMultiSelect="true" RootFolder="~/Content/FileManager/Files/Images" InitialFolder="Product icons" ThumbnailFolder="~/Content/FileManager/Thumbnails"/>
        <SettingsEditing AllowDownload="true" />
        <SettingsAdaptivity Enabled="true" />
        <SettingsUpload Enabled="false" />
        <ClientSideEvents SelectionChanged="fileManager_SelectionChanged" />
    </dx:ASPxFileManager>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Modes">
                <Items>
                    <dx:LayoutItem Caption="View Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlViewMode" SelectedIndex="0" runat="server" AutoPostBack="True" Width="120px">
                                    <RootStyle CssClass="OptionsBottomMargin OptionsAlignRight" />
                                    <Items>
                                        <dx:ListEditItem Text="Thumbnails" Value="Thumbnails" />
                                        <dx:ListEditItem Text="Details" Value="Details" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Selection">
                <Items>
                    <dx:LayoutItem Caption="Selected files">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxListBox ID="ASPxListBox1" ClientInstanceName="filesList" runat="server" Height="250px" Width="100%">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxListBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Selected count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <strong id="filesCount">0</strong>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
