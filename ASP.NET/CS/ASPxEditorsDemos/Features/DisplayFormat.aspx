<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_DisplayFormat" Codebehind="DisplayFormat.aspx.cs" %>
<asp:Content ID="content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .container {
            display: table;
            width: 100%;
            margin-bottom: 5px;
            padding-bottom: 8px;
        }
        @media (min-width:400px) {
            .container {
                padding-bottom: 0;
            }
            .editor {
                display: table-cell;
                width: 170px;
            }
            .content {
                padding-left: 20px;
                display: table-cell;
                vertical-align: middle;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit1" runat="server" DisplayFormatString="C" Number="799.95" Width="100%" />
        </div>
        <div class="content">
            C
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit2" runat="server" DisplayFormatString="#,#;-#,#;Zero" Width="100%" Number="0" />
        </div>
        <div class="content">
            #,#;-#,#;Zero
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit3" runat="server" DisplayFormatString="P" Number="0.5" Width="100%" Increment="0.1" />
        </div>
        <div class="content">
            P
        </div>
    </div>
    <div class="container" style="margin-top: 32px">
        <div class="editor">
            <dx:ASPxDateEdit ID="ASPxDateEdit1" runat="server" Date="1984-06-14" DisplayFormatString="D" Width="100%">
                <CalendarProperties>
                    <FastNavProperties DisplayMode="Inline" />
                </CalendarProperties>
            </dx:ASPxDateEdit>
        </div>
        <div class="content">
            D
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxDateEdit ID="ASPxDateEdit2" runat="server" Date="1979-02-28" DisplayFormatString="d MMM yyyy" Width="100%"
                PopupCalendarOwnerID="ASPxDateEdit1">
                <CalendarProperties>
                    <FastNavProperties DisplayMode="Inline" />
                </CalendarProperties>
            </dx:ASPxDateEdit>
        </div>
        <div class="content">
            d MMM yyyy
        </div>
    </div>
    <div class="container" style="margin-top: 32px">
        <div class="editor">
            <dx:ASPxTextBox ID="ASPxTextBox1" runat="server" Text="123456" DisplayFormatString="[ 00 - 00 - 00 ]" Width="100%" />
        </div>
        <div class="content">
            [ 00 - 00 - 00 ]
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxTextBox ID="ASPxTextBox2" runat="server" Text="support" DisplayFormatString="{0}@devexpress.com" Width="100%" />
        </div>
        <div class="content">
            {0}@devexpress.com
        </div>
    </div>
    <div class="container" style="margin-top: 32px">
        <div class="editor">
            <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" DisplayFormatString="Assembly v{0}" Width="100%"
                SelectedIndex="0" ValueType="System.String">
                <Items>
                    <dx:ListEditItem Text="1.1" />
                    <dx:ListEditItem Text="1.2" />
                    <dx:ListEditItem Text="1.3" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="content">
            Assembly v{0}
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxComboBox ID="ASPxComboBox2" runat="server" DataSourceID="EmployeesDataSource" Width="100%"
                DisplayFormatString="{0} from {2}" SelectedIndex="0" ValueField="EmployeeID"
                ValueType="System.Int32">
                <Columns>
                    <dx:ListBoxColumn FieldName="FirstName" Width="100px" />
                    <dx:ListBoxColumn FieldName="LastName" Width="100px" />
                    <dx:ListBoxColumn FieldName="City" Width="100px" />
                </Columns>
            </dx:ASPxComboBox>
            <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
        </div>
        <div class="content">
            {0} from {2}
        </div>
    </div>
</asp:Content>
