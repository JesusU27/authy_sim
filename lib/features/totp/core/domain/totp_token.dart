/*

const TokenSchema = new Schema(
  {
    userId: { type: Types.ObjectId, required: true, index: true },
    issuer: { type: String, required: true },
    account: { type: String, required: true },
    secretEncrypted: { type: String, required: true },
    algorithm: { type: String, default: "SHA1" },
    digits: { type: Number, default: 6 },
    period: { type: Number, default: 30 },
    deletedAt: { type: Date, default: null },
  },
  { timestamps: true }
);

*/


import 'dart:typed_data';

enum TotpAlgorithm {
  sha1,
  sha256,
  sha512,
}

class TotpToken {
  final String id; // uuid interno
  final String issuer; // GitHub, Google
  final String account; // email/user
  final Uint8List secret; // ya decodificado base32
  final int digits; // 6 u 8
  final int period; // 30
  final TotpAlgorithm algorithm;

  const TotpToken({
    required this.id,
    required this.issuer,
    required this.account,
    required this.secret,
    this.digits = 6,
    this.period = 30,
    this.algorithm = TotpAlgorithm.sha1,
  });
}
