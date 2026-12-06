import 'package:flutter/material.dart';

void main() => runApp(const NeighborhoodApp());

const neighborhoods = <String>[
  'انتخاب محله', 'سلسبیل شمالی', 'سلسبیل جنوبی', 'هاشمی', 'جیحون', 'کارون',
  'آذری', 'امامزاده عبدالله', 'بریانک', 'هفت‌چنار', 'زنجان',
];

class NeighborhoodApp extends StatelessWidget {
  const NeighborhoodApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'راهنمای محله',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff176b58)), useMaterial3: true, fontFamily: 'Roboto'),
    builder: (context, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
    home: const HomePage(),
  );
}

class Entry {
  final String title, subtitle, neighborhood, description;
  final bool person;
  const Entry(this.title,this.subtitle,this.neighborhood,this.description,{this.person=false});
}
const people = [
 Entry('خانم نرگس احمدی','خیاطی و تعمیر لباس','سلسبیل','خدمات خیاطی، تعمیر لباس و سفارش دوخت در محله.',person:true),
 Entry('آقای رضا محمدی','نانوایی سنگک','جیحون','نان تازه و خدمات روزانه برای همسایه‌ها.'),
 Entry('دکتر مینا کریمی','پزشک عمومی','هاشمی','پذیرش با هماهنگی قبلی؛ اطلاعات نمونه است.',person:true),
];
const places = [
 Entry('پارک محلی هفت‌چنار','فضای سبز و بازی کودکان','هفت‌چنار','فضایی برای استراحت و گردش خانواده‌ها.'),
 Entry('کتابخانه محله','فرهنگی','کارون','کتابخانه و برنامه‌های فرهنگی محلی.'),
 Entry('بازارچه محلی','خرید روزانه','آذری','فروشگاه‌ها و خدمات نزدیک به خانه.'),
];

class HomePage extends StatefulWidget { const HomePage({super.key}); @override State<HomePage> createState()=>_HomePageState(); }
class _HomePageState extends State<HomePage> {
 int tab=0; String area=neighborhoods.first;
 @override Widget build(BuildContext context) {
  final items=tab==0?people:places;
  return Scaffold(appBar: AppBar(title: const Text('راهنمای محله'), centerTitle: false, actions:[IconButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AdminPage())),icon:const Icon(Icons.admin_panel_settings_outlined),tooltip:'مدیریت')]),
   body: ListView(padding: const EdgeInsets.all(16), children:[
    Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:const Color(0xffe5f3ee),borderRadius:BorderRadius.circular(20)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('محله‌ات را بهتر بشناس',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:6),const Text('راهنمای نمونه برای همسایه‌های منطقه ۱۰ تهران'),const SizedBox(height:12),DropdownButtonFormField<String>(value:area,decoration:const InputDecoration(labelText:'محله',border:OutlineInputBorder(),filled:true,fillColor:Colors.white),items:neighborhoods.map((n)=>DropdownMenuItem(value:n,child:Text(n))).toList(),onChanged:(v)=>setState(()=>area=v??area))])),
    const SizedBox(height:18), SegmentedButton<int>(segments:const [ButtonSegment(value:0,label:Text('شخصیت‌ها'),icon:Icon(Icons.person_outline)),ButtonSegment(value:1,label:Text('مکان‌ها'),icon:Icon(Icons.place_outlined))],selected:{tab},onSelectionChanged:(s)=>setState(()=>tab=s.first)),
    const SizedBox(height:16),SizedBox(height:170,child:PageView(children:[_FeatureCard(title:tab==0?'همسایه‌های فعال':'جاهای دیدنی محله',subtitle:'چند نمونه برای شروع راهنمای محلی'),_FeatureCard(title:'اطلاعات نمونه',subtitle:'محتوا پس از راه‌اندازی توسط مدیر تکمیل می‌شود.')])),
    const SizedBox(height:18),Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Text(tab==0?'شخصیت‌های محله':'مکان‌های محله',style:Theme.of(context).textTheme.titleLarge),Text('${items.length} مورد')]),
    ...items.map((e)=>EntryTile(entry:e)),
   ]), floatingActionButton:FloatingActionButton.extended(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const RegistrationPage())),icon:const Icon(Icons.add),label:const Text('ثبت مورد جدید')));
 }
}
class _FeatureCard extends StatelessWidget {final String title,subtitle;const _FeatureCard({required this.title,required this.subtitle});@override Widget build(BuildContext context)=>Card(color:const Color(0xff176b58),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(18)),child:Padding(padding:const EdgeInsets.all(22),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[const Icon(Icons.explore_outlined,color:Colors.white,size:34),const SizedBox(height:12),Text(title,style:const TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),Text(subtitle,style:const TextStyle(color:Colors.white70))])));}
class EntryTile extends StatelessWidget {final Entry entry;const EntryTile({super.key,required this.entry});@override Widget build(BuildContext context)=>Card(child:ListTile(leading:CircleAvatar(child:Icon(entry.person?Icons.person:Icons.place)),title:Text(entry.title),subtitle:Text('${entry.subtitle} · ${entry.neighborhood}'),trailing:const Icon(Icons.chevron_left),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>DetailPage(entry:entry)))));}
class DetailPage extends StatelessWidget {final Entry entry;const DetailPage({super.key,required this.entry});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(entry.title)),body:ListView(padding:const EdgeInsets.all(20),children:[Container(height:170,decoration:BoxDecoration(color:const Color(0xffe5f3ee),borderRadius:BorderRadius.circular(18)),child:Icon(entry.person?Icons.person:Icons.place,size:72,color:const Color(0xff176b58))),const SizedBox(height:18),Text(entry.title,style:Theme.of(context).textTheme.headlineSmall),Text(entry.subtitle,style:Theme.of(context).textTheme.titleMedium),ListTile(leading:const Icon(Icons.location_on_outlined),title:Text(entry.neighborhood)),const SizedBox(height:8),Text(entry.description),const SizedBox(height:22),PlaceholderCard(title:entry.person?'کارت ویزیت قابل چاپ':'کارت مکان و QR'),const SizedBox(height:8),const Text('این بخش نمایشی است؛ چاپ، تولید QR و اشتراک‌گذاری هنوز پیاده‌سازی نشده است.',style:TextStyle(color:Colors.black54))]));}
class PlaceholderCard extends StatelessWidget {final String title;const PlaceholderCard({super.key,required this.title});@override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(border:Border.all(color:Colors.teal),borderRadius:BorderRadius.circular(14)),child:Row(children:[const Icon(Icons.qr_code_2,size:38),const SizedBox(width:12),Expanded(child:Text(title,style:const TextStyle(fontWeight:FontWeight.bold))),const Icon(Icons.print_outlined)]));}
class RegistrationPage extends StatefulWidget {const RegistrationPage({super.key});@override State<RegistrationPage> createState()=>_RegistrationPageState();}
class _RegistrationPageState extends State<RegistrationPage>{final form=GlobalKey<FormState>();bool person=false;String area=neighborhoods.first;@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('ثبت مورد جدید')),body:Form(key:form,child:ListView(padding:const EdgeInsets.all(18),children:[const Text('فرم پیشنهادی برای ارسال اطلاعات به مدیر. در نسخه فعلی چیزی ذخیره یا ارسال نمی‌شود.'),const SizedBox(height:12),SegmentedButton<bool>(segments:const [ButtonSegment(value:false,label:Text('مکان')),ButtonSegment(value:true,label:Text('شخصیت'))],selected:{person},onSelectionChanged:(s)=>setState(()=>person=s.first)),const SizedBox(height:12),TextFormField(decoration:InputDecoration(labelText:person?'نام و نام خانوادگی':'نام مکان'),validator:(v)=>v==null||v.isEmpty?'این فیلد را تکمیل کنید':null),TextFormField(decoration:const InputDecoration(labelText:'عنوان یا نوع فعالیت'),validator:(v)=>v==null||v.isEmpty?'این فیلد را تکمیل کنید':null),TextFormField(decoration:const InputDecoration(labelText:'توضیحات'),maxLines:3),DropdownButtonFormField<String>(value:area,decoration:const InputDecoration(labelText:'محله'),items:neighborhoods.map((n)=>DropdownMenuItem(value:n,child:Text(n))).toList(),onChanged:(v)=>setState(()=>area=v??area)),TextFormField(decoration:const InputDecoration(labelText:'راه ارتباطی (اختیاری)')),const SizedBox(height:16),FilledButton.icon(onPressed:(){if(form.currentState!.validate())ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('فرم نمایشی است و اطلاعات ذخیره یا ارسال نشد.')));},icon:const Icon(Icons.send_outlined),label:const Text('بررسی اطلاعات'))])));}
class AdminPage extends StatelessWidget {const AdminPage({super.key});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('مدیریت محتوا')),body:ListView(padding:const EdgeInsets.all(20),children:[const Icon(Icons.admin_panel_settings_outlined,size:56),const SizedBox(height:12),Text('پنل مدیریت در نسخه بعدی',style:Theme.of(context).textTheme.titleLarge),const SizedBox(height:8),const Text('این صفحه فقط جایگاه نمونه برای بررسی و تایید موارد ارسالی است. ورود مدیر، ذخیره‌سازی و فرایند تایید هنوز پیاده‌سازی نشده‌اند.'),const SizedBox(height:18),const Card(child:ListTile(leading:Icon(Icons.pending_actions),title:Text('موارد در انتظار بررسی'),subtitle:Text('فعلاً داده‌ای در این بخش وجود ندارد')))]));}
