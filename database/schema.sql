-- ZABDB Schema Export
-- Generated: 2026-12-15
-- Database: ZABDB (MS SQL Server)

CREATE TABLE [aaaa] (
    [name] nvarchar(50) NULL
);
GO

CREATE TABLE [acalc] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xalcnum] varchar(50) NOT NULL,
    [xalcrow] int NOT NULL,
    [xdate] date NULL,
    [xbalance] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    CONSTRAINT [PK__acalc__0776B23600868EB6] PRIMARY KEY ([xalcnum], [xalcrow], [xrow], [xvoucher], [zid])
);
GO

CREATE TABLE [acbal] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xacc] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xref] varchar(50) NULL,
    [xdate] datetime NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xsub] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xinvnum] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xlcno] varchar(50) NULL,
    [xhwh] varchar(50) NULL,
    [xhlong] varchar(250) NULL,
    [xbase] decimal(20,2) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xdeptname] varchar(50) NULL,
    [xdeptcode] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xdebit] decimal(20,2) NULL,
    [xcredit] decimal(20,2) NULL,
    [xoldsub] varchar(50) NULL,
    [xoldsubdesc] varchar(50) NULL,
    [xaccusage] varchar(50) NULL,
    [xaccold] varchar(50) NULL,
    [xgrnnum] varchar(50) NULL,
    [xdatechq] date NULL,
    [xchequeno] varchar(50) NULL,
    [xfileref] varchar(50) NULL,
    [xstaff] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xfairexp] varchar(50) NULL,
    CONSTRAINT [PK__acbal__CE03E7336C9B5DCB] PRIMARY KEY ([xrow], [xvoucher], [zid])
);
GO

CREATE TABLE [acdef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xoffset] int NULL,
    [xaccpl] varchar(50) NULL,
    [xaccrule] varchar(50) NULL,
    [xgetper] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xlength] int NULL,
    [xyesno] varchar(50) NULL,
    [xday] int NULL,
    [xdatedue] date NULL,
    [xpreventry] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [acdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xacc] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xsub] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    [xinvnum] varchar(50) NULL,
    [xdebit] decimal(20,2) NULL,
    [xcredit] decimal(20,2) NULL,
    [xoldsub] varchar(50) NULL,
    [xoldsubdesc] varchar(50) NULL,
    [xaccusage] varchar(50) NULL,
    [xaccold] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xregi] varchar(50) NULL,
    [xstaff] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xfairexp] varchar(50) NULL,
    [xbase] decimal(20,0) NULL,
    [xstudenttype] varchar(50) NULL,
    CONSTRAINT [PK__acdetail__CE03E7335E8031AC] PRIMARY KEY ([xrow], [xvoucher], [zid])
);
GO

CREATE TABLE [acgroup] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgroup] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xacctype] varchar(50) NULL,
    [xhrc1] varchar(50) NULL,
    [xhrc2] varchar(50) NULL,
    [xhrc3] varchar(50) NULL,
    [xhrc4] varchar(50) NULL,
    [xhrc5] varchar(50) NULL,
    [xnum] int NULL,
    CONSTRAINT [PK__acgroup__8F939C927AB48980] PRIMARY KEY ([xgroup], [zid])
);
GO

CREATE TABLE [acgroupbak] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgroup] varchar(50) NOT NULL,
    [xdesc] varchar(250) NULL,
    [xacctype] varchar(50) NULL,
    [xhrc1] varchar(50) NULL,
    [xhrc2] varchar(50) NULL,
    [xhrc3] varchar(50) NULL,
    [xhrc4] varchar(50) NULL,
    [xhrc5] varchar(50) NULL,
    [xnum] int NULL
);
GO

CREATE TABLE [acheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xref] varchar(50) NULL,
    [xdate] datetime NULL,
    [xlong] varchar(500) NULL,
    [xstatusjv] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xwh] varchar(50) NULL,
    [xsub] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xlcno] varchar(50) NULL,
    [xgrnnum] varchar(50) NULL,
    [xoldvoucher] varchar(50) NULL,
    [xpreparer] varchar(50) NULL,
    [xgm] varchar(50) NULL,
    [xdf] varchar(50) NULL,
    [xdmddc] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xcheaker] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xdatecreate] datetime NULL,
    [xdatechq] date NULL,
    [xchequeno] varchar(50) NULL,
    [xbank] varchar(50) NULL,
    [xpaidto] varchar(50) NULL,
    [xinvnum] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xdornum] varchar(50) NULL,
    [xporeqnum] varchar(50) NULL,
    [xdatechk] datetime NULL,
    [xdategm] datetime NULL,
    [xdatedf] datetime NULL,
    [xnote] varchar(500) NULL,
    [xfileref] varchar(50) NULL,
    [xexch] decimal(18,0) NULL,
    [xstudenttype] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xdateref] date NULL,
    CONSTRAINT [PK__acheader__051E1DDD010D619B] PRIMARY KEY ([xvoucher], [zid])
);
GO

CREATE TABLE [achrc1] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xnum] int NULL,
    [xrow] int NULL,
    [xacctype] varchar(50) NULL,
    CONSTRAINT [PK__achrc1__78802FC80E0AFC91] PRIMARY KEY ([xhrc1], [zid])
);
GO

CREATE TABLE [achrc2] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xnum] int NULL,
    [xrow] int NULL,
    CONSTRAINT [PK__achrc2__FD031BA73202F5B0] PRIMARY KEY ([xhrc1], [xhrc2], [zid])
);
GO

CREATE TABLE [achrc3] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xhrc3] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xnum] int NULL,
    [xrow] int NULL,
    CONSTRAINT [PK__achrc3__052B28E173D62668] PRIMARY KEY ([xhrc1], [xhrc2], [xhrc3], [zid])
);
GO

CREATE TABLE [achrc4] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xhrc3] varchar(50) NOT NULL,
    [xhrc4] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    [xnum] int NULL,
    [xrow] int NULL,
    CONSTRAINT [PK__achrc4__6AA8ABD5CE39B948] PRIMARY KEY ([xhrc1], [xhrc2], [xhrc3], [xhrc4], [zid])
);
GO

CREATE TABLE [achrc5] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xhrc3] varchar(50) NOT NULL,
    [xhrc4] varchar(50) NOT NULL,
    [xhrc5] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    [xnum] int NULL,
    [xrow] int NULL,
    CONSTRAINT [PK__achrc5__2C50A3E6F8FA89CF] PRIMARY KEY ([xhrc1], [xhrc2], [xhrc3], [xhrc4], [xhrc5], [zid])
);
GO

CREATE TABLE [acmst] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xacc] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xacctype] varchar(50) NULL,
    [xaccusage] varchar(50) NULL,
    [xaccgroup] varchar(50) NULL,
    [xhrc1] varchar(50) NULL,
    [xhrc2] varchar(50) NULL,
    [xhrc3] varchar(50) NULL,
    [xhrc4] varchar(50) NULL,
    [xhrc5] varchar(50) NULL,
    [xanc1] varchar(50) NULL,
    [rowguid] uniqueidentifier NOT NULL,
    [xwh] varchar(50) NULL,
    [xgroup] varchar(50) NULL,
    [xaccsource] varchar(50) NULL,
    [xsub] varchar(50) NULL,
    [xstudenttype] varchar(50) NULL,
    CONSTRAINT [PK__acmst__4401C717] PRIMARY KEY ([xacc], [zid])
);
GO

CREATE TABLE [acpldetail] (
    [ztime] time NULL,
    [zutime] time NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xrow] int NOT NULL,
    [xdesc] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xwh] varchar(50) NOT NULL,
    [xacctype] varchar(50) NULL,
    [zorg] varchar(50) NULL,
    [xoffset] int NULL,
    [xcode] varchar(50) NULL,
    CONSTRAINT [PK__acpldeta__68BD6D6F1D472152] PRIMARY KEY ([xrow], [xwh], [zid])
);
GO

CREATE TABLE [acpldetailytd] (
    [ztime] time NULL,
    [zutime] time NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xrow] int NOT NULL,
    [xdesc] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xwh] varchar(50) NOT NULL,
    [xacctype] varchar(50) NULL,
    [zorg] varchar(50) NULL,
    [xoffset] int NULL,
    [xcode] varchar(50) NULL,
    [xacc] varchar(50) NULL,
    CONSTRAINT [PK__acpldeta__68BD6D6F60FD2D21] PRIMARY KEY ([xrow], [xwh], [zid])
);
GO

CREATE TABLE [acreqdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xacreqnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xacc] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xfdestination] varchar(50) NULL,
    [xtdestination] varchar(50) NULL,
    [xpurpose] varchar(250) NULL,
    [xmodtransport] varchar(50) NULL,
    CONSTRAINT [PK__acreqdet__4F18C5032AC26968] PRIMARY KEY ([xacreqnum], [xrow], [zid])
);
GO

CREATE TABLE [acreqheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xacreqnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xstatusreq] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xdeptname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xpreparer] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xdatedph] datetime NULL,
    [xcheaker] varchar(50) NULL,
    [xdatechk] datetime NULL,
    [xmanager] varchar(50) NULL,
    [xdatemanager] datetime NULL,
    [xgmdf] varchar(50) NULL,
    [xdategm] datetime NULL,
    [xed] varchar(50) NULL,
    [xdateed] datetime NULL,
    [xdf] varchar(50) NULL,
    [xdatedf] datetime NULL,
    [xdmddc] varchar(50) NULL,
    [xdatedmddc] datetime NULL,
    [xtype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatusap] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xsuperiorsp] varchar(8) NULL,
    [xstaff] varchar(50) NULL,
    [xbank] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xstype] varchar(50) NULL,
    [xdatereq] date NULL,
    [xprime] decimal(20,2) NULL,
    [xadvnum] varchar(50) NULL,
    CONSTRAINT [PK__acreqhea__84053FED14844FD8] PRIMARY KEY ([xacreqnum], [zid])
);
GO

CREATE TABLE [acsub] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xacc] varchar(50) NOT NULL,
    [xsub] varchar(50) NOT NULL,
    [xdesc] varchar(50) NULL,
    [rowguid] uniqueidentifier NOT NULL,
    [xtypeobj] varchar(50) NULL,
    CONSTRAINT [PK__acsub__643370ED990DCD94] PRIMARY KEY ([xacc], [xsub], [zid])
);
GO

CREATE TABLE [actostcolli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xtype] varchar(50) NOT NULL,
    [xcampus] varchar(50) NOT NULL,
    [xpaymenttype] varchar(50) NOT NULL,
    [xpaymentmode] varchar(50) NOT NULL,
    [xaccdr] varchar(50) NULL,
    [xsubdr] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    [xsubcr] varchar(50) NULL,
    [xaccvat] varchar(50) NULL,
    [xsubvat] varchar(50) NULL,
    [xaccfine] varchar(50) NULL,
    [xsubfine] varchar(50) NULL,
    CONSTRAINT [PK__actostco__7618D73D2811577E] PRIMARY KEY ([xcampus], [xpaymentmode], [xpaymenttype], [xtype], [zid])
);
GO

CREATE TABLE [arhed] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xcus] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xdate] smalldatetime NULL,
    [xbank] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xprime] decimal(20,2) NULL,
    [xbase] decimal(20,2) NULL,
    [xdiscprime] decimal(5,2) NULL,
    [xdiscbase] decimal(5,2) NULL,
    [xchgsprime] decimal(5,2) NULL,
    [xchgsbase] decimal(5,2) NULL,
    [xnote] varchar(500) NULL,
    [xstatusjv] varchar(50) NULL,
    [xsign] int NULL,
    [xtypeobj] varchar(50) NULL,
    [xbalprime] decimal(20,2) NULL,
    [xbalbase] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xait] decimal(20,2) NULL,
    [xdocnum] varchar(50) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xaitamt] decimal(20,2) NULL,
    [xdornum] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xdatedue] smalldatetime NULL,
    [xwh] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xpiref] varchar(50) NULL,
    [xlcno] varchar(50) NULL,
    [xbillno] varchar(50) NULL,
    [xavlperc] decimal(20,2) NULL,
    [xfdbcno] varchar(50) NULL,
    [xfdbcdate] smalldatetime NULL,
    [xfbpno] varchar(50) NULL,
    [xfbpdate] smalldatetime NULL,
    [xdateref] smalldatetime NULL,
    [xprimelcvalue] decimal(20,2) NULL,
    [xstatuschq] varchar(50) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xpaymenttype] varchar(50) NULL,
    [xtypetrn] varchar(50) NULL,
    [xbsn] varchar(50) NULL,
    [xgrnnum] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xsub] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xfm] varchar(50) NULL,
    [xpp] varchar(50) NULL,
    CONSTRAINT [PK__arhed__051E1DDD31F42DE0] PRIMARY KEY ([xvoucher], [zid])
);
GO

CREATE TABLE [cabank] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbank] varchar(50) NOT NULL,
    [xbranch] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    [xacc] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xswiftcode] varchar(50) NULL,
    [xbacc] varchar(50) NULL,
    [xsub] varchar(50) NULL,
    CONSTRAINT [PK__cabank__B259022D3119DB2C] PRIMARY KEY ([xbank], [zid])
);
GO

CREATE TABLE [cabanktr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbank] varchar(50) NOT NULL,
    [xbranch] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    [xacc] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xswiftcode] varchar(50) NULL
);
GO

CREATE TABLE [cacus] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcus] varchar(50) NOT NULL,
    [xorg] varchar(50) NULL,
    [xmadd] varchar(500) NULL,
    [xpadd] varchar(500) NULL,
    [xemail] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xgcus] varchar(50) NULL,
    [xstatuscus] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xoccupation] varchar(50) NULL,
    [xnote] varchar(250) NULL,
    [xcity] varchar(50) NULL,
    [xstate] varchar(50) NULL,
    [xzip] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xaccsales] varchar(50) NULL,
    [xaccar] varchar(50) NULL,
    [xaccdisc] varchar(50) NULL,
    [xgprice] varchar(50) NULL,
    [xsic] varchar(50) NULL,
    [xtaxscope] varchar(50) NULL,
    [xcrlimit] decimal(20,2) NULL,
    [xcrterms] int NULL,
    [xdisc] decimal(5,2) NULL,
    [xagent] varchar(50) NULL,
    [xcomm] decimal(5,2) NULL,
    [xdistrict] varchar(50) NULL,
    [xthana] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xmarket] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xproject] varchar(50) NULL,
    [xso] varchar(50) NULL,
    [xroute] varchar(50) NULL,
    [xinvtoinvcr] varchar(50) NULL,
    [xallowcrinv] varchar(50) NULL,
    [xallbndisc] varchar(50) NULL,
    [xcode] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xcontact] varchar(50) NULL,
    [xvatregno] varchar(50) NULL,
    [xtin] varchar(50) NULL,
    [xgsup] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xcrtermtype] varchar(50) NULL,
    [xdateeff] date NULL,
    [xdateexp] date NULL,
    [xlastcrdate] date NULL,
    [xoldcus] varchar(50) NULL,
    [xsupcat] varchar(50) NULL,
    [xmobile] varchar(40) NULL,
    [xcomm1] decimal(5,2) NULL,
    [xcomm2] decimal(5,2) NULL,
    [xcomm3] decimal(5,2) NULL,
    [xassessval1] decimal(20,2) NULL,
    [xassessval2] decimal(20,2) NULL,
    [xassessval3] decimal(20,2) NULL,
    [xsamtjar] decimal(20,2) NULL,
    [xsamtdispat] decimal(20,2) NULL,
    [xpaymenttype] varchar(50) NULL,
    [xcusold] varchar(50) NULL,
    CONSTRAINT [PK__cacus__5AAF56EE] PRIMARY KEY ([xcus], [zid])
);
GO

CREATE TABLE [cacusbonus] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xcus] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xwh] varchar(50) NULL,
    [xdateeff] date NULL,
    [xdateexp] date NULL,
    [xqty] int NULL,
    [xqtybonus] int NULL,
    [xqty1] int NULL,
    [xqtybonus1] int NULL,
    [xqty2] int NULL,
    [xqtybonus2] int NULL,
    [xqty3] int NULL,
    [xqtybonus3] int NULL,
    [xqty4] int NULL,
    [xqtybonus4] int NULL,
    CONSTRAINT [PK__cacusbon__A78C4BF848B0C304] PRIMARY KEY ([xcus], [xitem], [zid])
);
GO

CREATE TABLE [cacusdisc] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcus] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xdisc] decimal(5,2) NULL,
    [xdateeff] datetime NULL,
    [xdateexp] datetime NULL,
    CONSTRAINT [PK__cacusdis__A78C4BF8635A76DF] PRIMARY KEY ([xcus], [xitem], [zid])
);
GO

CREATE TABLE [cacusimp] (
    [xcus] varchar(50) NOT NULL,
    [xorg] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    [xemail] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xgsup] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([xcus])
);
GO

CREATE TABLE [cacusprice] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcus] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xrate] decimal(20,2) NULL,
    [xcost] decimal(20,2) NULL,
    [xdateeff] datetime NULL,
    [xdateexp] datetime NULL,
    [xrow] int NULL,
    [xstype] varchar(50) NULL,
    CONSTRAINT [PK__cacuspri__A78C4BF85DA19D89] PRIMARY KEY ([xcus], [xitem], [zid])
);
GO

CREATE TABLE [cacusterms] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcus] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__cacuster__D91986F8AA66C2B4] PRIMARY KEY ([xcus], [xrow], [zid])
);
GO

CREATE TABLE [cacustr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcus] varchar(50) NOT NULL,
    [xorg] varchar(50) NULL,
    [xmadd] varchar(500) NULL,
    [xpadd] varchar(500) NULL,
    [xemail] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xgcus] varchar(50) NULL,
    [xstatuscus] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xoccupation] varchar(50) NULL,
    [xnote] varchar(250) NULL,
    [xcity] varchar(50) NULL,
    [xstate] varchar(50) NULL,
    [xzip] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xaccsales] varchar(50) NULL,
    [xaccar] varchar(50) NULL,
    [xaccdisc] varchar(50) NULL,
    [xgprice] varchar(50) NULL,
    [xsic] varchar(50) NULL,
    [xtaxscope] varchar(50) NULL,
    [xcrlimit] decimal(20,2) NULL,
    [xcrterms] int NULL,
    [xdisc] decimal(5,2) NULL,
    [xagent] varchar(50) NULL,
    [xcomm] decimal(5,2) NULL,
    [xdistrict] varchar(50) NULL,
    [xthana] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xmarket] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xproject] varchar(50) NULL,
    [xdateeff] datetime NULL,
    [xdateexp] datetime NULL,
    [xso] varchar(50) NULL,
    [xroute] varchar(50) NULL,
    [xlastcrdate] datetime NULL,
    [xinvtoinvcr] varchar(50) NULL,
    [xallowcrinv] varchar(50) NULL,
    [xallbndisc] varchar(50) NULL,
    [xcode] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xcontact] varchar(50) NULL
);
GO

CREATE TABLE [caexch] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xdate] datetime NOT NULL,
    [xcur] varchar(50) NOT NULL,
    [xname] varchar(50) NULL,
    [xcent] varchar(50) NULL,
    [xcents] varchar(50) NULL,
    [xdec] int NULL,
    [xexch] decimal(20,6) NULL,
    [xexchsell] decimal(20,6) NULL,
    [xexchbuy] decimal(20,6) NULL,
    [zactive] varchar(1) NULL,
    [xyearperdate] int NULL,
    CONSTRAINT [PK__caexch__4F3DA442] PRIMARY KEY ([xcur], [xdate], [zid])
);
GO

CREATE TABLE [cafm] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xfm] varchar(50) NOT NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xfield] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xcode] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    CONSTRAINT [PK__cafm__33A0A27C5793BE78] PRIMARY KEY ([xfm], [zid])
);
GO

CREATE TABLE [caitem] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    [xgitem] varchar(50) NULL,
    [xcitem] varchar(50) NULL,
    [xcatitem] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xcurcost] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xlong] varchar(500) NULL,
    [xhscode] varchar(50) NULL,
    [xirccode] varchar(50) NULL,
    [xreordlvl] decimal(20,3) NULL,
    [xlmax] decimal(20,3) NULL,
    [xlmin] decimal(20,3) NULL,
    [xbin] varchar(50) NULL,
    [xtitem] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xstdcost] decimal(20,2) NULL,
    [xunitstk] varchar(50) NULL,
    [xunitalt] varchar(50) NULL,
    [xunitpur] varchar(50) NULL,
    [xunitsel] varchar(50) NULL,
    [xunitiss] varchar(50) NULL,
    [xunitpck] varchar(50) NULL,
    [xunitsta] varchar(50) NULL,
    [xcfpur] decimal(20,6) NULL,
    [xcfsel] decimal(20,6) NULL,
    [xcfiss] decimal(20,6) NULL,
    [xcfpck] decimal(20,6) NULL,
    [xcfsta] decimal(20,6) NULL,
    [xnote] varchar(500) NULL,
    [xcost] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xspecification] varchar(250) NULL,
    [xrateexp] decimal(20,2) NULL,
    [xalias] varchar(50) NULL,
    [xmrp] decimal(20,2) NULL,
    [xpacking] varchar(30) NULL,
    [xdisc] decimal(5,2) NULL,
    [xcartoon] decimal(20,2) NULL,
    [xdateeff] datetime NULL,
    [xdateexp] datetime NULL,
    [xpackqty] decimal(20,2) NULL,
    [xconstruction] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL,
    [xcomposition] varchar(150) NULL,
    [xbrand] varchar(500) NULL,
    [xcountry] varchar(50) NULL,
    [xsize] varchar(50) NULL,
    [zbid] varchar(50) NULL,
    [xmoldno] varchar(50) NULL,
    [xshelf] varchar(50) NULL,
    [slno] varchar(50) NULL,
    [xdescu] varchar(250) NULL,
    [xtrn] char(4) NULL,
    [zactive] varchar(1) NULL,
    [xdealerp] decimal(20,2) NULL,
    [xdiscstatus] varchar(50) NULL,
    [xbnprintstatus] varchar(50) NULL,
    [xpsize] varchar(50) NULL,
    [xpnature] varchar(50) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xgrade] varchar(50) NULL,
    [xminqty] decimal(20,3) NULL,
    [xtaxrate] decimal(20,2) NULL,
    CONSTRAINT [PK__caitem__6AE5BEB7] PRIMARY KEY ([xitem], [zid])
);
GO

CREATE TABLE [caitemcostprice] (
    [ztime] time NULL,
    [zutime] time NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xyearperdate] int NULL,
    [xdate] date NULL,
    [xcost] decimal(20,2) NULL,
    [xdateeff] date NULL,
    [zactive] varchar(1) NULL,
    [xqty] decimal(20,3) NULL,
    CONSTRAINT [PK__caitemco__34E4F03200FFE85F] PRIMARY KEY ([xitem], [xrow], [zid])
);
GO

CREATE TABLE [caitemimp] (
    [xitem] varchar(50) NOT NULL,
    [xdesc] varchar(250) NULL,
    [xgitem] varchar(50) NULL,
    [xcitem] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xcost] decimal(20,2) NULL,
    [xhscode] varchar(50) NULL,
    [xunitpur] varchar(50) NULL,
    [xcfpur] decimal(20,6) NULL,
    [xunitsel] varchar(50) NULL,
    [xcfsel] decimal(20,6) NULL,
    CONSTRAINT [] PRIMARY KEY ([xitem])
);
GO

CREATE TABLE [caitempackage] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xwh] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xgiftitem] varchar(50) NOT NULL,
    [xdateeff] date NULL,
    [xdateexp] date NULL,
    [xqty] int NULL,
    CONSTRAINT [PK__caitempa__E497BBCBDA8DBB31] PRIMARY KEY ([xgiftitem], [xitem], [xwh], [zid])
);
GO

CREATE TABLE [caitemprice] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xyearperdate] int NULL,
    [xdate] datetime NULL,
    [xrate] decimal(20,2) NULL,
    [xdateeff] datetime NULL,
    [zactive] varchar(1) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xmrp] decimal(20,2) NULL,
    [xpacking] varchar(30) NULL,
    [xcartoon] decimal(20,2) NULL,
    [xpackqty] decimal(20,2) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL,
    [xdealerp] decimal(20,2) NULL,
    CONSTRAINT [PK__caitempr__34E4F032522FEADD] PRIMARY KEY ([xitem], [xrow], [zid])
);
GO

CREATE TABLE [caitemshelf] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xwh] varchar(50) NOT NULL,
    [xshelf] varchar(50) NULL,
    CONSTRAINT [PK__caitemsh__71012830FDE7C133] PRIMARY KEY ([xitem], [xwh], [zid])
);
GO

CREATE TABLE [caitemwvgbal] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xbalance] decimal(20,2) NULL,
    [xcost] decimal(20,2) NULL,
    CONSTRAINT [PK__caitemwv__683017DBAA6EF5A3] PRIMARY KEY ([xitem], [zid])
);
GO

CREATE TABLE [caman] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xman] varchar(50) NOT NULL,
    [xorg] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    [xpadd] varchar(500) NULL,
    [xemail] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xcontact] varchar(50) NULL,
    [xmobile] varchar(40) NULL,
    [xgsup] varchar(50) NULL,
    [xstatussup] varchar(50) NULL,
    CONSTRAINT [PK__caman__E124664F4480EA04] PRIMARY KEY ([xman], [zid])
);
GO

CREATE TABLE [cappo] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xfm] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xpassword] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xcode] varchar(50) NULL,
    [xcrlimit] decimal(20,2) NULL,
    [xfield] varchar(50) NULL,
    [xdateeff] date NULL,
    [xdateexp] date NULL,
    [xphone] varchar(40) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__cappo__93A09D99603D4A69] PRIMARY KEY ([xsp], [zid])
);
GO

CREATE TABLE [carsm] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xrsm] varchar(50) NOT NULL,
    [xsm] varchar(50) NULL,
    [xname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xcode] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    CONSTRAINT [PK__carsm__116CC5D58683199B] PRIMARY KEY ([xrsm], [zid])
);
GO

CREATE TABLE [casm] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsm] varchar(50) NOT NULL,
    [xname] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    CONSTRAINT [PK__casm__43A09D98BD425EB5] PRIMARY KEY ([xsm], [zid])
);
GO

CREATE TABLE [casp] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xfm] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [xfield] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    CONSTRAINT [PK__casp__93A09D990D40DB37] PRIMARY KEY ([xsp], [zid])
);
GO

CREATE TABLE [casup] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsup] varchar(50) NOT NULL,
    [xorg] varchar(50) NULL,
    [xmadd] varchar(500) NULL,
    [xpadd] varchar(500) NULL,
    [xemail] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xgsup] varchar(50) NULL,
    [xstatussup] varchar(50) NULL,
    [xcontact] varchar(50) NULL,
    [xmobile] varchar(40) NULL,
    [xait] decimal(20,2) NULL,
    [xsupcat] varchar(50) NULL,
    CONSTRAINT [PK__casup__6809520C] PRIMARY KEY ([xsup], [zid])
);
GO

CREATE TABLE [casupimp] (
    [xsup] varchar(50) NOT NULL,
    [xorg] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    [xemail] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xgsup] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([xsup])
);
GO

CREATE TABLE [casupitem] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsup] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xrate] decimal(20,2) NULL,
    [xdateeff] date NULL,
    [xdateexp] date NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__casupite__04C04B98467394A4] PRIMARY KEY ([xitem], [xsup], [zid])
);
GO

CREATE TABLE [casupterms] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsup] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__casupter__7A55869850C50410] PRIMARY KEY ([xrow], [xsup], [zid])
);
GO

CREATE TABLE [cazid] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [zbid] varchar(50) NOT NULL,
    [zorg] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    CONSTRAINT [PK__cazid__F938FDAECA4956C3] PRIMARY KEY ([zbid], [zid])
);
GO

CREATE TABLE [cazidtr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [zbid] int NOT NULL,
    [zorg] varchar(50) NULL
);
GO

CREATE TABLE [chartofaccount] (
    [Chart of Accounts for Sanjana Fabrics Ltd ] nvarchar(255) NULL
);
GO

CREATE TABLE [Chemical] (
    [xcode] float NULL,
    [xdesc] varchar(500) NULL,
    [xremarks] varchar(500) NULL,
    [F4] nvarchar(255) NULL
);
GO

CREATE TABLE [Chemicals] (
    [Slno] float NULL,
    [name] nvarchar(255) NULL
);
GO

CREATE TABLE [closingstockimp] (
    [xitem] varchar(50) NOT NULL,
    [xdesc] varchar(250) NULL,
    [xwh] varchar(50) NULL,
    [xlong] varchar(250) NULL,
    [xdate] date NULL,
    [xqty] decimal(20,3) NULL,
    [xrate] decimal(20,4) NULL,
    CONSTRAINT [] PRIMARY KEY ([xitem])
);
GO

CREATE TABLE [customer] (
    [Name] nvarchar(255) NULL,
    [Group] nvarchar(255) NULL
);
GO

CREATE TABLE [dtproperties] (
    [id] int IDENTITY(1,1) NOT NULL,
    [objectid] int NULL,
    [property] varchar(64) NOT NULL,
    [value] varchar(255) NULL,
    [lvalue] image NULL,
    [version] int NOT NULL,
    [uvalue] nvarchar(255) NULL,
    CONSTRAINT [pk_dtproperties] PRIMARY KEY ([id], [property])
);
GO

CREATE TABLE [Dyes] (
    [xitem] varchar(50) NULL,
    [xdesc] varchar(500) NULL,
    [xremarks] varchar(50) NULL,
    [xgroup] varchar(50) NULL
);
GO

CREATE TABLE [empafaz] (
    [card] varchar(50) NULL,
    [slno] float NULL,
    [name] nvarchar(255) NULL,
    [Designation] nvarchar(255) NULL,
    [basic] float NULL
);
GO

CREATE TABLE [empasiatic] (
    [slno] float NULL,
    [card] varchar(50) NULL,
    [Name] nvarchar(255) NULL,
    [Designation] nvarchar(255) NULL,
    [basic] float NULL
);
GO

CREATE TABLE [employee] (
    [slno] float NULL,
    [name] nvarchar(255) NULL,
    [Designation] nvarchar(255) NULL,
    [Department] nvarchar(255) NULL,
    [joining] nvarchar(255) NULL,
    [salary] float NULL,
    [xdatejoin] varchar(50) NULL
);
GO

CREATE TABLE [employeetemp] (
    [xstaff] varchar(50) NULL,
    [xname] varchar(350) NULL,
    [xdesignation] varchar(500) NULL,
    [xdepartment] varchar(50) NULL,
    [xgross] decimal(20,4) NULL,
    [xemptype] varchar(50) NULL,
    [xcell] varchar(50) NULL,
    [xjoindate] smalldatetime NULL,
    [xeop] smalldatetime NULL,
    [xempcate] varchar(50) NULL,
    [xaddress] varchar(550) NULL
);
GO

CREATE TABLE [fabric] (
    [xcode] varchar(50) NULL,
    [xconstruction] varchar(250) NULL,
    [xtype] varchar(250) NULL,
    [xcolor] varchar(250) NULL
);
GO

CREATE TABLE [famst] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xcode] varchar(50) NOT NULL,
    [xname] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    [xsec] varchar(50) NULL,
    [xfagroup] varchar(50) NULL,
    [xfatype] varchar(50) NULL,
    [xfacat] varchar(50) NULL,
    [xserialnum] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xinvnum] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xdate] date NULL,
    [xdatecom] date NULL,
    [xdaterel] date NULL,
    [xdateexp] date NULL,
    [xdateto] date NULL,
    [xbookval] decimal(20,2) NULL,
    [xcost] decimal(20,2) NULL,
    [xdatepo] date NULL,
    [xlineamt] decimal(20,2) NULL,
    [xlong] varchar(250) NULL,
    [xdepmethod] varchar(50) NULL,
    [xstatusfa] varchar(50) NULL,
    [xdisposeamt] decimal(20,2) NULL,
    [xlife] int NULL,
    [xlifeused] int NULL,
    [xresalval] decimal(20,2) NULL,
    [xsalval] decimal(20,2) NULL,
    [xrate] decimal(20,2) NULL,
    [xliferemain] int NULL,
    [xstatusjv] varchar(50) NULL,
    [xinsteng] varchar(50) NULL,
    [xdateinst] date NULL,
    [xwper] int NULL,
    [xwexpiry] date NULL,
    [xamcstart] date NULL,
    [xamcexpiry] date NULL,
    [xstaff] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    [xmanufacturer] varchar(50) NULL,
    [xorigin] varchar(50) NULL,
    CONSTRAINT [PK__famst__C22AF8F086A2CCEF] PRIMARY KEY ([xcode], [zid])
);
GO

CREATE TABLE [graphdata] (
    [zid] int NULL,
    [zemail] varchar(100) NULL,
    [name] varchar(100) NULL,
    [title] varchar(250) NULL,
    [subtitle] varchar(250) NULL,
    [xtitle] varchar(250) NULL,
    [ytitle] varchar(250) NULL,
    [xcategory] varchar(MAX) NULL,
    [seriesname1] varchar(MAX) NULL,
    [seriesdata1] varchar(MAX) NULL,
    [drilldowndata] varchar(MAX) NULL,
    [primaryyaxis] varchar(250) NULL,
    [secondaryaxis] varchar(250) NULL,
    [seriesname2] varchar(MAX) NULL,
    [seriesdata2] varchar(MAX) NULL,
    [seriesname3] varchar(MAX) NULL,
    [seriesdata3] varchar(MAX) NULL
);
GO

CREATE TABLE [imchheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [ximtrnnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xlong] varchar(500) NULL,
    [xref] varchar(50) NULL,
    [xbatch] varchar(20) NULL,
    [xwh] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__imchhead__59418417EB41350B] PRIMARY KEY ([ximtrnnum], [zid])
);
GO

CREATE TABLE [imdef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtrnlength] int NULL,
    [xitemserial] varchar(50) NULL,
    [xbimage] varchar(250) NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [imgli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [ximtrn] varchar(50) NOT NULL,
    [xwh] varchar(50) NOT NULL,
    [xgitem] varchar(50) NOT NULL,
    [xaccdr] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    CONSTRAINT [PK__imgli__521A10ED] PRIMARY KEY ([xgitem], [ximtrn], [xwh], [zid])
);
GO

CREATE TABLE [imloandetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xloannum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__imloande__3B2037D1D848F807] PRIMARY KEY ([xloannum], [xrow], [zid])
);
GO

CREATE TABLE [imloanheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xloannum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xlong] varchar(250) NULL,
    [xref] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xstatusloan] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__imloanhe__F03DCD3FB6E0229B] PRIMARY KEY ([xloannum], [zid])
);
GO

CREATE TABLE [imoldstockrsvlog] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NULL,
    [xwh] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xqty] int NULL,
    [xdate] date NOT NULL,
    CONSTRAINT [PK__imoldsto__FBC3C7E9B25764F3] PRIMARY KEY ([xdate], [xitem], [xwh])
);
GO

CREATE TABLE [imser] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xstatusjv] varchar(50) NULL,
    [xitem] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    [xserialnum] varchar(50) NOT NULL,
    [xgrnnum] varchar(50) NULL,
    [xrow] int NULL,
    [xtornum] varchar(50) NULL,
    [xtorow] int NULL,
    [xdornum] varchar(50) NULL,
    [xdorrow] int NULL,
    [xlong] varchar(500) NULL,
    [xwh] varchar(50) NULL,
    CONSTRAINT [PK__imser__95B0A9C42A68FD80] PRIMARY KEY ([xitem], [xserialnum], [zid])
);
GO

CREATE TABLE [imtag] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xtagnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xdatecom] date NULL,
    [xlong] varchar(500) NULL,
    [xref] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xstatustag] varchar(50) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    CONSTRAINT [PK__imtag__04BBD28B6E62A716] PRIMARY KEY ([xtagnum], [zid])
);
GO

CREATE TABLE [imtdet] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xtagnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xwh] varchar(50) NULL,
    [xstatustag] varchar(50) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    CONSTRAINT [PK__imtdet__CFA628651CED37FC] PRIMARY KEY ([xrow], [xtagnum], [zid])
);
GO

CREATE TABLE [imtoapi] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtrn] char(4) NOT NULL,
    [xgitem] varchar(50) NOT NULL,
    [xgsup] varchar(50) NULL,
    [xacc] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    CONSTRAINT [PK__imtoapi__A8750060F7078A1E] PRIMARY KEY ([xgitem], [xtrn], [zid])
);
GO

CREATE TABLE [imtogli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtrn] char(4) NOT NULL,
    [xgitem] varchar(50) NOT NULL,
    [xacc] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    [xaccdr] varchar(50) NULL,
    CONSTRAINT [PK__imtogli__100234CD] PRIMARY KEY ([xgitem], [xtrn], [zid])
);
GO

CREATE TABLE [imtor] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtornum] varchar(50) NOT NULL,
    [xdate] datetime NULL,
    [xdatecom] datetime NULL,
    [xlong] varchar(500) NULL,
    [xref] varchar(50) NULL,
    [xtdiv] varchar(50) NULL,
    [xtsec] varchar(50) NULL,
    [xtproj] varchar(50) NULL,
    [xfdiv] varchar(50) NULL,
    [xfsec] varchar(50) NULL,
    [xfproj] varchar(50) NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xstatustor] varchar(50) NULL,
    CONSTRAINT [PK__imtor__709E980D] PRIMARY KEY ([xtornum], [zid])
);
GO

CREATE TABLE [imtordetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtornum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xbatch] varchar(20) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xqtycom] decimal(20,3) NULL,
    [xstype] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xfabrictype] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xdocrow] int NULL,
    [xcomposition] varchar(150) NULL,
    [xprcstype] varchar(50) NULL,
    [xorderrow] int NULL,
    [xnoofrolls] decimal(20,0) NULL,
    [xgitem] varchar(50) NULL,
    [xprepqty] decimal(20,2) NULL,
    [xdphqty] decimal(20,2) NULL,
    [xqtypor] decimal(20,3) NULL,
    [xqtyalc] decimal(20,3) NULL,
    [xbrand] varchar(500) NULL,
    CONSTRAINT [PK__imtordet__94441D5A0FCEB7AE] PRIMARY KEY ([xrow], [xtornum], [zid])
);
GO

CREATE TABLE [imtorheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtornum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xdatecom] date NULL,
    [xlong] varchar(500) NULL,
    [xref] varchar(50) NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xstatustor] varchar(50) NULL,
    [xbatch] varchar(20) NULL,
    [xdocrow] int NULL,
    [xordernum] varchar(50) NULL,
    [xpiref] varchar(50) NULL,
    [xdornum] varchar(50) NULL,
    [zbid] int NULL,
    [xreqnum] varchar(50) NULL,
    [xstatusreq] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xgrnnum] varchar(50) NULL,
    [xpreparer] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xsofficer] varchar(50) NULL,
    [xdirector] varchar(50) NULL,
    [xporeqnum] varchar(50) NULL,
    [xdaterec] datetime NULL,
    [xstatusrec] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xidsup] varchar(8) NULL,
    [xrevision] int NULL,
    [xcmpc] varchar(50) NULL,
    [xdatedph] datetime NULL,
    [xdateed] datetime NULL,
    [xdatecmpc] datetime NULL,
    [xdateso] datetime NULL,
    [xwh] varchar(50) NULL,
    CONSTRAINT [PK__imtorhea__5F59E7B45156F5C9] PRIMARY KEY ([xtornum], [zid])
);
GO

CREATE TABLE [imtorrec] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtornum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtycom] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xdocrow] int NULL,
    CONSTRAINT [PK__imtorrec__94441D5A6C2E10D1] PRIMARY KEY ([xrow], [xtornum], [zid])
);
GO

CREATE TABLE [imtrn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [ximtrnnum] varchar(50) NOT NULL,
    [xitem] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xdate] smalldatetime NULL,
    [xqty] decimal(20,3) NULL,
    [xval] decimal(20,2) NULL,
    [xvalpost] decimal(20,2) NULL,
    [xdocnum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xnote] varchar(500) NULL,
    [xsign] int NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xref] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xbatch] varchar(20) NULL,
    [xbag] decimal(20,2) NULL,
    [xlotno] varchar(50) NULL,
    [xrow] int NULL,
    [xpiref] varchar(50) NULL,
    [xcqtyuse] decimal(20,3) NULL,
    [xissuetype] varchar(150) NULL,
    [xcostrow] int NULL,
    [xcomposition] varchar(150) NULL,
    [xfabrictype] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xprcstype] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xorderrow] int NULL,
    [xdornum] varchar(50) NULL,
    [xdorrow] int NULL,
    [xlot] varchar(50) NULL,
    [xcottontype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    CONSTRAINT [PK__imtrn__594184174A286065] PRIMARY KEY ([ximtrnnum], [zid])
);
GO

CREATE TABLE [imtrnarc] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [ximtrnnum] varchar(50) NOT NULL,
    [xitem] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xdate] date NULL,
    [xbatch] varchar(20) NULL,
    [xdateexp] date NULL,
    [xqty] int NULL,
    [xval] decimal(20,2) NULL,
    [xvalpost] decimal(20,2) NULL,
    [xdocnum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xnote] varchar(500) NULL,
    [xsign] int NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xref] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xcostrow] int NULL,
    [xtp] decimal(20,2) NULL,
    [xcostcode] varchar(50) NULL,
    [xqtystk] decimal(20,0) NULL,
    [xdoctype] varchar(50) NULL,
    [xissueto] varchar(50) NULL,
    [xpacking] varchar(30) NULL,
    CONSTRAINT [PK__imtrnarc__5941841707C3C836] PRIMARY KEY ([ximtrnnum], [zid])
);
GO

CREATE TABLE [imtrnbak] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [ximtrnnum] varchar(50) NOT NULL,
    [xitem] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xdate] date NULL,
    [xqty] decimal(20,3) NULL,
    [xval] decimal(20,2) NULL,
    [xvalpost] decimal(20,2) NULL,
    [xdocnum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xnote] varchar(500) NULL,
    [xsign] int NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xref] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xbatch] varchar(20) NULL,
    [xbag] decimal(20,2) NULL,
    [xlotno] varchar(50) NULL,
    [xrow] int NULL,
    [xpiref] varchar(50) NULL,
    [xcqtyuse] decimal(20,3) NULL,
    [xissuetype] varchar(150) NULL,
    [xcostrow] int NULL,
    [xcomposition] varchar(150) NULL,
    [xfabrictype] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xprcstype] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xorderrow] int NULL,
    [xdornum] varchar(50) NULL,
    [xdorrow] int NULL,
    [xlot] varchar(50) NULL,
    [xcottontype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xcus] varchar(50) NULL
);
GO

CREATE TABLE [issuetype] (
    [SL] float NULL,
    [xcode] nvarchar(255) NULL,
    [xtype] nvarchar(255) NULL,
    [zid] int NULL
);
GO

CREATE TABLE [item] (
    [xitem] float NULL,
    [xdesc] nvarchar(255) NULL,
    [xunit] nvarchar(255) NULL,
    [xgroup] nvarchar(255) NULL,
    [xsize] nvarchar(255) NULL,
    [xtype] nvarchar(255) NULL
);
GO

CREATE TABLE [lcamend] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xlcno] varchar(50) NOT NULL,
    [xamendno] int NOT NULL,
    [xdate] date NULL,
    [xnote] varchar(500) NULL,
    [xapprover] varchar(50) NULL,
    CONSTRAINT [PK__lcamend__A8E180C144E2B30A] PRIMARY KEY ([xamendno], [xlcno], [zid])
);
GO

CREATE TABLE [lccost] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xlcno] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcostcode] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xsup] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__lccost__760EF480C80EABDE] PRIMARY KEY ([xlcno], [xrow], [zid])
);
GO

CREATE TABLE [lcdef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xlength] int NULL,
    [xtrn] char(4) NULL,
    [xtypetrn] varchar(50) NULL,
    [xrel] char(4) NULL,
    [xacc] varchar(50) NULL,
    [xtrnimp] char(4) NULL,
    [xrelimp] char(4) NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [lcinfo] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xlcno] varchar(50) NOT NULL,
    [xshipdate] smalldatetime NULL,
    [xlcissuedate] smalldatetime NULL,
    [xexpirydate] smalldatetime NULL,
    [xopenbank] varchar(50) NULL,
    [xadvisingbank] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xlcstatus] varchar(50) NULL,
    [xlctype] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xbase] decimal(20,2) NULL,
    [xcus] varchar(50) NULL,
    [xbblcno] varchar(500) NULL,
    [xbblcdate] datetime NULL,
    [xhscode] varchar(50) NULL,
    [xircno] varchar(50) NULL,
    [xmaturitydate] datetime NULL,
    [xfdbcno] varchar(50) NULL,
    [xfdbcdate] datetime NULL,
    [xfbpno] varchar(50) NULL,
    [xfbpdate] datetime NULL,
    [xbillno] varchar(50) NULL,
    [xbilldate] datetime NULL,
    [xbillamt] decimal(20,2) NULL,
    [xavlperc] decimal(20,2) NULL,
    [xstatusjv] varchar(50) NULL,
    [xdocnum] varchar(50) NULL,
    [xexchlcreal] decimal(20,6) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xvoucher] varchar(50) NULL,
    [xrealdate] datetime NULL,
    [xtype] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    [xlcmargin] decimal(20,2) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xait] decimal(20,2) NULL,
    [xnegotiateamt] decimal(20,2) NULL,
    [xaitf] decimal(20,2) NULL,
    [xpornum] varchar(50) NULL,
    [xpiref] varchar(50) NULL,
    [xpidate] datetime NULL,
    [xbuyer] varchar(50) NULL,
    [xdestination] varchar(50) NULL,
    [xport] varchar(50) NULL,
    [xpirf] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xbankbin] varchar(50) NULL,
    [xincoterm] varchar(50) NULL,
    [xfreighttype] varchar(50) NULL,
    [xordertype] varchar(50) NULL,
    [xshipmode] varchar(50) NULL,
    [xtt] varchar(50) NULL,
    [xfdd] varchar(50) NULL,
    [xttdate] datetime NULL,
    CONSTRAINT [PK__lcinfo__BD130E6E09528EC6] PRIMARY KEY ([xlcno], [zid])
);
GO

CREATE TABLE [lcinvcost] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xinvnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcostcode] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xsup] varchar(50) NULL,
    CONSTRAINT [PK__lcinvcos__6B7CE1BCF744E47E] PRIMARY KEY ([xinvnum], [xrow], [zid])
);
GO

CREATE TABLE [lcinvoice] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xlcno] varchar(50) NULL,
    [xinvnum] varchar(50) NOT NULL,
    [xsup] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xprime] decimal(20,2) NULL,
    [xbase] decimal(20,2) NULL,
    [xgrnnum] varchar(50) NULL,
    [xdate] date NULL,
    [xstatusjv] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    CONSTRAINT [PK__lcinvoic__A0611B521B81148A] PRIMARY KEY ([xinvnum], [zid])
);
GO

CREATE TABLE [mkfilestatus] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xfileref] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xstatusord] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [zbid] varchar(50) NULL,
    [xtime] time NULL,
    [xdocrow] int NULL,
    [xstatus] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    CONSTRAINT [PK__mkfilest__72B87C7C32D6F9D6] PRIMARY KEY ([xfileref], [xrow], [zid])
);
GO

CREATE TABLE [mkorddetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xfileref] varchar(50) NOT NULL,
    [xmkorderrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xprcstype] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xsampleid] varchar(50) NULL,
    [xcomposition] varchar(150) NULL,
    CONSTRAINT [PK__mkorddet__A18937518B9A0A8A] PRIMARY KEY ([xfileref], [xmkorderrow], [zid])
);
GO

CREATE TABLE [mkordheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xfileref] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xbuyer] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [zbid] varchar(50) NULL,
    [xdatecom] date NULL,
    [xstatus] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xstatusbooking] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    CONSTRAINT [PK__mkordhea__B9A58692B557827E] PRIMARY KEY ([xfileref], [zid])
);
GO

CREATE TABLE [mkpricecosting] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xfileref] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xgitem] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xcostcentre] varchar(100) NULL,
    [xqty] decimal(20,3) NULL,
    CONSTRAINT [PK__mkpricec__72B87C7CE8761058] PRIMARY KEY ([xfileref], [xrow], [zid])
);
GO

CREATE TABLE [mkpricecostingitem] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xfileref] varchar(50) NOT NULL,
    [xmkorderrow] int NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xgitem] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xcostcentre] varchar(100) NULL,
    [xqty] decimal(20,3) NULL,
    CONSTRAINT [PK__mkpricec__4D38E8FF6A610E65] PRIMARY KEY ([xfileref], [xmkorderrow], [xrow], [zid])
);
GO

CREATE TABLE [mocogm] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xrow] int NOT NULL,
    [xdesc] varchar(250) NULL,
    [xtype] varchar(50) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xanc1] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__mocogm__9337D921B214CC51] PRIMARY KEY ([xper], [xrow], [xyear], [zid])
);
GO

CREATE TABLE [mocostconfdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xanc1] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdesc] varchar(250) NULL,
    [xtable] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xfield] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__mocostco__887776741275A6FA] PRIMARY KEY ([xanc1], [xrow], [zid])
);
GO

CREATE TABLE [mocostconfheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xanc1] varchar(50) NOT NULL,
    CONSTRAINT [PK__mocostco__436A8C9A5C7EE488] PRIMARY KEY ([xanc1], [zid])
);
GO

CREATE TABLE [mocount] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xwh] varchar(50) NULL,
    CONSTRAINT [PK__mocount__39F11FDA1EBDA941] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [modailyprdchklist] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xdocrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xyesno] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__modailyp__539BB637411C7105] PRIMARY KEY ([xbatch], [xdocrow], [xrow], [zid])
);
GO

CREATE TABLE [modailyprdtrn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xfmoprcs] varchar(50) NULL,
    [xtmoprcs] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xdate] date NULL,
    [xwh] varchar(50) NULL,
    [xitem] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xyesno] varchar(50) NULL,
    [xstatusprcs] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xenddate] date NULL,
    [xsmotime] datetime NULL,
    [xemotime] datetime NULL,
    [xdocrow] int NULL,
    [xstartdate] date NULL,
    [xusecolor] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xreciperow] int NULL,
    [xfabrictype] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xdorrow] int NULL,
    [xprcstype] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xqtymor] decimal(20,3) NULL,
    [xqtyovermor] decimal(20,3) NULL,
    [xqtyover] decimal(20,3) NULL,
    [xovercause] varchar(50) NULL,
    [xsign] int NULL,
    [xitemraw] varchar(50) NULL,
    [xitemrow] int NULL,
    [xqtycom] decimal(20,3) NULL,
    [xsprcsrow] int NULL,
    [xnewprcsrow] int NULL,
    [xffabriccolor] varchar(50) NULL,
    [xitemnew] varchar(50) NULL,
    [xmachine] varchar(50) NULL,
    [xtnaref] varchar(150) NULL,
    [xsize] varchar(50) NULL,
    [xline] varchar(50) NULL,
    [xstaff] varchar(50) NULL,
    [xmoprcsnum] varchar(50) NULL,
    CONSTRAINT [PK__modailyp__39F11FDA031FE247] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [modef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xyesno] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [modetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtymor] decimal(20,2) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xcomposition] varchar(150) NULL,
    [xfabrictype] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xprcstype] varchar(50) NULL,
    [xorderrow] int NULL,
    [xpercent] decimal(20,2) NULL,
    [xreedcount] varchar(100) NULL,
    [xnote] varchar(500) NULL,
    [xdatedel] date NULL,
    CONSTRAINT [PK__modetail__39F11FDA6670E271] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [mofgissue] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xitem] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xmachine] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xbag] decimal(20,2) NULL,
    [xorderrow] int NULL,
    CONSTRAINT [PK__mofgissu__39F11FDAA8D33892] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [moheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xmodate] date NULL,
    [xmotime] datetime NULL,
    [xqtymor] decimal(20,2) NULL,
    [xshift] varchar(50) NULL,
    [xstatusmor] varchar(50) NULL,
    [xline] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xitem] varchar(50) NULL,
    [xitemraw] varchar(50) NULL,
    [xqtyprd] decimal(20,2) NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xpiref] varchar(50) NULL,
    [xdatecom] date NULL,
    [xnote] varchar(500) NULL,
    [xdatesch] date NULL,
    [xdornum] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL,
    [xstatusreq] varchar(50) NULL,
    [xlot] varchar(50) NULL,
    [xbeamwidth] varchar(50) NULL,
    [xwire] varchar(50) NULL,
    [xtotalbeam] varchar(50) NULL,
    [xpirefr] varchar(50) NULL,
    [xdatedel] date NULL,
    [xbomkey] varchar(50) NULL,
    [xsrqnum] varchar(50) NULL,
    [xwordernum] varchar(50) NULL,
    [xmounit] varchar(50) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xqtyalc] decimal(20,3) NULL,
    [xqtymix] decimal(20,3) NULL,
    [xqty] decimal(20,3) NULL,
    CONSTRAINT [PK__moheader__F2ECE53462DAB590] PRIMARY KEY ([xbatch], [zid])
);
GO

CREATE TABLE [mohprcsreqtest] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xitemrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__mohprcsr__9A1A85CA5DF4AD35] PRIMARY KEY ([xbatch], [xitemrow], [xrow], [zid])
);
GO

CREATE TABLE [mohrecipesetting] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xmoprcs] varchar(50) NULL,
    [xdate] date NULL,
    [xfabriccolor] varchar(50) NULL,
    [xstatusprcs] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xusecolor] varchar(50) NULL,
    [xdocrow] int NULL,
    [xtitem] varchar(50) NULL,
    [xbomkey] varchar(50) NULL,
    CONSTRAINT [PK_mohrecipesetting] PRIMARY KEY ([xbatch], [zid])
);
GO

CREATE TABLE [mohrecipesettingdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xitemrow] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xbrasstype] decimal(20,3) NULL,
    [xqtyadd] decimal(20,3) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xstype] varchar(50) NULL,
    [xavail] decimal(20,3) NULL,
    [xqtycom] decimal(20,3) NULL,
    [xstatusreq] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xqtyalc] decimal(20,3) NULL,
    [xcostrow] int NULL,
    [xcottontype] varchar(50) NULL,
    [xlot] varchar(50) NULL,
    [xbrassgrossweight] decimal(20,3) NULL,
    [xbrassnetweight] decimal(20,3) NULL,
    [xwidth] varchar(50) NULL,
    [xqtymix] decimal(20,3) NULL,
    CONSTRAINT [PK__mohrecip__9A1A85CA06DEF17B] PRIMARY KEY ([xbatch], [xitem], [xitemrow], [xrow], [zid])
);
GO

CREATE TABLE [momixratio] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xitem] varchar(50) NULL,
    [xratio] decimal(20,2) NULL,
    [xqtymix] decimal(20,3) NULL,
    [xwh] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__momixrat__39F11FDA6D7AA2BC] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [momrrdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [zemail] varchar(50) NULL,
    [xmrrnum] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xqtymor] decimal(20,3) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xdiscdet] decimal(5,2) NULL,
    [xdiscdetamt] decimal(20,2) NULL,
    [xcost] decimal(20,2) NULL,
    [xpacking] varchar(30) NULL,
    [xnetamt] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    CONSTRAINT [PK__momrrdet__798A11DECF2EBE8C] PRIMARY KEY ([xitem], [xmrrnum], [zid])
);
GO

CREATE TABLE [momrrheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xmrrnum] varchar(50) NOT NULL,
    [xwh] varchar(50) NULL,
    [xdate] date NULL,
    [xbatch] varchar(20) NULL,
    [xdateexp] date NULL,
    [xqtymor] decimal(20,3) NULL,
    [xnetamt] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xref] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__momrrhea__CC022630BC1093C3] PRIMARY KEY ([xmrrnum], [zid])
);
GO

CREATE TABLE [mopiestcostdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitemrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__mopiestc__3325259CEA8EE229] PRIMARY KEY ([xitemrow], [xordernum], [xrow], [zid])
);
GO

CREATE TABLE [mopiestcostheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xmoprcs] varchar(50) NULL,
    [xdate] date NULL,
    [xfabriccolor] varchar(50) NULL,
    CONSTRAINT [PK__mopiestc__90CEBF8CE59481AF] PRIMARY KEY ([xordernum], [xrow], [zid])
);
GO

CREATE TABLE [mopitestandparam] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xyesno] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__mopitest__90CEBF8C1EF18645] PRIMARY KEY ([xordernum], [xrow], [zid])
);
GO

CREATE TABLE [moprcsmstdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xmounit] varchar(50) NOT NULL,
    [xprcscode] varchar(50) NOT NULL,
    [xdesc] varchar(250) NULL,
    [xmoprcstype] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    CONSTRAINT [PK__moprcsms__5CEEC2B1EBAD9D8D] PRIMARY KEY ([xmounit], [xprcscode], [zid])
);
GO

CREATE TABLE [moprcsmstheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xmounit] varchar(50) NOT NULL,
    CONSTRAINT [PK__moprcsms__383122C182622C35] PRIMARY KEY ([xmounit], [zid])
);
GO

CREATE TABLE [moprocess] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xmoprcs] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xdate] date NULL,
    [xstatus] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xdocrow] int NULL,
    [xwh] varchar(50) NULL,
    [xmodate] date NULL,
    [xmotime] datetime NULL,
    [xbalance] decimal(20,2) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xreciperow] int NULL,
    [xqtycom] decimal(20,3) NULL,
    CONSTRAINT [PK__moproces__39F11FDA7F5E446B] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [mosmorddetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xsrqnum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xsize] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xnote] varchar(1000) NULL,
    [xmounit] varchar(50) NULL,
    [xstyle] varchar(500) NULL,
    CONSTRAINT [PK__mosmordd__A6323F83C6B799E9] PRIMARY KEY ([xorderrow], [xsrqnum], [zid])
);
GO

CREATE TABLE [mosmordheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xsrqnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xbuyer] varchar(50) NULL,
    [xdatecom] date NULL,
    [xsp] varchar(50) NULL,
    [xstyle] varchar(500) NULL,
    CONSTRAINT [PK__mosmordh__1D851DA5D145ED04] PRIMARY KEY ([xsrqnum], [zid])
);
GO

CREATE TABLE [mosmprcssetting] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsrqnum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xprcsrow] int NOT NULL,
    [xmachine] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xmounit] varchar(50) NULL,
    CONSTRAINT [PK__mosmprcs__C9C32BF284C4DF9D] PRIMARY KEY ([xorderrow], [xprcsrow], [xsrqnum], [zid])
);
GO

CREATE TABLE [mosmrecipesetting] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xsrqnum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xprcsrow] int NOT NULL,
    [xitemrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtymix] decimal(20,3) NULL,
    [xprcstime] decimal(20,3) NULL,
    CONSTRAINT [PK__mosmreci__C3FD9253824934F8] PRIMARY KEY ([xitemrow], [xorderrow], [xprcsrow], [xsrqnum], [zid])
);
GO

CREATE TABLE [mostorereqrecipe] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xqtymix] decimal(20,3) NULL,
    [xqtyadd] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xstype] varchar(50) NULL,
    [xavail] decimal(20,3) NULL,
    [xqtycom] decimal(20,3) NULL,
    [xstatusreq] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    CONSTRAINT [PK__mostorer__D2A99CA49602F819] PRIMARY KEY ([xbatch], [xitem], [xrow], [zid])
);
GO

CREATE TABLE [motrn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xmotrnnum] varchar(50) NOT NULL,
    [xwh] varchar(50) NULL,
    [xitem] varchar(50) NULL,
    [xmoprcs] varchar(50) NULL,
    [xdate] date NULL,
    [xqty] int NULL,
    [xval] decimal(20,2) NULL,
    [xvalpost] decimal(20,2) NULL,
    [xdocnum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xnote] varchar(500) NULL,
    [xsign] int NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xref] varchar(50) NULL,
    [xbag] decimal(20,2) NULL,
    [xlotno] varchar(50) NULL,
    [xrow] int NULL,
    [xpiref] varchar(50) NULL,
    [xbatch] varchar(20) NULL,
    [xcqtyuse] decimal(20,3) NULL,
    [xissuetype] varchar(150) NULL,
    [xcostrow] int NULL,
    [xlot] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    CONSTRAINT [PK__motrn__FD53C5554D3A1B8A] PRIMARY KEY ([xmotrnnum], [zid])
);
GO

CREATE TABLE [mowastage] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xbatch] varchar(20) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xitem] varchar(50) NULL,
    [xqty] decimal(20,3) NULL,
    [xwh] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__mowastag__39F11FDA6D5F3D40] PRIMARY KEY ([xbatch], [xrow], [zid])
);
GO

CREATE TABLE [opcrnchdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqtybonus] int NULL,
    [xrate] decimal(20,2) NULL,
    [xunit] varchar(50) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xordernum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xdiscdet] decimal(5,2) NULL,
    [xdiscdetamt] decimal(20,2) NULL,
    [xcost] decimal(20,2) NULL,
    CONSTRAINT [PK__opcrnchd__9865CF3DCBA86145] PRIMARY KEY ([xcrnnum], [xrow], [zid])
);
GO

CREATE TABLE [opcrnchheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcrnnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xorg] varchar(100) NULL,
    [xstatuscrn] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xordernum] varchar(50) NULL,
    [xstatusar] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xamount] decimal(20,2) NULL,
    [xait] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xsp] varchar(50) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xdiscamt] decimal(20,2) NULL,
    [xaitamt] decimal(20,2) NULL,
    [xfm] varchar(50) NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xpp] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__opcrnchh__537835D3F0FDAD26] PRIMARY KEY ([xcrnnum], [zid])
);
GO

CREATE TABLE [opcrndetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqtybonus] int NULL,
    [xrate] decimal(20,2) NULL,
    [xunit] varchar(50) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xordernum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xdiscdet] decimal(5,2) NULL,
    [xdiscdetamt] decimal(20,2) NULL,
    [xcost] decimal(20,2) NULL,
    [xpacking] varchar(30) NULL,
    CONSTRAINT [PK__opcrndet__9865CF3D81192D44] PRIMARY KEY ([xcrnnum], [xrow], [zid])
);
GO

CREATE TABLE [opcrnheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xcrnnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xorg] varchar(100) NULL,
    [xstatuscrn] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xordernum] varchar(50) NULL,
    [xstatusar] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xamount] decimal(20,2) NULL,
    [xait] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xsp] varchar(50) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xdiscamt] decimal(20,2) NULL,
    [xaitamt] decimal(20,2) NULL,
    [xfm] varchar(50) NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xpp] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    CONSTRAINT [PK__opcrnhea__537835D3701354D5] PRIMARY KEY ([xcrnnum], [zid])
);
GO

CREATE TABLE [opdcdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xdocnum] varchar(50) NOT NULL,
    [xdocrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtydoc] decimal(20,3) NULL,
    [xdornum] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xdorrow] int NULL,
    [xorderrow] int NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xprcstype] varchar(50) NULL,
    [xstyle] varchar(250) NULL,
    [xcomposition] varchar(150) NULL,
    [xfabrictype] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xretqty] decimal(20,3) NULL,
    [xvatamt] decimal(20,2) NULL,
    CONSTRAINT [PK__opdcdeta__DC0266D1D1987CEA] PRIMARY KEY ([xdocnum], [xdocrow], [zid])
);
GO

CREATE TABLE [opdcheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xdocnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xstatusdoc] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xdornum] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xtype] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xstatusdor] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xterritory] varchar(50) NULL,
    [xvatamt] decimal(20,2) NULL,
    CONSTRAINT [PK__opdchead__7AA8F807BCA5E2A6] PRIMARY KEY ([xdocnum], [zid])
);
GO

CREATE TABLE [opdef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xlength] int NULL,
    [xtrn] char(4) NULL,
    [xtypetrn] varchar(50) NULL,
    [xrel] char(4) NULL,
    [xacc] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xcusserial] varchar(50) NULL,
    [xsupserial] varchar(50) NULL,
    [xservicecharge] decimal(20,2) NULL,
    [xdisc] decimal(5,2) NULL,
    [xyear] int NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [opdodetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xdornum] varchar(50) NOT NULL,
    [xdorrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xqtydoc] decimal(20,3) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xdocrow] int NULL,
    [xrate] decimal(20,2) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xordernum] varchar(50) NULL,
    [xcomposition] varchar(150) NULL,
    [xfabrictype] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xprcstype] varchar(50) NULL,
    [xnoofrolls] decimal(20,0) NULL,
    [xunitsel] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xshipmode] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xrow] int NULL,
    [xlong] varchar(500) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xchallanitem] varchar(50) NULL,
    [xqtybonus] int NULL,
    [xpricerow] int NULL,
    [xdiscdet] decimal(5,2) NULL,
    [xdiscdetamt] decimal(20,2) NULL,
    [xdoctype] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xqtytr] int NULL,
    [xpacking] varchar(30) NULL,
    [xqtycrn] int NULL,
    [xdisctype] varchar(50) NULL,
    [xsprate] decimal(20,2) NULL,
    [xnetamt] decimal(20,2) NULL,
    [xqtybntr] int NULL,
    [xdiscdetamttr] decimal(20,2) NULL,
    [xvatamttr] decimal(20,2) NULL,
    [xnetamttr] decimal(20,2) NULL,
    [xdiscstatus] varchar(50) NULL,
    [xbnprintstatus] varchar(50) NULL,
    [xgcost] varchar(50) NULL,
    [xdocnum] varchar(50) NULL,
    [xdate] date NULL,
    [xcomm] decimal(5,2) NULL,
    [xrem] varchar(250) NULL,
    [xretqty] decimal(20,3) NULL,
    [zactive] varchar(1) NULL,
    [xdiscamt] decimal(20,2) NULL,
    [xtransportamt] decimal(20,2) NULL,
    CONSTRAINT [PK__opdodeta__B92898B3727260B3] PRIMARY KEY ([xdornum], [xdorrow], [zid])
);
GO

CREATE TABLE [opdodetailarc] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [zemail] varchar(50) NULL,
    [xdornum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xlong] varchar(500) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xunit] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xchallanitem] varchar(50) NULL,
    [xqtybonus] int NULL,
    [xpricerow] int NULL,
    [xdiscdet] decimal(5,2) NULL,
    [xdiscdetamt] decimal(20,2) NULL,
    [xdoctype] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xqtytr] int NULL,
    [xpacking] varchar(30) NULL,
    [xqtycrn] int NULL,
    [xdisctype] varchar(50) NULL,
    [xsprate] decimal(20,2) NULL,
    [xnetamt] decimal(20,2) NULL,
    [xqtybntr] int NULL,
    [xdiscdetamttr] decimal(20,2) NULL,
    [xvatamttr] decimal(20,2) NULL,
    [xnetamttr] decimal(20,2) NULL,
    [xdiscstatus] varchar(50) NULL,
    [xbnprintstatus] varchar(50) NULL,
    CONSTRAINT [PK__opdodeta__25DBC8AA70A706CA] PRIMARY KEY ([xdornum], [xrow], [zid])
);
GO

CREATE TABLE [opdoheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xdornum] varchar(50) NOT NULL,
    [xdate] smalldatetime NULL,
    [xcus] varchar(50) NULL,
    [xstatusdor] varchar(50) NULL,
    [xref] varchar(250) NULL,
    [xnote] varchar(500) NULL,
    [xordernum] varchar(50) NULL,
    [xdocrow] int NULL,
    [xwh] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xdateplan] smalldatetime NULL,
    [xstatusmor] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatusar] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xinvnum] varchar(50) NULL,
    [xlcno] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xdatecom] date NULL,
    [xait] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xdatedue] date NULL,
    [xavlperc] decimal(20,3) NULL,
    [xsp] varchar(50) NULL,
    [xpp] varchar(50) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xaitamt] decimal(20,2) NULL,
    [xdiscamt] decimal(20,2) NULL,
    [xfm] varchar(50) NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xfield] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xproject] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xmarket] varchar(50) NULL,
    [xroute] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xdatepo] date NULL,
    [xdeltime] varchar(50) NULL,
    [xdatedel] date NULL,
    [xsumnum] varchar(50) NULL,
    [xcrnnum] varchar(50) NULL,
    [xexpamt] decimal(20,2) NULL,
    [xnetret] decimal(20,2) NULL,
    [xnetamt] decimal(20,2) NULL,
    [xadamount] decimal(20,2) NULL,
    [xtaxrate] decimal(20,2) NULL,
    [xtaxamt] decimal(20,2) NULL,
    [xcomm] decimal(5,2) NULL,
    [xcomm1] decimal(5,2) NULL,
    [xcomm2] decimal(5,2) NULL,
    [xcomm3] decimal(5,2) NULL,
    [xnote1] varchar(500) NULL,
    [xnote2] varchar(500) NULL,
    [xnote3] varchar(500) NULL,
    [xassessval] decimal(20,2) NULL,
    [xassessval1] decimal(20,2) NULL,
    [xassessval2] decimal(20,2) NULL,
    [xassessval3] decimal(20,2) NULL,
    [xcommin] decimal(10,2) NULL,
    [xsuperiorsp] varchar(8) NULL,
    [xpreparer] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xcheaker] varchar(50) NULL,
    [xmanager] varchar(50) NULL,
    [xcpo] varchar(50) NULL,
    [xgmdf] varchar(50) NULL,
    [xed] varchar(50) NULL,
    [xdmddc] varchar(50) NULL,
    [xdatechk] datetime NULL,
    [xdatedph] datetime NULL,
    [xdatecpo] datetime NULL,
    [xdatemanager] datetime NULL,
    [xdategm] datetime NULL,
    [xdatedf] datetime NULL,
    [xdateed] datetime NULL,
    [xdatedmddc] datetime NULL,
    [xfwh] varchar(50) NULL,
    CONSTRAINT [PK__opdohead__EEC63244FD4047FA] PRIMARY KEY ([xdornum], [zid])
);
GO

CREATE TABLE [opdoheaderarc] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xdornum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xwh] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xstatusar] varchar(50) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xdatecom] date NULL,
    [xait] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xdatedue] date NULL,
    [xavlperc] decimal(20,3) NULL,
    [xsp] varchar(50) NULL,
    [xpp] varchar(50) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xaitamt] decimal(20,2) NULL,
    [xdiscamt] decimal(20,2) NULL,
    [xfm] varchar(50) NULL,
    [xsm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xfield] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xdoctype] varchar(50) NULL,
    [xproject] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xmarket] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xroute] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xdatepo] date NULL,
    [xdeltime] varchar(50) NULL,
    [xdatedel] date NULL,
    [xsumnum] varchar(50) NULL,
    [xcrnnum] varchar(50) NULL,
    [xexpamt] decimal(20,2) NULL,
    [xnetret] decimal(20,2) NULL,
    CONSTRAINT [PK__opdohead__EEC632447526F742] PRIMARY KEY ([xdornum], [zid])
);
GO

CREATE TABLE [opdopjdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xdornum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xproject] varchar(50) NULL,
    CONSTRAINT [PK__opdopjde__CC8B926B1833A709] PRIMARY KEY ([xdornum], [xrow], [zid])
);
GO

CREATE TABLE [opinvdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xinvnum] varchar(50) NOT NULL,
    [xinvrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xpiref] varchar(50) NULL,
    [xpidate] smalldatetime NULL,
    [xqtyinv] decimal(20,3) NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xgrossweight] decimal(20,2) NULL,
    [xnoofrolls] decimal(20,0) NULL,
    [xorderrow] int NULL,
    [xprcstype] varchar(50) NULL,
    [xstyle] varchar(250) NULL,
    [xcomposition] varchar(150) NULL,
    [xfabrictype] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xgsm] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xnetweight] decimal(20,2) NULL,
    [xctnno] decimal(20,0) NULL,
    [xprodtype] varchar(50) NULL,
    [xdornum] varchar(50) NULL,
    CONSTRAINT [PK__opinvdet__007ACBF4E9054BAC] PRIMARY KEY ([xinvnum], [xinvrow], [zid])
);
GO

CREATE TABLE [opinvheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xinvnum] varchar(50) NOT NULL,
    [xdate] smalldatetime NULL,
    [xcus] varchar(50) NULL,
    [xstatusinv] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xlcno] varchar(50) NULL,
    [xait] decimal(20,2) NULL,
    [xblno] varchar(50) NULL,
    [xbldate] smalldatetime NULL,
    [xtruckno] varchar(50) NULL,
    [xnetweight] decimal(20,2) NULL,
    [xgrossweight] decimal(20,2) NULL,
    [xpiinvdesc] varchar(500) NULL,
    [xopenbank] varchar(50) NULL,
    [xadvisingbank] varchar(50) NULL,
    [xbuyer] varchar(50) NULL,
    [zbid] varchar(50) NULL,
    [xport] varchar(50) NULL,
    [xdestination] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xttno] varchar(50) NULL,
    [xorigin] varchar(50) NULL,
    [xvehicle] varchar(50) NULL,
    [xctnmarks] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xstatusar] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xdatedo] smalldatetime NULL,
    [xctnno] decimal(20,0) NULL,
    CONSTRAINT [PK__opinvhea__A0611B5254ECB2CC] PRIMARY KEY ([xinvnum], [zid])
);
GO

CREATE TABLE [oplctogli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xgcus] varchar(50) NOT NULL,
    [xacc] varchar(50) NULL,
    [xaccsales] varchar(50) NULL,
    CONSTRAINT [PK__oplctogl__2C2F2CDD8D3DA091] PRIMARY KEY ([xgcus], [xtype], [zid])
);
GO

CREATE TABLE [oporddetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xlong] varchar(250) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xqtydoc] decimal(20,3) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xrate] decimal(20,4) NULL,
    [xcount] varchar(50) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnetweight] decimal(20,2) NULL,
    [xqtyinv] decimal(20,3) NULL,
    [xqtymor] decimal(20,2) NULL,
    [xprcstype] varchar(50) NULL,
    [xstyle] varchar(550) NULL,
    [xcomposition] varchar(150) NULL,
    [xbrate] decimal(20,2) NULL,
    [xdocrow] int NULL,
    [xgsm] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xconstruction] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL,
    [xunitsel] varchar(50) NULL,
    [xhscode] varchar(50) NULL,
    [xfabricfinish] varchar(50) NULL,
    [xseason] varchar(100) NULL,
    [xbase] decimal(20,2) NULL,
    [xdatedel] date NULL,
    [xdatesch] date NULL,
    [xunit] varchar(50) NULL,
    [xdoamount] decimal(20,2) NULL,
    [xadamount] decimal(20,2) NULL,
    CONSTRAINT [PK__oporddet__E064674432D07B08] PRIMARY KEY ([xordernum], [xorderrow], [zid])
);
GO

CREATE TABLE [oporddetailtemp] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xlong] varchar(500) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xqtydoc] decimal(20,3) NULL,
    [xrate] decimal(20,2) NULL,
    [xcount] varchar(50) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnetweight] decimal(20,2) NULL,
    [xqtyinv] decimal(20,3) NULL,
    [xprcstype] varchar(50) NULL,
    [xstyle] varchar(250) NULL,
    [xcomposition] varchar(150) NULL,
    [xdatedel] date NULL,
    [xdatesch] date NULL,
    [xbrate] decimal(20,2) NULL,
    [xdocrow] int NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xgsm] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xconstruction] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL
);
GO

CREATE TABLE [opordheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xlcno] varchar(50) NULL,
    [xshipdate] smalldatetime NULL,
    [xlcissuedate] smalldatetime NULL,
    [xexpirydate] smalldatetime NULL,
    [xopenbank] varchar(50) NULL,
    [xadvisingbank] varchar(50) NULL,
    [xpiref] varchar(350) NULL,
    [xpidate] smalldatetime NULL,
    [xcus] varchar(50) NULL,
    [xstyle] varchar(250) NULL,
    [xpirefr] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xlcstatus] varchar(50) NULL,
    [xlctype] varchar(50) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xtype] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xbuyer] varchar(50) NULL,
    [xbblcno] varchar(500) NULL,
    [xbblcdate] smalldatetime NULL,
    [xhscode] varchar(50) NULL,
    [xircno] varchar(50) NULL,
    [xstatuspi] varchar(50) NULL,
    [xstatusdor] varchar(50) NULL,
    [xmkfilerow] int NULL,
    [xmaturitydate] smalldatetime NULL,
    [zbid] varchar(50) NULL,
    [xdocnum] varchar(50) NULL,
    [xstatusbooking] varchar(50) NULL,
    [xorigin] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xdatedel] smalldatetime NULL,
    [xport] varchar(50) NULL,
    [xdestination] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xshipmode] varchar(50) NULL,
    [xdelivery] varchar(50) NULL,
    [xdeldate] varchar(50) NULL,
    [xprodtype] varchar(50) NULL,
    [xdatedocrec] date NULL,
    [xata] date NULL,
    [xdateeff] date NULL,
    [xdateporec] date NULL,
    [xdaterel] date NULL,
    [xdateassest] date NULL,
    [xmawb] varchar(50) NULL,
    [xbilloflad] varchar(50) NULL,
    [xvendor] varchar(50) NULL,
    [xcweight] decimal(20,2) NULL,
    [xbillofexch] varchar(50) NULL,
    [xdate] date NULL,
    [xwh] varchar(50) NULL,
    [xlong] varchar(500) NULL,
    [xdatebillofexch] date NULL,
    [xdatemwab] date NULL,
    [xdatebilloflad] date NULL,
    [xlcdate] date NULL,
    [xconsignment] varchar(100) NULL,
    [xsteamer] varchar(100) NULL,
    [xinvnum] varchar(50) NULL,
    [xdateeta] date NULL,
    [xexportdate] date NULL,
    [xexportno] varchar(50) NULL,
    [xpayorder] varchar(50) NULL,
    [xassessmentday] int NULL,
    [xporevdday] int NULL,
    [xtotwdday] int NULL,
    [xreleaseday] int NULL,
    [xvendorno] varchar(50) NULL,
    [xagreementno] varchar(50) NULL,
    [xhousebl] varchar(50) NULL,
    [xhousebldate] date NULL,
    [xtotday] int NULL,
    [xholidayexp] varchar(50) NULL,
    [xremholiday] varchar(50) NULL,
    [xbox] varchar(50) NULL,
    [xcommodity] varchar(100) NULL,
    CONSTRAINT [PK__opordhea__5BD3456252415C28] PRIMARY KEY ([xordernum], [zid])
);
GO

CREATE TABLE [opordheadertemp] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xlcno] varchar(50) NULL,
    [xshipdate] date NULL,
    [xlcissuedate] date NULL,
    [xexpirydate] date NULL,
    [xopenbank] varchar(50) NULL,
    [xadvisingbank] varchar(50) NULL,
    [xpiref] varchar(50) NULL,
    [xpidate] date NULL,
    [xcus] varchar(50) NULL,
    [xstyle] varchar(250) NULL,
    [xpirefr] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xlcstatus] varchar(50) NULL,
    [xlctype] varchar(50) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xtype] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xbuyer] varchar(50) NULL,
    [xbblcno] varchar(50) NULL,
    [xbblcdate] date NULL,
    [xhscode] varchar(50) NULL,
    [xircno] varchar(50) NULL,
    [xstatuspi] varchar(50) NULL,
    [xstatusdor] varchar(50) NULL,
    [xmkfilerow] int NULL,
    [xmaturitydate] date NULL,
    [xfdbcno] varchar(50) NULL,
    [xfdbcdate] date NULL,
    [xfbpno] varchar(50) NULL,
    [xfbpdate] date NULL,
    [xbillno] varchar(50) NULL,
    [xbilldate] date NULL,
    [xbillamt] decimal(20,2) NULL,
    [xavlperc] decimal(20,3) NULL,
    [zbid] int NULL,
    [xdocnum] varchar(50) NULL
);
GO

CREATE TABLE [opordpricecostingitem] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xgitem] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xcostcentre] varchar(100) NULL,
    [xqty] decimal(20,3) NULL,
    CONSTRAINT [PK__opordpri__C66D1DA2CF4F30CA] PRIMARY KEY ([xordernum], [xorderrow], [xrow])
);
GO

CREATE TABLE [oppiamend] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xamendno] int NOT NULL,
    [xdate] date NULL,
    [xnote] varchar(500) NULL,
    [xapprover] varchar(50) NULL,
    CONSTRAINT [PK__oppiamen__4E21CBCD999F7C61] PRIMARY KEY ([xamendno], [xordernum], [zid])
);
GO

CREATE TABLE [oppidetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zemail] varchar(50) NULL,
    [zid] int NOT NULL,
    [xopqotnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xquality] varchar(50) NULL,
    [xlong] varchar(250) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xrate] decimal(20,2) NULL,
    [xunit] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xbase] decimal(20,2) NULL,
    [xwh] varchar(50) NULL,
    CONSTRAINT [PK__oppideta__D058BF0DB0E07D79] PRIMARY KEY ([xopqotnum], [xrow], [zid])
);
GO

CREATE TABLE [oppiestcostdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitemrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xrate] decimal(20,2) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xqtycom] decimal(20,3) NULL,
    CONSTRAINT [PK__oppiestc__3325259CE771D1CF] PRIMARY KEY ([xitemrow], [xordernum], [xrow], [zid])
);
GO

CREATE TABLE [oppiestcostheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xmoprcs] varchar(50) NULL,
    [xdate] date NULL,
    [xfabriccolor] varchar(50) NULL,
    CONSTRAINT [PK__oppiestc__90CEBF8C18EF2C85] PRIMARY KEY ([xordernum], [xrow], [zid])
);
GO

CREATE TABLE [oppiheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zemail] varchar(50) NULL,
    [xopqotnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xcus] varchar(50) NULL,
    [xorg] varchar(50) NULL,
    [xdiv] varchar(50) NULL,
    [xsec] varchar(50) NULL,
    [xproj] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xhmsg] varchar(500) NULL,
    [xfmsg] varchar(500) NULL,
    [xref] varchar(50) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xcomm] decimal(5,2) NULL,
    [xdisc] decimal(5,2) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__oppihead__1B4545E3FD822A1F] PRIMARY KEY ([xopqotnum], [zid])
);
GO

CREATE TABLE [oppiterms] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xordernum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__oppiterm__90CEBF8CB96D1D46] PRIMARY KEY ([xordernum], [xrow], [zid])
);
GO

CREATE TABLE [opproducttarget] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xitem] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xqty] int NULL,
    CONSTRAINT [PK__opproduc__94DE85F13F89D005] PRIMARY KEY ([xitem], [xper], [xyear], [zid])
);
GO

CREATE TABLE [opratedefd] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrade] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xacc] varchar(50) NULL,
    [xaccvat] varchar(50) NULL,
    [xaccdisc] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    [xcomm] decimal(5,2) NULL,
    [xcomm1] decimal(5,2) NULL,
    [xcomm2] decimal(5,2) NULL,
    [xcomm3] decimal(5,2) NULL,
    [xcomparison] varchar(50) NULL,
    CONSTRAINT [PK__opratede__54C9DEA33A03308D] PRIMARY KEY ([xgrade], [xrow], [zid])
);
GO

CREATE TABLE [opratedefh] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrade] varchar(50) NOT NULL,
    [xrate] decimal(20,2) NULL,
    CONSTRAINT [PK__opratede__9FD4244D36350C7F] PRIMARY KEY ([xgrade], [zid])
);
GO

CREATE TABLE [optargetdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xqty] int NULL,
    [xval] decimal(20,2) NULL,
    [xrate] decimal(20,2) NULL,
    CONSTRAINT [PK__optarget__38909D4CFFB7EFEE] PRIMARY KEY ([xitem], [xper], [xsp], [xyear], [zid])
);
GO

CREATE TABLE [optargetfm] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xrsm] varchar(50) NOT NULL,
    [xfm] varchar(50) NOT NULL,
    [xqty] int NULL,
    [xrate] decimal(20,2) NULL,
    [xval] decimal(20,2) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__optarget__91C09B18AA47AC73] PRIMARY KEY ([xfm], [xitem], [xper], [xrsm], [xyear], [zid])
);
GO

CREATE TABLE [optargetheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xfm] varchar(50) NULL,
    [xrsm] varchar(50) NULL,
    [xsm] varchar(50) NULL,
    [xpercent] decimal(20,3) NULL,
    [xtgetamt] decimal(20,2) NULL,
    CONSTRAINT [PK__optarget__D625157BD4B10059] PRIMARY KEY ([xper], [xsp], [xyear], [zid])
);
GO

CREATE TABLE [optargetrsm] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xrsm] varchar(50) NOT NULL,
    [xitem] varchar(50) NOT NULL,
    [xqty] int NULL,
    [xrate] decimal(20,2) NULL,
    [xval] decimal(20,2) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__optarget__5A8C980B7E69D98F] PRIMARY KEY ([xitem], [xper], [xrsm], [xyear], [zid])
);
GO

CREATE TABLE [optoari] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xgcus] varchar(50) NOT NULL,
    [xstype] varchar(50) NOT NULL,
    [xgitem] varchar(50) NOT NULL,
    [xacc] varchar(50) NULL,
    [xaccdr] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    CONSTRAINT [PK__optoari__8A206FAC692BA777] PRIMARY KEY ([xgcus], [xgitem], [xstype], [xtype], [zid])
);
GO

CREATE TABLE [optrginsadditional] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xinstrn] char(4) NOT NULL,
    [xrow] int NOT NULL,
    [xqty] int NULL,
    [xpercent] decimal(20,3) NULL,
    [xamount] decimal(20,2) NULL,
    [xallproduct] varchar(1) NULL,
    [xdesc] varchar(100) NULL,
    [xtype] varchar(50) NULL,
    CONSTRAINT [PK__optrgins__7351F36E1BB62D06] PRIMARY KEY ([xinstrn], [xrow], [zid])
);
GO

CREATE TABLE [optrginscalcdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdesc] varchar(100) NULL,
    [xqty] int NULL,
    [xpoint] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xinstrn] char(4) NULL,
    CONSTRAINT [PK__optrgins__38EE0881D1C7861D] PRIMARY KEY ([xper], [xrow], [xsp], [xyear], [zid])
);
GO

CREATE TABLE [optrginscalcheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xinstrn] char(4) NULL,
    CONSTRAINT [PK__optrgins__D625157BEE09DDE6] PRIMARY KEY ([xper], [xsp], [xyear], [zid])
);
GO

CREATE TABLE [optrginscalcitemdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xsp] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xpercent] decimal(20,3) NULL,
    [xpoint] decimal(20,2) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqty] int NULL,
    [xinstrn] char(4) NULL,
    CONSTRAINT [PK__optrgins__38EE0881399365F2] PRIMARY KEY ([xper], [xrow], [xsp], [xyear], [zid])
);
GO

CREATE TABLE [optrginsdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xinstrn] char(4) NOT NULL,
    [xrow] int NOT NULL,
    [xfpercent] decimal(20,2) NULL,
    [xtpercent] decimal(20,2) NULL,
    [xpoint] decimal(20,2) NULL,
    [xdesc] varchar(100) NULL,
    CONSTRAINT [PK__optrgins__7351F36E11981F25] PRIMARY KEY ([xinstrn], [xrow], [zid])
);
GO

CREATE TABLE [optrginsheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xinstrn] char(4) NOT NULL,
    [xminpoint] decimal(20,2) NULL,
    [xminpercent] decimal(20,2) NULL,
    [xminprdt] int NULL,
    [xyear] int NULL,
    [xfdate] date NULL,
    [xtdate] date NULL,
    [xyearperdate] int NULL,
    CONSTRAINT [PK__optrgins__B84C0980E363B17E] PRIMARY KEY ([xinstrn], [zid])
);
GO

CREATE TABLE [optrginspointdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xinstrn] char(4) NOT NULL,
    [xrow] int NOT NULL,
    [xfpoint] decimal(20,2) NULL,
    [xtpoint] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xdesc] varchar(100) NULL,
    CONSTRAINT [PK__optrgins__7351F36E249FF5B7] PRIMARY KEY ([xinstrn], [xrow], [zid])
);
GO

CREATE TABLE [pdabsent] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xdate] smalldatetime NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xyearperdate] int NOT NULL,
    CONSTRAINT [PK__pdabsent__554C578F497DF161] PRIMARY KEY ([xyearperdate], [zid])
);
GO

CREATE TABLE [pdabsentdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xdate] smalldatetime NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xday] int NULL,
    [xpaidleave] varchar(50) NULL,
    [xyearperdate] int NOT NULL,
    [xposition] varchar(50) NULL,
    [xtypeleave] varchar(50) NULL,
    CONSTRAINT [PK__pdabsent__99B6DC6830B1F686] PRIMARY KEY ([xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdatdt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xtimein] datetime NULL,
    [xtimeout] datetime NULL,
    [xtype] varchar(50) NULL,
    [xhh] int NULL,
    [xmin] int NULL,
    [xss] int NULL,
    [xempcategory] varchar(50) NULL,
    CONSTRAINT [PK__pdatdt__750703C6BDF211E9] PRIMARY KEY ([xrow], [xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdathd] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xposition] varchar(50) NULL,
    [xdate] smalldatetime NULL,
    [xwh] varchar(50) NULL,
    [xnote] varchar(1000) NULL,
    [xstatus] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    CONSTRAINT [PK__pdathd__99B6DC68FD5DBDEE] PRIMARY KEY ([xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdatlog] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstatus] varchar(50) NULL,
    [xyearperdate] int NOT NULL,
    [xdate] date NULL,
    [xempcategory] varchar(50) NOT NULL,
    [xyear] int NULL,
    [xper] int NULL,
    CONSTRAINT [PK__pdatlog__DE47046993B43CEC] PRIMARY KEY ([xempcategory], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdbal] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpaytype] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xarrear] decimal(20,3) NULL,
    [xothours] decimal(20,2) NULL,
    [xsign] int NULL,
    [xtaxyear] int NULL,
    [xtaxper] int NULL,
    [xposition] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    [xdaysdedvar] decimal(20,2) NULL,
    [xratephr] decimal(20,2) NULL,
    [xlwphr] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xstatusjv] varchar(50) NULL,
    [xdocnum] varchar(50) NULL,
    [xcashamt] decimal(20,2) NULL,
    [xbankamt] decimal(20,2) NULL,
    [xwdays] int NULL,
    [xglvoucher] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    [xstep] varchar(10) NULL,
    [xbncode] nvarchar(50) NULL,
    CONSTRAINT [PK__pdbal__ED82B3CB5B49672B] PRIMARY KEY ([xper], [xrow], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdbalbak] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpaytype] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xarrear] decimal(20,3) NULL,
    [xothours] decimal(20,2) NULL,
    [xsign] int NULL,
    [xtaxyear] int NULL,
    [xtaxper] int NULL,
    [xposition] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    [xdaysdedvar] decimal(20,2) NULL,
    [xratephr] decimal(20,2) NULL,
    [xlwphr] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xstatusjv] varchar(50) NULL,
    [xdocnum] varchar(50) NULL,
    [xcashamt] decimal(20,2) NULL,
    [xbankamt] decimal(20,2) NULL,
    [xwdays] int NULL
);
GO

CREATE TABLE [pdballog] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstatus] varchar(50) NULL,
    [xdate] date NULL,
    [xempcategory] varchar(50) NOT NULL,
    CONSTRAINT [PK__pdballog__1736B3B1446B155A] PRIMARY KEY ([xempcategory], [xper], [xyear], [zid])
);
GO

CREATE TABLE [pdbonusbal] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xtypetrn] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xsign] int NULL,
    [xtaxyear] int NULL,
    [xtaxper] int NULL,
    [xposition] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    CONSTRAINT [PK__pdbonusb__ED82B3CB7B875495] PRIMARY KEY ([xper], [xrow], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdbonusballog] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstatus] varchar(50) NULL,
    [xdate] date NULL,
    CONSTRAINT [PK__pdbonusb__7F86068FBED9D105] PRIMARY KEY ([xper], [xyear], [zid])
);
GO

CREATE TABLE [pdbonusdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xbonusslab] decimal(20,2) NULL,
    [xbonusrate] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pdbonusd__1287123A38F6A36A] PRIMARY KEY ([xrow], [xtype], [zid])
);
GO

CREATE TABLE [pdbonusheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xqtybonus] int NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pdbonush__D99AE8D422B42E8E] PRIMARY KEY ([xtype], [zid])
);
GO

CREATE TABLE [pdcalender] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xdate] smalldatetime NULL,
    [xdesc] varchar(500) NULL,
    [xyear] int NULL,
    [xlocation] varchar(50) NOT NULL,
    CONSTRAINT [PK__pdcalend__7ED2966FC3735837] PRIMARY KEY ([xlocation], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdcalenderdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xdate] smalldatetime NULL,
    [xdesc] varchar(500) NULL,
    [xyear] int NOT NULL,
    [xlocation] varchar(50) NOT NULL,
    CONSTRAINT [PK__pdcalend__357C636D61E61351] PRIMARY KEY ([xlocation], [xyear], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdcalenderheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xlocation] varchar(50) NOT NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__pdcalend__EA04BD78C2A096A7] PRIMARY KEY ([xlocation], [xyear], [zid])
);
GO

CREATE TABLE [pddef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpfconrate] decimal(20,2) NULL,
    [xpfeffdate] datetime NULL,
    [xpfloanintrate] decimal(20,2) NULL,
    [xpfloaninteffdate] datetime NULL,
    [xconveyancelimit] decimal(20,2) NULL,
    [xinvrebaterate] decimal(20,2) NULL,
    [xinvlimitper] decimal(20,2) NULL,
    [xinvlimitmax] decimal(20,2) NULL,
    [xinveffdate] datetime NULL,
    [xhrentper] decimal(20,2) NULL,
    [xhrentmax] decimal(20,2) NULL,
    [xhrenteffdate] datetime NULL,
    [xfreefurrate] decimal(20,2) NULL,
    [xmedexemption] decimal(20,2) NULL,
    [xwelfarefund] decimal(20,2) NULL,
    [xutility] decimal(20,2) NULL,
    [xhrentdeduct] decimal(20,2) NULL,
    [xuniondues] decimal(20,2) NULL,
    [xyear] int NULL,
    [xothours] decimal(20,2) NULL,
    [xotrate] decimal(20,2) NULL,
    [xoffset] int NULL,
    [xcsrconrate] decimal(20,0) NULL,
    [xcode] varchar(50) NULL,
    [xemail] varchar(50) NULL,
    [xpassword] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xbasic] decimal(20,2) NULL,
    [xconveyance] decimal(20,2) NULL,
    [xhouserent] decimal(20,2) NULL,
    [xmedical] decimal(20,2) NULL,
    [xstartday] int NULL,
    [xendday] int NULL,
    [xbimage] varchar(250) NULL,
    [xnidimage] varchar(50) NULL,
    [xpunchcon] varchar(6) NULL,
    [xattimecon] varchar(6) NULL,
    [xpath] varchar(550) NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [pdeducation] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xyear] int NULL,
    [xexam] varchar(50) NULL,
    [xinstitute] varchar(150) NULL,
    [xmajor] varchar(50) NULL,
    [xresult] varchar(50) NULL,
    CONSTRAINT [PK__pdeducat__34062DA224CF4294] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdemptransfer] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xfdept] varchar(50) NULL,
    [xtdept] varchar(50) NULL,
    [xfpos] varchar(50) NULL,
    [xtpos] varchar(50) NULL,
    [xdate] date NULL,
    CONSTRAINT [PK__pdemptra__34062DA293BCAB26] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdexperience] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__pdexperi__34062DA235C8698F] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdgrade] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrade] varchar(50) NOT NULL,
    [xdesc] varchar(100) NULL,
    [xhrent] decimal(20,2) NULL,
    [xtransport] decimal(20,2) NULL,
    [xmedical] decimal(20,2) NULL,
    [xfood] decimal(20,2) NULL,
    [xotrate] decimal(20,2) NULL,
    [xconveyance] decimal(20,2) NULL,
    CONSTRAINT [PK__pdgrade__9FD4244DF9FC5D89] PRIMARY KEY ([xgrade], [zid])
);
GO

CREATE TABLE [pdgradedt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xdesignation] varchar(50) NULL,
    [xdesigpromo] varchar(50) NULL,
    [xdateeff] date NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__pdgraded__34062DA2BC0E888B] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdhrc1] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    CONSTRAINT [PK__pdhrc1__78802FC8E4354BAC] PRIMARY KEY ([xhrc1], [zid])
);
GO

CREATE TABLE [pdhrc2] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    CONSTRAINT [PK__pdhrc2__FD031BA705CC865B] PRIMARY KEY ([xhrc1], [xhrc2], [zid])
);
GO

CREATE TABLE [pdhrc3] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xhrc3] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    CONSTRAINT [PK__pdhrc3__052B28E1429E15E5] PRIMARY KEY ([xhrc1], [xhrc2], [xhrc3], [zid])
);
GO

CREATE TABLE [pdhrc4] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xhrc3] varchar(50) NOT NULL,
    [xhrc4] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    CONSTRAINT [PK__pdhrc4__6AA8ABD54975CD18] PRIMARY KEY ([xhrc1], [xhrc2], [xhrc3], [xhrc4], [zid])
);
GO

CREATE TABLE [pdhrc5] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xhrc1] varchar(50) NOT NULL,
    [xhrc2] varchar(50) NOT NULL,
    [xhrc3] varchar(50) NOT NULL,
    [xhrc4] varchar(50) NOT NULL,
    [xhrc5] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    CONSTRAINT [PK__pdhrc5__2C50A3E6AD54DD93] PRIMARY KEY ([xhrc1], [xhrc2], [xhrc3], [xhrc4], [xhrc5], [zid])
);
GO

CREATE TABLE [pdinvdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xsign] int NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__pdinvdet__E1D128D117A96028] PRIMARY KEY ([xrow], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdinvheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    CONSTRAINT [PK__pdinvhea__0D60F77FFF370572] PRIMARY KEY ([xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pditsummary] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xtotamt] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pditsumm__0D60F77F78F9A62F] PRIMARY KEY ([xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdleave] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xtypeleave] varchar(50) NOT NULL,
    [xavailable] int NULL,
    [xahour] decimal(20,0) NULL,
    [xused] int NULL,
    [xuhour] decimal(20,2) NULL,
    [xbalance] decimal(20,2) NULL,
    [xbhour] decimal(20,2) NULL,
    [xstatus] varchar(50) NULL,
    [xday] int NULL,
    [xdesc] varchar(500) NULL,
    [xper] int NULL,
    [xdaymonth] decimal(20,2) NULL,
    [xlastday] int NULL,
    CONSTRAINT [PK__pdleave__344FD52426707960] PRIMARY KEY ([xstaff], [xtypeleave], [xyear], [zid])
);
GO

CREATE TABLE [pdleaveasigne] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xtypeleave] varchar(50) NOT NULL,
    [xavailable] int NULL,
    [xahour] decimal(20,0) NULL,
    [xused] int NULL,
    [xuhour] decimal(20,2) NULL,
    [xbalance] decimal(20,2) NULL,
    [xbhour] decimal(20,2) NULL,
    [xmleave] int NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__pdleavea__344FD524B0A4931C] PRIMARY KEY ([xstaff], [xtypeleave], [xyear], [zid])
);
GO

CREATE TABLE [pdleavedetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xyear] int NULL,
    [xdate] smalldatetime NULL,
    [xtypeleave] varchar(50) NULL,
    [xpaidleave] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    [xdayname] varchar(50) NULL,
    [xper] int NULL,
    CONSTRAINT [PK__pdleaved__750703C6F387A46F] PRIMARY KEY ([xrow], [xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdleaveheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xdate] smalldatetime NULL,
    [xdatefrom] smalldatetime NULL,
    [xdateto] smalldatetime NULL,
    [xyear] int NULL,
    [xpaidleave] varchar(50) NULL,
    [xtypeleave] varchar(50) NULL,
    [xday] decimal(20,0) NULL,
    [xhour] int NULL,
    [xstatus] varchar(50) NULL,
    [xyesno] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xdaydeduct] int NULL,
    [xhourdeduct] int NULL,
    [xdaterpt] smalldatetime NULL,
    [xsid] varchar(50) NULL,
    [xhday] int NULL,
    [xpreparer] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xdatedph] datetime NULL,
    [xgmhr] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    [xhrexecutive] varchar(50) NULL,
    [xed] varchar(50) NULL,
    [xdateexhr] datetime NULL,
    [xdategmhr] datetime NULL,
    [xdateed] datetime NULL,
    [xmobile] varchar(40) NULL,
    [xidreject] varchar(50) NULL,
    [xdatereject] datetime NULL,
    CONSTRAINT [PK__pdleaveh__99B6DC68C138FFED] PRIMARY KEY ([xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdloantrn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xdate] smalldatetime NULL,
    [xstaff] varchar(50) NULL,
    [xloanamt] decimal(20,2) NULL,
    [xinstallment] decimal(20,2) NULL,
    [xinsamt] decimal(20,2) NULL,
    [xtype] varchar(50) NULL,
    [xdateeff] smalldatetime NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xstatus] varchar(50) NULL,
    [xinterest] decimal(20,2) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xlastinsamt] decimal(20,2) NULL,
    [xpaidinstallment] decimal(20,2) NULL,
    [xpaid] decimal(20,3) NULL,
    [xposition] varchar(50) NULL,
    [xstatustag] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pdloantr__051E1DDD4E68FA00] PRIMARY KEY ([xvoucher], [zid])
);
GO

CREATE TABLE [pdloantrndt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] smalldatetime NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xschamt] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pdloantr__CE03E73399C514AB] PRIMARY KEY ([xrow], [xvoucher], [zid])
);
GO

CREATE TABLE [pdloanwriteoff] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xloanamt] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    [xstatustag] varchar(50) NULL,
    CONSTRAINT [PK__pdloanwr__CE03E7338A3216BB] PRIMARY KEY ([xrow], [xvoucher], [zid])
);
GO

CREATE TABLE [pdlplanedt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xname] varchar(50) NOT NULL,
    [xtypeleave] varchar(50) NOT NULL,
    [xday] int NULL,
    [xhour] int NULL,
    CONSTRAINT [PK__pdlplane__B9409FC4157924BC] PRIMARY KEY ([xname], [xtypeleave], [zid])
);
GO

CREATE TABLE [pdlplanehd] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xname] varchar(50) NOT NULL,
    [xdaydeduct] int NULL,
    [xhourdeduct] int NULL,
    CONSTRAINT [PK__pdlplane__2BB2BA777DFF8940] PRIMARY KEY ([xname], [zid])
);
GO

CREATE TABLE [pdlyearti] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pdlyeart__0D60F77FB43AF6C3] PRIMARY KEY ([xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdmst] (
    [ztime] smalldatetime NULL,
    [zutime] smalldatetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xname] varchar(50) NULL,
    [xfname] varchar(50) NULL,
    [xmname] varchar(50) NULL,
    [xmadd] varchar(250) NULL,
    [xpadd] varchar(500) NULL,
    [xbirthdate] datetime NULL,
    [xdatejoin] datetime NULL,
    [xenddate] datetime NULL,
    [xdatecon] datetime NULL,
    [xretdate] datetime NULL,
    [xsex] varchar(50) NULL,
    [xmstat] varchar(50) NULL,
    [xgroup] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    [xsec] varchar(50) NULL,
    [xdesignation] varchar(50) NULL,
    [xgrade] varchar(50) NULL,
    [xemail] varchar(50) NULL,
    [xempstatus] varchar(50) NULL,
    [xlocation] varchar(50) NULL,
    [xdistrict] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xinclude] varchar(50) NULL,
    [xbank] varchar(50) NULL,
    [xdesc] varchar(500) NULL,
    [xacc] varchar(50) NULL,
    [xhaccomodation] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    [xtin] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xbatch] varchar(20) NULL,
    [xsid] varchar(50) NULL,
    [xcar] varchar(50) NULL,
    [xlyearti] decimal(20,2) NULL,
    [ximage] image NULL,
    [xbloodgroup] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xhrc1] varchar(50) NULL,
    [xhrc2] varchar(50) NULL,
    [xhrc3] varchar(50) NULL,
    [xhrc4] varchar(50) NULL,
    [xplan] varchar(50) NULL,
    [xgross] decimal(20,2) NULL,
    [xcashamt] decimal(20,2) NULL,
    [xbankamt] decimal(20,2) NULL,
    [xbasic] decimal(20,2) NULL,
    [xempstat] varchar(50) NULL,
    [xnid] varchar(50) NULL,
    [xnote] varchar(1000) NULL,
    [xmedical] decimal(20,2) NULL,
    [xconveyance] decimal(20,2) NULL,
    [xnidimage] varchar(50) NULL,
    [xtaxamt] decimal(20,2) NULL,
    [xpfamount] decimal(20,2) NULL,
    [xinvamt] decimal(20,2) NULL,
    [xdeduction] decimal(20,2) NULL,
    [xnimage] image NULL,
    [xhrent] decimal(20,2) NULL,
    [xemname] varchar(50) NULL,
    [xrelation] varchar(50) NULL,
    [xemcmobile] varchar(40) NULL,
    [xmobile] varchar(40) NULL,
    [xnightallowance] decimal(20,2) NULL,
    [xshoeallowance] decimal(20,2) NULL,
    [xsplan] varchar(50) NULL,
    [xhour] int NULL,
    [xrate] decimal(20,6) NULL,
    [xdeptdesc] varchar(50) NULL,
    [xcatdesc] varchar(50) NULL,
    [xreligion] varchar(50) NULL,
    [xemptype] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xsignature] image NULL,
    [xfile] varchar(50) NULL,
    [xidsup] varchar(8) NULL,
    [xsuperiorsp] varchar(8) NULL,
    [xsuperiorpo] varchar(8) NULL,
    [xsuperiorgl] varchar(8) NULL,
    [xsuperiorcs] varchar(8) NULL,
    [xsuperiorcnf] varchar(8) NULL,
    [xsuperioradj] varchar(8) NULL,
    [xsuperiorapn] varchar(8) NULL,
    [xsuperioradv] varchar(8) NULL,
    [xempposition] varchar(1) NULL,
    [xsuperiorcnfbl] varchar(8) NULL,
    [xgrossold] decimal(20,2) NULL,
    [xsignatory] varchar(50) NULL,
    [xrouting] varchar(50) NULL,
    [xacctype] varchar(50) NULL,
    [xempbank] varchar(50) NULL,
    [xsuperiorpaf] varchar(8) NULL,
    [xsuperioreadj] varchar(8) NULL,
    [xsuperiorerq] varchar(8) NULL,
    [xnationality] varchar(50) NULL,
    [xskstat] varchar(50) NULL,
    [xotstatus] varchar(50) NULL,
    [xattallow] varchar(50) NULL,
    [xprcsstatus] varchar(50) NULL,
    [xcat] varchar(50) NULL,
    [xpunch] varchar(50) NULL,
    [xtermdate] datetime NULL,
    [xdatecom] date NULL,
    [xsuperiorcash] varchar(8) NULL,
    CONSTRAINT [PK__pdmst__FF1BD74C30DF1D75] PRIMARY KEY ([xstaff], [zid])
);
GO

CREATE TABLE [pdmstdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xlong] varchar(500) NULL,
    CONSTRAINT [PK__pdmstdet__34062DA2B1E4DECB] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdmstexpnsdt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xrow] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    CONSTRAINT [PK__pdmstexp__92536BAC57533D69] PRIMARY KEY ([xper], [xrow], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdmstexpnshd] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xbank] varchar(50) NULL,
    [xacc] varchar(50) NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xempcategory] varchar(50) NULL,
    CONSTRAINT [PK__pdmstexp__0BE881B7B06DDB70] PRIMARY KEY ([xper], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdmstrgn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xrow] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xdateeff] date NULL,
    [xempstatus] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__pdmstrgn__4D964C3B9EC0B0AC] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdotabsdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xothours] decimal(20,2) NULL,
    [xdayssalded] decimal(20,2) NULL,
    CONSTRAINT [PK__pdotabsd__0349AE31E4A0F802] PRIMARY KEY ([xper], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pdotabsheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xdeptname] varchar(50) NULL,
    CONSTRAINT [PK__pdotabsh__7F86068FDB3E904F] PRIMARY KEY ([xper], [xyear], [zid])
);
GO

CREATE TABLE [pdotdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xdate] date NULL,
    [xothours] decimal(20,2) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xdatecom] date NULL,
    [xposition] varchar(50) NULL,
    CONSTRAINT [PK__pdotdeta__750703C6BE3CF117] PRIMARY KEY ([xrow], [xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdotheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xstarttime] time NULL,
    [xenddate] date NULL,
    [xendtime] time NULL,
    [xapphour] decimal(20,2) NULL,
    [xrem] varchar(500) NULL,
    [xtype] varchar(50) NULL,
    [xothours] decimal(20,2) NULL,
    [xstatus] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    CONSTRAINT [PK__pdothead__99B6DC687A84D0B7] PRIMARY KEY ([xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdpoint] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpoint] decimal(20,2) NOT NULL,
    [xpercent] decimal(20,3) NULL,
    [xlong] varchar(500) NULL,
    CONSTRAINT [PK__pdpoint__FE31C16CCFF304CF] PRIMARY KEY ([xpoint], [zid])
);
GO

CREATE TABLE [pdposting] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xhrc1] varchar(50) NULL,
    [xhrc2] varchar(50) NULL,
    [xhrc3] varchar(50) NULL,
    [xhrc4] varchar(50) NULL,
    [xthrc1] varchar(50) NULL,
    [xthrc2] varchar(50) NULL,
    [xthrc3] varchar(50) NULL,
    [xthrc4] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    [xdateeff] date NULL,
    CONSTRAINT [PK__pdpostin__34062DA2D49E83F1] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdpromodt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] datetime NULL,
    [xdesignation] varchar(50) NULL,
    [xdesigpromo] varchar(50) NULL,
    [xgrade] varchar(50) NULL,
    [xgradetran] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    [xdateeff] datetime NULL,
    [xgrossold] decimal(20,2) NULL,
    CONSTRAINT [PK__pdpromod__34062DA2E5EF1F33] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdreqheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpdreqnum] varchar(50) NOT NULL,
    [xdeptname] varchar(50) NULL,
    [xdeadcountb] int NULL,
    [xdeadcounta] int NULL,
    [xpositiondesc] varchar(50) NULL,
    [xpositiontype] varchar(50) NULL,
    [xsalbudget] int NULL,
    [xstaff] varchar(50) NULL,
    [xvacancy] varchar(50) NULL,
    [xjobdesc] varchar(50) NULL,
    [xreducemp] varchar(50) NULL,
    [xeffectivity] varchar(50) NULL,
    [xreducepaycost] varchar(50) NULL,
    [xadvertisement] varchar(50) NULL,
    [xrequirement] varchar(500) NULL,
    [xpropdate] date NULL,
    [xsalprop] int NULL,
    [xbenefit] varchar(500) NULL,
    [xtransfer] varchar(50) NULL,
    [xmotive] varchar(500) NULL,
    [xrecommended] varchar(50) NULL,
    [xauthorizdph] varchar(50) NULL,
    [xauthorizmd] varchar(50) NULL,
    [xauthorized] varchar(50) NULL,
    [xauthorizhrm] varchar(50) NULL,
    [xauthorizdf] varchar(50) NULL,
    [xdate] date NULL,
    [xstatusreq] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xwh] varchar(50) NULL,
    [xfwh] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xpreparer] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xdatedph] datetime NULL,
    [xhrexecutive] varchar(50) NULL,
    [xdateexhr] datetime NULL,
    [xgmhr] varchar(50) NULL,
    [xdategmhr] datetime NULL,
    [xcheaker] varchar(50) NULL,
    [xdatechk] datetime NULL,
    [xmanager] varchar(50) NULL,
    [xdatemanager] datetime NULL,
    [xgmdf] varchar(50) NULL,
    [xdategm] datetime NULL,
    [xed] varchar(50) NULL,
    [xdateed] datetime NULL,
    [xdf] varchar(50) NULL,
    [xdatedf] datetime NULL,
    [xdmddc] varchar(50) NULL,
    [xdatedmddc] datetime NULL,
    [xtype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xsuperiorsp] varchar(8) NULL,
    [xdatereq] date NULL,
    CONSTRAINT [PK__pdreqhea__7DF9893FD1E5E860] PRIMARY KEY ([xpdreqnum], [zid])
);
GO

CREATE TABLE [pdreviewhd] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xdeptname] varchar(50) NOT NULL,
    [xsec] varchar(50) NOT NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__pdreview__D3039643AABAAB47] PRIMARY KEY ([xdeptname], [xsec], [xyear], [zid])
);
GO

CREATE TABLE [pdroster] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyearperdate] int NOT NULL,
    [xdate] date NULL,
    [xstaff] varchar(50) NOT NULL,
    [xshift] varchar(50) NULL,
    [xtimein] time NULL,
    [xtimeout] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xdesc] varchar(250) NULL,
    [xdatefrom] date NULL,
    [xdateto] date NULL,
    [xposition] varchar(50) NULL,
    CONSTRAINT [PK__pdroster__99B6DC681E0DF951] PRIMARY KEY ([xstaff], [xyearperdate], [zid])
);
GO

CREATE TABLE [pdsalarydetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xsign] int NULL,
    [xnote] varchar(500) NULL,
    [xvoucher] varchar(50) NULL,
    [xdocrow] int NULL,
    CONSTRAINT [PK__pdsalary__34062DA2AB80B4FF] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdsaldef] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrade] varchar(50) NOT NULL,
    [xbasic] decimal(20,2) NULL,
    [xhrent] decimal(20,2) NULL,
    [xmedical] decimal(20,2) NULL,
    [xothers] decimal(20,2) NULL,
    [xmedicalf] decimal(20,2) NULL,
    [xconveyance] decimal(20,2) NULL,
    [xmobilebill] decimal(20,2) NULL,
    [xlfa] decimal(5,2) NULL,
    [xcomm] decimal(5,2) NULL,
    [xentertainment] decimal(5,2) NULL,
    CONSTRAINT [PK__pdsaldef__9FD4244D1416EABC] PRIMARY KEY ([xgrade], [zid])
);
GO

CREATE TABLE [pdsalincheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xempcategory] varchar(50) NOT NULL,
    [xyear] int NOT NULL,
    [xday] int NULL,
    [xdeptname] varchar(50) NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xstatus] varchar(50) NULL,
    [xcomm] decimal(5,2) NULL,
    [xinc] int NULL,
    CONSTRAINT [PK__pdsalinc__AAB4FE007E085731] PRIMARY KEY ([xdeptname], [xempcategory], [xstaff], [xvoucher], [xyear], [zid])
);
GO

CREATE TABLE [pdshift] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xshift] varchar(50) NOT NULL,
    [xtimein] datetime NULL,
    [xtimeout] datetime NULL,
    [xlncin] time NULL,
    [xlncout] time NULL,
    [xdatefrom] date NULL,
    [xdateto] date NULL,
    CONSTRAINT [PK__pdshift__01A4833A494C3319] PRIMARY KEY ([xshift], [zid])
);
GO

CREATE TABLE [pdtaxdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xrow] int NOT NULL,
    [xtaxslab] decimal(20,2) NULL,
    [xtaxrate] decimal(20,2) NULL,
    [xtaxslabfemale] decimal(20,2) NULL,
    CONSTRAINT [PK__pdtaxdet__0A878676F2C3B24E] PRIMARY KEY ([xrow], [xyear], [zid])
);
GO

CREATE TABLE [pdtaxheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xlmin] decimal(20,3) NULL,
    [xconveyancelimit] decimal(20,2) NULL,
    [xinvrebaterate] decimal(20,2) NULL,
    [xinvlimitper] decimal(20,2) NULL,
    [xinvlimitmax] decimal(20,2) NULL,
    [xhrentper] decimal(20,2) NULL,
    [xhrentmax] decimal(20,2) NULL,
    [xfreefurrate] decimal(20,2) NULL,
    [xmedexemption] decimal(20,2) NULL,
    [xtransportadd] decimal(20,2) NULL,
    [xmedicalper] decimal(20,2) NULL,
    [xmedicalmax] decimal(20,2) NULL,
    CONSTRAINT [PK__pdtaxhea__C19A7C98B7155798] PRIMARY KEY ([xyear], [zid])
);
GO

CREATE TABLE [pdtemp] (
    [xorg] varchar(50) NULL,
    [xposition] varchar(50) NOT NULL,
    [xpday] decimal(20,2) NULL,
    [xabsday] decimal(20,2) NULL,
    [xapleave] decimal(20,2) NULL,
    [xblno] varchar(50) NULL,
    [xpino] varchar(50) NULL,
    [xwhours] decimal(20,2) NULL,
    [xothours] decimal(20,2) NULL,
    [xlatemin] decimal(20,2) NULL,
    [xdate] date NULL,
    [xwh] varchar(50) NULL,
    [xyearperday] int NULL,
    [xtime] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([xposition])
);
GO

CREATE TABLE [pdtogli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xcostcentre] varchar(100) NOT NULL,
    [xbank] varchar(50) NOT NULL,
    [xaccdr] varchar(50) NULL,
    [xacccr] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xempcategory] varchar(50) NULL,
    CONSTRAINT [PK__pdtogli__784C5C21AEB0DA0C] PRIMARY KEY ([xbank], [xcostcentre], [xtype], [zid])
);
GO

CREATE TABLE [pdtransdt] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xdate] date NULL,
    [xdeptname] varchar(50) NULL,
    [xdepttran] varchar(50) NULL,
    [xdateeff] date NULL,
    [xnote] varchar(500) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__pdtransd__34062DA2D6E7D9A1] PRIMARY KEY ([xrow], [xstaff], [zid])
);
GO

CREATE TABLE [pdtrndetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xpercent] decimal(20,2) NULL,
    [xqty] decimal(20,3) NULL,
    [xcomtype] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xarrear] decimal(20,3) NULL,
    [xsign] int NULL,
    [xothours] decimal(20,2) NULL,
    [xnote] varchar(500) NULL,
    [xstaff] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    [xdayssalded] decimal(20,2) NULL,
    [xarearper] int NULL,
    [xleavetype] varchar(50) NULL,
    CONSTRAINT [PK__pdtrndet__CE03E7330135AAE9] PRIMARY KEY ([xrow], [xvoucher], [zid])
);
GO

CREATE TABLE [pdtrnheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xvoucher] varchar(50) NOT NULL,
    [xdate] datetime NULL,
    [xstaff] varchar(50) NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xposition] varchar(50) NULL,
    [xempcategory] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    CONSTRAINT [PK__pdtrnhea__051E1DDDC292F602] PRIMARY KEY ([xvoucher], [zid])
);
GO

CREATE TABLE [pdvariance] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xyear] int NOT NULL,
    [xper] int NOT NULL,
    [xstaff] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [xamount] decimal(20,2) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xarrear] decimal(20,3) NULL,
    [xothours] decimal(20,2) NULL,
    [xsign] int NULL,
    [xtaxyear] int NULL,
    [xtaxper] int NULL,
    [xposition] varchar(50) NULL,
    [xtypetrn] varchar(50) NULL,
    [xcomp] varchar(50) NULL,
    [xdayssalded] decimal(20,2) NULL,
    [xempcategory] varchar(50) NULL,
    CONSTRAINT [PK__pdvarian__ED82B3CB9DBF352A] PRIMARY KEY ([xper], [xrow], [xstaff], [xyear], [zid])
);
GO

CREATE TABLE [pogrn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xpornum] varchar(50) NULL,
    [xdate] date NULL,
    [xsup] varchar(50) NULL,
    [xorg] varchar(50) NULL,
    [xsupref] varchar(50) NULL,
    [xdatesupref] date NULL,
    [xdiv] varchar(50) NULL,
    [xsec] varchar(50) NULL,
    [xproj] varchar(50) NULL,
    [xstatusgrn] varchar(50) NULL,
    [xdropship] char(6) NULL,
    [xordernum] varchar(50) NULL,
    [xsdonum] varchar(50) NULL,
    [xsinnum] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xgrncost] decimal(20,2) NULL,
    CONSTRAINT [PK__pogrn__FFB7141D6B276147] PRIMARY KEY ([xgrnnum], [zid])
);
GO

CREATE TABLE [pogrnadjdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xacc] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xprime] decimal(20,2) NULL,
    CONSTRAINT [PK__pogrnadj__34AAEEF35530B8BC] PRIMARY KEY ([xgrnnum], [xrow], [zid])
);
GO

CREATE TABLE [pogrncontainer] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcontainer] varchar(50) NOT NULL,
    [xpornum] varchar(50) NULL,
    [xseal] varchar(50) NULL,
    [xpackweightgross] decimal(20,2) NULL,
    [xpackweightnet] decimal(20,2) NULL,
    [xunit] varchar(50) NULL,
    CONSTRAINT [PK__pogrncon__3D6A60431A4A831B] PRIMARY KEY ([xcontainer], [xgrnnum], [xrow], [zid])
);
GO

CREATE TABLE [pogrncost] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcostcode] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xpornum] varchar(50) NULL,
    CONSTRAINT [PK__pogrncos__34AAEEF33404B6DF] PRIMARY KEY ([xgrnnum], [xrow], [zid])
);
GO

CREATE TABLE [pogrndetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xdesc] varchar(500) NULL,
    [xqtygrn] decimal(20,3) NULL,
    [xunitpur] varchar(50) NULL,
    [xrate] decimal(20,4) NULL,
    [xlong] varchar(500) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xbatch] varchar(20) NULL,
    [xdateexp] date NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xdocrow] int NULL,
    [xcfpur] decimal(20,6) NULL,
    [xqtybonus] int NULL,
    [xpornum] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xrategrn] decimal(20,4) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xlot] varchar(50) NULL,
    [xcottontype] varchar(50) NULL,
    CONSTRAINT [PK__pogrndet__34AAEEF3D64FC441] PRIMARY KEY ([xgrnnum], [xrow], [zid])
);
GO

CREATE TABLE [pogrndetailcost] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcostrow] int NOT NULL,
    [xcostcode] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    CONSTRAINT [PK__pogrndet__AB2926649C5F7942] PRIMARY KEY ([xcostrow], [xgrnnum], [xrow], [zid])
);
GO

CREATE TABLE [pogrnheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xdate] smalldatetime NULL,
    [xsup] varchar(50) NULL,
    [xorg] varchar(50) NULL,
    [xstatusgrn] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xlcno] varchar(50) NULL,
    [xinvnum] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xwh] varchar(50) NULL,
    [xstatusap] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xdocnum] varchar(50) NULL,
    [xait] decimal(20,2) NULL,
    [xaitf] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xdiscamt] decimal(20,2) NULL,
    [xvoucher] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xdategl] smalldatetime NULL,
    [xtotamt] decimal(20,2) NULL,
    [xsign] int NULL,
    [xexpirydate] smalldatetime NULL,
    [xlctype] varchar(50) NULL,
    [xlcgoods] varchar(250) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xltrinterest] decimal(20,2) NULL,
    [xbank] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xstaff] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xdatedph] datetime NULL,
    [xsuperiorsp] varchar(8) NULL,
    [xporeqnum] varchar(50) NULL,
    [xtornum] varchar(50) NULL,
    [xadjnum] varchar(50) NULL,
    [xpafnum] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    CONSTRAINT [PK__pogrnhea__FFB7141D70A9F15A] PRIMARY KEY ([xgrnnum], [zid])
);
GO

CREATE TABLE [pogrninvcost] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgrnnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcostcode] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xlong] varchar(500) NULL,
    [xpornum] varchar(50) NULL,
    [xsub] varchar(50) NULL,
    CONSTRAINT [PK__pogrninv__34AAEEF301C4F777] PRIMARY KEY ([xgrnnum], [xrow], [zid])
);
GO

CREATE TABLE [polcamend] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xpornum] varchar(50) NOT NULL,
    [xamendno] int NOT NULL,
    [xdate] date NULL,
    [xnote] varchar(500) NULL,
    [xapprover] varchar(50) NULL,
    [xmlcno] varchar(50) NULL,
    CONSTRAINT [PK__polcamen__95CAE130C2D5142D] PRIMARY KEY ([xamendno], [xpornum], [zid])
);
GO

CREATE TABLE [polctogli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xgsup] varchar(50) NOT NULL,
    [xacc] varchar(50) NULL,
    CONSTRAINT [PK__polctogl__4A2B0C5E4A35F232] PRIMARY KEY ([xgsup], [xtype], [zid])
);
GO

CREATE TABLE [poordcost] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpornum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcostcode] varchar(50) NULL,
    [xcost] decimal(20,2) NULL,
    [xsup] varchar(50) NULL,
    [xlong] varchar(500) NULL,
    [xbalance] decimal(20,2) NULL,
    [xsub] varchar(50) NULL,
    CONSTRAINT [PK__poordcos__4B259571DA3A6F1C] PRIMARY KEY ([xpornum], [xrow], [zid])
);
GO

CREATE TABLE [poorddetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpornum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xrate] decimal(20,6) NULL,
    [xunitpur] varchar(50) NULL,
    [xlineamt] decimal(20,4) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xqtybonus] int NULL,
    [xqtygrn] decimal(20,3) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xfatype] varchar(50) NULL,
    [xcat] varchar(50) NULL,
    [xcfpur] decimal(20,6) NULL,
    [xdocrow] int NULL,
    [xspecification] varchar(250) NULL,
    [xqtypur] decimal(20,3) NULL,
    [xhscode] varchar(50) NULL,
    [xbase] decimal(20,4) NULL,
    [xrategrn] decimal(20,6) NULL,
    [xbrand] varchar(500) NULL,
    CONSTRAINT [PK__poorddet__4B259571F531DA21] PRIMARY KEY ([xpornum], [xrow], [zid])
);
GO

CREATE TABLE [poordheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpornum] varchar(50) NOT NULL,
    [xlcno] varchar(50) NULL,
    [xshipdate] smalldatetime NULL,
    [xlcissuedate] smalldatetime NULL,
    [xexpirydate] smalldatetime NULL,
    [xopenbank] varchar(50) NULL,
    [xlcstatus] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xprimetotamt] decimal(20,2) NULL,
    [xbasetotamt] decimal(20,2) NULL,
    [xrem] varchar(500) NULL,
    [xexch] decimal(20,6) NULL,
    [xtype] varchar(50) NULL,
    [xporeqnum] varchar(50) NULL,
    [xstatuspor] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xpiref] varchar(50) NULL,
    [xpidate] smalldatetime NULL,
    [xdate] smalldatetime NULL,
    [xtypeobj] varchar(50) NULL,
    [xstatusjv] varchar(50) NULL,
    [xdisc] decimal(5,2) NULL,
    [xdiscf] decimal(20,2) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xvatamt] decimal(20,2) NULL,
    [xait] decimal(20,2) NULL,
    [xtotamt] decimal(20,2) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xsign] int NULL,
    [xyear] int NULL,
    [xper] int NULL,
    [xporef] varchar(50) NULL,
    [zbid] varchar(50) NULL,
    [xshipmark] varchar(50) NULL,
    [xshipterm] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xstaff] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    [xmlcno] varchar(50) NULL,
    [xlcreceivedate] date NULL,
    [xbeneficiary] varchar(50) NULL,
    [xsellerbank] varchar(50) NULL,
    [xshipfrom] varchar(50) NULL,
    [xshipto] varchar(50) NULL,
    [xnotify] varchar(50) NULL,
    [xagent] varchar(50) NULL,
    [xlcqty] int NULL,
    [xlccharges] decimal(20,2) NULL,
    [xcomm] decimal(5,2) NULL,
    [xqotnum] varchar(50) NULL,
    [xcommodity] varchar(100) NULL,
    [xportship] varchar(50) NULL,
    [xvessel] varchar(50) NULL,
    [xshipline] varchar(50) NULL,
    [xpackweightgross] decimal(20,2) NULL,
    [xpackweightnet] decimal(20,2) NULL,
    [xorigin] varchar(50) NULL,
    [xinvnum] varchar(50) NULL,
    [xpsicode] varchar(50) NULL,
    [xpsirfi] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xcpo] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xtransport] decimal(20,2) NULL,
    [xdatecpo] datetime NULL,
    [xtornum] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__poordhea__80386F9F91913565] PRIMARY KEY ([xpornum], [zid])
);
GO

CREATE TABLE [popiheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xporeqnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xstatusord] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xtype] varchar(50) NULL,
    CONSTRAINT [PK__popihead__9EF5D7AC54B93694] PRIMARY KEY ([xporeqnum], [zid])
);
GO

CREATE TABLE [popiorddetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xorderrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xlong] varchar(250) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqtydel] decimal(20,3) NULL,
    [xqtydoc] decimal(20,3) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xrate] decimal(20,4) NULL,
    [xcount] varchar(50) NULL,
    [xlineamt] decimal(20,2) NULL,
    [xnetweight] decimal(20,2) NULL,
    [xqtyinv] decimal(20,3) NULL,
    [xqtymor] decimal(20,2) NULL,
    [xprcstype] varchar(50) NULL,
    [xstyle] varchar(250) NULL,
    [xcomposition] varchar(150) NULL,
    [xbrate] decimal(20,2) NULL,
    [xdocrow] int NULL,
    [xgsm] varchar(50) NULL,
    [xwidth] varchar(50) NULL,
    [xconstruction] varchar(50) NULL,
    [xfabriccolor] varchar(50) NULL,
    [xfabrictype] varchar(50) NULL,
    [xunitsel] varchar(50) NULL,
    [xfabricfinish] varchar(50) NULL,
    [xseason] varchar(100) NULL,
    CONSTRAINT [PK__popiordd__E064674411E7C8E8] PRIMARY KEY ([xordernum], [xorderrow], [zid])
);
GO

CREATE TABLE [popiordheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [xordernum] varchar(50) NOT NULL,
    [xlcno] varchar(50) NULL,
    [xpiref] varchar(50) NULL,
    [xpidate] date NULL,
    [xcus] varchar(50) NULL,
    [xpirefr] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xstatusord] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xtrn] char(4) NULL,
    [xbuyer] varchar(50) NULL,
    [xbblcno] varchar(500) NULL,
    [xbblcdate] date NULL,
    [xhscode] varchar(50) NULL,
    [xircno] varchar(50) NULL,
    [xstatuspi] varchar(50) NULL,
    [xstatusdor] varchar(50) NULL,
    [xmkfilerow] int NULL,
    [xdocnum] varchar(50) NULL,
    [xstatusbooking] varchar(50) NULL,
    [xorigin] varchar(50) NULL,
    [xpornum] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xdatedel] date NULL,
    CONSTRAINT [PK__popiordh__5BD345624B4A5AAA] PRIMARY KEY ([xordernum], [zid])
);
GO

CREATE TABLE [poquotdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xqotnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xunitpur] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xdocrow] int NULL,
    [xlineamt] decimal(20,2) NULL,
    [xcap1] varchar(50) NULL,
    [xdes1] varchar(250) NULL,
    [xcap2] varchar(50) NULL,
    [xdes2] varchar(250) NULL,
    [xcap3] varchar(50) NULL,
    [xdes3] varchar(250) NULL,
    [xcap4] varchar(50) NULL,
    [xdes4] varchar(250) NULL,
    [xcap5] varchar(50) NULL,
    [xdes5] varchar(250) NULL,
    [xcap6] varchar(50) NULL,
    [xdes6] varchar(100) NULL,
    [xcap7] varchar(50) NULL,
    [xdes7] varchar(250) NULL,
    [xcap8] varchar(50) NULL,
    [xdes8] varchar(250) NULL,
    [xcap9] varchar(50) NULL,
    [xdes9] varchar(250) NULL,
    [xcap10] varchar(50) NULL,
    [xdes10] varchar(250) NULL,
    [xcap11] varchar(50) NULL,
    [xdes11] varchar(250) NULL,
    [xcap12] varchar(50) NULL,
    [xdes12] varchar(250) NULL,
    [xcap13] varchar(50) NULL,
    [xdes13] varchar(250) NULL,
    [xcap14] varchar(50) NULL,
    [xdes14] varchar(250) NULL,
    [xcap15] varchar(50) NULL,
    [xdes15] varchar(250) NULL,
    CONSTRAINT [PK__poquotde__575156887EC53CB5] PRIMARY KEY ([xqotnum], [xrow], [zid])
);
GO

CREATE TABLE [poquotheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xporeqnum] varchar(50) NULL,
    [xdate] date NULL,
    [xnote] varchar(500) NULL,
    [xqotnum] varchar(50) NOT NULL,
    [xsup] varchar(50) NULL,
    [xstatusep] varchar(50) NULL,
    [xstatusquot] varchar(50) NULL,
    [xep] varchar(50) NULL,
    [xpm] varchar(50) NULL,
    [xcpo] varchar(50) NULL,
    [xgmdf] varchar(50) NULL,
    [xed] varchar(50) NULL,
    [xdmddc] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xpdfimage] varchar(250) NULL,
    [ximage] image NULL,
    [xrow] int NULL,
    CONSTRAINT [PK__poquothe__9C4CAC66AD6848E1] PRIMARY KEY ([xqotnum], [zid])
);
GO

CREATE TABLE [poreq] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xporeqnum] varchar(50) NOT NULL,
    [xdate] date NULL,
    [xsup] varchar(50) NULL,
    [xorg] varchar(100) NULL,
    [xsupref] varchar(50) NULL,
    [xdatesupref] date NULL,
    [xdiv] varchar(50) NULL,
    [xsec] varchar(50) NULL,
    [xproj] varchar(50) NULL,
    [xstatusreq] varchar(50) NULL,
    [xporef] varchar(50) NULL,
    [xcur] varchar(50) NULL,
    [xexch] decimal(20,6) NULL,
    [xhmsg] varchar(500) NULL,
    [xfmsg] varchar(500) NULL,
    [xrev] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    CONSTRAINT [PK__poreq__9EF5D7ACEAEEF89F] PRIMARY KEY ([xporeqnum], [zid])
);
GO

CREATE TABLE [poreqdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xporeqnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xitem] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xqtyreq] decimal(20,3) NULL,
    [xunitpur] varchar(50) NULL,
    [xrate] decimal(20,2) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xqtyord] decimal(20,3) NULL,
    [xqtyapv] decimal(20,3) NULL,
    [xdatereq] date NULL,
    [xavail] decimal(20,3) NULL,
    [xorderrow] int NULL,
    [xfile] varchar(50) NULL,
    [xquotimage1] image NULL,
    [xquotimage2] image NULL,
    [xquotimage3] image NULL,
    [xquotimage4] image NULL,
    [xquotimage5] image NULL,
    [xlineamt] decimal(20,2) NULL,
    [xepqty] decimal(20,2) NULL,
    [xpmqty] decimal(20,2) NULL,
    [xcpoqty] decimal(20,2) NULL,
    [xgmdfqty] decimal(20,2) NULL,
    [xedqty] decimal(20,2) NULL,
    [xprepqty] decimal(20,2) NULL,
    [xqotnum] varchar(50) NULL,
    [xqtypor] decimal(20,3) NULL,
    [xdocrow] int NULL,
    [xbrand] varchar(500) NULL,
    [xspecification] varchar(750) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xadvnum] varchar(50) NULL,
    [xgrnnum] varchar(50) NULL,
    [xpurpose] varchar(250) NULL,
    CONSTRAINT [PK__poreqdet__55E82D42B46DE988] PRIMARY KEY ([xporeqnum], [xrow], [zid])
);
GO

CREATE TABLE [poreqheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xporeqnum] varchar(50) NOT NULL,
    [xdate] datetime NULL,
    [xstatusreq] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xdeptname] varchar(50) NULL,
    [xsup] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xqotnum] varchar(50) NULL,
    [xordernum] varchar(50) NULL,
    [xfile] varchar(50) NULL,
    [ximage] image NULL,
    [ximage2] image NULL,
    [ximage3] image NULL,
    [ximage4] image NULL,
    [ximage5] image NULL,
    [xtornum] varchar(50) NULL,
    [xep] varchar(50) NULL,
    [xpm] varchar(50) NULL,
    [xcpo] varchar(50) NULL,
    [xgmdf] varchar(50) NULL,
    [xed] varchar(50) NULL,
    [xdmddc] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [xstatus] varchar(50) NULL,
    [xtwh] varchar(50) NULL,
    [xvoucher] varchar(50) NULL,
    [xstatusap] varchar(50) NULL,
    [xregi] varchar(50) NULL,
    [xcus] varchar(50) NULL,
    [xsuperiorsp] varchar(8) NULL,
    [xfwh] varchar(50) NULL,
    [xdphead] varchar(50) NULL,
    [xcheaker] varchar(50) NULL,
    [xstaff] varchar(50) NULL,
    [xbank] varchar(50) NULL,
    [xadjustment] decimal(20,2) NULL,
    [xdategl] date NULL,
    [xstatusgl] varchar(50) NULL,
    [xvoucheradj] varchar(50) NULL,
    [xdateep] datetime NULL,
    [xdatechk] datetime NULL,
    [xdatedph] datetime NULL,
    [xdatepm] datetime NULL,
    [xdatecpo] datetime NULL,
    [xdategm] datetime NULL,
    [xdatedf] datetime NULL,
    [xdateed] datetime NULL,
    [xdatedmddc] datetime NULL,
    [xbudget] decimal(20,2) NULL,
    [xavailfund] decimal(20,2) NULL,
    [xdatereq] date NULL,
    [xadvnum] varchar(50) NULL,
    [xmanager] varchar(50) NULL,
    [xdatemanager] datetime NULL,
    [xdirector] varchar(50) NULL,
    [xdatedirector] datetime NULL,
    [xpreparer] varchar(50) NULL,
    [xstype] varchar(50) NULL,
    [xdf] varchar(50) NULL,
    [xnote1] varchar(500) NULL,
    [xnote2] varchar(500) NULL,
    [xnote3] varchar(500) NULL,
    [xnote4] varchar(500) NULL,
    [xnote5] varchar(500) NULL,
    [xsubject] varchar(2500) NULL,
    [xbackground] varchar(2500) NULL,
    [xgrnnum] varchar(50) NULL,
    [xpaymentterm] varchar(50) NULL,
    [xprime] decimal(20,2) NULL,
    [xtdestination] varchar(50) NULL,
    [xgatepass] varchar(50) NULL,
    [xgatepassno] varchar(50) NULL,
    [xstatusrec] varchar(50) NULL,
    [xdaterec] datetime NULL,
    CONSTRAINT [PK__poreqhea__9EF5D7AC4A757E21] PRIMARY KEY ([xporeqnum], [zid])
);
GO

CREATE TABLE [poreqquotdetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xporeqnum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xqotrow] int NULL,
    [xspec] varchar(50) NOT NULL,
    [xquotation1] varchar(500) NULL,
    [xquotation2] varchar(500) NULL,
    [xquotation3] varchar(500) NULL,
    [xquotation4] varchar(500) NULL,
    [xquotation5] varchar(500) NULL,
    CONSTRAINT [PK__poreqquo__838094C4597498FF] PRIMARY KEY ([xporeqnum], [xrow], [xspec], [zid])
);
GO

CREATE TABLE [poterms] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xpornum] varchar(50) NOT NULL,
    [xrow] int NOT NULL,
    [xcode] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    CONSTRAINT [PK__poterms__4B259571EBB15C6C] PRIMARY KEY ([xpornum], [xrow], [zid])
);
GO

CREATE TABLE [potoapi] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgsup] varchar(50) NOT NULL,
    [xgitem] varchar(50) NOT NULL,
    [xaccdr] varchar(50) NOT NULL,
    [xacccr] varchar(50) NULL,
    [xtype] varchar(50) NOT NULL,
    [xrow] int NULL,
    [xdeptname] varchar(50) NULL,
    CONSTRAINT [PK_potoapi] PRIMARY KEY ([xgitem], [xgsup], [xtype], [zid])
);
GO

CREATE TABLE [potogli] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xgsup] varchar(50) NOT NULL,
    [xacc] varchar(50) NULL,
    CONSTRAINT [PK__potogli__0BAD2199575EB44E] PRIMARY KEY ([xgsup], [zid])
);
GO

CREATE TABLE [query] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [zhistoryid] int IDENTITY(1,1) NOT NULL,
    [xref] varchar(50) NULL,
    [zcommand] varchar(50) NULL,
    [xpecify] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    [xdate] date NULL,
    [xwh] varchar(50) NULL,
    [xnote] varchar(1000) NULL,
    [xstatus] varchar(50) NULL,
    [zstatement] varchar(2000) NULL,
    [xpassword] varchar(50) NULL,
    CONSTRAINT [PK__query__11FDC186AA823329] PRIMARY KEY ([zhistoryid], [zid])
);
GO

CREATE TABLE [querydetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [zhistoryid] int NOT NULL,
    [xtb] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    [xvw] varchar(50) NULL,
    [xscr] varchar(50) NULL,
    [xref] varchar(50) NULL,
    [zcommand] varchar(50) NULL,
    [xpecify] varchar(50) NULL,
    [xposition] varchar(50) NULL,
    [xdate] date NULL,
    [zstatement] varchar(2000) NULL,
    [xstartdate] date NULL,
    [xmoddate] date NULL,
    [xcolumn] int NULL,
    CONSTRAINT [PK__querydet__11FDC18681891611] PRIMARY KEY ([zhistoryid], [zid])
);
GO

CREATE TABLE [xcodes] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xcode] varchar(50) NOT NULL,
    [xlong] varchar(2500) NULL,
    [zactive] varchar(1) NULL,
    [xacc] varchar(50) NULL,
    [xaccvat] varchar(50) NULL,
    [xaccdisc] varchar(50) NULL,
    [xaccait] varchar(50) NULL,
    [xaccret] varchar(50) NULL,
    [xaccpur] varchar(50) NULL,
    [xaccwo] varchar(50) NULL,
    [xprops] varchar(250) NULL,
    [xmadd] varchar(250) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xemail] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [xfield] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xhrc1] varchar(50) NULL,
    [xtypeobj] varchar(50) NULL,
    [xtrcode] varchar(50) NULL,
    [xtargetshare] decimal(20,2) NULL,
    [xaccadj] varchar(50) NULL,
    [xpercent] decimal(20,2) NULL,
    [xamount] decimal(20,2) NULL,
    [xbncode] nvarchar(50) NULL,
    CONSTRAINT [PK__xcodes__D6B371C84A61942B] PRIMARY KEY ([xcode], [xtype], [zid])
);
GO

CREATE TABLE [xcodestr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xtype] varchar(50) NOT NULL,
    [xcode] varchar(50) NOT NULL,
    [xlong] varchar(500) NULL,
    [xprops] varchar(250) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xvatrate] decimal(20,2) NULL,
    [xacc] varchar(50) NULL,
    [xaccdisc] varchar(50) NULL,
    [xaccvat] varchar(50) NULL,
    [xaccait] varchar(50) NULL,
    [xaccret] varchar(50) NULL,
    [xaccpur] varchar(50) NULL,
    [xmadd] varchar(500) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xemail] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xdeptname] varchar(50) NULL,
    [xterritory] varchar(50) NULL,
    [xfield] varchar(50) NULL,
    [xregion] varchar(50) NULL,
    [xhrc1] varchar(50) NULL,
    [xtypeobj] varchar(50) NULL,
    [xtrcode] varchar(50) NULL,
    [xtargetshare] decimal(20,2) NULL,
    [xaccwo] varchar(50) NULL,
    [xarea] varchar(50) NULL,
    [xaccadj] varchar(50) NULL
);
GO

CREATE TABLE [xcur] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xcur] varchar(50) NOT NULL,
    [xname] varchar(50) NULL,
    [xcent] varchar(50) NULL,
    [xcents] varchar(50) NULL,
    [xdec] int NULL,
    [xexch] decimal(20,6) NULL,
    [xexchsell] decimal(20,6) NULL,
    [xexchbuy] decimal(20,6) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xref] varchar(50) NULL,
    CONSTRAINT [PK__xcur__5BAD9CC8] PRIMARY KEY ([xcur], [zid])
);
GO

CREATE TABLE [xlocals] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xtypelocal] varchar(50) NOT NULL,
    [xname] varchar(50) NOT NULL,
    [xcaption] varchar(500) NULL,
    [xlong] varchar(500) NULL,
    [xtrns] varchar(500) NULL,
    [xcodes] varchar(500) NULL,
    [xprops] varchar(250) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    CONSTRAINT [PK__xlocals__5CA1C101] PRIMARY KEY ([xname], [xtypelocal], [zid])
);
GO

CREATE TABLE [xmenuchild] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xmenu] varchar(50) NOT NULL,
    [xoption] varchar(50) NOT NULL,
    [xchild] varchar(50) NULL,
    [xalist] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xlocation] varchar(50) NULL,
    CONSTRAINT [PK__xmenuchi__2EB07D7B6F59F07D] PRIMARY KEY ([xmenu], [xoption], [zid])
);
GO

CREATE TABLE [xpermits] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xmenu] varchar(50) NOT NULL,
    [xoption] varchar(50) NOT NULL,
    [xalist] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xchild] varchar(50) NULL,
    [xlocation] varchar(50) NULL,
    CONSTRAINT [PK__xpermits__5D95E53A] PRIMARY KEY ([xmenu], [xoption], [zid])
);
GO

CREATE TABLE [xpermitstr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xmenu] varchar(50) NOT NULL,
    [xoption] varchar(50) NOT NULL,
    [xalist] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL
);
GO

CREATE TABLE [xprivilege] (
    [ztime] time NULL,
    [zutime] time NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NOT NULL,
    [zscreen] varchar(50) NOT NULL,
    [xfields] varchar(500) NOT NULL,
    [xoption] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    CONSTRAINT [PK__xprivile__B9392EC35C387804] PRIMARY KEY ([xfields], [zemail], [zid], [zscreen])
);
GO

CREATE TABLE [xroleprivilege] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xrole] varchar(50) NOT NULL,
    [zscreen] varchar(50) NOT NULL,
    [xfields] varchar(500) NOT NULL,
    [xoption] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    CONSTRAINT [PK__xrolepri__7B34D9E460DE6E09] PRIMARY KEY ([xfields], [xrole], [zid], [zscreen])
);
GO

CREATE TABLE [xroles] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xrole] varchar(50) NOT NULL,
    [xdesc] varchar(500) NULL,
    [xaccess] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    CONSTRAINT [PK__xroles__F889F3B012F98C47] PRIMARY KEY ([xrole], [zid])
);
GO

CREATE TABLE [xtrn] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtypetrn] varchar(50) NOT NULL,
    [xtrn] char(4) NOT NULL,
    [xaction] varchar(50) NULL,
    [xdesc] varchar(500) NULL,
    [xnum] int NULL,
    [xinc] int NULL,
    [xwh] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [xdefault] varchar(1) NULL,
    CONSTRAINT [PK__xtrn__3DDD183199AD0457] PRIMARY KEY ([xtrn], [xtypetrn], [zid])
);
GO

CREATE TABLE [xtrnp] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zid] int NOT NULL,
    [xtypetrn] varchar(50) NOT NULL,
    [xtrn] char(4) NOT NULL,
    [xtyperel] varchar(50) NOT NULL,
    [xrel] char(4) NULL,
    [xrelbn] varchar(50) NULL,
    [xreltn] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    CONSTRAINT [PK__xtrnp__886011257B6C624E] PRIMARY KEY ([xtrn], [xtyperel], [xtypetrn], [zid])
);
GO

CREATE TABLE [xtrnptr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xtypetrn] varchar(50) NOT NULL,
    [xtrn] char(4) NOT NULL,
    [xtyperel] varchar(50) NOT NULL,
    [xrel] char(4) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xrelbn] char(4) NULL,
    [xreltn] char(4) NULL
);
GO

CREATE TABLE [xtrntr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [xtypetrn] varchar(50) NOT NULL,
    [xtrn] char(4) NOT NULL,
    [xaction] varchar(50) NULL,
    [xdesc] varchar(50) NULL,
    [xnum] int NULL,
    [xinc] int NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xcollector] varchar(50) NULL,
    [xunit] varchar(50) NULL,
    [xwh] varchar(50) NULL
);
GO

CREATE TABLE [xusers] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zemail] varchar(50) NOT NULL,
    [xpassword] varchar(50) NULL,
    [xaccess] varchar(50) NULL,
    [xdformat] varchar(50) NULL,
    [xdsep] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xlastlogdate] datetime NULL,
    [xname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xoldpass] varchar(50) NULL,
    [xconpass] varchar(50) NULL,
    [xsp] varchar(50) NULL,
    [xrole] varchar(50) NULL,
    CONSTRAINT [PK__xusers__5F7E2DAC] PRIMARY KEY ([zemail], [zid])
);
GO

CREATE TABLE [xuserstr] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zemail] varchar(50) NOT NULL,
    [xpassword] varchar(50) NULL,
    [xaccess] varchar(50) NULL,
    [xdformat] varchar(50) NULL,
    [xdsep] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xlastlogdate] datetime NULL,
    [xname] varchar(50) NULL,
    [xwh] varchar(50) NULL,
    [xoldpass] varchar(50) NULL,
    [xconpass] varchar(50) NULL,
    [xsp] varchar(50) NULL
);
GO

CREATE TABLE [Yarn] (
    [slno] float NULL,
    [name] nvarchar(255) NULL,
    [Brand] nvarchar(255) NULL
);
GO

CREATE TABLE [zaudittrail] (
    [ztime] datetime NULL,
    [zid] int NULL,
    [zauditid] int IDENTITY(1,1) NOT NULL,
    [zemail] varchar(50) NULL,
    [zscreen] varchar(50) NULL,
    [zstatement] varchar(2000) NULL,
    [zpkey] varchar(50) NULL,
    [zmessage] varchar(2000) NULL,
    [zcommand] varchar(50) NULL,
    [zaip] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zauditid])
);
GO

CREATE TABLE [zaudittraildel] (
    [ztime] datetime NULL,
    [zid] int NULL,
    [zauditid] int IDENTITY(1,1) NOT NULL,
    [zemail] varchar(50) NULL,
    [zscreen] varchar(50) NULL,
    [zstatement] varchar(2000) NULL,
    [zpkey] varchar(50) NULL,
    [zmessage] varchar(2000) NULL,
    [zcommand] varchar(50) NULL,
    [zaip] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zauditid])
);
GO

CREATE TABLE [zbusiness] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int IDENTITY(1,1) NOT NULL,
    [xshort] varchar(50) NULL,
    [xtaxnum] varchar(50) NULL,
    [zorg] varchar(50) NULL,
    [xcity] varchar(50) NULL,
    [xstate] varchar(50) NULL,
    [xzip] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xcontact] varchar(50) NULL,
    [xemail] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [xdformat] varchar(50) NULL,
    [xdsep] varchar(50) NULL,
    [xtimage] varchar(50) NULL,
    [xbimage] varchar(250) NULL,
    [xcustom] varchar(500) NULL,
    [zactive] varchar(1) NULL,
    [zemail] varchar(50) NULL,
    [xmadd] varchar(500) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [xnote] varchar(500) NULL,
    [xsignatory] varchar(50) NULL,
    [xdesignation] varchar(50) NULL,
    [xpadd] varchar(500) NULL,
    [ximage] image NULL,
    [xaccvat] varchar(50) NULL,
    [xtin] varchar(50) NULL,
    [xpath] varchar(550) NULL,
    CONSTRAINT [] PRIMARY KEY ([zid])
);
GO

CREATE TABLE [Zglobals] (
    [xflags] int NULL,
    [xtype] varchar(50) NOT NULL,
    [xcode] varchar(50) NOT NULL,
    [xseq] int NULL,
    [xlong] varchar(500) NULL,
    CONSTRAINT [PK__Zglobals__123EB7A3] PRIMARY KEY ([xcode], [xtype])
);
GO

CREATE TABLE [zhistory] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NULL,
    [zhistoryid] int NOT NULL,
    [zpage] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [ztype] varchar(50) NULL,
    [zobject] varchar(50) NULL,
    [zaction] varchar(50) NULL,
    [zstatusold] varchar(50) NULL,
    [zstatusnew] varchar(50) NULL,
    [zmessage] varchar(2000) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zhistoryid])
);
GO

CREATE TABLE [zlogs] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NULL,
    [zerrorid] int IDENTITY(1,1) NOT NULL,
    [zpage] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [zerrornum] varchar(50) NULL,
    [zstatement] varchar(2000) NULL,
    [zmessage] varchar(2000) NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zscreen] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zerrorid])
);
GO

CREATE TABLE [zscreendetail] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [zscreen] varchar(50) NOT NULL,
    [xfields] varchar(500) NULL,
    [xcaption] varchar(500) NULL,
    [xoption] varchar(50) NULL,
    [xrow] int NOT NULL,
    [xtype] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    CONSTRAINT [PK__zscreend__98844612EA585696] PRIMARY KEY ([xrow], [zid], [zscreen])
);
GO

CREATE TABLE [zscreenheader] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zid] int NOT NULL,
    [zauserid] varchar(50) NULL,
    [zuuserid] varchar(50) NULL,
    [zemail] varchar(50) NULL,
    [zscreen] varchar(50) NOT NULL,
    [xdesc] varchar(250) NULL,
    [xfields] varchar(500) NULL,
    [xoption] varchar(50) NULL,
    [xtype] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    CONSTRAINT [PK__zscreenh__5399BCFC7FAF944C] PRIMARY KEY ([zid], [zscreen])
);
GO

CREATE TABLE [zusers] (
    [ztime] datetime NULL,
    [zutime] datetime NULL,
    [zemail] varchar(50) NOT NULL,
    [xpassword] varchar(50) NULL,
    [xsalute] varchar(50) NULL,
    [xfirst] varchar(50) NULL,
    [xmiddle] varchar(50) NULL,
    [xlast] varchar(50) NULL,
    [xtitle] varchar(50) NULL,
    [xorg] varchar(50) NULL,
    [xadd1] varchar(50) NULL,
    [xadd2] varchar(50) NULL,
    [xcity] varchar(50) NULL,
    [xstate] varchar(50) NULL,
    [xzip] varchar(50) NULL,
    [xcountry] varchar(50) NULL,
    [xphone] varchar(40) NULL,
    [xfax] varchar(50) NULL,
    [xurl] varchar(50) NULL,
    [zactive] varchar(1) NULL,
    [zref] varchar(50) NULL,
    [xemailc] varchar(50) NULL,
    CONSTRAINT [] PRIMARY KEY ([zemail])
);
GO


