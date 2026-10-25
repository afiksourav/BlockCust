import 'package:paysecure/utils/app_constants.dart';
import '../../../controllers/app_controller.dart';

class DummyData {
  List<Category> categoryBigList = [
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].deposit.toString() == '1')
      Category(
        text: "Deposit",
        img: "$rootImageDir/add_fund.webp",
        subCategory: SubCategory(subText: ['Deposit', 'Deposit History']),
      ),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].payout.toString() == '1')
      Category(
        text: "Withdraw",
        img: "$rootImageDir/payout.webp",
        subCategory: SubCategory(subText: ['Withdraw', 'Withdraw History']),
      ),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].transfer.toString() == '1')
      Category(
        text: "Send Money",
        img: "$rootImageDir/money_transfer.webp",
        subCategory: SubCategory(subText: ['Send Money', 'Transfer List']),
      ),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].redeem.toString() == '1')
      Category(
        text: "Redeem",
        img: "$rootImageDir/redeem.webp",
        subCategory: SubCategory(subText: ['Generate New Code', 'Generated List', 'Insert Redeem Code']),
      ),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].escrow.toString() == '1')
      Category(
        text: "Escrow",
        img: "$rootImageDir/escrow.webp",
        subCategory: SubCategory(subText: ['Create a request', 'Escrow List']),
      ),
    Category(text: "Transaction", img: "$rootImageDir/transaction.webp", subCategory: SubCategory(subText: [''])),

    Category(text: "Dispute", img: "$rootImageDir/dispute.webp", subCategory: SubCategory(subText: [''])),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].qrPayment.toString() == '1')
      Category(text: "QR Payment", img: "$rootImageDir/qr_payment.webp", subCategory: SubCategory(subText: [''])),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].voucher.toString() == '1')
      Category(
        text: "Voucher",
        img: "$rootImageDir/voucher.webp",
        subCategory: SubCategory(subText: ['Create Voucher', 'Voucher List']),
      ),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].invoice.toString() == '1')
      Category(
        text: "Invoice",
        img: "$rootImageDir/invoice.webp",
        subCategory: SubCategory(subText: ['Create Invoice', 'Invoice List']),
      ),
    if (AppController.to.basicCtrlList.isNotEmpty && AppController.to.basicCtrlList[0].billPayment.toString() == '1')
      Category(
        text: "Pay Bill",
        img: "$rootImageDir/pay_bill.webp",
        subCategory: SubCategory(subText: ['Pay Bill', 'Pay List']),
      ),
    Category(text: "Support Ticket", img: "$rootImageDir/support.webp", subCategory: SubCategory(subText: [''])),
  ];
}

class Category {
  final String text;
  final String img;
  final SubCategory subCategory;
  Category({required this.text, required this.img, required this.subCategory});
}

class SubCategory {
  final List<String> subText;
  SubCategory({required this.subText});
}
