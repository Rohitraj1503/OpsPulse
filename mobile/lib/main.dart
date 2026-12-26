import 'package:flutter/material.dart';

const lime = Color(0xFF9AF45D);
const bg = Color(0xFF080D0B);
const panel = Color(0xFF151D19);
const panel2 = Color(0xFF202A24);
const muted = Color(0xFF9AA69D);

void main() => runApp(const OpsPulseApp());

class OpsPulseApp extends StatelessWidget {
  const OpsPulseApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'OpsPulse',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: lime, surface: panel),
      textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Roboto', bodyColor: Colors.white, displayColor: Colors.white),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: panel2,
        hintStyle: const TextStyle(color: muted, fontSize: 13),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: Color(0xFF344139))),
      ),
    ),
    home: const SplashScreen(),
  );
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 52});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size, alignment: Alignment.center,
    decoration: BoxDecoration(color: lime.withOpacity(.12), borderRadius: BorderRadius.circular(size*.28), border: Border.all(color: lime.withOpacity(.35))),
    child: Text('P', style: TextStyle(color: lime, fontSize: size*.72, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic)),
  );
}

class SplashScreen extends StatefulWidget { const SplashScreen({super.key}); @override State<SplashScreen> createState()=>_SplashScreenState(); }
class _SplashScreenState extends State<SplashScreen> {
 @override void initState(){super.initState(); Future.delayed(const Duration(milliseconds: 900),(){if(mounted) Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const RoleScreen()));});}
 @override Widget build(BuildContext context)=>Scaffold(body:Container(decoration:const BoxDecoration(gradient:RadialGradient(center:Alignment(0,.7),radius:1.1,colors:[Color(0xFF18301D),bg])),child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[const BrandMark(size:86),const SizedBox(height:18),const Text('OpsPulse',style:TextStyle(fontSize:34,fontWeight:FontWeight.w800,letterSpacing:-1.2)),const SizedBox(height:8),Text('Business Operations Platform',style:TextStyle(color:muted)),const SizedBox(height:38),const SizedBox(width:150,child:LinearProgressIndicator(color:lime,backgroundColor:panel))]))));
 }
}

class RoleScreen extends StatelessWidget {
 const RoleScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:Padding(padding:const EdgeInsets.all(24),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const SizedBox(height:20),const BrandMark(),const SizedBox(height:30),const Text('Choose Your Role',style:TextStyle(fontSize:27,fontWeight:FontWeight.w800)),const SizedBox(height:8),Text('Get a personalized experience for your work.',style:TextStyle(color:muted)),const SizedBox(height:28),
 _RoleTile(icon:Icons.admin_panel_settings_outlined,title:'Owner / Admin',subtitle:'Full business control, insights and configuration',selected:true,onTap:()=>_go(context,'Owner')),
 _RoleTile(icon:Icons.groups_2_outlined,title:'Employee',subtitle:'Manage assigned tasks, records and operations',onTap:()=>_go(context,'Employee')),
 _RoleTile(icon:Icons.local_shipping_outlined,title:'Driver',subtitle:'View trips, update deliveries and share location',onTap:()=>_go(context,'Driver')),
 const Spacer(),SizedBox(width:double.infinity,child:ElevatedButton(onPressed:()=>_go(context,'Owner'),child:const Text('Continue  →'))),const SizedBox(height:12),Center(child:Text('Already have an account?  Sign in',style:TextStyle(color:muted,fontSize:12)))
 ]))));
 void _go(BuildContext c,String role)=>Navigator.pushReplacement(c,MaterialPageRoute(builder:(_)=>MobileShell(role:role)));
}
class _RoleTile extends StatelessWidget {
 const _RoleTile({required this.icon,required this.title,required this.subtitle,this.selected=false,required this.onTap});
 final IconData icon;final String title,subtitle;final bool selected;final VoidCallback onTap;
 @override Widget build(BuildContext context)=>InkWell(onTap:onTap,child:Container(margin:const EdgeInsets.only(bottom:12),padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:selected?const Color(0xFF1D3020):panel,borderRadius:BorderRadius.circular(15),border:Border.all(color:selected?lime:const Color(0xFF303C34))),child:Row(children:[Icon(icon,color:selected?lime:muted,size:27),const SizedBox(width:14),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:5),Text(subtitle,style:TextStyle(color:muted,fontSize:11))])),Icon(selected?Icons.radio_button_checked:Icons.radio_button_off,color:selected?lime:muted)])));
}

class MobileShell extends StatefulWidget { const MobileShell({super.key,required this.role});final String role;@override State<MobileShell> createState()=>_MobileShellState();}
class _MobileShellState extends State<MobileShell>{
 int index=0; final List<String> ownerTabs=['Home','Fleet','Tasks','Records','More']; final List<String> driverTabs=['Home','Trips','Tasks','Records','Profile'];
 @override Widget build(BuildContext context){
 final tabs=widget.role=='Driver'?driverTabs:ownerTabs;
 final pages=<Widget>[HomePage(role:widget.role),widget.role=='Driver'?const DriverTripPage():FleetPage(),TasksPage(),DeliveriesPage(),MorePage(role:widget.role)];
 return Scaffold(body:SafeArea(child:pages[index]),floatingActionButton:FloatingActionButton.small(backgroundColor:lime,foregroundColor:bg,onPressed:()=>_openCreate(context),child:const Icon(Icons.add)),bottomNavigationBar:NavigationBar(backgroundColor:const Color(0xFF101713),indicatorColor:lime.withOpacity(.18),selectedIndex:index,onDestinationSelected:(v)=>setState(()=>index=v),destinations:List.generate(5,(i)=>NavigationDestination(icon:Icon(_icons[i]),selectedIcon:Icon(_icons[i],color:lime),label:tabs[i]))));
 }
 final _icons=[Icons.home_outlined,Icons.local_shipping_outlined,Icons.checklist_outlined,Icons.inventory_2_outlined,Icons.more_horiz];
 void _openCreate(BuildContext c)=>showModalBottomSheet(context:c,backgroundColor:panel,builder:(_)=>SafeArea(child:Wrap(children:[for(final item in ['Add Vehicle','Add Driver','New Delivery','Fuel Entry','Report Issue'])ListTile(leading:const Icon(Icons.add_circle_outline,color:lime),title:Text(item),onTap:(){Navigator.pop(c);if(item=='Fuel Entry')Navigator.push(c,MaterialPageRoute(builder:(_)=>const FuelFormPage()));})])));
}

class HomePage extends StatelessWidget {
 const HomePage({super.key,required this.role});final String role;
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.fromLTRB(18,16,18,100),children:[
 Row(children:[const BrandMark(size:35),const SizedBox(width:10),const Text('OpsPulse',style:TextStyle(fontSize:18,fontWeight:FontWeight.w800)),const Spacer(),const Icon(Icons.notifications_none),const SizedBox(width:14),const CircleAvatar(radius:17,backgroundColor:panel2,child:Text('RR',style:TextStyle(color:lime,fontSize:11)))]),
 const SizedBox(height:25),Text('Good Morning, Rohit 👋',style:TextStyle(color:muted)),const SizedBox(height:5),Text(role=='Driver'?'Your workday at a glance':'Your Operations at a Glance',style:const TextStyle(fontSize:23,fontWeight:FontWeight.w800)),const SizedBox(height:5),Text(role=='Driver'?'Stay on top of today’s trip and deliveries':'Real-time fleet, deliveries and business performance',style:TextStyle(color:muted,fontSize:12)),
 const SizedBox(height:20),
 if(role=='Driver') ...[
  _SectionCard(title:"Today's Trip",trailing:'● Online',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const _TaskLine(title:'DLV-7842',sub:'Warehouse, Chennai · 09:00 AM',tag:'In Progress'),const SizedBox(height:8),const _TaskLine(title:'SRM Campus, Ramapuram',sub:'Next delivery · 11:30 AM',tag:'Next Stop'),SizedBox(width:double.infinity,child:ElevatedButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Delivery update saved locally (demo).'))),child:const Text('Update Delivery  →')))])),
  const SizedBox(height:13),GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:9,crossAxisSpacing:9,childAspectRatio:1.8,children:const [_Metric(icon:Icons.inventory_2_outlined,value:'3',label:'My Deliveries'),_Metric(icon:Icons.navigation_outlined,value:'Go',label:'Navigation'),_Metric(icon:Icons.local_gas_station_outlined,value:'Fuel',label:'Fuel Entry'),_Metric(icon:Icons.report_problem_outlined,value:'Help',label:'Report Issue')]),
 ] else ...[
  GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.55,children:const [_Metric(icon:Icons.local_shipping_outlined,value:'25',label:'Vehicles'),_Metric(icon:Icons.groups_outlined,value:'30',label:'Drivers'),_Metric(icon:Icons.inventory_2_outlined,value:'200',label:'Deliveries'),_Metric(icon:Icons.currency_rupee,value:'12.4L',label:'Monthly Cost')]),
  const SizedBox(height:15),_SectionCard(title:'Operations Overview',trailing:'Last 7 Days',child:SizedBox(height:145,child:CustomPaint(painter:TrendPainter(),child:const SizedBox.expand()))),
 ],
 const SizedBox(height:14),_SectionCard(title:role=='Owner'?'My Tasks (5)':'Assigned Tasks',trailing:'View All',child:Column(children:const [_TaskLine(title:'Update fuel record',sub:'Vehicle: JH10CD5678',tag:'Due Today'),_TaskLine(title:'Upload maintenance bill',sub:'Vehicle: BR01CD4567',tag:'Due Today'),_TaskLine(title:'Stock inward entry',sub:'Warehouse',tag:'Tomorrow')])),
 const SizedBox(height:14),_SectionCard(title:'Recent Activity',trailing:'View All',child:Column(children:const [_TaskLine(title:'Delivery DEL-7842 completed',sub:'Delivered to SRM Campus',tag:'Done'),_TaskLine(title:'New task assigned',sub:'Update maintenance record',tag:'New')]))
 ]);
}

class _Metric extends StatelessWidget {const _Metric({required this.icon,required this.value,required this.label});final IconData icon;final String value,label;@override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(14),border:Border.all(color:const Color(0xFF303C34))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:lime,size:19),const Spacer(),Text(value,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w800)),Text(label,style:TextStyle(color:muted,fontSize:11))]));}
class _SectionCard extends StatelessWidget{const _SectionCard({required this.title,required this.child,this.trailing});final String title;final Widget child;final String? trailing;@override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(15),border:Border.all(color:const Color(0xFF303C34))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:14)),const Spacer(),if(trailing!=null)Text(trailing!,style:const TextStyle(color:lime,fontSize:10))]),const SizedBox(height:13),child]));}
class _TaskLine extends StatelessWidget{const _TaskLine({required this.title,required this.sub,required this.tag});final String title,sub,tag;@override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:13),child:Row(children:[const Icon(Icons.circle_outlined,color:muted,size:17),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w600)),const SizedBox(height:3),Text(sub,style:TextStyle(color:muted,fontSize:10))])),Text(tag,style:const TextStyle(color:lime,fontSize:10))]));}

class FleetPage extends StatelessWidget{const FleetPage({super.key});final data=const [['JH10AB1234','Tata Ultra · 7.5 Ton','Running'],['BR01CD4567','Ashok Leyland · 10 Ton','On Trip'],['TN09EF7890','Eicher · 5 Ton','Idle'],['KA03GH1122','Tata Ace · 2 Ton','Service']];@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[const _PageHeader(title:'Fleet',subtitle:'Vehicles and live fleet status'),const SizedBox(height:18),const _Tabs(labels:['Vehicles','Drivers','Live Map']),const SizedBox(height:14),TextField(decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search vehicle, number...')),const SizedBox(height:12),for(final v in data)Container(margin:const EdgeInsets.only(bottom:10),padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(14),border:Border.all(color:const Color(0xFF303C34))),child:Row(children:[Container(width:57,height:52,decoration:BoxDecoration(color:panel2,borderRadius:BorderRadius.circular(10)),child:const Icon(Icons.local_shipping_outlined,color:lime,size:27)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(v[0],style:const TextStyle(fontWeight:FontWeight.bold)),Text(v[1],style:TextStyle(color:muted,fontSize:10)),const SizedBox(height:6),_Status(text:v[2])])),const Icon(Icons.more_vert,color:muted)])])]);}
class DriverTripPage extends StatelessWidget {
 const DriverTripPage({super.key});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
 const _PageHeader(title:'Today’s Trip',subtitle:'Your assigned route and delivery stops'),
 const SizedBox(height:16),
 const _SectionCard(title:'Active Trip · DLV-7842',trailing:'In Progress',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 _TaskLine(title:'Warehouse, Chennai',sub:'Pickup · 09:00 AM',tag:'Completed'),
 _TaskLine(title:'SRM Campus, Ramapuram',sub:'Delivery · 11:30 AM',tag:'Next Stop'),
 _TaskLine(title:'Patna Warehouse',sub:'Final destination',tag:'Upcoming')
 ])),
 const SizedBox(height:14),
 _SectionCard(title:'Trip Actions',child:Column(children:[
 SizedBox(width:double.infinity,child:ElevatedButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Navigation requires map integration.'))),child:const Text('Open Navigation'))),
 const SizedBox(height:8),
 SizedBox(width:double.infinity,child:OutlinedButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const FuelFormPage())),child:const Text('Add Fuel Record'))),
 ]))
 ]);
}
class DeliveriesPage extends StatelessWidget{const DeliveriesPage({super.key});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[const _PageHeader(title:'Deliveries',subtitle:'Latest consignment updates'),const SizedBox(height:16),const _Tabs(labels:['All','In Progress','Completed']),const SizedBox(height:12),for(final d in const [['DEL-7842','SRM Campus, Chennai','In Progress'],['DEL-7843','Anna Nagar, Chennai','Pending'],['DEL-7844','Velachery, Chennai','Completed'],['DEL-7845','Porur, Chennai','Completed']])Container(margin:const EdgeInsets.only(bottom:10),padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(13)),child:Row(children:[const Icon(Icons.inventory_2_outlined,color:lime),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(d[0],style:const TextStyle(fontWeight:FontWeight.bold)),Text(d[1],style:TextStyle(color:muted,fontSize:11))])),_Status(text:d[2])]))]);}
class TasksPage extends StatelessWidget{const TasksPage({super.key});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[const _PageHeader(title:'My Tasks',subtitle:'Your assigned work and approvals'),const SizedBox(height:15),const _SectionCard(title:'Today',child:Column(children:const [_TaskLine(title:'Update fuel record',sub:'Vehicle JH10AB1234',tag:'Due Today'),_TaskLine(title:'Upload maintenance bill',sub:'Vehicle BR01CD4567',tag:'Due Today'),_TaskLine(title:'Stock inward entry',sub:'Warehouse',tag:'Tomorrow')]))]);}
class MorePage extends StatelessWidget{const MorePage({super.key,required this.role});final String role;@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[const _PageHeader(title:'More',subtitle:'Your account and workspace'),const SizedBox(height:18),const _SectionCard(title:'Profile',child:ListTile(contentPadding:EdgeInsets.zero,leading:CircleAvatar(backgroundColor:panel2,child:Text('RR')),title:Text('Rohit Raj'),subtitle:Text('Business Owner'))),const SizedBox(height:12),for(final row in [['Notifications',Icons.notifications_outlined],['Offline & Sync',Icons.sync],['Settings',Icons.settings_outlined],['Reports & Analytics',Icons.bar_chart],['Help & Support',Icons.help_outline]])_MenuRow(title:row[0] as String,icon:row[1] as IconData,onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>DetailPage(title:row[0] as String))))]);}
class _MenuRow extends StatelessWidget{const _MenuRow({required this.title,required this.icon,required this.onTap});final String title;final IconData icon;final VoidCallback onTap;@override Widget build(BuildContext context)=>Container(margin:const EdgeInsets.only(bottom:8),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(12)),child:ListTile(onTap:onTap,leading:Icon(icon,color:lime),title:Text(title,style:const TextStyle(fontSize:13)),trailing:const Icon(Icons.chevron_right,color:muted)));}
class DetailPage extends StatelessWidget{const DetailPage({super.key,required this.title});final String title;@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(backgroundColor:bg,title:Text(title)),body:ListView(padding:const EdgeInsets.all(18),children:[if(title=='Offline & Sync')const _SyncCard(),if(title=='Notifications')const _SectionCard(title:'Today',child:Column(children:const [_TaskLine(title:'Vehicle Overheating',sub:'Engine temperature high',tag:'Alert'),_TaskLine(title:'Delivery Completed',sub:'DEL-7841 · SRM Campus',tag:'Done'),_TaskLine(title:'New Task Assigned',sub:'Update maintenance record',tag:'New'),_TaskLine(title:'Approval Pending',sub:'Fuel expense · ₹12,420',tag:'Review')])),if(title!='Offline & Sync'&&title!='Notifications')const _SectionCard(title:'App Preferences',child:Text('Manage your OpsPulse preferences here.'))]));}
class _SyncCard extends StatelessWidget{const _SyncCard();@override Widget build(BuildContext context)=>Column(children:[const SizedBox(height:35),const Icon(Icons.cloud_off,color:lime,size:70),const SizedBox(height:20),const Text('You are working Offline',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:8),Text('You can still add, edit and save records. They will sync automatically when internet is available.',textAlign:TextAlign.center,style:TextStyle(color:muted)),const SizedBox(height:24),const Row(children:[Expanded(child:_Metric(icon:Icons.pending_actions,value:'12',label:'Pending Sync')),SizedBox(width:8),Expanded(child:_Metric(icon:Icons.sync,value:'0',label:'Syncing')),SizedBox(width:8),Expanded(child:_Metric(icon:Icons.cloud_done,value:'128',label:'Synced'))]),const SizedBox(height:22),SizedBox(width:double.infinity,child:ElevatedButton(onPressed:(){},child:const Text('Sync Now'))),SwitchListTile(value:true,onChanged:(_){},activeColor:lime,title:const Text('Auto Sync'),subtitle:Text('Sync automatically when online',style:TextStyle(color:muted,fontSize:11))) ]);}
class FuelFormPage extends StatefulWidget{const FuelFormPage({super.key});@override State<FuelFormPage> createState()=>_FuelFormPageState();}
class _FuelFormPageState extends State<FuelFormPage>{final litres=TextEditingController(text:'120'),price=TextEditingController(text:'103.50');@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(backgroundColor:bg,title:const Text('Add Fuel Record')),body:ListView(padding:const EdgeInsets.all(18),children:[const _PageHeader(title:'Fuel Entry',subtitle:'Record fuel consumption'),const SizedBox(height:16),const _FieldLabel('Vehicle'),const _ChoiceField(value:'JH10AB1234'),const _FieldLabel('Date & Time'),const _ChoiceField(value:'26 Dec 2026, 10:30 AM'),const _FieldLabel('Fuel (Litres)'),TextField(controller:litres,keyboardType:TextInputType.number),const _FieldLabel('Price per Litre (₹)'),TextField(controller:price,keyboardType:TextInputType.number),const SizedBox(height:15),_SectionCard(title:'Total Amount',child:Text('₹${(double.tryParse(litres.text)??0)*(double.tryParse(price.text)??0)}',style:const TextStyle(color:lime,fontWeight:FontWeight.bold,fontSize:20))),const SizedBox(height:22),SizedBox(width:double.infinity,child:ElevatedButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Fuel record saved locally (demo).'))),child:const Text('Save Record')))]));}}
class _FieldLabel extends StatelessWidget{const _FieldLabel(this.text);final String text;@override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(top:14,bottom:7),child:Text(text,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w600)));}
class _ChoiceField extends StatelessWidget{const _ChoiceField({required this.value});final String value;@override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:panel2,borderRadius:BorderRadius.circular(12)),child:Text(value));}
class _PageHeader extends StatelessWidget{const _PageHeader({required this.title,required this.subtitle});final String title,subtitle;@override Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:24,fontWeight:FontWeight.w800)),const SizedBox(height:5),Text(subtitle,style:TextStyle(color:muted,fontSize:12))]);}
class _Tabs extends StatelessWidget{const _Tabs({required this.labels});final List<String> labels;@override Widget build(BuildContext context)=>Row(children:labels.map((s)=>Expanded(child:Container(margin:const EdgeInsets.only(right:5),padding:const EdgeInsets.symmetric(vertical:10),decoration:BoxDecoration(color:s==labels.first?const Color(0xFF2A452B):panel,borderRadius:BorderRadius.circular(9)),child:Text(s,textAlign:TextAlign.center,style:TextStyle(color:s==labels.first?lime:muted,fontSize:11,fontWeight:FontWeight.w600))))).toList());}
class _Status extends StatelessWidget{const _Status({required this.text});final String text;@override Widget build(BuildContext context){final c=text=='Running'||text=='Completed'?lime:text=='On Trip'||text=='In Progress'?const Color(0xFF65B7E8):text=='Idle'||text=='Pending'?const Color(0xFFE8C34D):const Color(0xFFE78B72);return Container(padding:const EdgeInsets.symmetric(horizontal:8,vertical:4),decoration:BoxDecoration(color:c.withOpacity(.13),borderRadius:BorderRadius.circular(20)),child:Text(text,style:TextStyle(color:c,fontSize:9,fontWeight:FontWeight.bold)));}}
class TrendPainter extends CustomPainter{ @override void paint(Canvas canvas,Size size){final p=Paint()..color=lime..style=PaintingStyle.stroke..strokeWidth=2.5;final path=Path()..moveTo(0,size.height*.72)..cubicTo(size.width*.18,size.height*.25,size.width*.23,size.height*.85,size.width*.4,size.height*.55)..cubicTo(size.width*.56,size.height*.2,size.width*.6,size.height*.85,size.width*.76,size.height*.38)..cubicTo(size.width*.86,size.height*.18,size.width*.9,size.height*.25,size.width,size.height*.12);canvas.drawPath(path,p);final grid=Paint()..color=Colors.white.withOpacity(.07)..strokeWidth=1;for(int i=1;i<4;i++){canvas.drawLine(Offset(0,size.height*i/4),Offset(size.width,size.height*i/4),grid);}}@override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;}
