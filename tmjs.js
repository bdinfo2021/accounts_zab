
notForm = 1;IE4 = (document.all);
NS4 = (document.layers);
if (NS4) document.captureEvents(Event.KEYPRESS);
document.onkeypress = doKey;

function doKey(e) {
 if (notForm == 1){
  whichASC = (NS4) ? e.which : event.keyCode;
  whichKey = String.fromCharCode(whichASC).toLowerCase();
  switch (whichKey) {
  case "0":
	alert('0')
    break;
  case "1":
	alert('1')
    break;
  case "2":
	alert('2')
    break;
  case "3":
	alert('3')
    break;
  case "4":
	alert('4')
    break;
  case "5":
	alert('5')
    break;
  case "6":
	alert('6')
    break;
  case "7":
	alert('7')
    break;
  case "8":
	alert('8')
    break;
  case "9":
	alert('9')
    break;
  }
 }
}

function getInfo(b){
	var char = '/'
      var quote = '\''
      var url = "/zab/getauthor?sql=select xname from pdmst where xposition="+quote+b.value+quote;
      if (window.ActiveXObject)
      {
      	httpRequest = new ActiveXObject("Microsoft.XMLHTTP");
      }
      else if (window.XMLHttpRequest)
      {
      	httpRequest = new XMLHttpRequest();
      }

      httpRequest.open("GET", url, true);
      httpRequest.onreadystatechange = function() {processRequest(b.value); } ;
      httpRequest.send(null);

}

