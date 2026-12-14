<%@ page contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %>
<%@ page import="com.businessobjects.samples.CRJavaHelper,
com.crystaldecisions.report.web.viewer.CrystalReportViewer,
java.text.SimpleDateFormat,
com.crystaldecisions.sdk.occa.report.application.OpenReportOptions,
com.crystaldecisions.sdk.occa.report.application.ReportClientDocument,
com.crystaldecisions.sdk.occa.report.lib.ReportSDKExceptionBase" %>
<%
	// This sample code calls methods from the CRJavaHelper class, which 
	// contains examples of how to use the BusinessObjects APIs. You are free to 
	// modify and distribute the source code contained in the CRJavaHelper class. 

	try {

		String reportName = "actbl.rpt";
		ReportClientDocument clientDoc = null;//(ReportClientDocument) session.getAttribute(reportName);

		if (clientDoc == null) {
			// Report can be opened from the relative location specified in the CRConfig.xml, or the report location
			// tag can be removed to open the reports as Java resources or using an absolute path
			// (absolute path not recommended for Web applications).

			clientDoc = new ReportClientDocument();
			clientDoc.setReportAppServer(ReportClientDocument.inprocConnectionString);
			
			// Open report
			clientDoc.open(reportName, OpenReportOptions._openAsReadOnly);

		
			// ****** BEGIN SET RUNTIME DATABASE CREDENTIALS ****************  
			{
				String connectString = "jdbc:sqlserver://localhost;databaseName=zabdb";//"jdbc:odbc:ZABDB";//"";
				String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
				String JNDIName = "jdbc/zabdb";//"jdbc/zabdb";
				String userName = "sa";			// TODO: Fill in database user
				String password = "sql@s3rv3r";		// TODO: Fill in password

				// Switch all tables on the main report and sub reports
				CRJavaHelper.changeDataSource(clientDoc, userName, password, connectString, driverName, JNDIName);

				// logon to database
				CRJavaHelper.logonDataSource(clientDoc, userName, password);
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
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "zid", numberValue);
				
				if(request.getParameter("prompt1")==null){
					numberValue = 0;
					numberValue = (Integer)session.getAttribute(reportName+"prompt1");
				}else{
					numberValue = Integer.parseInt(request.getParameter("prompt1"));
					session.setAttribute(reportName+"prompt1", numberValue);
				}
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "year", numberValue);
				
				if(request.getParameter("prompt2")==null){
					numberValue = 0;
					numberValue = (Integer)session.getAttribute(reportName+"prompt2");
				}else{
					numberValue = Integer.parseInt(request.getParameter("prompt2"));
					session.setAttribute(reportName+"prompt2", numberValue);
				}
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "period", numberValue);
				
				
				/*
				if (session.getAttribute(reportName+"prompt0") == null){
				
					numberValue = Integer.parseInt(request.getParameter("prompt0"));
					
					session.setAttribute(reportName+"prompt0", numberValue);
				}else{
				}

				if (session.getAttribute(reportName+"prompt1") == null){
					numberValue = Integer.parseInt(request.getParameter("prompt1"));
					session.setAttribute(reportName+"prompt1", numberValue);
				}else{
					numberValue = (Integer)session.getAttribute(reportName+"prompt1");
				}
				 CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "year", numberValue);

				 if (session.getAttribute(reportName+"prompt2") == null){
					numberValue = Integer.parseInt(request.getParameter("prompt2"));
					session.setAttribute(reportName+"prompt2", numberValue);
				}else{//Integer.parseInt(request.getParameter("prompt0"))
					Integer i = Integer.parseInt(request.getParameter("prompt2"));
					Integer j = (Integer)session.getAttribute(reportName+"prompt2");
					if(j==i){
						numberValue = (Integer)session.getAttribute(reportName+"prompt2");
					}else{
						numberValue = Integer.parseInt(request.getParameter("prompt2"));
					}
				}
				 CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "period", numberValue);
				 */
			}

			// ****** END CONNECT PARAMETERS SNIPPET ****************	
		
			// Store the report document in session
			session.setAttribute(reportName, clientDoc);

		}

				
		// ****** BEGIN CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************  
		{
			// Create the CrystalReportViewer object
			CrystalReportViewer crystalReportPageViewer = new CrystalReportViewer();
//			crystalReportPageViewer.setHasRefreshButton(true);
			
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

			//refresh the viewer if necessary (only required once)
			//if (session.getAttribute("refreshed") == null)
			//{
			//	crystalReportPageViewer.refresh();
			//	session.setAttribute("refreshed", "true");
			//}

			
			// Process the report
			crystalReportPageViewer.processHttpRequest(request, response, application, null); 

		}
		// ****** END CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************		
	

	} catch (ReportSDKExceptionBase e) {
	    out.println(e);
	}
	
%>