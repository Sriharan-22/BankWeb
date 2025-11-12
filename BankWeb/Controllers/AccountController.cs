using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BankWeb.Models;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace BankWeb.Controllers
{
    public class AccountController : Controller
    {
        BankDBEntities db = new BankDBEntities();
        public string connectionstr = ConfigurationManager.ConnectionStrings["BankDBEntities"].ToString();

        // GET: /Account/
        public ActionResult Index(int? corporateId, int? branchId)
        {
            // Load Corporates
            ViewBag.Corporates = new SelectList(db.CorporateMasters.ToList(), "CorporateId", "CorporateName", corporateId);

            // Load Branches (only for selected corporate)
            if (corporateId.HasValue)
            {
                ViewBag.Branches = new SelectList(db.BranchMasters.Where(b => b.CorporateId == corporateId.Value).ToList(), "BranchId", "BranchName", branchId);
            }
            else
            {
                ViewBag.Branches = new SelectList(Enumerable.Empty<SelectListItem>());
            }

            // Load Customers (only for selected branch)
            if (branchId.HasValue)
            {
                ViewBag.Customers = new SelectList(db.Customers.Where(c => c.BranchId == branchId.Value).ToList(), "CustomerId", "Name");
            }
            else
            {
                ViewBag.Customers = new SelectList(Enumerable.Empty<SelectListItem>());
            }

            var Accounts = db.Accounts.ToList();
            return View(Accounts);
        }

        [HttpPost]
        public ActionResult Add(Account acc, int CorporateId, int BranchId)
        {

            if (ModelState.IsValid)
            {

                //using (SqlConnection Con = new SqlConnection(connectionstr))
                //{
                //    SqlCommand cmd = new SqlCommand("sp_InsertAccount", Con);
                //    cmd.Parameters.AddWithValue("@CustomerId", acc.CustomerId);
                //    cmd.Parameters.AddWithValue("@AccountType", acc.AccountType);
                //    cmd.Parameters.AddWithValue("@BranchId", BranchId);
                //    cmd.Parameters.AddWithValue("@OpeningBalance", acc.OpeningBalance);
                //    cmd.Parameters.AddWithValue("@CreatedDate", Convert.ToDateTime(System.DateTime.Now));
                //    cmd.Parameters.AddWithValue("@CorporateId", CorporateId);
                //    //SqlDataAdapter sda = new SqlDataAdapter(cmd);
                //    cmd.ExecuteNonQuery();
                //}

                // Fix: assign CorporateId & BranchId before save
                acc.CorporateId = CorporateId;
                acc.BranchId = BranchId;

                db.Accounts.Add(acc);
                db.SaveChanges();

                return RedirectToAction("Index");
            }

            return RedirectToAction("Index");
        }
    }
}


