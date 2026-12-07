using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Linq;
using FineUI.Pro;


using Dapper;
using System.Data;


namespace FineUI.Pro.AppBox.Dapper.admin
{
    public partial class online : PageBase
    {
        #region ViewPower

        /// <summary>
        /// 本页面的浏览权限，空字符串表示本页面不受权限控制
        /// </summary>
        public override string ViewPower
        {
            get
            {
                return "CoreOnlineView";
            }
        }



        #endregion

        #region Page_Load

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData()
        {
            // 每页记录数
            Grid1.PageSize = ConfigHelper.PageSize;
            ddlGridPageSize.SelectedValue = ConfigHelper.PageSize.ToString();

            BindGrid();
        }

        private void BindGrid()
        {
            // 查询条件
            var q = new QueryableBuilder<Online>();
            

            string searchText = ttbSearchMessage.Text.Trim();
            if (!String.IsNullOrEmpty(searchText))
            {
                q.AddWhere("Users.Name like @SearchText");
                q.AddParameter("SearchText", "%" + searchText + "%");
            }

            DateTime twoHoursBefore = DateTime.Now.AddHours(-2);
            q.AddWhere("Onlines.UpdateTime > @TwoHoursBefore");
            q.AddParameter("TwoHoursBefore", twoHoursBefore);


            // 例如搜索 admin 时，统计总数和读取当前页都要通过 Users.Name 筛选同一批在线记录。
            const string onlineSource = "Onlines INNER JOIN Users ON Users.ID = Onlines.UserID";
            q.FromSql = onlineSource;
            Grid1.RecordCount = q.Count();

            // 读取表格需要的用户名和中文名，然后排序和分页。
            q.FromSql = "SELECT Onlines.*, Users.Name AS UserName, Users.ChineseName AS UserChineseName FROM " + onlineSource;
            
            Grid1.DataSource = q.SortAndPage(Grid1);
            Grid1.DataBind();
        }



        #endregion

        #region Events

        protected void ttbSearchMessage_Trigger2Click(object sender, EventArgs e)
        {
            ttbSearchMessage.ShowTrigger1 = true;
            BindGrid();
        }

        protected void ttbSearchMessage_Trigger1Click(object sender, EventArgs e)
        {
            ttbSearchMessage.Text = String.Empty;
            ttbSearchMessage.ShowTrigger1 = false;
            BindGrid();
        }

        protected void Grid1_Sort(object sender, GridSortEventArgs e)
        {
            BindGrid();
        }

        protected void Grid1_PageIndexChange(object sender, GridPageEventArgs e)
        {
            BindGrid();
        }


        protected void ddlGridPageSize_SelectedIndexChanged(object sender, EventArgs e)
        {
            Grid1.PageSize = Convert.ToInt32(ddlGridPageSize.SelectedValue);

            BindGrid();
        }

        #endregion

    }
}
