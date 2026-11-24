

// old:: class GenericN
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

class ToolKitEllo
{
  static dynamic mapDynamicStruct(List lKey,Map mapValue,{dynamic value}){

    dynamic fLoop(Map map){

      dynamic element;

      dynamic elementOfLastKeyContain;

      for(String key in map.keys)
      {
        if(lKey.contains(key))
        {
          elementOfLastKeyContain=map[key];
          lKey.remove(key);
          if(lKey.length==0) {
            if(value!=null) {
              map[key]=value;
            }
            element= map[key];
            break;
          } else
          {
            if(map[key] is Map ) {
              element= fLoop(map[key]);
              break;
            }
          }
        }
      }

      if(element==null)
      {
        // se non hanno una parentela diretta
        for(String key in map.keys)
        {
          if(map[key] is Map) {
            element=fLoop(map[key]);
          }

          if(element!=null)
          {
            break;
          }
        }

        // se eventualmente non contiene tutti le key (almeno qualcuna)
        if(elementOfLastKeyContain!=null) {
          element=elementOfLastKeyContain;
        }
      }

      return element;
    }

    return fLoop(mapValue);

  }

  static  dynamic toStringStruct(dynamic struct)
  {
    if(struct is List)
    {
      List<String> l=[];
      for(dynamic value in struct)
      {
        l.add(toStringStruct(value));
      }
      struct=l;
    }
    else if(struct is Map)
    {
      Map<String,String> m={};
      for(dynamic key in struct.keys)
      {
        m.addAll({key.toString():toStringStruct(struct[key])});
      }
      struct=m;
    }
    else
    {
      return struct.toString();
    }


    return struct;
  }

  static List<String> toListString(List list)
  {
    return toStringStruct(list);
  }

// +
// verify if the word contain at least one and all and not contain word of the lists, if else return null
  static String? ValueFilter(String word , List lAtLeastOneContain, List lNotContain,{List? lMostContain})
  {
    String sWord=word;
    bool bVerify=true;

    // if the word contain all word of list
    if(bVerify)
    {
      if(lMostContain!=null)
      {
        for(String contain in lMostContain)
        {
          if( !sWord.contains(contain))
          {
            bVerify=false;
            break;
          }
          else {
            sWord=sWord.substring(0,sWord.indexOf(contain));
          }

        }
      }
    }

    // if the word contain at least one word of list
    if(bVerify)
    {
      sWord=word;
      for(String contain in lAtLeastOneContain)
      {
        if( !sWord.contains(contain))
        {


        }
        else {
          sWord=sWord.substring(0,sWord.indexOf(contain));
        }

      }
    }

    // if word NotContain in the list
    if(bVerify)
    {
      sWord=word;
      for(String notContain in lNotContain)
      {
        if( sWord.contains(notContain))
        {
          bVerify=false;
          break;
        }
      }

    }


    if(bVerify) {
      return word;
    } else {
      return null;
    }

  }

// -

  static bool listContainListB(List list, List listB)
  {
    bool b=true;

    for(dynamic d in listB)
    {
      if(!list.contains(d))
      {
        b=false;
        break;
      }
    }

    return b;

  }

  /// + extended DateTime //todo -->  maybe want only this--> date1.compareTo(date2)==0
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
  // -
  /// + durationFromDate
  static Duration durationFromDate(DateTime date1, DateTime date2,{required int month0Day1Hour2Minute3}) {

    DateTime d1= getDateTime(date1, month0Day1Hour2Minute3: month0Day1Hour2Minute3);
    DateTime d2= getDateTime(date2, month0Day1Hour2Minute3: month0Day1Hour2Minute3);
    return d1.difference(d2);
  }
  // -

  /// + getDateTime
  static DateTime getDateTime(DateTime date,{required int month0Day1Hour2Minute3}) {

    DateTime d=DateTime(date.year,date.month,month0Day1Hour2Minute3<1?0:date.day,month0Day1Hour2Minute3<2?0:date.hour,month0Day1Hour2Minute3<3?0:date.minute,);
    return d;
  }
  // -

  /// + added duration, month, year from dateTime
  static DateTime addDuration(DateTime date, {Duration? duration, int? month, int? year}) {
    DateTime dateReturned = date;
    if (duration != null) dateReturned.add(duration);
    if (month != null) {
      int monthCurrent = dateReturned.month;
      dateReturned = DateTime(dateReturned.year, monthCurrent + month,
          dateReturned.day, dateReturned.hour, dateReturned.minute, dateReturned.second, dateReturned.millisecond);
    }
    if (year != null) {
      int yearCurrent = dateReturned.year;
      dateReturned = DateTime(yearCurrent + year, dateReturned.month,
          dateReturned.day, dateReturned.hour, dateReturned.minute, dateReturned.second, dateReturned.millisecond);
    }

    return dateReturned;
  }
  // -

  /// + split with pattern (=textFound), of a string in a List
  static List<String> splitWith(String row,String textFound){
    List<String> listRowForFind=row.split(textFound!);

    if(listRowForFind.length==2 && listRowForFind[0]=="" && listRowForFind[1]==""){
      listRowForFind=[textFound!];
    }else{
      for(int c=0; c<listRowForFind.length;c++){
        if((c==listRowForFind.length-1 || c==0) && listRowForFind[c]==""){
          listRowForFind[c]=textFound!;
        } else if(listRowForFind[c]!="" && (c!=listRowForFind.length-1 && listRowForFind[c+1]!=""))
        {
          listRowForFind.insert(c+1, textFound!);
          c++;
        }
      }
    }

    return listRowForFind;
  }

  /// + parse se può, se no null
  static T? parseOrNull<T>(String? value) //TODO update
  {
    if (value == null || value == "null" || value=="") {
      return null;
    }

    if (T == int) {
      return int.parse(value) as T;
    } else if (T == double) {
      return double.parse(value) as T;
    } else if (T == bool) {
      return bool.parse(value) as T;
    } else if (T == DateTime) {
      return DateTime.parse(value) as T;
    }else if(T == String){
      return value as T;
    }

    throw UnsupportedError('Type $T is not supported');
  }


  /// + show message, the popup
  static void showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context!).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: Colors.orange,
      ),
    );
  }
  // -

  /// + give the block of text around of two patter
  static String? blockOfText(String text, String patternStart, String patternEnd)
  {

    String str=text;

    int? indexStart;
    int indexEnd=0;

    int cLevel=0;
    int index1=-1;
    int index2=-1;
    do
    {
      index1=str.indexOf( patternStart);
      index2=str.indexOf( patternEnd);
      if(index1==-1 && index2==-1)
        break;

      if(index1==index2)
      {
        if( indexStart==null)
        {
          indexStart= index1;
          index1++;
          str=str.substring(index1);
          indexEnd+=index1;
          cLevel++;
        }
        else
        {
          index2++;
          str=str.substring(index2);
          indexEnd+=index2;
          cLevel--;
        }
      }
      else if( index1< index2 && index1!= -1)
      {
        cLevel++;
        indexStart??= index1;
        index1++;
        str=str.substring(index1);
        indexEnd+=index1;
      }
      else if ( index2!=-1)
      {
        cLevel--;
        index2++;
        str=str.substring(index2);
        indexEnd+=index2;
      }

    } while( cLevel>0);

    if( cLevel==0 && index2!=-1 && indexStart!=null)
    {
      return text.substring( indexStart, indexEnd);
    }

    return null;
  }

  static List<BlockTextFlagged> listBlockOfText(String text, String patternStart, String patternEnd,{bool isFirstOrChild=true})
  {
    List<BlockTextFlagged> list=[];

    String? textBlock=blockOfText(
        _getTextWithoutPattern(isFirstOrChild,text,patternStart,patternEnd),
        patternStart,
        patternEnd);

    while(textBlock!=null)
    {
      int index=text.indexOf(textBlock);

      if(index!=0) list.add(BlockTextFlagged(text.substring(0,index), false));
      list.add(BlockTextFlagged(textBlock, true));

      text=text.substring(index+textBlock.length);

      textBlock=blockOfText(text, patternStart, patternEnd);
    }
    if(text!="")
      list.add(BlockTextFlagged(text, false));

    return list;
  }

  static String _getTextWithoutPattern(bool isFirstOrChild,String text,String patternStart,String patternEnd)
  {
    if(!isFirstOrChild && text[0]==patternStart && text[text.length-1]==patternEnd)
    {
      return BlockTextFlagged(text,false).getTextWithoutPattern(patternStart, patternEnd);
    }
    return text;
  }
  // -

  /// + translate of arithmetic operation from String, and return the numeric value
  /// - PS: 1-(2)=> do error result, and don't =-1, but ok: 1-1*(2)=-1
  static double?  resultOfOperation(String expression) // todo delete it
  {
    // 5+8-9+6*2+2*(5/2)-1*(2)
    double? value;

    String expressionWithoutBrackets="";

    try {
      List<BlockTextFlagged> listBlockBrackets =ToolKitEllo.listBlockOfText(expression, "(", ")");
      for(BlockTextFlagged item in listBlockBrackets)
      {
        expressionWithoutBrackets+= !item.flag? item.text: resultOfOperation(item.getTextWithoutPattern("(", ")")).toString();
      }


      expressionWithoutBrackets=expressionWithoutBrackets.replaceAll("-", "+-");
      expressionWithoutBrackets=expressionWithoutBrackets.replaceAll("*+-","*-");
      expressionWithoutBrackets=expressionWithoutBrackets.replaceAll("/+-","/-");

      double valuePlus=0;
      List<String> list=expressionWithoutBrackets.split("+");
      for(String item in list)
      {
        double valueMolt=1;
        List<String> list=item.split("*");
        for(String item in list)
        {
          double? valueDiv;
          List<String> list=item.split("/");
          for(String item in list)
          {
            if(valueDiv==null)
              valueDiv=ToolKitEllo.parseOrNull<double>(item)??0;
            else
              valueDiv/=ToolKitEllo.parseOrNull<double>(item)??1;
          }
          valueMolt*=valueDiv??1;
        }
        valuePlus+=valueMolt??0;
      }

      value=valuePlus;

    }catch(ex){ print("error:$ex"); }

    return value;
  }

  static Duration parseDuration(String input, {String separator = ','}) {
    bool isNegative = false;
    if (input.startsWith('-')) {
      isNegative = true;
      input = input.substring(1);
    } else if (input.startsWith('+')) {
      input = input.substring(1);
    }

    final parts = input.split(separator).map((t) => t.trim()).toList();

    int? weeks;
    int? days;
    int? hours;
    int? minutes;
    int? seconds;
    int? milliseconds;
    int? microseconds;

    for (String part in parts) {
      final match = RegExp(r'^(\d+)(w|d|h|min|m|s|ms|us)$').matchAsPrefix(part);
      if (match == null) throw FormatException('Invalid duration format');

      int value = int.parse(match.group(1)!);
      String? unit = match.group(2);

      switch (unit) {
        case 'w':
          if (weeks != null) {
            throw FormatException('Weeks specified multiple times');
          }
          weeks = value;
          break;
        case 'd':
          if (days != null) {
            throw FormatException('Days specified multiple times');
          }
          days = value;
          break;
        case 'h':
          if (hours != null) {
            throw FormatException('Hours specified multiple times');
          }
          hours = value;
          break;
        case 'min':
        case 'm':
          if (minutes != null) {
            throw FormatException('Minutes specified multiple times');
          }
          minutes = value;
          break;
        case 's':
          if (seconds != null) {
            throw FormatException('Seconds specified multiple times');
          }
          seconds = value;
          break;
        case 'ms':
          if (milliseconds != null) {
            throw FormatException('Milliseconds specified multiple times');
          }
          milliseconds = value;
          break;
        case 'us':
          if (microseconds != null) {
            throw FormatException('Microseconds specified multiple times');
          }
          microseconds = value;
          break;
        default:
          throw FormatException('Invalid duration unit $unit');
      }
    }

    var ret = Duration(
        days: (days ?? 0) + (weeks ?? 0) * 7,
        hours: hours ?? 0,
        minutes: minutes ?? 0,
        seconds: seconds ?? 0,
        milliseconds: milliseconds ?? 0,
        microseconds: microseconds ?? 0);
    return isNegative ? -ret : ret;
  }

  static String toStringGeneric<T>(T value,{ParToStrGeneric par=ParToStrGeneric.defaultPar,String? orDefault}) // todo review
  {
    String item="";

    if(value is DateTime)
    {
      if(par==ParToStrGeneric.defaultPar || par==ParToStrGeneric.dateTime_date) item="${value.day}/${value.month}/${value.year}";
      else if(par==ParToStrGeneric.dateTime_time) item="${value.hour}:${value.minute}:${value.second}";
    }else if(value is Duration)
    {
      String hour="";
      String minute="";
      String minusOr="";

      bool isMinusX=false;
      int hourX=value.inHours;
      hour="${hourX.abs()<10?"0":""}${hourX.abs()}";

      int minuteX=value.inMinutes-value.inHours*60;
      minute="${minuteX.abs()<10?"0":""}${minuteX.abs()}";

      isMinusX=hourX<0 || minuteX<0;
      minusOr=isMinusX?"-":"";
      //item="${hour}:${minute}";
      item="${minusOr}${hour}:${minute}:${value.inSeconds.abs()}";
    }else{
      item="${value}";
    }

    if(value==null && orDefault!=null) item= orDefault;

    return item;
  }

  static DateTime dateTimeFromTime(DateTime currentData,{DateTime? dateTime,Duration? duration,TimeOfDay? time})
  {
    if(dateTime==null && duration==null && time==null) return currentData;

    if(dateTime!=null) currentData=dateTime!;

    if(time!=null || duration!=null)
    {
      int hour=0;
      int minute=0;
      if(time!=null)
      {
        hour=time!.hour;
        minute=time!.minute;
      }else if(duration!=null)
      {
        hour=duration!.inHours;
        minute=-hour*60-duration!.inMinutes;
      }
      DateTime? date=currentData.copyWith(hour:hour,minute:minute);
      if(date!=null) currentData=date!;
    }
    return currentData;
  }

  static double? doubleParse(String value)
  {
    List<String> words=[];
    String word="";

    bool is44=false;
    for(int c=0; c<value.length;c++)
      {
        if(c>0 && c<value.length-1)
          {
            if(value.codeUnits[c]==44)
            {
              if(is44){
                if(word.isNotEmpty)words.add(word);
                word="";
                is44=false;
                continue;
              }
              word+=String.fromCharCode(value.codeUnits[c]);
              is44=true;
              continue;
            }else if(value.codeUnits[c]==46)
              {
                continue;
              }
          }

        if(value.codeUnits[c]>=48 && value.codeUnits[c]<=57)
        {
          word+=String.fromCharCode(value.codeUnits[c]);
        }else{
          if(word.isNotEmpty)words.add(word);
          word="";
          is44=false;
          continue;
        }

      }
    return words.isEmpty?null:double.tryParse(words.first);
  }


}

enum ParToStrGeneric
{
  defaultPar,
  dateTime_date,
  dateTime_time
}

/// + used: static double?  resultOfOperation(String expression)
class BlockTextFlagged
{
  BlockTextFlagged(this.text,this.flag);
  String text;
  bool flag;

  String getTextWithoutPattern(String patternStart,String patternEnd)
  {
    return text.substring(patternStart.length,text.length-patternEnd.length);
  }
}
// -
