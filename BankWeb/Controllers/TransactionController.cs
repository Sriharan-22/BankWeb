using System;
using System.Linq;
using System.Web.Mvc;
using BankWeb.Models;

namespace BankWeb.Controllers
{
    public class TransactionController : Controller
    {
        private BankDBEntities db = new BankDBEntities();

        // Helper to get current balance
        private decimal GetBalance(long accountNumber)
        {
            var acc = db.Accounts.FirstOrDefault(a => a.AccountNumber == accountNumber);
            return acc != null ? (acc.OpeningBalance ?? 0m) : 0m;
        }



        // DEPOSIT PAGE
        public ActionResult Deposit(long? accountNumber)
        {
            ViewBag.Accounts = new SelectList(db.Accounts, "AccountNumber", "AccountNumber", accountNumber);
            ViewBag.CurrentBalance = accountNumber.HasValue ? (decimal?)GetBalance(accountNumber.Value) : null;
            return View();
        }

        [HttpPost]
        public ActionResult Deposit(long accountNumber, decimal amount)
        {
            var acc = db.Accounts.FirstOrDefault(a => a.AccountNumber == accountNumber);
            if (acc != null)
            {
                acc.OpeningBalance += amount;
                db.Transactions.Add(new Transaction
                {
                    AccountNumber = accountNumber,
                    TransactionType = "Deposit",
                    Amount = amount,
                    BalanceAfterTransaction = acc.OpeningBalance,
                    TransactionDate = DateTime.Now
                });
                db.SaveChanges();
            }
            return RedirectToAction("Deposit", new { accountNumber });
        }

        // WITHDRAW PAGE
        public ActionResult Withdraw(long? accountNumber)
        {
            ViewBag.Accounts = new SelectList(db.Accounts, "AccountNumber", "AccountNumber", accountNumber);
            ViewBag.CurrentBalance = accountNumber.HasValue ? (decimal?)GetBalance(accountNumber.Value) : null;
            ViewBag.Error = TempData["Error"];
            return View();
        }

        [HttpPost]
        public ActionResult Withdraw(long accountNumber, decimal amount)
        {
            var acc = db.Accounts.FirstOrDefault(a => a.AccountNumber == accountNumber);
            if (acc != null && acc.OpeningBalance >= amount)
            {
                acc.OpeningBalance -= amount;
                db.Transactions.Add(new Transaction
                {
                    AccountNumber = accountNumber,
                    TransactionType = "Withdraw",
                    Amount = amount,
                    BalanceAfterTransaction = acc.OpeningBalance,
                    TransactionDate = DateTime.Now
                });
                db.SaveChanges();
            }
            else
            {
                TempData["Error"] = "Insufficient Balance!";
            }
            return RedirectToAction("Withdraw", new { accountNumber });
        }

        // HISTORY PAGE
        public ActionResult History(long? accountNumber)
        {
            ViewBag.Accounts = new SelectList(db.Accounts, "AccountNumber", "AccountNumber", accountNumber);
            ViewBag.CurrentBalance = accountNumber.HasValue ? (decimal?)GetBalance(accountNumber.Value) : null;

            var txns = accountNumber.HasValue
                ? db.Transactions.Where(t => t.AccountNumber == accountNumber.Value)
                                 .OrderByDescending(t => t.TransactionDate)
                                 .ToList()
                : null;

            return View(txns);
        }
    }
}
