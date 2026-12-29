import 'package:flutter/material.dart';

class HayaaDemoApp extends StatelessWidget {
  const HayaaDemoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Hayaa Demo',
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8538AD)), scaffoldBackgroundColor: const Color(0xFFF8F5FB)),
    home: const HayaaDemoHome(),
  );
}

class HayaaDemoHome extends StatefulWidget {
  const HayaaDemoHome({super.key});
  @override
  State<HayaaDemoHome> createState() => _HayaaDemoHomeState();
}

class _HayaaDemoHomeState extends State<HayaaDemoHome> {
  int tab = 0;
  int coins = 1200;
  final rooms = <Map<String,String>>[
    {'name':'ملتقى الأصدقاء','owner':'أمير','members':'128','topic':'سوالف وترفيه'},
    {'name':'عالم الموسيقى','owner':'ليان','members':'86','topic':'غناء ومواهب'},
    {'name':'ليالي بغداد','owner':'سيف','members':'64','topic':'تعرف وأصدقاء'},
    {'name':'مجلس الوناسة','owner':'نور','members':'42','topic':'دردشة عامة'},
  ];
  void notice(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s + ' متاح للمعاينة فقط')));

  @override
  Widget build(BuildContext context) {
    final pages = [_home(), _posts(), _messages(), _games(), _profile()];
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFF7730A5), foregroundColor: Colors.white, title: const Text('Hayaa'), actions: [
        Center(child: Text('🪙 ' + coins.toString() + '  ')),
        IconButton(onPressed: () => notice('الإشعارات'), icon: const Icon(Icons.notifications_none)),
      ]),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab=v), destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label:'الرئيسية'),
        NavigationDestination(icon: Icon(Icons.dynamic_feed), label:'المنشورات'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label:'الرسائل'),
        NavigationDestination(icon: Icon(Icons.sports_esports), label:'الألعاب'),
        NavigationDestination(icon: Icon(Icons.person_outline), label:'أنا'),
      ]),
    );
  }

  Widget _home() => ListView(padding: const EdgeInsets.all(16), children: [
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors:[Color(0xFF9D55C5),Color(0xFF5C2389)]), borderRadius: BorderRadius.circular(18)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      Text('أهلاً بك في Hayaa 👋', style: TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),
      SizedBox(height:6), Text('أنت تتصفح بحساب ضيف تجريبي',style:TextStyle(color:Colors.white70)),
    ])),
    const SizedBox(height:18), const Text('اكتشف Hayaa',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),
    GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:3,childAspectRatio:1.05,children:[
      _shortcut(Icons.mic,'الغرف الصوتية',_rooms), _shortcut(Icons.card_giftcard,'الهدايا',()=>notice('الهدايا')),
      _shortcut(Icons.workspace_premium,'VIP',_vip), _shortcut(Icons.storefront,'المتجر',_store),
      _shortcut(Icons.groups,'العائلات',()=>notice('العائلات')), _shortcut(Icons.emoji_events,'الترتيب',()=>notice('الترتيب')),
    ]),
    const SizedBox(height:16), const Text('غرف مقترحة',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),
    ...rooms.asMap().entries.map((e)=>_roomTile(e.value,e.key)),
    OutlinedButton(onPressed:_rooms,child:const Text('عرض كل الغرف')),
  ]);

  Widget _posts() => ListView(padding:const EdgeInsets.all(16),children:[
    Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[const Text('المنشورات',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),FilledButton(onPressed:()=>notice('إنشاء منشور'),child:const Text('إضافة +'))]),
    _post('سارة','مساء الورد على أحلى ناس 🌸','قبل 5 دقائق'),
    _post('علي','منو صاحي نسولف؟ 😄','قبل 20 دقيقة'),
    _post('مريم','يومكم سعيد ومليان فرح ✨','قبل ساعة'),
  ]);

  Widget _messages() => ListView(padding:const EdgeInsets.all(16),children:[
    const Text('الرسائل',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
    ...[['ليان','هلا، شلونك؟'],['سيف','نشوفك بالغرفة'],['نور','مساء الخير 🌷']].map((m)=>ListTile(leading:const CircleAvatar(child:Icon(Icons.person)),title:Text(m[0]),subtitle:Text(m[1]),onTap:()=>_chat(m[0]))),
    const Text('المحادثات تجريبية ولا ترسل رسائل حقيقية.',style:TextStyle(color:Colors.grey)),
  ]);

  Widget _games() => ListView(padding:const EdgeInsets.all(16),children:[
    const Text('الألعاب',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
    _tile(Icons.casino,'صندوق الحظ','نقاط تجريبية',_play),
    _tile(Icons.emoji_events,'تحدي الأصدقاء','نتائج للمعاينة',_play),
    _tile(Icons.extension,'الألغاز','اختبر معلوماتك',_play),
    _tile(Icons.leaderboard,'الفائزون الآن','قائمة تجريبية',()=>notice('الفائزون')),
  ]);

  Widget _profile() => ListView(padding:const EdgeInsets.all(16),children:[
    const Center(child:Column(children:[
      CircleAvatar(radius:48,backgroundColor:Color(0xFFE7D5F2),child:Icon(Icons.person,size:55,color:Color(0xFF7730A5))),
      SizedBox(height:10),Text('ضيف Hayaa',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
      Text('GUEST-0001',style:TextStyle(color:Colors.grey)),Chip(label:Text('حساب ضيف')),
    ])),
    _tile(Icons.edit,'تعديل الملف الشخصي','الاسم والصورة والنبذة',()=>notice('تعديل الملف')),
    _tile(Icons.workspace_premium,'مستويات VIP','ستة مستويات',_vip),
    _tile(Icons.account_balance_wallet,'المحفظة والشحن','رصيد تجريبي: '+coins.toString(),_store),
    _tile(Icons.settings,'الإعدادات','اللغة والمظهر والإشعارات',()=>notice('الإعدادات')),
    _tile(Icons.info_outline,'حول التطبيق','نسخة استعراض محلية',()=>notice('حول التطبيق')),
  ]);

  Widget _shortcut(IconData i,String s,VoidCallback f)=>Card(child:InkWell(onTap:f,borderRadius:BorderRadius.circular(14),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(i,color:const Color(0xFF8236AA),size:30),const SizedBox(height:6),Text(s,textAlign:TextAlign.center,style:const TextStyle(fontSize:12))])));
  Widget _tile(IconData i,String t,String sub,VoidCallback f)=>Card(child:ListTile(leading:Icon(i,color:const Color(0xFF8236AA)),title:Text(t),subtitle:Text(sub),trailing:const Icon(Icons.chevron_left),onTap:f));
  Widget _roomTile(Map<String,String> r,int n)=>Card(child:ListTile(leading:const CircleAvatar(child:Icon(Icons.mic)),title:Text(r['name']!),subtitle:Text(r['topic']!+' • '+r['members']!+' مستمع'),trailing:const Icon(Icons.chevron_left),onTap:()=>_openRoom(n)));
  Widget _post(String n,String body,String time)=>Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[const CircleAvatar(child:Icon(Icons.person)),const SizedBox(width:8),Text(n,style:const TextStyle(fontWeight:FontWeight.bold)),const Spacer(),Text(time,style:const TextStyle(color:Colors.grey,fontSize:12))]),const SizedBox(height:14),Text(body,style:const TextStyle(fontSize:16)),const Divider(),const Row(children:[Icon(Icons.favorite_border),SizedBox(width:8),Text('إعجاب'),SizedBox(width:24),Icon(Icons.mode_comment_outlined),SizedBox(width:8),Text('تعليق')])])));

  void _rooms()=>showModalBottomSheet(context:context,isScrollControlled:true,builder:(c)=>SafeArea(child:SizedBox(height:MediaQuery.of(c).size.height*.75,child:ListView(padding:const EdgeInsets.all(16),children:[
    const Text('الغرف الصوتية',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
    ...rooms.asMap().entries.map((e)=>_roomTile(e.value,e.key)),
    FilledButton.icon(onPressed:(){Navigator.pop(c);_createRoom();},icon:const Icon(Icons.add),label:const Text('إنشاء غرفة تجريبية')),
  ]))));
  void _openRoom(int n)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>_DemoRoom(room:rooms[n],onAction:notice)));
  void _createRoom(){
    final c=TextEditingController(text:'غرفتي الجديدة');
    showDialog(context:context,builder:(d)=>AlertDialog(title:const Text('إنشاء غرفة تجريبية'),content:TextField(controller:c,decoration:const InputDecoration(labelText:'اسم الغرفة')),actions:[
      TextButton(onPressed:()=>Navigator.pop(d),child:const Text('إلغاء')),
      FilledButton(onPressed:(){setState(()=>rooms.insert(0,{'name':c.text.isEmpty?'غرفة جديدة':c.text,'owner':'ضيف Hayaa','members':'1','topic':'غرفة تجريبية'}));Navigator.pop(d);notice('تمت إضافة الغرفة محلياً');},child:const Text('إنشاء')),
    ]));
  }
  void _chat(String name){
    final c=TextEditingController();
    showDialog(context:context,builder:(d)=>AlertDialog(title:Text('محادثة '+name),content:TextField(controller:c,decoration:const InputDecoration(hintText:'رسالة تجريبية')),actions:[
      TextButton(onPressed:()=>Navigator.pop(d),child:const Text('إغلاق')),
      FilledButton(onPressed:(){Navigator.pop(d);notice('لم يتم إرسال الرسالة');},child:const Text('إرسال')),
    ]));
  }
  void _vip()=>showModalBottomSheet(context:context,builder:(_)=>SafeArea(child:ListView(padding:const EdgeInsets.all(18),shrinkWrap:true,children:[
    const Text('مستويات VIP',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
    ...List.generate(6,(i)=>ListTile(leading:CircleAvatar(child:Text((i+1).toString())),title:Text('VIP '+(i+1).toString()),subtitle:const Text('مستوى تجريبي للمعاينة'))),
  ])));
  void _store()=>showModalBottomSheet(context:context,builder:(c)=>SafeArea(child:ListView(padding:const EdgeInsets.all(18),shrinkWrap:true,children:[
    const Text('المتجر والمحفظة',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
    Text('رصيدك التجريبي: '+coins.toString()),
    ...[100,500,1000].map((v)=>ListTile(leading:const Icon(Icons.monetization_on,color:Colors.amber),title:Text(v.toString()+' عملة تجريبية'),onTap:(){setState(()=>coins+=v);Navigator.pop(c);notice('أضيفت '+v.toString()+' عملة');})),
  ])));
  void _play(){setState(()=>coins+=10);notice('ربحت 10 عملات تجريبية');}
}

class _DemoRoom extends StatelessWidget {
  const _DemoRoom({required this.room,required this.onAction});
  final Map<String,String> room;
  final void Function(String) onAction;
  @override
  Widget build(BuildContext context)=>Scaffold(
    appBar:AppBar(title:Text(room['name']!),backgroundColor:const Color(0xFF7730A5),foregroundColor:Colors.white),
    body:Column(children:[
      Container(width:double.infinity,padding:const EdgeInsets.all(18),color:const Color(0xFFF0E5F7),child:Column(children:[
        const Icon(Icons.mic,size:42,color:Color(0xFF7730A5)),Text(room['topic']!,style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
        Text('المضيف: '+room['owner']!+' • '+room['members']!+' مستمع'),
      ])),
      const Padding(padding:EdgeInsets.all(12),child:Text('مقاعد المايك التجريبية')),
      Expanded(child:GridView.count(crossAxisCount:5,children:List.generate(20,(i)=>Column(children:[
        CircleAvatar(backgroundColor:i==0?Colors.amber.shade100:Colors.deepPurple.shade50,child:Icon(i==0?Icons.person:Icons.mic_none,color:const Color(0xFF7730A5))),
        const SizedBox(height:4),Text(i==0?'ضيف':'مقعد '+(i+1).toString(),style:const TextStyle(fontSize:10)),
      ])))),
      Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[
        IconButton(onPressed:()=>onAction('المايك'),icon:const Icon(Icons.mic_none)),
        IconButton(onPressed:()=>onAction('الهدايا'),icon:const Icon(Icons.card_giftcard)),
        IconButton(onPressed:()=>onAction('الدردشة'),icon:const Icon(Icons.chat_bubble_outline)),
        IconButton(onPressed:()=>Navigator.pop(context),icon:const Icon(Icons.exit_to_app)),
      ]),
      const Padding(padding:EdgeInsets.only(bottom:10),child:Text('غرفة محلية تجريبية، لا يوجد بث صوتي حقيقي',style:TextStyle(color:Colors.grey,fontSize:12))),
    ]),
  );
}
