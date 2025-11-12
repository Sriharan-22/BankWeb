using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BankWeb.Models;

namespace BankWeb.Controllers
{
    public class CorporateController : Controller
    {
        private BankDBEntities db = new BankDBEntities();

        // Display all corporates
        public ActionResult Index()
        {
            var corporates = db.CorporateMasters.ToList();
            return View(corporates);
        }

        // Handle form submission for adding new corporate
        [HttpPost]
        public ActionResult Add(CorporateMaster corp)
        {
            // check for dublicate before saving
            bool exists = db.CorporateMasters.Any(c => c.CorporateName == corp.CorporateName);
            if(exists)
            {
                ModelState.AddModelError( "","A corporate with that name already exits. ");
            }
            if (ModelState.IsValid)
            {
                db.CorporateMasters.Add(corp);
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            return View("Index", db.CorporateMasters.ToList());
        }
    }
}
