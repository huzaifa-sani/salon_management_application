import 'package:cubit_template/core/widgets/app_status_badge.dart';
import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:cubit_template/features/customer/home/model/category_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';
import 'package:cubit_template/features/customer/home/model/upcoming_booking_model.dart';
import 'package:material_ui/material_ui.dart';

class HomeDemoData {
  static const UpcomingBookingModel upcomingBooking = UpcomingBookingModel(
    id: 'B-1029',
    serviceName: 'স্মার্ট হেয়ারকাট + দাড়ি সেট',
    barberName: 'রাফসান আহমেদ',
    barberAvatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    date: 'আজ, ১০ মার্চ',
    time: 'বিকাল ০৪:৩০',
    price: 350.0,
    status: AppBadgeType.confirmed,
  );

  static const List<CategoryModel> categories = [
    CategoryModel(id: 'all', name: 'সব', icon: Icons.grid_view_rounded, isSelected: true),
    CategoryModel(id: 'haircut', name: 'হেয়ারকাট', icon: Icons.content_cut_rounded),
    CategoryModel(id: 'beard', name: 'দাড়ি ট্রিম', icon: Icons.face_retouching_natural_rounded),
    CategoryModel(id: 'facial', name: 'ফেসিয়াল', icon: Icons.clean_hands_rounded),
    CategoryModel(id: 'massage', name: 'ম্যাসেজ', icon: Icons.spa_rounded),
    CategoryModel(id: 'color', name: 'কালার', icon: Icons.palette_rounded),
  ];

  static const List<ServiceModel> popularServices = [
    ServiceModel(
      id: 's1',
      name: 'হেয়ারকাট ও স্টাইলিং',
      categoryId: 'haircut',
      price: 250.0,
      durationMinutes: 30,
      rating: 4.9,
      reviewCount: 128,
      imageUrl: 'https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=300',
    ),
    ServiceModel(
      id: 's2',
      name: 'রয়্যাল বিয়ার্ড ট্রিম',
      categoryId: 'beard',
      price: 150.0,
      durationMinutes: 20,
      rating: 4.8,
      reviewCount: 94,
      imageUrl: 'https://images.unsplash.com/photo-1621605815971-fbc98d665033?w=300',
    ),
    ServiceModel(
      id: 's3',
      name: 'চারকোল ফেসিয়াল স্পা',
      categoryId: 'facial',
      price: 500.0,
      durationMinutes: 45,
      rating: 4.9,
      reviewCount: 76,
      imageUrl: 'https://images.unsplash.com/photo-1512290900673-700200411b48?w=300',
    ),
    ServiceModel(
      id: 's4',
      name: 'অর্গানিক হেড ম্যাসেজ',
      categoryId: 'massage',
      price: 300.0,
      durationMinutes: 25,
      rating: 4.7,
      reviewCount: 62,
      imageUrl: 'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=300',
    ),
  ];

  static const List<BarberModel> barbers = [
    BarberModel(
      id: 'b1',
      name: 'রাফসান আহমেদ',
      role: 'সিনিয়র স্টাইলিস্ট',
      rating: 4.9,
      completedJobs: 340,
      isFree: true,
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    ),
    BarberModel(
      id: 'b2',
      name: 'তানভীর হোসাইন',
      role: 'বিয়ার্ড বিশেষজ্ঞ',
      rating: 4.8,
      completedJobs: 210,
      isFree: false,
      avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
    ),
    BarberModel(
      id: 'b3',
      name: 'আরিফ মাহমুদ',
      role: 'হেয়ার কালারিস্ট',
      rating: 4.7,
      completedJobs: 185,
      isFree: true,
      avatarUrl: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=150',
    ),
  ];
}
