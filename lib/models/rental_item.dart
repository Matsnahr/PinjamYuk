import 'package:flutter/material.dart';

class RentalDurationOption {
  const RentalDurationOption({
    required this.label,
    required this.unitLabel,
    required this.price,
    this.badgeText,
  });

  final String label;
  final String unitLabel;
  final int price;
  final String? badgeText;
}

class PackageIncludeItem {
  const PackageIncludeItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

class RentalReview {
  const RentalReview({
    required this.reviewerName,
    required this.initials,
    required this.timeAgo,
    required this.rating,
    required this.comment,
  });

  final String reviewerName;
  final String initials;
  final String timeAgo;
  final double rating;
  final String comment;
}

class RentalItem {
  const RentalItem({
    required this.id,
    required this.name,
    this.fullName,
    required this.category,
    required this.imageAsset,
    this.galleryAssets = const [],
    required this.rating,
    required this.rentCount,
    required this.pricePerDay,
    required this.priceLabel,
    this.depositAmount = 150000,
    this.isAvailable = true,
    this.isOfficialGear = true,
    this.description = '',
    this.durationOptions = const [],
    this.packageSummaryLabel = '',
    this.packageItems = const [],
    this.reviews = const [],
  });

  final String id;
  final String name;
  final String? fullName;
  final String category;
  final String imageAsset;
  final List<String> galleryAssets;
  final double rating;
  final int rentCount;
  final int pricePerDay;
  final String priceLabel;
  final int depositAmount;
  final bool isAvailable;
  final bool isOfficialGear;
  final String description;
  final List<RentalDurationOption> durationOptions;
  final String packageSummaryLabel;
  final List<PackageIncludeItem> packageItems;
  final List<RentalReview> reviews;

  String get displayTitle => fullName ?? name;

  List<String> get effectiveGallery =>
      galleryAssets.isNotEmpty ? galleryAssets : [imageAsset];

  RentalItem copyWith({
    double? rating,
    int? rentCount,
    List<RentalReview>? reviews,
  }) {
    return RentalItem(
      id: id,
      name: name,
      fullName: fullName,
      category: category,
      imageAsset: imageAsset,
      galleryAssets: galleryAssets,
      rating: rating ?? this.rating,
      rentCount: rentCount ?? this.rentCount,
      pricePerDay: pricePerDay,
      priceLabel: priceLabel,
      depositAmount: depositAmount,
      isAvailable: isAvailable,
      isOfficialGear: isOfficialGear,
      description: description,
      durationOptions: durationOptions,
      packageSummaryLabel: packageSummaryLabel,
      packageItems: packageItems,
      reviews: reviews ?? this.reviews,
    );
  }

  static String formatRupiah(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      final reverseIndex = digits.length - i;
      buffer.write(digits[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp$buffer';
  }
}
