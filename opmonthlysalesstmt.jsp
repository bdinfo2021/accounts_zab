<%@ page contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1" %><%@ page import="com.businessobjects.samples.CRJavaHelper,
com.crystaldecisions.report.web.viewer.CrystalReportViewer,
com.crystaldecisions.report.web.viewer.CrPrintMode,
com.crystaldecisions.sdk.occa.report.application.OpenReportOptions,
com.crystaldecisions.sdk.occa.report.application.ReportClientDocument,
com.crystaldecisions.sdk.occa.report.lib.ReportSDKExceptionBase" %><%

	try {

		String reportName = "opmonthlysalesstmt.rpt";
		ReportClientDocument clientDoc = new ReportClientDocument();
			
			// Open report
			clientDoc.open(reportName, OpenReportOptions._openAsReadOnly);
			
			
			//For direct to PDF
			//CRJavaHelper.exportPDF(clientDoc,response,false);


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
				numberValue = Integer.parseInt(request.getParameter("prompt0"));
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "zid", numberValue);
			}

				String svoucher = "";	// TODO: Fill in value
				svoucher = request.getParameter("prompt1");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "wh", svoucher);
				
					svoucher = request.getParameter("prompt2");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "fcus", svoucher);
				
					svoucher = request.getParameter("prompt3");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "tcus", svoucher);
			
			
				try
				{
					CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "fdate", new java.sql.Date(0).valueOf(request.getParameter("prompt4")));
				}
				catch(Exception e)
				{
				}
				try
				{
					CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "tdate", new java.sql.Date(0).valueOf(request.getParameter("prompt5")));
				}
				catch(Exception e)
				{
			    }
				
						svoucher = request.getParameter("prompt6");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "fsp", svoucher);
				
					svoucher = request.getParameter("prompt7");
				CRJavaHelper.addDiscreteParameterValue(clientDoc, "", "tsp", svoucher);
				
				
			// ****** END CONNECT PARAMETERS SNIPPET ****************	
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
	

	} catch (ReportSDKExceptionBase e) {
	    out.println(e);
	}
	
%>