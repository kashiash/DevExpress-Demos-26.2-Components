<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ListEditors_ListBoxFiltering" Codebehind="ListBoxFiltering.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .indent {
            margin-bottom:24px
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">    
    <dx:ASPxTextBox runat="server" ID="customFilteringEditor" Caption="Custom Filtering Editor" CaptionSettings-Position="Top" Width="285" CssClass="indent"/>        
    <dx:ASPxListBox runat="server" ID="listBox" Width="285" Height="200" DataSourceID="CustomersDataSource" TextField="ContactName" ValueField="CustomerID" CallbackPageSize="15">
        <FilteringSettings ShowSearchUI="true" />
    </dx:ASPxListBox>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" OrderBy="it.ContactName" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout" CssClass="indentTop">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Use Custom Filtering Editor">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="useCustomFilteringEditorCheckBox" Checked="false" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Selection Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="selectionModeComboBox" AutoPostBack="true" SelectedIndex="2">
                                    <Items>
                                        <dx:ListEditItem Text="Single" Value="Single" />
                                        <dx:ListEditItem Text="Multiple" Value="Multiple" />
                                        <dx:ListEditItem Text="CheckColumn" Value="CheckColumn" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enable Select All">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="enableSelectAllCheckBox" ClientInstanceName="enableSelectAllCheckBox" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enable Callback Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="enableCallbackModeCheckBox" ClientInstanceName="enableCallbackModeCheckBox" Checked="false" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
