using System;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BankWeb.Models;
using System.IO;

namespace BankWeb.Controllers
{
    public class KYCController : Controller
    {
        private BankDBEntities db = new BankDBEntities();

        // GET: KYC/Index (list all KYC records)
        public ActionResult Index()
        {
            var kycs = db.KYCs.ToList();
            return View(kycs);
        }

        // GET: KYC/Add
        public ActionResult Add(int? customerId)
        {
            var model = new KYC();

            if (customerId.HasValue)
                model.CustomerId = customerId.Value;

            ViewBag.Accounts = new SelectList(db.Accounts, "AccountNumber", "AccountNumber");
            return View(model);
        }


        // POST: KYC/Add
        [HttpPost]
        public ActionResult Add(KYC kyc, HttpPostedFileBase AadharFile, HttpPostedFileBase PANFile)
        {
            if (ModelState.IsValid)
            {
                // Find related CustomerId from AccountNumber
                var account = db.Accounts.FirstOrDefault(a => a.AccountNumber == kyc.AccountNumber);
                if (account != null)
                {
                    kyc.CustomerId = account.CustomerId;
                }

                // Ensure Uploads folder exists
                string uploadDir = Server.MapPath("~/Uploads");
                if (!Directory.Exists(uploadDir))
                {
                    Directory.CreateDirectory(uploadDir);
                }

                // Save files
                if (AadharFile != null && AadharFile.ContentLength > 0)
                {
                    string aadharFileName = Path.GetFileName(AadharFile.FileName);
                    string aadharPath = Path.Combine(uploadDir, aadharFileName);
                    AadharFile.SaveAs(aadharPath);
                    kyc.AadharFile = "/Uploads/" + aadharFileName;
                }

                if (PANFile != null && PANFile.ContentLength > 0)
                {
                    string panFileName = Path.GetFileName(PANFile.FileName);
                    string panPath = Path.Combine(uploadDir, panFileName);
                    PANFile.SaveAs(panPath);
                    kyc.PANFile = "/Uploads/" + panFileName;
                }

                kyc.VerifiedDate = DateTime.Now;
                db.KYCs.Add(kyc);
                db.SaveChanges();

                return RedirectToAction("Index");
            }

            ViewBag.Accounts = new SelectList(db.Accounts, "AccountNumber", "AccountNumber");
            return View(kyc);
        }

    }
}
