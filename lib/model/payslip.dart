class PaySlip {
  String pdf;

  PaySlip({
    required this.pdf,
  });

  factory PaySlip.fromJson(Map<String, dynamic> json) => PaySlip(
        pdf: json["pdf"],
      );

  Map<String, dynamic> toJson() => {
        "pdf": pdf,
      };
}
