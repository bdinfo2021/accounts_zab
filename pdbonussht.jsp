<%@ page contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %><%@ page import="com.businessobjects.samples.CRJavaHelper,
com.crystaldecisions.report.web.viewer.CrystalReportViewer,
com.crystaldecisions.report.web.viewer.CrPrintMode,
com.crystaldecisions.sdk.occa.report.application.OpenReportOptions,
com.crystaldecisions.sdk.occa.report.application.ReportClientDocument,
com.crystaldecisions.sdk.occa.report.lib.ReportSDKExceptionBase" %><%

	try {

		String reportName = "pdbonussht.rpt";
		ReportClientDocument clientDoc = new ReportClientDocument();
			
			// Open report
			clientDoc.open(reportName, OpenReportOptions._openAsReadOnly);
			
			//For direct print
			
			//String printer = "\\\\172.16.2.6\\Canon LBP3300"; 
			//CRJavaHelper.printToServer(clientDoc,printer);
		

			// ****** BEGIN SET RUNTIME DATABASE CREDENTIALS ****************  
			{
				String connectString = "jdbc:sqlserver://localhost;databaseName=zabdb";
				String driverName = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
				String JNDIName = "jdbc/zabdb";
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
				
				String stringValue = "";	// TODO: Fill in value
				stringValue = request.getParameter("prompt1");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "emcate", stringValue);
				
				Integer numberValue = new Integer(7);
				numberValue = Integer.parseInt(request.getParameter("prompt2"));
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "year", numberValue);
				
				
				numberValue = Integer.parseInt(request.getParameter("prompt3"));
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "per", numberValue);
				
				stringValue = request.getParameter("prompt4");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "reason", stringValue);
			}
			// ****** END CONNECT PARAMETERS SNIPPET ****************	
		
			//For direct to PDF
			CRJavaHelper.exportPDF(clientDoc,response,false);
				
		// ****** BEGIN CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************  
		{
			// Create the CrystalReportViewer object
			CrystalReportViewer crystalReportPageViewer = new CrystalReportViewer();
			
			String reportSourceSessionKey = reportName+"ReportSource";
			Object reportSource = session.getAttribute(reportSourceSessionKey);
			
			//	set the reportsource property of the viewer
			
			reportSource = clientDoc.getReportSource();
			crystalReportPageViewer.setReportSource(reportSource);
			clientDoc.close();
			crystalReportPageViewer.setPrintMode(CrPrintMode.ACTIVEX);
			// Apply the viewer preference attributes
		

			// Process the report
			crystalReportPageViewer.processHttpRequest(request, response, application, null); 
		}
		// ****** END CONNECT CRYSTALREPORTPAGEVIEWER SNIPPET ****************		
	

	}catch (ReportSDKExceptionBase e){
	    out.println(e);
	}finally{
		response.getOutputStream().close();
	}
	
%>