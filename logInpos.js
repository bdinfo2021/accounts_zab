
	var url = ''

      function getpostrnno(b,id,userid,wh){
        var char = '/'
        var quote = '\''
        var space = ' '
        var value = document.getElementById(b).value 
      
        url = ''
        if(value=='')
        	url = "/zab/getpostrnno?&xtype=trnno&userid="+userid+"&size=6&trntype=DO Number&trn=DO&wh="+wh
        	//alert(url)

        if (window.ActiveXObject)
        {
            httpRequest = new ActiveXObject("Microsoft.XMLHTTP");
      	}
        else if (window.XMLHttpRequest)
        {
            httpRequest = new XMLHttpRequest();
        }
        httpRequest.open("GET", url, true);
        httpRequest.onreadystatechange = function() {ProcessRequestpos('','xdornum'); } ;
        httpRequest.send(null);

      }
    
    function processRequestpostrn(value)
    {
        if (httpRequest.readyState == 4)
        {
            if(httpRequest.status == 200)
            {
                //get the Value send by the servlet
                var resultText = httpRequest.responseText
                alert(resultText)
                //Update the HTML
                if(resultText==''){
                  //alert('Cannot Proceed-'+value+' Is Not A Valid ID')
                }else
	              document.getElementById('xdornum').value=resultText
	              
            }
            else
            {
                //alert("Error loading page\n"+ httpRequest.status +":"+ httpRequest.statusText);
            }
        }
    }
/*
function getkey(b,userid){
	
	url = ''
	var wh ='02' 
	var s
		
	//s = "<TABLE border=0 cellpadding=0 cellspacing=0 valign=top>"
	
    var kC  = (window.event) ?    // MSIE or Firefox?
              event.keyCode : b.keyCode;
    if(kC==13){
    
		var dornum = document.getElementById('xdornum').value
		var item = document.getElementById('xitem').value
		var qty = document.getElementById('xqtyord').value
	
		var melem = document.getElementById('opdodetail')
		var trelem = document.createElement('tr') 
		var tdielem = document.createElement('td')
		var tdqelem = document.createElement('td')
		var itemn = document.createTextNode('item')
		var qtyn = document.createTextNode('qty')
		tdielem.appendChild(itemn)
		tdqelem.appendChild(qtyn)
		trelem.appendChild(tdielem)
		trelem.appendChild(tdqelem)
		//melem.appendChild(trelem)
		//alert(melem)
		melem.appendChild(trelem)
		//melem.style.visibility=""
//		melem.melemBodies(0).appendChild(trelem)
		 //t.tBodies(0).appendChild(r);
		//alert(melem)
		//s +="<TR><TD>"+item+"</TD><TD>"+qty+"</TD></TR>"
		//s +="</TABLE>"
       	url = "/zab/getpostrnno?&xtype=insertopdodetail&userid="+userid+"&xdornum="+dornum+"&xitem="+item+"&xqty="+qty
       	
        if (window.ActiveXObject)
        {
            httpRequest = new ActiveXObject("Microsoft.XMLHTTP");
      	}
        else if (window.XMLHttpRequest)
        {
            httpRequest = new XMLHttpRequest();
        }
        httpRequest.open("GET", url, true);
        httpRequest.onreadystatechange = function() {ProcessRequestpos(b.value,'opdodetail'); } ;
        httpRequest.send(null);

       	
       	
//        document.getElementById(listid).innerHTML=resultText
//alert(document.getElementById('opdodetail'))
//		//document.getElementById('opdodetail').innerHTML=s
    	document.getElementById('xitem').focus()
    }          

}
*/

function getkey(b,userid){
//alert(b.value)
	url = ''
	var wh ='02' 
	
    var kC  = (window.event) ?    // MSIE or Firefox?
              event.keyCode : b.keyCode;
    if(kC==13){
		var dornum = document.getElementById('xdornum').value
		var item = document.getElementById('xitem').value
		var qty = document.getElementById('xqtyord').value
       	url = "/zab/getpostrnno?&xtype=insertopdodetail&userid="+userid+"&xdornum="+dornum+"&xitem="+item+"&xqty="+qty
    if (window.ActiveXObject)
    {
    	httpRequest = new ActiveXObject("Microsoft.XMLHTTP");
    }
    else if (window.XMLHttpRequest)
    {
    	httpRequest = new XMLHttpRequest();
    }

    httpRequest.open("GET", url, true);
    httpRequest.onreadystatechange = function() {ProcessRequestpos(b.value,'opdodetail'); } ;
    httpRequest.send(null);

    	//document.getElementById('xitem').focus()
    	document.getElementById('xitem').value=""
    }          

}

function getHelppos(fixedobj,fixedfield,b,fieldname,table,fields,order,select,zid,rows,nextfieldid){
var quote = '\''
select = select.replaceAll("quote",q)
alert(select)
	var listid = 'search'+fieldname
	url = ''
	document.getElementById(listid).style.visibility="visible"
	if(b.value.length>1){
	    url = "/zab/gethelp?zid="+zid+"&rows="+rows+"&fieldid="+fieldname+"&xfieldval="+b.value+"&xfields="+fields+"&table="+table+"&order="+order+"&select="+select+"&fixed="+fixedfield+"&fixedval="+fixedobj.value+"&nextfieldid="+nextfieldid
	}else{ 
		url = ''
		document.getElementById(listid).style.visibility="hidden"
	}
    if (window.ActiveXObject)
    {
    	httpRequest = new ActiveXObject("Microsoft.XMLHTTP");
    }
    else if (window.XMLHttpRequest)
    {
    	httpRequest = new XMLHttpRequest();
    }

    httpRequest.open("GET", url, true);
    httpRequest.onreadystatechange = function() {ProcessRequestpos(b.value,listid); } ;
    httpRequest.send(null);

 }
 
 function ProcessRequestpos(value,listid){
	if (httpRequest.readyState == 4){
    	if(httpRequest.status == 200){
        	//get the Value send by the servlet
            var resultText = httpRequest.responseText
            //Update the HTML
            if(resultText==''){
            //	alert('Cannot Proceed-'+value+' Is Not A Valid ID')
            }else{
            }
            //alert(httpRequest.responseText
	      // alert(document.getElementById(listid))
if(listid!='xdornum'){
//alert(resultText)
	        document.getElementById(listid).innerHTML=resultText
	      	document.getElementById('xtotamt').value=document.getElementById('xposamtval').value
	      	document.getElementById('xtotvat').value=document.getElementById('xposvatamt').value
}else	        
	        document.getElementById(listid).value=resultText
        }
        else{
        	//alert("Error loading page\n"+ httpRequest.status +":"+ httpRequest.statusText);
        }
    }
}


function pickResult(b,fieldid,listid,nextfieldid){
    var kC  = (window.event) ?    // MSIE or Firefox?
              event.keyCode : b.keyCode;
	document.getElementById(fieldid).value=b
	document.getElementById(listid).style.visibility="hidden"
//	document.getElementById(nextfieldid).focus()
	document.getElementById('xqtyord').focus()
//	alert(kC)
//	if(kC==13)
//	else
//   		document.getElementById(fieldid).focus()
   	
}


function pickItem(item,qty,desc){
document.getElementById('xitem').value=item
document.getElementById('xdesc').value=desc
document.getElementById('xqtyord').value=qty
document.getElementById('xqtyord').focus()

}


    