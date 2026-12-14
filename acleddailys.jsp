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

		String reportName = "acleddailys.rpt";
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

				String wh = "";		
 				if(request.getParameter("prompt1")==null){
					wh = (String)session.getAttribute(reportName+"prompt1");
				}else{
					wh = request.getParameter("prompt1");
					session.setAttribute(reportName+"prompt1", wh);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "wh", wh);
				String date = "";
				if(request.getParameter("prompt2")==null){
					date = (String)session.getAttribute(reportName+"prompt2");
				}else{
					date = request.getParameter("prompt2");
					session.setAttribute(reportName+"prompt2", date);
				}
				 try{
					zabCRViewer.addDiscreteParameterValue(clientDoc, "", "fdate", new java.sql.Date(0).valueOf(date));
				 }catch(Exception e){
				 }

				if(request.getParameter("prompt3")==null){
					date = (String)session.getAttribute(reportName+"prompt3");
				}else{
					date = request.getParameter("prompt3");
					session.setAttribute(reportName+"prompt3", date);
				}

				try{
					zabCRViewer.addDiscreteParameterValue(clientDoc, "", "tdate", new java.sql.Date(0).valueOf(date));
				}catch(Exception e){
				}
				String acc = "";		
 				if(request.getParameter("prompt4")==null){
					acc = (String)session.getAttribute(reportName+"prompt4");
				}else{
					acc = request.getParameter("prompt4");
					session.setAttribute(reportName+"prompt4", acc);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "acc", acc);

				String subacc = "";		
 				if(request.getParameter("prompt5")==null){
					subacc = (String)session.getAttribute(reportName+"prompt5");
				}else{
					subacc = request.getParameter("prompt5");
					session.setAttribute(reportName+"prompt5", subacc);
				}
				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "sub", subacc);

				if(request.getParameter("prompt6")==null){
					numberValue = 0;
					numberValue = (Integer)session.getAttribute(reportName+"prompt6");
				}else{
					numberValue = Integer.parseInt(request.getParameter("prompt6"));
					session.setAttribute(reportName+"prompt6", numberValue);
				}

				zabCRViewer.addDiscreteParameterValue(clientDoc, "", "year", numberValue);
				
				String viewType = "";	// TODO: Fill in value	
				if (request.getParameter("prompt7").equals("PDF"))
				{
				zabCRViewer.exportPDF(clientDoc,response,false);	
				}
				else if (request.getParameter("prompt7").equals("Download"))
				{
				zabCRViewer.exportPDF(clientDoc,response,true);		
				}
				else
				{
				}
				
		 }
            // zabCRViewer.exportPDF(clientDoc,response,false);
			// ****** END CONNECT PARAMETERS SNIPPET ****************	
		
			// Store the report document in session
			//session.setAttribute(reportName, clientDoc);

		}

				//zabCRViewer.exportPDF(clientDoc,response,false);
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
			crystalReportPageViewer.dispose();
			clientDoc.close();

		}
		// ****** END CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************		
	

	} catch (ReportSDKExceptionBase e) {
	    out.println(e);
	}//finally{
	//	response.getOutputStream().close();
	//}
	
%>