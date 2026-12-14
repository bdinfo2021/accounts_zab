//sizes and colors

softname = '<span style="COLOR:white; FONT: 20px Arial Rounded MT Bold, Arial Narrow,Georgia;PADDING-LEFT: 6px;">'+softname+'</span>';
product = '<span style="COLOR:white; FONT: 25px Arial Rounded MT Bold,Arial,Georgia;PADDING-LEFT: 6px;">'+product+'</span>';

var MAINmenubar = 'Select Business';
var NN = (document.layers ? true : false);
var nav =  navigator.appName

function testkey(){
//document.getElementById('Add').focus()
var active = document.getElementById('TotalBodyId')
active.onkeyup=doSomethingOnEnter;
}

function doSomethingOnEnter(event) {
   var key = 0;
   // Determine the key pressed, depending on whether window.event or the event object is in use
   if (window.event) {
     key = window.event.keyCode;
   } else if (event) {
     key = event.keyCode;
   }
   // Was the Enter key pressed?
  // if (key == 13) {
   //document.getElementById('Add').focus()
   //document.getElementById('Add').click()
 //alert()
     //return doSomething(event);
 //  } 
   // The event has not been handled, so return true
   return false;
 }

function showMenu(s,elem){
  if (NN){
  	elem.bgcolor = white;
  }else{
	//s.style.fontColor="black"
	  //elem.style.fontColor = "red";
  }
	show(s,elem);
}

function changecolor(elem){
  elem.style.fontWeight = "bold";
}

function backcolor(elem){
  elem.style.fontWeight = "normal";
}

function showBold(elem) {
  elem.style.fontWeight = "bold";
  elem.style.Color = "black";
}

function hideBold(elem) {
  elem.style.fontWeight = "normal";
  elem.style.Color = "white";
}

function text2div(s){
  var x = s.replace(/\s/g,"x");
  return x;
}
function show(s,elem){
  if (NN){
    var obj = eval("document.layers."+s);
	  if (obj) obj.visibility = "show";
  }else{
	  var obj = eval("document.all."+s);
  	var obj1 = eval("document.all.menu"+s);
	  if (obj) obj.style.visibility = "";
//	  if (obj1) obj1.style.background = menuColorSelect;
  }
}
function hide(s,elem){
  if (NN){
	  var obj = eval("document.layers."+s);
	  if (obj) obj.visibility = "hide";
  }else{
	  var obj = eval("document.all."+s);
	  if (obj) obj.style.visibility = "hidden";
	  var obj1 = eval("document.all.menu"+s);
	//  if (obj1) obj1.style.background = menuColor;
  }
}

function hideMenu1(s,elem){
  if (NN){
  	elem.bgcolor = white;
  }else{
 // 	elem.style.background = menuColor;
  }
  hide(s,elem);
}

function getValue(elem){
//document.getElementById("banti").style.display="visible"
//var obj = eval("document.all.hxacc")
	elem.style.visibility= "visible";
//	obj.style.visibility= "visible";
//  	elem.style.background = "black";
}

function run(elem){
}

function openhelp()
{
    OpenWindow=window.open("help/index.html", "Help","toolbar=0,location=0,directories=0,status=0,menubar=0,scrollbars=0,center=0,alwaysRaised=yes,resizable=yes,width=600,top=0,left=600");
}

//brought from screen

function showhelp(help)
{
    OpenWindow=window.open("help/"+help, "Help","toolbar=0,location=0,directories=0,status=0,menubar=0,scrollbars=0,center=0,alwaysRaised=yes,resizable=yes,width=600,top=0,left=600");
}

function updateParent(link,field){

//
    if ((field == '')||(field.charAt(0) == '$')){
      var equal = true;
  	  var query = location.search.substring(1);
      var index = query.indexOf('_VALUE_field=');
      if (index <0){
    		equal = false;
	    	index = query.indexOf('_VALUE_field%3D');
  	  }

	    if (index >=0){
        if (equal == true){
	    	  field = query.substring(index+13);
        }else{
	  	    field = query.substring(index+15);
        }
        index = field.indexOf('_VALUE_');
        if (index >=0) field = field.substring(0,index);
      }
      // Break at ampersand.
      //var pairs = query.split("&");
    }

  var mytext
  if (navigator.appName.indexOf("Netscape") >= 0){
      mytext=link.text;
  }else{
      mytext=link.innerText;
  }

  var mys = eval("opener.document.forms")

  if (field.charAt(0) == '_'){
    field = field.substring(1);
    if(mys.length>1){
      for (var i = 0; i < opener.document.forms[mys.length-1].elements.length; i++){
        if (opener.document.forms[mys.length-1].elements[i].name == (field+'_ONE')){
          opener.document.forms[mys.length-1].elements[i].value=mytext.substring(0,4);
        }
      }
      for (var i = 0; i < opener.document.forms[mys.length-1].elements.length; i++){
        if (opener.document.forms[mys.length-1].elements[i].name == (field+'_TWO')){
          opener.document.forms[mys.length-1].elements[i].value=mytext.substring(4);
          opener.document.forms[mys.length-1].searchbutton.value='';

          parent.focus();
          window.close();
          return false;
        }
      }
    }else{
      for (var i = 0; i < opener.document.forms[0].elements.length; i++){
        if (opener.document.forms[0].elements[i].name == (field+'_ONE')){
          opener.document.forms[0].elements[i].value=mytext.substring(0,4);
        }
      }
      for (var i = 0; i < opener.document.forms[0].elements.length; i++){
        if (opener.document.forms[0].elements[i].name == (field+'_TWO')){
          opener.document.forms[0].elements[i].value=mytext.substring(4);
          opener.document.forms[0].searchbutton.value='';

          parent.focus();
          window.close();
          return false;
        }
      }
    }

  }else{
    if(mys.length>1){
      for (var i = 0; i < opener.document.forms[mys.length-1].elements.length; i++){
        if (opener.document.forms[mys.length-1].elements[i].name == field){
          opener.document.forms[mys.length-1].elements[i].value=mytext;
          opener.document.forms[mys.length-1].searchbutton.value='';

          parent.focus();
          window.close();
          return false;
        }
      }
    }else{
      for (var i = 0; i < opener.document.forms[0].elements.length; i++){
        if (opener.document.forms[0].elements[i].name == field){
          opener.document.forms[0].elements[i].value=mytext;
          opener.document.forms[0].searchbutton.value='';

          parent.focus();
          window.close();
          return false;
        }
      }
    }
  }
}


function showlist(form,page,field, pick,focusbutton)
{
  var s1 = eval("document.forms");

  var s = "";
  if(s1.length >1)
    s = "document.forms[s1.length-1]."+field+".value";
  else
    s = "document.forms[0]."+field+".value";

  var fvalue = eval(s);

  var value = ""//document.forms[0].searchbutton.value;
  if(s1.length >1)
    value = document.forms[s1.length-1].searchbutton.value;
  else
    value = document.forms[0].searchbutton.value;

  var width = 400;
  var param = 'page='+page+VALUEseparator+'field='+field+VALUEseparator+'zvalue='+fvalue+VALUEseparator+'pick='+pick+VALUEseparator;
  var left = 600;
  if (screen){
    left = screen.width-width;
  }
  OpenWindow=window.open(helpURL+'?zvalue='+fvalue+'&helplist='+param+'&value='+value, 'List', 'toolbar=0,location=0,directories=0,status=0,menubar=0,scrollbars=1,center=0,alwaysRaised=yes,resizable=yes,width='+width+',top=0,left='+left);
//alert(focusbutton)
  if (focusbutton =''){
	focusbutton = 'showrecord'
	document.getElementById(focusbutton).focus();
  }else 
	document.getElementById(field).focus();

  return false;
}

function getHelp(fixedobj,fixedfield,b,fieldname,table,fields,order,select,zid,rows,nextfieldid,caption){
	var listid = 'search'+fieldname
	document.getElementById(listid).style.visibility="visible"
	var url = '';
	if(b.value.length>1){
	    url = "/zab/gethelp?zid="+zid+"&rows="+rows+"&fieldid="+fieldname+"&xfieldval="+b.value+"&xfields="+fields+"&table="+table+"&order="+order+"&select="+select+"&fixed="+fixedfield+"&fixedval="+fixedobj.value+"&nextfieldid="+nextfieldid+"&caption="+caption    
		if (window.ActiveXObject)
		{
			httpRequest = new ActiveXObject("Microsoft.XMLHTTP");
		}
		else if (window.XMLHttpRequest)
		{
			httpRequest = new XMLHttpRequest();
		}

		httpRequest.open("GET", url, true);
		httpRequest.onreadystatechange = function() {getHelpSearchProcessRequest(b.value,listid); } ;
		httpRequest.send(null);
	}else{ 
		url = ''
		document.getElementById(listid).style.visibility="hidden"
	}

 }
function getHelpSearchProcessRequest(value,listid){
	if (httpRequest.readyState == 4){
    	if(httpRequest.status == 200){
        	//get the Value send by the servlet
            var resultText = httpRequest.responseText 
            //Update the HTML
            if(resultText==''){
            //	alert('Cannot Proceed-'+value+' Is Not A Valid ID')
            }else{
            }
//			alert(resultText)
	        document.getElementById(listid).innerHTML=resultText
        }
        else{
        	//alert("Error loading page\n"+ httpRequest.status +":"+ httpRequest.statusText);
        }
    }
}

function pickResult(b,fieldid,listid,nextfieldid){

	document.getElementById(fieldid).value=b
	document.getElementById(listid).style.visibility="hidden"
	//document.getElementById(nextfieldid).focus()
	document.getElementById(nextfieldid).select()
	
	//document.getElementById(fieldid).focus()
}

function temp(){

    var query = location.search.substring(1);

    // Break at ampersand.
    var pairs = query.split("&");

       for (var i = 0; i < pairs.length; i++) {
       // Look for "name=value"
       var pos = pairs[i].indexOf('=');

       // If not found, skip.
       if (pos == -1) continue;

       // Extract the name.
       var argname = pairs[i].substring(0,pos);

       // Extract the value.
       var value = pairs[i].substring(pos+1);

       // Store as a property.
       args[argname] = unescape(value);
     }

}

function aspreport(url) {
  window.open(url,"",'toolbar=0,location=0,resizable=yes,scrollbars=yes,width=800,top=0,height=600');
//  window.open("",repname,'toolbar=0,location=0,resizable=yes,scrollbars=yes,width=800,top=0,height=600');
}

function getReport(repname) {
//  window.open('http://localhost:8080/bunty/accode.jsp?zid=100010',repname,'toolbar=0,location=0,resizable=yes,scrollbars=yes,width=800,top=0,height=600');
  window.open("",repname,'toolbar=0,location=0,resizable=yes,scrollbars=yes,width=800,top=0,height=600');
//  window.open("",repname,'toolbar=0,location=0,resizable=yes,scrollbars=yes,width=800,top=0,height=600');
}

function setCrystalDates(){
  var dateformat = document.forms[0].dateformat.value;
  for (var i = 0; i < document.forms[0].elements.length; i++){
    if (document.forms[0].elements[i].title == 'date'){
      var val = document.forms[0].elements[i].value;
      var sep = '/';
      if (val.indexOf(sep)>=0){
      }else if (val.indexOf('-')>=0){
        sep = '-';
      }else if (val.indexOf('/')>=0){
        sep = '/';
      }else if (val.indexOf('.')>=0){
        sep = '.';
      }
      var date = val.split(sep);
      var result = '';
      var searchresult = val.search(/Date/i);
      if (searchresult >= 0) {
  	    result = val;
      } else if (dateformat == 'D'){
	      result = 'Date('+date[2]+','+date[1]+','+date[0]+')';
      }else if (dateformat == 'Y'){
	      result = 'Date('+date[0]+','+date[1]+','+date[2]+')';
      }else{
  	    result = 'Date('+date[2]+','+date[0]+','+date[1]+')';
      }
      document.forms[0].elements[i].value = result;
    }
  }
  return true;
}

function setSpCrystalDates(){

  var dateformat = document.forms[0].dateformat.value;
  for (var i = 0; i < document.forms[0].elements.length; i++){
    if (document.forms[0].elements[i].title == 'date'){
      var val = document.forms[0].elements[i].value;
      var sep = '/';
      if (val.indexOf(sep)>=0){
      }else if (val.indexOf('-')>=0){
        sep = '-';
      }else if (val.indexOf('/')>=0){
        sep = '/';
      }else if (val.indexOf('.')>=0){
        sep = '.';
      }
      var date = val.split(sep);
      if(date[0].length<4){
      var result = '';
      var searchresult = val.search(/Date/i);
      if (searchresult >= 0) {
  	    result = val;
      }else if (dateformat == 'D'){
	      result = ''+date[2]+'-'+date[1]+'-'+date[0]+'';
      }else if (dateformat == 'Y'){
	      result = 'Date('+date[0]+','+date[1]+','+date[2]+')';
      }else{
  	    result = 'Date('+date[2]+','+date[0]+','+date[1]+')';
      }
      document.forms[0].elements[i].value = result;
      }
    }
  }
  return true;
}


