using System;
using System.Collections.Generic;
using System.Web.ModelBinding;
using System.Web.UI;
using BRIK.Application.Abstractions;
using BRIK.Application.Problems;
using BRIK.Domain.Enums;

namespace BRIK.Problems
{
    public partial class Default : Page
    {
        private readonly IProblemQueries _problems;
        private readonly ICurrentUser _currentUser;

        public Default(IProblemQueries problems, ICurrentUser currentUser)
        {
            if (problems == null) throw new ArgumentNullException("problems");
            if (currentUser == null) throw new ArgumentNullException("currentUser");

            _problems = problems;
            _currentUser = currentUser;
        }

        protected bool IsAuthenticatedUser
        {
            get { return _currentUser.IsAuthenticated; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var parsedDifficulty = ProblemFilter.ParseDifficulty(Request.QueryString["difficulty"]);
                ddlDifficulty.SelectedValue = parsedDifficulty.HasValue ? parsedDifficulty.Value.ToString() : string.Empty;
                txtTag.Text = Request.QueryString["tag"] ?? string.Empty;
                txtSearch.Text = Request.QueryString["q"] ?? string.Empty;
            }
        }

        /// <summary>
        /// Model Binding SelectMethod: reads filter parameters from query string and paging from DataPager (F-10).
        /// </summary>
        public IEnumerable<ProblemListItemDto> GetProblems(
            [QueryString("difficulty")] string rawDifficulty,
            [QueryString("tag")] string tag,
            [QueryString("q")] string search,
            int startRowIndex,
            int maximumRows,
            out int totalRowCount)
        {
            var difficulty = ProblemFilter.ParseDifficulty(rawDifficulty);
            var filter = new ProblemFilter(difficulty, tag, search);
            var page = _problems.Search(filter, startRowIndex, Math.Min(maximumRows, ProblemQueries.MaxPageSize));

            totalRowCount = page.Total;
            return page.Items;
        }

        protected void Filter_Click(object sender, EventArgs e)
        {
            var queryParts = new List<string>();

            if (!string.IsNullOrWhiteSpace(ddlDifficulty.SelectedValue))
                queryParts.Add("difficulty=" + Uri.EscapeDataString(ddlDifficulty.SelectedValue));

            if (!string.IsNullOrWhiteSpace(txtTag.Text))
                queryParts.Add("tag=" + Uri.EscapeDataString(txtTag.Text.Trim()));

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                queryParts.Add("q=" + Uri.EscapeDataString(txtSearch.Text.Trim()));

            var url = "~/Problems/Default.aspx";
            if (queryParts.Count > 0)
                url += "?" + string.Join("&", queryParts);

            Response.Redirect(url, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected static string DifficultyText(Difficulty difficulty)
        {
            switch (difficulty)
            {
                case Difficulty.Easy: return "Dễ";
                case Difficulty.Medium: return "Trung bình";
                default: return "Khó";
            }
        }

        protected static string DifficultyBadgeClass(Difficulty difficulty)
        {
            switch (difficulty)
            {
                case Difficulty.Easy: return "text-bg-success";
                case Difficulty.Medium: return "text-bg-warning";
                default: return "text-bg-danger";
            }
        }
    }
}
