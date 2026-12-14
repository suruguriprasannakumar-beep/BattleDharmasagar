import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
void main()=>runApp(MaterialApp(home:Game(),debugShowCheckedModeBanner:false));
class Game extends StatefulWidget{ _GameState createState()=>_GameState(); }
class _GameState extends State<Game>{
double px=150,py=300,hp=100; int kills=0,left=10;
List<Map> enemies=[]; List<Map> bullets=[];
double jx=0,jy=0; Timer? t;
@override void initState(){ super.initState();
for(int i=0;i<10;i++){ enemies.add({'x':Random().nextDouble()*300,'y':Random().nextDouble()*500,'hp':2}); }
t=Timer.periodic(Duration(milliseconds:30),( _){ setState((){
px+=(jx*6); py+=(jy*6); px=px.clamp(0,330); py=py.clamp(0,600);
for(var e in enemies){ double dx=px-e['x'],dy=py-e['y'],d=sqrt(dx*dx+dy*dy)+0.1; e['x']+=dx/d*1.5; e['y']+=dy/d*1.5; if(d<35) hp-=0.5; }
for(int i=bullets.length-1;i>=0;i--){ bullets[i]['y']-=12; bool hit=false;
for(int j=enemies.length-1;j>=0;j--){ if((bullets[i]['x']-enemies[j]['x']).abs()<25 && (bullets[i]['y']-enemies[j]['y']).abs()<25){ enemies[j]['hp']--; bullets.removeAt(i); hit=true; if(enemies[j]['hp']<=0){ enemies.removeAt(j); kills++; left--; } break; } }
if(!hit && (bullets[i]['y']<0)) bullets.removeAt(i); }
}); if(hp<=0||left<=0){ t?.cancel(); showDialog(context:context,builder:(_)=>AlertDialog(title:Text(left<=0?'🏆 CHICKEN DINNER!':'GAME OVER 💀'),content:Text('Kills: $kills'),actions:[TextButton(onPressed:(){Navigator.pop(context); setState((){hp=100;kills=0;left=10;enemies.clear();for(int i=0;i<10;i++)enemies.add({'x':Random().nextDouble()*300,'y':Random().nextDouble()*500,'hp':2}); initState();});},child:Text('RESTART'))])); } }); }
void shoot(){ bullets.add({'x':px+15,'y':py}); }
@override Widget build(BuildContext context){ return Scaffold(backgroundColor:Colors.green[700],body:Stack(children:[
Positioned(top:10,left:10,right:10,child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Text('❤️ ${hp.toInt()}',style:TextStyle(color:Colors.white,fontSize:18)),Text('🔫 $kills',style:TextStyle(color:Colors.white,fontSize:18)),Text('👥 $left',style:TextStyle(color:Colors.white,fontSize:18)) ])),
for(var e in enemies) Positioned(left:e['x'],top:e['y'],child:Container(width:36,height:36,decoration:BoxDecoration(color:Colors.red,shape:BoxShape.circle,border:Border.all(width:2)),child:Center(child:Text('💀',style:TextStyle(fontSize:18))))),
for(var b in bullets) Positioned(left:b['x'],top:b['y'],child:Container(width:8,height:8,decoration:BoxDecoration(color:Colors.yellow,shape:BoxShape.circle))),
Positioned(left:px,top:py,child:Container(width:40,height:40,decoration:BoxDecoration(color:Colors.amber,shape:BoxShape.circle,border:Border.all(width:3)),child:Center(child:Text('😎',style:TextStyle(fontSize:22))))),
Positioned(bottom:20,left:20,child:GestureDetector(onPanUpdate:(d){ setState((){ jx=(d.localPosition.dx-60)/60; jy=(d.localPosition.dy-60)/60; }); },onPanEnd:(_){ setState((){jx=0;jy=0;}); },child:Container(width:120,height:120,decoration:BoxDecoration(color:Colors.white24,shape:BoxShape.circle),child:Center(child:Container(width:50,height:50,decoration:BoxDecoration(color:Colors.white,shape:BoxShape.circle)))))),
Positioned(bottom:30,right:20,child:GestureDetector(onTap:shoot,child:Container(width:80,height:80,decoration:BoxDecoration(color:Colors.red,shape:BoxShape.circle),child:Center(child:Text('🔫 FIRE',style:TextStyle(color:Colors.white)))))),
])); }
}
