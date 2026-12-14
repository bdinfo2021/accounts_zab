<%@ page contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %>
<%@ page import="zaberp.zab.zabCRViewer,
com.crystaldecisions.report.web.viewer.CrystalReportViewer,
java.util.Calendar,
java.util.Date,
com.crystaldecisions.report.web.viewer.CrPrintMode,
com.crystaldecisions.sdk.occa.report.application.OpenReportOptions,
com.crystaldecisions.sdk.occa.report.application.ReportClientDocument,
com.crystaldecisions.sdk.occa.report.lib.ReportSDKExceptionBase" %><%
	// This sample code calls methods from the zabCRViewer class, which 
	// contains examples of how to use the BusinessObjects APIs. You are free to 
	// modify and distribute the source code contained in the zabCRViewer class. 

	try {

		String reportName = "pdbanklettermgt.rpt";
		ReportClientDocument clientDoc = null;

		if (clientDoc == null) {

			clientDoc = new ReportClientDocument();
			clientDoc.setReportAppServer(ReportClientDocument.inprocConnectionString);
			
			// Open report
			clientDoc.open(reportName, OpenReportOptions._openAsReadOnly);

		
			// ****** BEGIN SET RUNTIME DATABASE CREDENTIALS ****************  
			{
				zabCRViewer.changeDataSource(clientDoc);

				// logon to database
				zabCRViewer.logonDataSource(clientDoc);
			}
			// ****** END SET RUNTIME DATABASE CREDENTIALS **************** 		
		
		
			// ****** BEGIN CONNECT PARAMETERS SNIPPET ****************		
			{
				// NUMBER VALUE PARAMETER.  
				Integer numberValue = new Integer(7);	// TODO: Fill in value
				if(request.getParameter("prompt0")==null){
					numberValue = 0;
					numberValue = (Integer)session.getAttribute(reportName+"prompt0");
				}else{
					numberValue = Integer.parseInt(request.getParameter("prompt0"));
					session.setAttribute(reportName+"prompt0", numberValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "zid", numberValue);
				
							String stringValue=new String();
				if(request.getParameter("prompt1")==null){
					stringValue="";
					stringValue = (String)session.getAttribute(reportName+"prompt1");
				}else{
					stringValue = request.getParameter("prompt1");
					session.setAttribute(reportName+"prompt1", stringValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "empcate", stringValue);
				
				
				if(request.getParameter("prompt2")==null){
					stringValue="";
					stringValue = (String)session.getAttribute(reportName+"prompt2");
				}else{
					stringValue = request.getParameter("prompt2");
					session.setAttribute(reportName+"prompt2", stringValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "bank", stringValue);
				
				
				
				//Integer numberValue = new Integer(7);
				if(request.getParameter("prompt3")==null){
					numberValue=0;
					numberValue = (Integer)session.getAttribute(reportName+"prompt3");
				}else{
					numberValue =Integer.parseInt(request.getParameter("prompt3"));
					session.setAttribute(reportName+"prompt3", numberValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "year", numberValue);
				
				//Integer numberValue = new Integer(7);
				if(request.getParameter("prompt4")==null){
					numberValue=0;
					numberValue = (Integer)session.getAttribute(reportName+"prompt");
				}else{
					numberValue =Integer.parseInt(request.getParameter("prompt4"));
					session.setAttribute(reportName+"prompt4", numberValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "per", numberValue);
				
				if(request.getParameter("prompt5")==null){
					stringValue="";
					stringValue = (String)session.getAttribute(reportName+"prompt5");
				}else{
					stringValue = request.getParameter("prompt5");
					session.setAttribute(reportName+"prompt5", stringValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "1stSign", stringValue);
			
			
			  if(request.getParameter("prompt6")==null){
					stringValue="";
					stringValue = (String)session.getAttribute(reportName+"prompt6");
				}else{
					stringValue = request.getParameter("prompt6");
					session.setAttribute(reportName+"prompt6", stringValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "1stDesig", stringValue);
			
			
			
			   if(request.getParameter("prompt7")==null){
					stringValue="";
					stringValue = (String)session.getAttribute(reportName+"prompt7");
				}else{
					stringValue = request.getParameter("prompt7");
					session.setAttribute(reportName+"prompt7", stringValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "2ndSign", stringValue);
			
			
			 if(request.getParameter("prompt8")==null){
					stringValue="";
					stringValue = (String)session.getAttribute(reportName+"prompt8");
				}else{
					stringValue = request.getParameter("prompt8");
					session.setAttribute(reportName+"prompt8", stringValue);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "2ndDesig", stringValue);
			}
		    zabCRViewer.exportPDF(clientDoc,response,false);
			// ****** END CONNECT PARAMETERS SNIPPET ****************	
		
			// Store the report document in session
			//session.setAttribute(reportName, clientDoc);

		}
		// ****** BEGIN CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************  
		{
			// Create the CrystalReportViewer object
			CrystalReportViewer crystalReportPageViewer = new CrystalReportViewer();

			String reportSourceSessionKey = reportName+"ReportSource";
			Object reportSource = session.getAttribute(reportSourceSessionKey);
			if (reportSource == null)
			{
				reportSource = clientDoc.getReportSource();
				session.setAttribute(reportSourceSessionKey, reportSource);
			}
			//	set the reportsource property of the viewer
				reportSource = clientDoc.getReportSource();
			
			crystalReportPageViewer.setReportSource(reportSource);

			// Apply the viewer preference attributes

			crystalReportPageViewer.setPrintMode(CrPrintMode.ACTIVEX);
			// Process the report
			crystalReportPageViewer.processHttpRequest(request, response, application, null); 
			//crystalReportPageViewer.dispose();
			clientDoc.close();

		}
		// ****** END CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************		
	

	} catch (ReportSDKExceptionBase e) {
	    out.println(e);
	}finally{
		response.getOutputStream().close();
	}
	
%>