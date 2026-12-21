# Dealer Management System — Free Starter Demo

## Demo চালানো
1. `index.html` ফাইলটি Chrome-এ খুলুন।
2. Demo Login থেকে মালিক বা SR-01…SR-10 বেছে নিন।
3. পণ্য, অর্ডার, অনুমোদন, বাতিল, ডেলিভারি, রিটার্ন ও রিপোর্ট পরীক্ষা করুন।

## গুরুত্বপূর্ণ সীমাবদ্ধতা
এটি একটি local browser demo। ডেটা ওই ব্রাউজারের Local Storage-এ থাকে; অন্য ফোন/কম্পিউটারে শেয়ার হয় না।
Demo role selector প্রকৃত নিরাপদ লগইন নয়। তাই এটি দিয়ে বাস্তব ক্রেতার বাকি বা ব্যবসার হিসাব চালাবেন না।
বাস্তব ব্যবহারের আগে Supabase Auth, Row Level Security (RLS), transactional database functions, backup ও audit log আবশ্যক।
অর্ডার জমা হলেই ডেমোতে স্টক কমে; মালিক বাতিল করলে স্টক ফেরত আসে; ডেলিভারির সময় দ্বিতীয়বার কমে না।
রিপোর্টের লাভ হলো gross profit; ভাড়া, বেতন, পরিবহন ও অন্যান্য খরচ বাদ দেওয়া হয়নি।

## বিনামূল্যের অনলাইন সংস্করণের পরিকল্পনা
1. GitHub repository তৈরি করে ফাইল আপলোড করুন।
2. Supabase Free project খুলে schema.sql পর্যালোচনা করে চালান।
3. RLS policies ও secure transactional RPC তৈরি করুন।
4. Vercel-এ deploy করুন। Free/Hobby plan-এর বর্তমান ব্যবহার ও commercial terms যাচাই করুন।
কোনো password, service-role key বা secret key public repository-তে দেবেন না।
