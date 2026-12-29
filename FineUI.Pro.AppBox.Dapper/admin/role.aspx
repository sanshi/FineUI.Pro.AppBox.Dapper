<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="role.aspx.cs" Inherits="FineUI.Pro.AppBox.Dapper.admin.role" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title></title>
</head>
<body class="f-body-darkerbg">
    <form id="form1" runat="server">
        <f:PageManager ID="PageManager1" runat="server" />
        <f:Panel ID="Panel1" runat="server" IsViewPort="true" Margin="20px" ShowBorder="false" Layout="VBox" BoxConfigSpace="10" ShowHeader="false">
            <Items>
                <f:Form ShowBorder="true" ShowBorderShadow="true" BodyPadding="10" RemoveLastFieldsMargin="true" ShowHeader="false" runat="server">
                    <Rows>
                        <f:FormRow runat="server">
                            <Items>
                                <f:TriggerBox ID="tbxSearchMessage" runat="server" ShowLabel="false" EmptyText="在角色名称中搜索" TriggerIcon="Search"
                                    AutoShowClearIcon="true" EnableBlurAction="true" OnTriggerClick="tbxSearchMessage_Search"
                                    OnClearIconClick="tbxSearchMessage_Search">
                                </f:TriggerBox>
                                <f:Label runat="server"></f:Label>
                            </Items>
                        </f:FormRow>
                    </Rows>
                </f:Form>
                <f:Grid ID="Grid1" runat="server" BoxFlex="1" ShowBorder="true" ShowBorderShadow="true" ShowHeader="false" EnableCheckBoxSelect="true"
                    DataIDField="ID" AllowSorting="true" OnSort="Grid1_Sort" SortField="Name" SortDirection="DESC" AllowPaging="true" IsDatabasePaging="true"
                    OnPageIndexChange="Grid1_PageIndexChange" OnRowCommand="Grid1_RowCommand">
                    <Toolbars>
                        <f:Toolbar ID="Toolbar1" runat="server">
                            <Items>
                                <%--<f:Button ID="btnDeleteSelected" Icon="Delete" runat="server" Text="删除选中记录" OnClick="btnDeleteSelected_Click">
                            </f:Button>--%>
                                <f:ToolbarFill runat="server"></f:ToolbarFill>
                                <f:Button ID="btnNew" runat="server" Icon="Add" ClickHandler="onNewClick" Text="新增角色">
                                </f:Button>
                            </Items>
                        </f:Toolbar>
                    </Toolbars>
                    <Columns>
                        <f:RowNumberField />
                        <f:RenderField DataField="Name" SortField="Name" Width="180px" HeaderText="角色名称" />
                        <%--<f:RenderCheckField DataField="Enabled" HeaderText="启用" CommandName="Enabled" Width="80px" RenderAsStaticField="true" />--%>
                        <f:RenderField DataField="Remark" ExpandUnusedSpace="true" HeaderText="备注" />
                        <f:RenderField ColumnID="editField" TextAlign="Center" Width="50px">
                            <Commands>
                                <f:Command CommandName="Edit" Icon="Pencil" ToolTip="编辑" WindowID="Window1" WindowTitle="编辑" WindowIFrameUrlFields="ID"
                                    WindowIFrameUrlFormatString="~/admin/role_edit.aspx?id={0}" />
                            </Commands>
                        </f:RenderField>
                        <f:RenderField ColumnID="deleteField" TextAlign="Center" Width="50px">
                            <Commands>
                                <f:Command Icon="Delete" ToolTip="删除" ConfirmText="确定删除此记录？" ConfirmTarget="Top" CommandName="Delete" />
                            </Commands>
                        </f:RenderField>
                    </Columns>
                </f:Grid>
            </Items>
        </f:Panel>
        <f:Window ID="Window1" runat="server" IsModal="true" Hidden="true" Target="Top" EnableResize="true" EnableMaximize="true" EnableIFrame="true"
            Width="900px" Height="650px" OnClose="Window1_Close">
        </f:Window>
    </form>
    <script type="text/javascript">
        const Window1ClientID = '<%= Window1.ClientID %>';

        function onNewClick(event) {
            F(Window1ClientID).show('<%= ResolveUrl("~/admin/role_new.aspx") %>', '新增角色');
        }

    </script>
</body>
</html>
