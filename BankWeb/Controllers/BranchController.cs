using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BankWeb.Models;

namespace BankWeb.Controllers
{
    public class BranchController : Controller
    {
        BankDBEntities db = new BankDBEntities();

        public ActionResult Index()
        {
            ViewBag.Corporates = new SelectList(db.CorporateMasters, "CorporateId", "CorporateName");

            var branches = db.BranchMasters.ToList();
            return View(branches);
        }

        [HttpPost]
        public ActionResult Add(BranchMaster branch)
        {
            // check for dublicate before saving
            bool exists = db.BranchMasters.Any(b => b.BranchName == branch.BranchName);
            if (exists)
            {
                ModelState.AddModelError("", "A branch with that name already exits. ");
            }
            if (ModelState.IsValid)
            {
                db.BranchMasters.Add(branch);
                db.SaveChanges();
                return RedirectToAction("Index");
            }

            ViewBag.Corporates = new SelectList(db.CorporateMasters, "CorporateId", "CorporateName");


            return View("Index", db.BranchMasters.ToList());

        }
    }
}
