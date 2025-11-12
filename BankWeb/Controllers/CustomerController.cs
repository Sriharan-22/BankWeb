using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BankWeb.Models;

namespace BankWeb.Controllers
{
    public class CustomerController : Controller
    {
        BankDBEntities db = new BankDBEntities();

        // GET: /Customer/
        public ActionResult Index(int? corporateId)
        {
            ViewBag.Corporates = new SelectList(db.CorporateMasters, "CorporateId", "CorporateName", corporateId);

            if (corporateId.HasValue)
            {
                // Filter branch list for the selected corporate
                ViewBag.Branches = new SelectList(db.BranchMasters.Where(b => b.CorporateId == corporateId.Value), "BranchId", "BranchName");
            }
            else
            {
                ViewBag.Branches = new SelectList(Enumerable.Empty<SelectListItem>(), "Value", "Text");
            }

            var customers = db.Customers.ToList();
            return View(customers);
        }

        [HttpPost]
        public ActionResult Add(Customer cus)
        {
            // check for dublicate before saving
            bool exists = db.Customers.Any(c => c.Name == cus.Name && c.BranchId == cus.BranchId);
            if (exists)
            {
                ModelState.AddModelError("", "A customer with that name already exits in the selected branch. ");
            }
            if (ModelState.IsValid)
            {
                db.Customers.Add(cus);
                db.SaveChanges();
                return RedirectToAction("Index");
            }

            // Reload dropdowns if form has errors
            ViewBag.Corporates = new SelectList(db.CorporateMasters, "CorporateId", "CorporateName", cus.CorporateId);
            ViewBag.Branches = new SelectList(db.BranchMasters.Where(b => b.CorporateId == cus.CorporateId), "BranchId", "BranchName", cus.BranchId);

            return View("Index", db.Customers.ToList());
        }
    }
}
