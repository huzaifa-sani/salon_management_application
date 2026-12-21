import 'package:cubit_template/features/customer/booking/model/time_slot_model.dart';
import 'package:cubit_template/features/customer/home/model/barber_model.dart';
import 'package:cubit_template/features/customer/home/model/service_model.dart';

class BookingDemoData {
  static const List<ServiceModel> allServices = [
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
      name: 'রয়্যাল বিয়ার্ড ট্রিম ও সেভ',
      categoryId: 'beard',
      price: 150.0,
      durationMinutes: 20,
      rating: 4.8,
      reviewCount: 94,
      imageUrl: 'https://images.unsplash.com/photo-1621605815971-fbc98d665033?w=300',
    ),
    ServiceModel(
      id: 's3',
      name: 'চারকোল ডিটক্স ফেসিয়াল',
      categoryId: 'facial',
      price: 500.0,
      durationMinutes: 45,
      rating: 4.9,
      reviewCount: 76,
      imageUrl: 'https://images.unsplash.com/photo-1512290900673-700200411b48?w=300',
    ),
    ServiceModel(
      id: 's4',
      name: 'হেড ও শোল্ডার রিফ্রেসিং ম্যাসেজ',
      categoryId: 'massage',
      price: 300.0,
      durationMinutes: 25,
      rating: 4.7,
      reviewCount: 62,
      imageUrl: 'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=300',
    ),
    ServiceModel(
      id: 's5',
      name: 'প্রিমিয়াম প্রোটিন হেয়ার স্পা',
      categoryId: 'haircut',
      price: 700.0,
      durationMinutes: 60,
      rating: 4.9,
      reviewCount: 45,
      imageUrl: 'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=300',
    ),
    ServiceModel(
      id: 's6',
      name: 'ফ্যাশন হেয়ার কালার ও হাইলাইট',
      categoryId: 'color',
      price: 1200.0,
      durationMinutes: 75,
      rating: 4.8,
      reviewCount: 38,
      imageUrl: 'https://images.unsplash.com/photo-1562322140-8baeececf3df?w=300',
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
    BarberModel(
      id: 'b4',
      name: 'হাসান সাকিব',
      role: 'ফেসিয়াল স্পেশালিস্ট',
      rating: 4.9,
      completedJobs: 290,
      isFree: true,
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    ),
  ];

  static const List<TimeSlotModel> morningSlots = [
    TimeSlotModel(id: 't1', timeLabel: '১০:০০ AM', period: 'সকাল', isAvailable: true),
    TimeSlotModel(id: 't2', timeLabel: '১০:৩০ AM', period: 'সকাল', isAvailable: false),
    TimeSlotModel(id: 't3', timeLabel: '১১:০০ AM', period: 'সকাল', isAvailable: true),
    TimeSlotModel(id: 't4', timeLabel: '১১:৩০ AM', period: 'সকাল', isAvailable: true),
  ];

  static const List<TimeSlotModel> afternoonSlots = [
    TimeSlotModel(id: 't5', timeLabel: '০২:০০ PM', period: 'দুপুর', isAvailable: true),
    TimeSlotModel(id: 't6', timeLabel: '০২:৩০ PM', period: 'দুপুর', isAvailable: true),
    TimeSlotModel(id: 't7', timeLabel: '০৩:০০ PM', period: 'দুপুর', isAvailable: false),
    TimeSlotModel(id: 't8', timeLabel: '০৩:৩০ PM', period: 'দুপুর', isAvailable: true),
    TimeSlotModel(id: 't9', timeLabel: '০৪:০০ PM', period: 'বিকাল', isAvailable: true),
    TimeSlotModel(id: 't10', timeLabel: '০৪:৩০ PM', period: 'বিকাল', isAvailable: true),
  ];

  static const List<TimeSlotModel> eveningSlots = [
    TimeSlotModel(id: 't11', timeLabel: '০৬:০০ PM', period: 'সন্ধ্যা', isAvailable: true),
    TimeSlotModel(id: 't12', timeLabel: '০৬:৩০ PM', period: 'সন্ধ্যা', isAvailable: false),
    TimeSlotModel(id: 't13', timeLabel: '০৭:০০ PM', period: 'সন্ধ্যা', isAvailable: true),
    TimeSlotModel(id: 't14', timeLabel: '০৭:৩০ PM', period: 'সন্ধ্যা', isAvailable: true),
  ];
}
