Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796361049;
	b=Mk9n4XvFCfLFsQEa1yU4C9BZdRqGQjVI38rtn1m/OYLjTcR9pVF0k2aC5ZFqzN1uj3Nc
	 AtpZE+FgafXA7DEFvXUbpi9a1sjCPEruohQGnoVKpXVVueusA3MtnQFugP8hGfiidSJYl
	 DpaYkjocVAKjl57QpH3BRSOFfZvJ4Usn16Ic8hVJeFn1RNj553iF8B3sJP/ArpdZJQ5cJ
	 TJyCSWDhoByVrAITe2g5kJkOp+k5HjMRVHEJMQKyHcGaIbCYbLMBpPXbBk0PLKoUy0dmP
	 r1p7p3pRa5oTiTiuo4roQfFQ9597RdjjFFqqbQhFNPHe0kBGYwebg4t2sh9RamDYH3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361049;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=+CaLrNGFWfm5/6ZezcSsgPCcfLVB6tDJqzzyRfcr7/k=;
	b=iz3KEprQgAfeFpb874FfwNXTPDRnBcTsjiK7P+LF0XvV1yzOJtGKY92RHkRWIIcgOf/9
	 frn0qQe/VsF5aqjLdet5ukUXn/CAhZjezan3QaNfbrHTcLnO8GXUQ8dKNFucW8cZP6SfQ
	 WYGb2+E8SEcLmsbxky4yeR8BwSdg4+/Pt3EhTFAEebpC7wrsqd9NbnQHO6KsFos1rGzQT
	 9uI9zAwFMTGgc67aBVJeD48374E99NcVTazAlVR3zQA29jG2QC6+mit1da4H3N6D3Tw1v
	 7dcLZUkLuGMGGV+dzahvbVbOgtOmGFmR7nbHiSD54GzrG1FbLRKmC4OVNdgTaGjaVoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YXf8dC3I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925E7606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 05:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YXf8dC3I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796361049; x=1827897049;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+CaLrNGFWfm5/6ZezcSsgPCcfLVB6tDJqzzyRfcr7/k=;
  b=YXf8dC3IQ78peplzaLI5b53NQTHbduTtqnH1YotTcltzfc38h7eP36E8
   bwACTxOKWDn3MOMkkY2OMBS26NKjjubDB7y2Qsd4ffbuaIvWL64Ko5isE
   nzy84fyjJKOi+4KjKRU9QKFzK7zgIaluCKjS9IN8GzW6WL2EwTI2LZEYi
   WBTnm3m6dloQVLvFYUtpDr64JB7lU5hxg86hIkE/jGdl7Z8KGVpYwcXd1
   Iu7AJ5A2EOaW4bppbLEUvRk9zQQMb+SwZArVGs7NA8yJ9yqMZ13pwFD8r
   +XUseR60d02ih5hGx23E/8oooTdVq14iPaVNbjn0qAy7Lyj52oeaQKlRL
   g==;
X-CSE-ConnectionGUID: BTpgUheYT4mvgYVzWfXHnw==
X-CSE-MsgGUID: d4xnvTzsQg2lsBD5eJwkWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5197337"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5197337"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:10:48 -0800
X-CSE-ConnectionGUID: 1KcDto7rSTecXIJ+paZi2g==
X-CSE-MsgGUID: BJWTc5n6SJyfLdqq+CHC0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14158113"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:10:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:10:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 21:10:47 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.23) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:10:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bnj7alxY1xecgxwdx7KynHOkwgQBJiWwISj5sJcEh7Odm0W5g5hBuYmHhxjf/jYZ7AtMZK+0pzuATmHl0iW12oFRQKrYnaGpHu1WRaXPoP6nKn1sQZO+LTR8OXCKkWRNBtPrl/W9g1YLTGFyDYCh4FBqOi7AeWPBkOW9Y0JLRCQCL14mCs3SlaTmnTBfbn3nSZ4kn/mgDTawxLo2QtgA8/WiPIfyLqjFmkyRiNdbGETuFruRaR5emmz7wKW56g7Or3wKELwOIcWHDHqZiX7VKlGBWsUWSv8JXYb0wHTmWJf6nEnMqkyHJgh5NgdY/tR8EL0ZrF4A1KzrR35BK9GqNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+CaLrNGFWfm5/6ZezcSsgPCcfLVB6tDJqzzyRfcr7/k=;
 b=Xocxg01x0H5tXe9v72xNb84ZVSF7IAxal9FP3fsqiO1b0za19xY/mHT3nmR2bmkC7ffwCK4DMkrm+vLTxdC05gus7Sl8euGYOEzeb8WX4ErK6S/SDWcoQq5thT7ZnzmLRPZT+zia3U1E00ZY4FHUyKVCzBUcQMBO/lM53vtdrJ2VZHlUVJK6BDve6VeNDMmZs+YBZce1ij6LSQtrKhJyKlfh5Gt6hMj7tu5Yee3AzsIxK8MBUnQs9PKMnbDkZViDAkhWQJZmatv0ExF0JxpIdS4k9JBAjZlxp2JtNPRjjaKc0k2R2CSECCMH6UDCY0CQaHzXqJ4GP3CN3hOoynsCZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVXPR11MB9707.namprd11.prod.outlook.com (2603:10b6:408:386::12)
 by DM6PR11MB4660.namprd11.prod.outlook.com (2603:10b6:5:2ad::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 05:10:39 +0000
Received: from LVXPR11MB9707.namprd11.prod.outlook.com
 ([fe80::cbb7:bb9c:b139:ebeb]) by LVXPR11MB9707.namprd11.prod.outlook.com
 ([fe80::cbb7:bb9c:b139:ebeb%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 05:10:39 +0000
From: "Sodhi, Vunny" <vunny.sodhi@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"dave.stevenson@raspberrypi.com" <dave.stevenson@raspberrypi.com>
Subject: RE: [PATCH v5 2/2] media: i2c: add isx031 sensor driver
Thread-Topic: [PATCH v5 2/2] media: i2c: add isx031 sensor driver
Thread-Index: AQHdgw8pFYVTgJEQz0S0eVn+xZpQW7dMD1iQ
Date: Fri, 4 Dec 2026 05:10:39 +0000
Message-ID: <LVXPR11MB9707D17CDCEEB63A087D757FE24A2@LVXPR11MB9707.namprd11.prod.outlook.com>
References: <20261203052944.1059314-3-vunny.sodhi@intel.com>
 <axFBGGekQMq2h_te@kekkonen.localdomain>
In-Reply-To: <axFBGGekQMq2h_te@kekkonen.localdomain>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVXPR11MB9707:EE_|DM6PR11MB4660:EE_
x-ms-office365-filtering-correlation-id: 71cec367-7448-4f8b-9270-08df51c4f04b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|5023799004|6133799003|261009221227099003|261009220027099003|261009223027099003|261009223327099003|261009221727099003|3023799007|18002099003|22082099003|18092099006|10067099003|261102123227099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261022075727099003|261022115727099003|261022113327099003|261026140227099003|261022105027099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: CE//RXzmG3N/gAghyGPAfu3E/FekIf7nndnk7c0qCXZj6dUvCWYnsWn5jHszP3PZ6HfgQDGVJFdJGLGTdQst8ZnIQtNYXWBSuWPFOEUZlIByl7Y/LNa7SqAegzVdjOKDpAE1lLYA86IxrgZIuY0cD/TjmoIv5Bk2VRDROt+yenMfGx2JeJ46+78Yq4E01VOcHwRn8BQvJCRQLXmyxoWzpPu93Pu3vx/quftNhhwnKcZaC0GE0KcOOXydWYW69Z1Ufxaotq9cLpPT4FEqE6GtEtxoRM+6pPOvYYsIItjxk7E4BADaRaKhot6wnLOUp4McXXbBRTSyWs/rNj598+0XjEbdEh5Iz7m4YSTK8aql9nmOmJcJu0AOc5/jC8/+5XARj4Jj60C3q33osljn5W0EZihM9Twi64kKuEUnPvZ2/9pgOwDO5QRdxAjSxS9zg+syQRyVW2OUgKpu0jhYYl76k/suWd02jhnzBpWs60Zrj01K/Vx/8iK4avccYXHJfM+E/+Vp0Rkc8fF1r/yjCSOgN6wMMgB19wFcFLLpiJida4Coe9UjUR+RUyl3qkj93KTBCFRz6IEE+gscSpxt6BW+oIsrd5KkIWL1cpyMT5UX+1Rs7DVdSBYAfS5WPwYxwH0SdOP3MrVcRTHU4LmbOhYSFmmqabPnAnLG+sPC3BX69T5BqkRwolCF/4y3jBQXD52wQZjzQqT0whiL3sQQ+Fp+e8hDpmJ6ihxwuVOXZjF4Uu4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR11MB9707.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(6133799003)(261009221227099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221727099003)(3023799007)(18002099003)(22082099003)(18092099006)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022115727099003)(261022113327099003)(261026140227099003)(261022105027099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?KtzKlqCTgUeEUXYq3CcdecrVxm5A7Sv/QtcYphOA0MGcQa75wEZm/Jk3D8kd?=
 =?us-ascii?Q?WVSS3O5W1VIIOJZr2qQ3flWmZhitTnHcgjw5O2eRK4wuSzBhe112L46Qm3RW?=
 =?us-ascii?Q?Bki32XpcRlKOm5rRDc+juDc1VJpCCqCczBBF6iAA4brzvN5ucbPbsvOnWB4q?=
 =?us-ascii?Q?d4ktgwY2OYscI2SqUfo8mN9P3AxtF2AP9OS+PvbacItkaXsOj7rUMqxqxGX5?=
 =?us-ascii?Q?k4QY8Tmcojq91Qp+++mcjwVMovUqPKm1GD9sU+TK96sNBcJVhHHHquVbY7fX?=
 =?us-ascii?Q?ZmWIVTTc7seDeBjjleo/z7GSHGo9VDNgorhf4UU5pRB+GOdpTxxOcRoZPoYG?=
 =?us-ascii?Q?7RJnHXIeu3eyrsxlD5RCM9FM1yNEw8Ss/+gPjbr1MCvagvBn+Ls7HC/pLWxD?=
 =?us-ascii?Q?S0jrHloLMhfTg6jZRxLfdBHnF6s+TbXDqtLfEx5KTmL+VeHIYGEvvXwQjmqq?=
 =?us-ascii?Q?xUQWjlGMvKVhR/AD14+C+7khMXv11pLrvCEA+JwOQKWB0uJFmt5DrkwwlXPY?=
 =?us-ascii?Q?4iZAOD+Z9O+88nQQ36Xir5+1T0JJ41m7Eg5sV7PofXz1Ucjzm1fmiDfkuJiH?=
 =?us-ascii?Q?lB1XHrHR2cztzT2Ctt9eCFXalleOI1/QnEKBat0aQnvOmnp4b2IML8Ycf6gh?=
 =?us-ascii?Q?YMv6Q0j05fSZUvJDu7R0oUGsBaf/jc9qNXlbeoWnYgs0KnrMckDE7tIL1TCM?=
 =?us-ascii?Q?h7T4QDLyaB7QHhP/Fuu2M24yk+p7QbvRUIxpSwbGlJm+jI+jM1iokuXgNfkX?=
 =?us-ascii?Q?87WvRR832q52TSzqAoBD1fp5iw/mWJ7OHoTyFDHs5csMOCdEFoyQpmMwnQBS?=
 =?us-ascii?Q?rS9vDjHrMdGyWVdGpJNa2ibfskcjXA6pqaLy9CHJCkBd+qbsFpqIJTWvAvI0?=
 =?us-ascii?Q?YZZfRy1IPj2D7mjrOHNfp9Y+4UTVVJ8hjpoFCZpcSXN6AN5neSyeCiXIEX5O?=
 =?us-ascii?Q?TqxkzpHj3R2u7BUhoKfXavwW5euptm6BKMIRgI0EIS02gjAs7mZrVXvfuWyd?=
 =?us-ascii?Q?vs6xy9+0JVnduOaYXJ93T7t2lTU26UICxankW0MRgaqQm63Yu5830cnk+aL/?=
 =?us-ascii?Q?E7tbddFvbr5xgeKceEXBgc44MSp5jQYZPltrSOWZxb6nej98xBVFQlvbHWlQ?=
 =?us-ascii?Q?EFll9n62QL13yQD9+bc9TkOWAQSi7GH9L8cAMPb6ANCmPRrgc7xSsrddQBYl?=
 =?us-ascii?Q?G/WHf9LSAT3NdtTNQBx7TMqsyXTJIb/j9rg0DXdJ4paF6HimTIwjwS7qM9W9?=
 =?us-ascii?Q?N7gDveuVNbz8tL6zjSo+iTbrET33a5uSL8Vz2gnF9r6t7TSuLfT03eVkG5kT?=
 =?us-ascii?Q?dYXay61c0/k2SHIseOO2nMu1PEZ74ThkEO9BtAAvvDg7WcuNoso3kslWesgk?=
 =?us-ascii?Q?eRUOqES7gmrf1VCyMi4txtTT2DroymBJQdd4GNlhgtjFuhLgln82LVnD9ALy?=
 =?us-ascii?Q?jdpgHbRurPnlPUPE1rLK4dRAesXmFDVyDcBbzOpIIMYJZ+r4iAPIXJ1T9WBe?=
 =?us-ascii?Q?5dMLy8FJRtxdP9NVLROo5FSh2pDHHumMdPeUXZgP5DvHP3pPGwDOo+kfKWh6?=
 =?us-ascii?Q?wwJZ2xgGW7dqtqe+Mt+weH+GOJPiRjggCdenEiCOUjuuLLE+raDMu+8Qg9rm?=
 =?us-ascii?Q?D5gTaknAbKyw3iZZWJ7LeaeBaVtaOe1++5meuUDl+Jvcfd2uPgnfxQObSLDb?=
 =?us-ascii?Q?vPpJmbzbiPy40f3AsQ6K0f9ORLsjtByrh70idNtJ+Psnrpk7pZSe+zCMkOfK?=
 =?us-ascii?Q?1IhOF4OIZMHff4j0HotG28xaagnTkzQkR5mqvxFv/5xCz55aQ/AG?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ckRSJkM1DcSO0aT0yIfsAnPLMH9Seqhkx5QqzGgiZYVt0xC1IvzFNgU7p2fpA5p5tE+QROsm4iCpd/KiJSwFkLf6zzRwKfvbiCT9ChsJ21dOGSAHN1HQwiNtd3zYUdqaMjlv8NvQ1/hEs3g3tVDqefPGMZGeSaj/p7tqV6g6Bq+EIGTGk7ItYp/3rIi5ViX4O9fldOjAOFwxT8wXv2uE7NSHCYLy3JNdODGoAvgXxLfREnWBKapagn1Dj1pvPh8ioT9IFVf9x8wBq3lfwym40fOZYXZZWaPJgxPR6hd4LPloiVmxpRMYNFSvcU+yEGmgWZg2UZ07O6ApW4WdbG6iqg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVXPR11MB9707.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71cec367-7448-4f8b-9270-08df51c4f04b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 05:10:39.6436
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qgV0UTtgkSGHQr591WwTV6X7Q49QDSbc2rQEIdDKNjQIgPfvRLVMiGHKQQAD7vxkfy9fiiqV7BKCIVUncQZEBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4660
X-OriginatorOrg: intel.com

Hi Sakari,

> From: Sakari Ailus <sakari.ailus@linux.intel.com>
> Sent: Thursday, 3 December, 2026 6:15 PM
> To: Sodhi, Vunny <vunny.sodhi@intel.com>
> Cc: linux-media@vger.kernel.org; dave.stevenson@raspberrypi.com
> Subject: Re: [PATCH v5 2/2] media: i2c: add isx031 sensor driver
>=20
> Hi Vunny,
>=20
> A few more comments below...
>=20
> On Thu, Dec 03, 2026 at 01:29:44PM +0800, vunny.sodhi@intel.com wrote:
> > From: "Yew, Chang Ching" <chang.ching.yew@intel.com>
> >
> > Add a V4L2 sub-device driver for the Sony ISX031 YUV422 image sensor.
> > The sensor is controlled over I2C with the CCI helpers and outputs
> > MIPI CSI-2.
> >
> > Supported modes:
> >   - 1920x1536 at 30 fps
> >   - 1920x1080 at 30 fps
> >   - 1280x720 at 30 fps
> >
> > The frame rate is selected according to the configured CSI-2 lane
> > count. The driver supports runtime PM, auto/manual exposure controls
> > and an optional external frame-sync input (fsin GPIO).
> >
> > The driver is ACPI-only: it binds through the INTC113C HID and relies
> > on the IPU bridge for the endpoint (lane count) and device properties.
> >
> > Co-developed-by: Hao Yao <hao.yao@intel.com>
> > Signed-off-by: Hao Yao <hao.yao@intel.com>
> > Co-developed-by: Jonathan Lui <jonathan.ming.jun.lui@intel.com>
> > Signed-off-by: Jonathan Lui <jonathan.ming.jun.lui@intel.com>
> > Co-developed-by: Wei Khang, Goh <wei.khang1.goh@intel.com>
> > Signed-off-by: Wei Khang, Goh <wei.khang1.goh@intel.com>
> > Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
> > Reviewed-by: Kris Pan <kris.pan@intel.com>
> > Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>
> > ---
> >  MAINTAINERS                |   7 +
> >  drivers/media/i2c/Kconfig  |  11 +
> >  drivers/media/i2c/Makefile |   1 +
> >  drivers/media/i2c/isx031.c | 953
> > +++++++++++++++++++++++++++++++++++++
> >  4 files changed, 972 insertions(+)
> >  create mode 100644 drivers/media/i2c/isx031.c
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS index
> > ccbcdc0799b9..ccb3a1e077e9 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -26266,6 +26266,12 @@ S:	Maintained
> >  F:	Documentation/devicetree/bindings/media/i2c/sony,imx678.yaml
> >  F:	drivers/media/i2c/imx678.c
> >
> > +SONY ISX031 SENSOR DRIVER
> > +M:	Yew, Chang Ching <chang.ching.yew@intel.com>
> > +L:	linux-media@vger.kernel.org
> > +S:	Maintained
> > +F:	drivers/media/i2c/isx031.c
> > +
> >  SONY MEMORYSTICK SUBSYSTEM
> >  M:	Maxim Levitsky <maximlevitsky@gmail.com>
> >  M:	Alex Dubov <oakad@yahoo.com>
> > @@ -29374,6 +29380,7 @@ F:	drivers/media/i2c/ar*
> >  F:	drivers/media/i2c/gc*
> >  F:	drivers/media/i2c/hi*
> >  F:	drivers/media/i2c/imx*
> > +F:	drivers/media/i2c/isx*
> >  F:	drivers/media/i2c/mt*
> >  F:	drivers/media/i2c/og*
> >  F:	drivers/media/i2c/ov*
> > diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> > index 11c30252540e..cdca5c8fcf53 100644
> > --- a/drivers/media/i2c/Kconfig
> > +++ b/drivers/media/i2c/Kconfig
> > @@ -300,6 +300,17 @@ config VIDEO_IMX415
> >  	  To compile this driver as a module, choose M here: the
> >  	  module will be called imx415.
> >
> > +config VIDEO_ISX031
> > +	tristate "ISX031 sensor support"
> > +	depends on ACPI || COMPILE_TEST
> > +	select V4L2_CCI_I2C
> > +	help
> > +	  This is a Video4Linux2 sensor-level driver for the
> > +	  Sony ISX031 camera.
> > +
> > +	  To compile this driver as a module, choose M here: the
> > +	  module will be called isx031.
> > +
> >  config VIDEO_IMX471
> >  	tristate "Sony IMX471 sensor support"
> >  	select V4L2_CCI_I2C
> > diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
> > index 59e31af457cd..53449ed01969 100644
> > --- a/drivers/media/i2c/Makefile
> > +++ b/drivers/media/i2c/Makefile
> > @@ -67,6 +67,7 @@ obj-$(CONFIG_VIDEO_IMX576) +=3D imx576.o
> >  obj-$(CONFIG_VIDEO_IMX678) +=3D imx678.o
> >  obj-$(CONFIG_VIDEO_IR_I2C) +=3D ir-kbd-i2c.o
> >  obj-$(CONFIG_VIDEO_ISL7998X) +=3D isl7998x.o
> > +obj-$(CONFIG_VIDEO_ISX031) +=3D isx031.o
> >  obj-$(CONFIG_VIDEO_IT6625) +=3D it6625.o
> >  obj-$(CONFIG_VIDEO_KS0127) +=3D ks0127.o
> >  obj-$(CONFIG_VIDEO_LM3560) +=3D lm3560.o diff --git
> > a/drivers/media/i2c/isx031.c b/drivers/media/i2c/isx031.c new file
> > mode 100644 index 000000000000..1d5fef203486
> > --- /dev/null
> > +++ b/drivers/media/i2c/isx031.c
> > @@ -0,0 +1,953 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +// Copyright (c) 2022-2026 Intel Corporation.
> > +
> > +#include <linux/clk.h>
> > +#include <linux/delay.h>
> > +#include <linux/gpio/consumer.h>
> > +#include <linux/i2c.h>
> > +#include <linux/iopoll.h>
> > +#include <linux/module.h>
> > +#include <linux/pm_runtime.h>
> > +#include <linux/property.h>
> > +#include <linux/regmap.h>
> > +#include <linux/units.h>
> > +
> > +#include <media/mipi-csi2.h>
> > +#include <media/v4l2-cci.h>
> > +#include <media/v4l2-ctrls.h>
> > +#include <media/v4l2-device.h>
> > +#include <media/v4l2-fwnode.h>
> > +
> > +#define to_isx031(_sd)	container_of(_sd, struct isx031, sd)
> > +
> > +#define ISX031_OTP_TYPE_NAME		CCI_REG16_LE(0x7E8A)
> > +#define ISX031_OTP_TYPE_NAME_MASK	0x0FFF
> > +#define ISX031_OTP_MODULE_ID_L		0x031
> > +
> > +#define ISX031_REG_MODE_SET_F		CCI_REG8(0x8A01)
> > +#define ISX031_MODE_STANDBY		0x00
> > +#define ISX031_MODE_STREAMING		0x80
> > +
> > +#define ISX031_REG_SENSOR_STATE		CCI_REG8(0x6005)
> > +#define ISX031_STATE_STREAMING		0x05
> > +#define ISX031_STATE_STARTUP		0x02
> > +
> > +#define ISX031_REG_MODE_SET_F_LOCK	CCI_REG8(0xBEF0)
> > +#define ISX031_MODE_UNLOCK		0x53
> > +
> > +#define ISX031_REG_MODE_SELECT		CCI_REG8(0x8A00)
> > +#define ISX031_MODE_4LANES_30FPS	0x17
> > +
> > +#define ISX031_NUM_LANES		4
> > +
> > +#define ISX031_PIXEL_ARRAY_WIDTH	1920
> > +#define ISX031_PIXEL_ARRAY_HEIGHT	1536
> > +#define ISX031_MIN_WIDTH		64
> > +#define ISX031_MIN_HEIGHT		64
> > +
> > +#define ISX031_MBUS_CODE		MEDIA_BUS_FMT_UYVY8_1X16
> > +#define ISX031_FPS			30
> > +
> > +/* Crop sizes and offsets must be multiples of two */
> > +#define ISX031_REG_DCROP_ON		CCI_REG8(0x8AA8)
> > +#define ISX031_REG_DCROP_HSIZE		CCI_REG16_LE(0x8AAA)
> > +#define ISX031_REG_DCROP_HOFFSET	CCI_REG16_LE(0x8AAC)
> > +#define ISX031_REG_DCROP_VSIZE		CCI_REG16_LE(0x8AAE)
> > +#define ISX031_REG_DCROP_VOFFSET	CCI_REG16_LE(0x8AB0)
> > +#define ISX031_REG_DCROP_DATA_SEL	CCI_REG8(0x8ADA)
> > +#define ISX031_DCROP_DATA_SEL		0x03
> > +
> > +/* Compared against the DCROP_* registers by the Application Lock func=
tion
> */
> > +#define ISX031_REG_DCROP_ON_APL		CCI_REG8(0xBF04)
> > +#define ISX031_REG_DCROP_HSIZE_APL	CCI_REG16_LE(0xBF06)
> > +#define ISX031_REG_DCROP_HOFFSET_APL	CCI_REG16_LE(0xBF08)
> > +#define ISX031_REG_DCROP_VSIZE_APL	CCI_REG16_LE(0xBF0A)
> > +#define ISX031_REG_DCROP_VOFFSET_APL	CCI_REG16_LE(0xBF0C)
> > +
> > +#define ISX031_REG_AEMODE		CCI_REG8(0xABC0)
> > +#define ISX031_AEMODE_AUTO		0x00
> > +#define ISX031_AEMODE_FULL_ME		0x03
> > +#define ISX031_REG_FME_SHTVAL		CCI_REG32_LE(0xABEC)
> > +#define ISX031_REG_FME_SHTVAL_UNIT	CCI_REG8(0xABF0)
> > +#define ISX031_REG_FME_SHTVAL_S1	CCI_REG32_LE(0xABF4)
> > +#define ISX031_REG_FME_SHTVAL_S1_UNIT	CCI_REG8(0xABF8)
> > +#define ISX031_FME_SHTVAL_UNIT_USEC	0x03
> > +
> > +/* Exposure time applied by the sensor in either AE mode, in 100 us un=
its */
> > +#define ISX031_REG_SHT_TIME_SP1		CCI_REG16_LE(0x61A2)
> > +#define ISX031_SHT_TIME_SP1_UNIT_USEC	100
> > +
> > +#define ISX031_INCK_FREQ		(24 * HZ_PER_MHZ)
> > +
> > +#define ISX031_READ_REG_RETRY_TIMEOUT	50
> > +#define ISX031_REG_SLEEP_50MS		50
> > +
> > +/*
> > + * Exposure is in microseconds. Full manual exposure (Full ME,
> > +AEMODE=3D3) is
> > + * limited to one frame period so it does not lower the frame rate.
> > + */
> > +#define ISX031_EXPOSURE_MIN		1200
> > +#define ISX031_EXPOSURE_MAX		(USEC_PER_SEC / ISX031_FPS)
> > +#define ISX031_EXPOSURE_STEP		1
> > +#define ISX031_EXPOSURE_DEF		ISX031_EXPOSURE_MIN
> > +
> > +struct isx031 {
> > +	struct v4l2_subdev sd;
> > +	struct v4l2_ctrl_handler ctrls;
> > +	struct v4l2_ctrl *ctrl_exposure_auto;
> > +	struct v4l2_ctrl *ctrl_exposure;
> > +
> > +	struct device *dev;
> > +	struct regmap *regmap;
> > +
> > +	struct gpio_desc *reset_gpio;
> > +	struct gpio_desc *fsin_gpio;
> > +	struct media_pad pad;
> > +};
> > +
> > +static const s64 isx031_link_frequencies[] =3D {
> > +	288 * HZ_PER_MHZ,	/* 576 Mbps/lane DDR */
> > +};
> > +
> > +static const struct cci_reg_sequence isx031_init_reg[] =3D {
> > +	{CCI_REG8(0xFFFF), 0x00}, /* Select mode */
> > +	{CCI_REG8(0x0171), 0x00}, /* Close F_EBD */
> > +	{CCI_REG8(0x0172), 0x00}, /* Close R_EBD */
> > +	{CCI_REG8(0xBF14), 0x00}, /* SG_MODE_APL */
> > +	{CCI_REG8(0x8AF0), 0x00}, /* Internal sync */ };
> > +
> > +static int isx031_set_crop(struct isx031 *isx031, const struct
> > +v4l2_rect *crop) {
> > +	struct regmap *regmap =3D isx031->regmap;
> > +	int ret =3D 0;
> > +
> > +	cci_write(regmap, ISX031_REG_DCROP_ON, 1, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_HSIZE, crop->width, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_HOFFSET, crop->left, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_VSIZE, crop->height, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_VOFFSET, crop->top, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_DATA_SEL,
> ISX031_DCROP_DATA_SEL,
> > +		  &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_ON_APL, 1, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_HSIZE_APL, crop->width, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_HOFFSET_APL, crop->left, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_VSIZE_APL, crop->height, &ret);
> > +	cci_write(regmap, ISX031_REG_DCROP_VOFFSET_APL, crop->top, &ret);
> > +
> > +	return ret;
> > +}
> > +
> > +static int isx031_wait_state(struct isx031 *isx031, u32 state) {
> > +	u64 val =3D 0;
> > +	int read_ret;
> > +	int ret;
> > +
> > +	/*
> > +	 * read_poll_timeout() retries the read itself; the register value ha=
s
> > +	 * to be checked here so that a refused transition is reported.
> > +	 */
> > +	ret =3D read_poll_timeout(cci_read, read_ret,
> > +				!read_ret && val =3D=3D state,
> > +				10 * USEC_PER_MSEC,
> > +				ISX031_READ_REG_RETRY_TIMEOUT * 10 *
> USEC_PER_MSEC,
> > +				false, isx031->regmap,
> > +				ISX031_REG_SENSOR_STATE, &val, NULL);
> > +	/* The state register can lag the actual transition, so only warn */
> > +	if (ret)
> > +		dev_warn(isx031->dev,
> > +			 "Sensor state 0x%02llx, expected 0x%02x,
> continuing\n",
> > +			 val, state);
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_mode_transit(struct isx031 *isx031, int state) {
> > +	struct device *dev =3D isx031->dev;
> > +	int ret;
> > +	u32 mode;
> > +
> > +	if (state =3D=3D ISX031_STATE_STARTUP)
> > +		mode =3D ISX031_MODE_STANDBY;
> > +	else if (state =3D=3D ISX031_STATE_STREAMING)
> > +		mode =3D ISX031_MODE_STREAMING;
> > +	else
> > +		return -EINVAL;
> > +
> > +	ret =3D cci_write(isx031->regmap, ISX031_REG_MODE_SELECT,
> > +			ISX031_MODE_4LANES_30FPS, NULL);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to set drive mode\n");
> > +		return ret;
> > +	}
> > +
> > +	ret =3D cci_write(isx031->regmap, ISX031_REG_MODE_SET_F_LOCK,
> > +			ISX031_MODE_UNLOCK, NULL);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to unlock mode\n");
> > +		return ret;
> > +	}
> > +
> > +	ret =3D cci_write(isx031->regmap, ISX031_REG_MODE_SET_F, mode,
> NULL);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to set mode 0x%x\n", mode);
> > +		return ret;
> > +	}
> > +
> > +	return isx031_wait_state(isx031, state); }
> > +
> > +static int isx031_identify_module(struct isx031 *isx031) {
> > +	struct device *dev =3D isx031->dev;
> > +	u64 name =3D 0;
> > +	int read_ret;
> > +	int ret;
> > +
> > +	/* After reset the sensor first NAKs, then reads 0xffff until OTP is =
loaded
> */
> > +	ret =3D read_poll_timeout(cci_read, read_ret,
> > +				!read_ret && (name &
> ISX031_OTP_TYPE_NAME_MASK) =3D=3D
> > +					     ISX031_OTP_MODULE_ID_L,
> > +				10 * USEC_PER_MSEC,
> > +				ISX031_READ_REG_RETRY_TIMEOUT * 10 *
> USEC_PER_MSEC,
> > +				false, isx031->regmap,
> ISX031_OTP_TYPE_NAME,
> > +				&name, NULL);
> > +	if (read_ret) {
> > +		dev_err(dev, "Failed to read OTP type name register\n");
> > +		return read_ret;
> > +	}
> > +	if (ret) {
> > +		dev_err(dev,
> > +			"Invalid module ID: expected 0x%04x, got 0x%04llx\n",
> > +			ISX031_OTP_MODULE_ID_L,
> > +			name & ISX031_OTP_TYPE_NAME_MASK);
> > +		return -ENODEV;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +static void isx031_update_pad_format(struct v4l2_mbus_framefmt *fmt,
> > +				     u32 width, u32 height)
> > +{
> > +	fmt->width =3D width;
> > +	fmt->height =3D height;
> > +	fmt->code =3D ISX031_MBUS_CODE;
> > +	fmt->field =3D V4L2_FIELD_NONE;
> > +	fmt->colorspace =3D V4L2_COLORSPACE_SRGB;
> > +	fmt->ycbcr_enc =3D
> V4L2_MAP_YCBCR_ENC_DEFAULT(V4L2_COLORSPACE_SRGB);
> > +	fmt->quantization =3D V4L2_QUANTIZATION_FULL_RANGE;
> > +	fmt->xfer_func =3D
> V4L2_MAP_XFER_FUNC_DEFAULT(V4L2_COLORSPACE_SRGB);
> > +}
> > +
> > +static int isx031_parse_endpoint(struct device *dev) {
> > +	struct fwnode_handle *endpoint;
> > +	struct v4l2_fwnode_endpoint bus_cfg =3D {
> > +		.bus_type =3D V4L2_MBUS_CSI2_DPHY,
> > +	};
> > +	unsigned long link_freq_bitmap;
> > +	int ret;
> > +
> > +	endpoint =3D
> > +		fwnode_graph_get_endpoint_by_id(dev_fwnode(dev),
> > +						0, 0,
> > +
> 	FWNODE_GRAPH_ENDPOINT_NEXT);
> > +	if (!endpoint)
> > +		return dev_err_probe(dev, -EPROBE_DEFER,
> > +				     "waiting for fwnode graph endpoint\n");
>=20
> Please remove this check, it's redundant.
>=20

Removed the check.

> > +
> > +	ret =3D v4l2_fwnode_endpoint_alloc_parse(endpoint, &bus_cfg);
> > +	fwnode_handle_put(endpoint);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret,
> > +				     "Failed to parse endpoint node\n");
> > +
> > +	if (bus_cfg.bus.mipi_csi2.num_data_lanes !=3D ISX031_NUM_LANES) {
> > +		dev_err(dev, "Only %u data lanes are supported\n",
> > +			ISX031_NUM_LANES);
> > +		ret =3D -EINVAL;
> > +		goto out_err;
> > +	}
> > +
> > +	ret =3D v4l2_link_freq_to_bitmap(dev, bus_cfg.link_frequencies,
> > +				       bus_cfg.nr_of_link_frequencies,
> > +				       isx031_link_frequencies,
> > +				       ARRAY_SIZE(isx031_link_frequencies),
> > +				       &link_freq_bitmap);
> > +
> > +out_err:
> > +	v4l2_fwnode_endpoint_free(&bus_cfg);
> > +	return ret;
> > +}
> > +
> > +static int isx031_enable_streams(struct v4l2_subdev *subdev,
> > +				 struct v4l2_subdev_state *state,
> > +				 u32 pad, u64 streams_mask)
> > +{
> > +	struct isx031 *isx031 =3D to_isx031(subdev);
> > +	struct device *dev =3D isx031->dev;
> > +	const struct v4l2_rect *crop =3D v4l2_subdev_state_get_crop(state, 0)=
;
> > +	int ret;
> > +
> > +	ret =3D pm_runtime_resume_and_get(dev);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	/* Mode registers must be reprogrammed in standby */
> > +	cci_write(isx031->regmap, ISX031_REG_MODE_SET_F_LOCK,
> > +		  ISX031_MODE_UNLOCK, &ret);
> > +	cci_write(isx031->regmap, ISX031_REG_MODE_SET_F,
> > +		  ISX031_MODE_STANDBY, &ret);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to enter standby: %d\n", ret);
> > +		goto err_put;
> > +	}
> > +	msleep(ISX031_REG_SLEEP_50MS);
> > +
> > +	ret =3D isx031_set_crop(isx031, crop);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to set crop: %d\n", ret);
> > +		goto err_put;
> > +	}
> > +
> > +	ret =3D isx031_mode_transit(isx031, ISX031_STATE_STREAMING);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to start streaming: %d\n", ret);
> > +		goto err_stop;
> > +	}
> > +
> > +	cci_write(isx031->regmap, ISX031_REG_FME_SHTVAL_UNIT,
> > +		  ISX031_FME_SHTVAL_UNIT_USEC, &ret);
> > +	cci_write(isx031->regmap, ISX031_REG_FME_SHTVAL_S1_UNIT,
> > +		  ISX031_FME_SHTVAL_UNIT_USEC, &ret);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to set exposure unit: %d\n", ret);
> > +		goto err_stop;
> > +	}
> > +
> > +	/*
> > +	 * The STREAMING transition resets the AE registers, so re-apply the
> > +	 * cached control values once the sensor runs. This runs with the sta=
te
> > +	 * lock held, which v4l2_subdev_enable_streams() also uses as the
> > +	 * control handler lock, as required by __v4l2_ctrl_handler_setup().
> > +	 */
> > +	ret =3D __v4l2_ctrl_handler_setup(&isx031->ctrls);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to apply controls, stopping stream: %d\n",
> > +			ret);
> > +		goto err_stop;
> > +	}
> > +
> > +	/* AEMODE must not be changed while streaming */
> > +	__v4l2_ctrl_grab(isx031->ctrl_exposure_auto, true);
> > +
> > +	return 0;
> > +
> > +err_stop:
> > +	isx031_mode_transit(isx031, ISX031_STATE_STARTUP);
> > +err_put:
> > +	pm_runtime_put_autosuspend(dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static int isx031_disable_streams(struct v4l2_subdev *subdev,
> > +				  struct v4l2_subdev_state *state,
> > +				  u32 pad, u64 streams_mask)
> > +{
> > +	struct isx031 *isx031 =3D to_isx031(subdev);
> > +	int ret;
> > +
> > +	__v4l2_ctrl_grab(isx031->ctrl_exposure_auto, false);
> > +
> > +	ret =3D isx031_mode_transit(isx031, ISX031_STATE_STARTUP);
> > +	if (ret)
> > +		dev_err(isx031->dev, "Failed to stop streaming: %d\n", ret);
> > +
> > +	pm_runtime_put_autosuspend(isx031->dev);
> > +
> > +	return 0;
> > +}
> > +
> > +static void isx031_power_off(struct isx031 *isx031) {
> > +	/* Without a reset line, standby is the only way to stop the sensor *=
/
> > +	if (!isx031->reset_gpio)
> > +		isx031_mode_transit(isx031, ISX031_STATE_STARTUP);
> > +
> > +	/* Active low gpio reset, set 1 to power off sensor */
> > +	gpiod_set_value_cansleep(isx031->reset_gpio, 1); }
> > +
> > +static int isx031_power_on(struct isx031 *isx031) {
> > +	u64 val =3D 0;
> > +	int read_ret;
> > +	int ret;
> > +
> > +	/* Active low gpio reset */
> > +	gpiod_set_value_cansleep(isx031->reset_gpio, 0);
> > +
> > +	/* S4 clears the GPIO bias/config, so re-set fsin direction and level=
 */
> > +	gpiod_direction_output(isx031->fsin_gpio, 0);
> > +
> > +	/* Without a reset line the sensor was never reset, so has nothing to=
 boot
> */
> > +	if (!isx031->reset_gpio)
> > +		return 0;
> > +
> > +	/* After reset the sensor first NAKs, then reads 0xffff until OTP is =
loaded
> */
> > +	ret =3D read_poll_timeout(cci_read, read_ret,
> > +				!read_ret && val !=3D 0xffff,
> > +				10 * USEC_PER_MSEC,
> > +				ISX031_READ_REG_RETRY_TIMEOUT * 10 *
> USEC_PER_MSEC,
> > +				false, isx031->regmap,
> > +				ISX031_OTP_TYPE_NAME, &val, NULL);
> > +	if (ret)
> > +		dev_err(isx031->dev, "Sensor did not boot: OTP 0x%04llx\n",
> val);
> > +
> > +	return ret;
> > +}
> > +
> > +static int isx031_suspend(struct device *dev) {
> > +	struct i2c_client *client =3D to_i2c_client(dev);
> > +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> > +
> > +	isx031_power_off(to_isx031(sd));
>=20
> Please refactor this so you have a single set of suspend / resume callbac=
ks.
>=20

isx031_power_off() and isx031_power_on() now take a struct device * and=20
are the only PM callbacks. I removed the isx031_suspend() and isx031_resume=
()=20
wrappers and updated probe() and remove() to call the merged functions

> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_resume(struct device *dev) {
> > +	struct i2c_client *client =3D to_i2c_client(dev);
> > +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> > +	struct isx031 *isx031 =3D to_isx031(sd);
> > +	int ret;
> > +
> > +	ret =3D isx031_power_on(isx031);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return cci_multi_reg_write(isx031->regmap, isx031_init_reg,
> > +				   ARRAY_SIZE(isx031_init_reg), NULL);
>=20
> Are there cases where the init register sequence doesn't need to be writt=
en to
> the sensor?
>=20

Yes. On boards with no reset GPIO.
With a reset GPIO the registers are cleared on every power off, so the
sequence is always needed.=20
Without a reset GPIO, a runtime suspend only puts the
sensor into standby, so rewriting is likely redundant. However, the
platform may cut power across system sleep without the driver knowing.
It's only five writes, so I've kept it unconditional in power on.

> > +}
> > +
> > +static int isx031_get_frame_desc(struct v4l2_subdev *sd,
> > +				 unsigned int pad,
> > +				 struct v4l2_mbus_frame_desc *desc) {
> > +	desc->type =3D V4L2_MBUS_FRAME_DESC_TYPE_CSI2;
> > +	desc->num_entries =3D 1;
> > +	desc->entry[0].pixelcode =3D ISX031_MBUS_CODE;
> > +	desc->entry[0].stream =3D 0;
> > +	desc->entry[0].bus.csi2.vc =3D 0;
> > +	desc->entry[0].bus.csi2.dt =3D MIPI_CSI2_DT_YUV422_8B;
> > +	return 0;
> > +}
> > +
> > +/* The output is the crop rectangle unscaled; the sensor has no
> > +scaler */ static void isx031_update_crop(struct v4l2_subdev_state *sd_=
state,
> u32 pad,
> > +			       const struct v4l2_rect *crop) {
> > +	*v4l2_subdev_state_get_crop(sd_state, pad) =3D *crop;
> > +	isx031_update_pad_format(v4l2_subdev_state_get_format(sd_state,
> pad),
> > +				 crop->width, crop->height);
> > +}
> > +
> > +static int isx031_set_format(struct v4l2_subdev *sd,
> > +			     const struct v4l2_subdev_client_info *ci,
> > +			     struct v4l2_subdev_state *sd_state,
> > +			     struct v4l2_subdev_format *fmt) {
> > +	struct v4l2_rect crop;
> > +
> > +	/* The sensor keeps the old crop until the next stream start. */
> > +	if (fmt->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE &&
> > +	    media_entity_is_streaming(&sd->entity))
> > +		return -EBUSY;
> > +
> > +	crop.width =3D clamp_t(u32, round_down(fmt->format.width, 2),
> > +			     ISX031_MIN_WIDTH, ISX031_PIXEL_ARRAY_WIDTH);
> > +	crop.height =3D clamp_t(u32, round_down(fmt->format.height, 2),
> > +			      ISX031_MIN_HEIGHT,
> ISX031_PIXEL_ARRAY_HEIGHT);
> > +	crop.left =3D round_down((ISX031_PIXEL_ARRAY_WIDTH - crop.width) / 2,
> 2);
> > +	crop.top =3D round_down((ISX031_PIXEL_ARRAY_HEIGHT - crop.height) / 2=
,
> > +2);
> > +
> > +	isx031_update_crop(sd_state, fmt->pad, &crop);
> > +	fmt->format =3D *v4l2_subdev_state_get_format(sd_state, fmt->pad);
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_get_selection(struct v4l2_subdev *sd,
> > +				const struct v4l2_subdev_client_info *ci,
> > +				struct v4l2_subdev_state *sd_state,
> > +				struct v4l2_subdev_selection *sel) {
> > +	switch (sel->target) {
> > +	case V4L2_SEL_TGT_CROP:
> > +		sel->r =3D *v4l2_subdev_state_get_crop(sd_state, sel->pad);
> > +		return 0;
> > +	case V4L2_SEL_TGT_NATIVE_SIZE:
> > +	case V4L2_SEL_TGT_CROP_BOUNDS:
> > +	case V4L2_SEL_TGT_CROP_DEFAULT:
> > +		sel->r.left =3D 0;
> > +		sel->r.top =3D 0;
> > +		sel->r.width =3D ISX031_PIXEL_ARRAY_WIDTH;
> > +		sel->r.height =3D ISX031_PIXEL_ARRAY_HEIGHT;
> > +		return 0;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +}
> > +
> > +static int isx031_set_selection(struct v4l2_subdev *sd,
> > +				const struct v4l2_subdev_client_info *ci,
> > +				struct v4l2_subdev_state *sd_state,
> > +				struct v4l2_subdev_selection *sel) {
> > +	struct v4l2_rect crop;
> > +
> > +	if (sel->target !=3D V4L2_SEL_TGT_CROP)
> > +		return -EINVAL;
> > +
> > +	if (sel->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE &&
> > +	    media_entity_is_streaming(&sd->entity))
> > +		return -EBUSY;
> > +
> > +	crop.width =3D clamp_t(u32, round_down(sel->r.width, 2),
> > +			     ISX031_MIN_WIDTH, ISX031_PIXEL_ARRAY_WIDTH);
> > +	crop.height =3D clamp_t(u32, round_down(sel->r.height, 2),
> > +			      ISX031_MIN_HEIGHT,
> ISX031_PIXEL_ARRAY_HEIGHT);
> > +	crop.left =3D clamp_t(s32, round_down(sel->r.left, 2), 0,
> > +			    ISX031_PIXEL_ARRAY_WIDTH - crop.width);
> > +	crop.top =3D clamp_t(s32, round_down(sel->r.top, 2), 0,
> > +			   ISX031_PIXEL_ARRAY_HEIGHT - crop.height);
> > +
> > +	isx031_update_crop(sd_state, sel->pad, &crop);
> > +	sel->r =3D crop;
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_init_state(struct v4l2_subdev *sd,
> > +			     struct v4l2_subdev_state *sd_state) {
> > +	struct v4l2_fract *interval =3D v4l2_subdev_state_get_interval(sd_sta=
te, 0);
> > +	const struct v4l2_rect crop =3D {
> > +		.width =3D ISX031_PIXEL_ARRAY_WIDTH,
> > +		.height =3D ISX031_PIXEL_ARRAY_HEIGHT,
> > +	};
> > +
> > +	isx031_update_crop(sd_state, 0, &crop);
> > +	interval->numerator =3D 1;
> > +	interval->denominator =3D ISX031_FPS;
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_enum_mbus_code(struct v4l2_subdev *sd,
> > +				 struct v4l2_subdev_state *sd_state,
> > +				 struct v4l2_subdev_mbus_code_enum *code) {
> > +	if (code->index > 0)
> > +		return -EINVAL;
> > +
> > +	code->code =3D ISX031_MBUS_CODE;
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_enum_frame_size(struct v4l2_subdev *sd,
> > +				  struct v4l2_subdev_state *sd_state,
> > +				  struct v4l2_subdev_frame_size_enum *fse) {
> > +	if (fse->index > 0 || fse->code !=3D ISX031_MBUS_CODE)
> > +		return -EINVAL;
> > +
> > +	fse->min_width =3D ISX031_MIN_WIDTH;
> > +	fse->max_width =3D ISX031_PIXEL_ARRAY_WIDTH;
> > +	fse->min_height =3D ISX031_MIN_HEIGHT;
> > +	fse->max_height =3D ISX031_PIXEL_ARRAY_HEIGHT;
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_enum_frame_interval(struct v4l2_subdev *sd,
> > +				      struct v4l2_subdev_state *sd_state,
> > +				      struct v4l2_subdev_frame_interval_enum
> *fie) {
> > +	if (fie->index > 0 || fie->code !=3D ISX031_MBUS_CODE ||
> > +	    fie->width < ISX031_MIN_WIDTH ||
> > +	    fie->width > ISX031_PIXEL_ARRAY_WIDTH ||
> > +	    fie->height < ISX031_MIN_HEIGHT ||
> > +	    fie->height > ISX031_PIXEL_ARRAY_HEIGHT)
> > +		return -EINVAL;
> > +
> > +	fie->interval.numerator =3D 1;
> > +	fie->interval.denominator =3D ISX031_FPS;
> > +
> > +	return 0;
> > +}
> > +
> > +/* The frame rate is fixed regardless of the crop */ static int
> > +isx031_set_frame_interval(struct v4l2_subdev *sd,
> > +				     struct v4l2_subdev_state *sd_state,
> > +				     struct v4l2_subdev_frame_interval *fi) {
> > +	fi->interval =3D *v4l2_subdev_state_get_interval(sd_state, fi->pad);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct v4l2_subdev_video_ops isx031_video_ops =3D {
> > +	.s_stream =3D v4l2_subdev_s_stream_helper, };
> > +
> > +static const struct v4l2_subdev_pad_ops isx031_pad_ops =3D {
> > +	.set_fmt =3D isx031_set_format,
> > +	.get_fmt =3D v4l2_subdev_get_fmt,
> > +	.get_selection =3D isx031_get_selection,
> > +	.set_selection =3D isx031_set_selection,
> > +	.get_frame_desc =3D isx031_get_frame_desc,
> > +	.enable_streams =3D isx031_enable_streams,
> > +	.disable_streams =3D isx031_disable_streams,
> > +	.enum_mbus_code =3D isx031_enum_mbus_code,
> > +	.enum_frame_size =3D isx031_enum_frame_size,
> > +	.enum_frame_interval =3D isx031_enum_frame_interval,
> > +	.get_frame_interval =3D v4l2_subdev_get_frame_interval,
> > +	.set_frame_interval =3D isx031_set_frame_interval, };
> > +
> > +static const struct v4l2_subdev_ops isx031_subdev_ops =3D {
> > +	.video =3D &isx031_video_ops,
> > +	.pad =3D &isx031_pad_ops,
> > +};
> > +
> > +static const struct v4l2_subdev_internal_ops isx031_internal_ops =3D {
> > +	.init_state =3D isx031_init_state,
> > +};
> > +
> > +static int isx031_set_exposure_value(struct isx031 *isx031, u32 val)
> > +{
> > +	int ret =3D 0;
> > +
> > +	cci_write(isx031->regmap, ISX031_REG_FME_SHTVAL, val, &ret);
> > +	cci_write(isx031->regmap, ISX031_REG_FME_SHTVAL_S1, val, &ret);
> > +
> > +	return ret;
> > +}
> > +
> > +static int isx031_apply_ctrls(struct isx031 *isx031) {
> > +	struct device *dev =3D isx031->dev;
> > +	bool manual =3D isx031->ctrl_exposure_auto->val =3D=3D
> V4L2_EXPOSURE_MANUAL;
> > +	u32 val;
> > +	int ret =3D 0;
> > +
> > +	val =3D manual ? ISX031_AEMODE_FULL_ME : ISX031_AEMODE_AUTO;
> > +
> > +	cci_write(isx031->regmap, ISX031_REG_AEMODE, val, &ret);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to write AEMODE=3D0x%02x: %d\n", val, ret);
> > +		return ret;
> > +	}
> > +
> > +	if (manual)
> > +		return isx031_set_exposure_value(isx031,
> > +						 isx031->ctrl_exposure->val);
> > +
> > +	return 0;
> > +}
> > +
> > +static int isx031_set_ctrl(struct v4l2_ctrl *ctrl) {
> > +	struct isx031 *isx031 =3D container_of(ctrl->handler,
> > +					     struct isx031, ctrls);
> > +	struct device *dev =3D isx031->dev;
> > +	int ret;
> > +
> > +	/* Cached values are applied by __v4l2_ctrl_handler_setup() at
> > +stream start */
>=20
> I'd say this comment is redundant.
>=20

Removed comment.

> > +	ret =3D pm_runtime_get_if_in_use(dev);
> > +	if (ret <=3D 0)
> > +		return 0;
> > +
> > +	ret =3D isx031_apply_ctrls(isx031);
>=20
> Can you move the code from apply_ctrls() above here and do the writes bas=
ed on
> the ctrl->id here, as other drivers do?
>=20

Code moved accordingly.

> > +
> > +	pm_runtime_put_autosuspend(dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static int isx031_get_ctrl(struct v4l2_ctrl *ctrl) {
> > +	struct isx031 *isx031 =3D container_of(ctrl->handler,
> > +					     struct isx031, ctrls);
> > +	struct device *dev =3D isx031->dev;
> > +	struct v4l2_ctrl *exposure;
> > +	u64 val;
> > +	int ret;
> > +
> > +	/* If not powered up, the framework falls back to cur.val */
> > +	ret =3D pm_runtime_get_if_in_use(dev);
> > +	if (ret <=3D 0)
> > +		return 0;
> > +
> > +	/*
> > +	 * FME_SHTVAL only applies in Full ME mode and keeps the last manual
> > +	 * value under AE, so report the exposure the sensor actually applies=
.
> > +	 * This is called on the cluster master, so update the exposure contr=
ol.
> > +	 */
> > +	ret =3D cci_read(isx031->regmap, ISX031_REG_SHT_TIME_SP1, &val,
> NULL);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to read SHT_TIME_SP1: %d\n", ret);
> > +		goto out;
> > +	}
> > +	exposure =3D isx031->ctrl_exposure;
> > +	exposure->val =3D clamp_t(s64, val * ISX031_SHT_TIME_SP1_UNIT_USEC,
>=20
> ctrl->id is presumably exposure already. Worth checking perhaps still?
>=20

Added check of ctrl->id

> > +				exposure->minimum, exposure->maximum);
> > +
> > +out:
> > +	pm_runtime_put_autosuspend(dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static const struct v4l2_ctrl_ops isx031_ctrl_ops =3D {
> > +	.s_ctrl =3D isx031_set_ctrl,
> > +	.g_volatile_ctrl =3D isx031_get_ctrl,
> > +};
> > +
> > +static int isx031_ctrls_init(struct isx031 *sensor) {
> > +	struct v4l2_fwnode_device_properties props;
> > +	struct v4l2_ctrl *link_freq;
> > +	struct v4l2_ctrl_handler *hdl =3D &sensor->ctrls;
> > +	int ret;
> > +
> > +	ret =3D v4l2_fwnode_device_parse(sensor->dev, &props);
> > +	if (ret)
> > +		return ret;
> > +
> > +	v4l2_ctrl_handler_init(hdl, 5);
> > +
> > +	/* There's a need to set the link frequency because IPU6 dictates it.=
 */
> > +	link_freq =3D v4l2_ctrl_new_int_menu(hdl, &isx031_ctrl_ops,
> > +					   V4L2_CID_LINK_FREQ,
> > +					   ARRAY_SIZE(isx031_link_frequencies)
> - 1, 0,
> > +					   isx031_link_frequencies);
> > +
> > +	sensor->ctrl_exposure_auto =3D
> > +		v4l2_ctrl_new_std_menu(hdl, &isx031_ctrl_ops,
> > +				       V4L2_CID_EXPOSURE_AUTO,
> > +				       V4L2_EXPOSURE_MANUAL, 0,
> > +				       V4L2_EXPOSURE_AUTO);
> > +
> > +	sensor->ctrl_exposure =3D
> > +		v4l2_ctrl_new_std(hdl, &isx031_ctrl_ops, V4L2_CID_EXPOSURE,
> > +				  ISX031_EXPOSURE_MIN,
> > +				  ISX031_EXPOSURE_MAX,
> > +				  ISX031_EXPOSURE_STEP,
> ISX031_EXPOSURE_DEF);
> > +
> > +	/* Expose the orientation/rotation properties of the module. */
> > +	v4l2_ctrl_new_fwnode_properties(hdl, &isx031_ctrl_ops, &props);
> > +	if (hdl->error) {
> > +		ret =3D hdl->error;
> > +		v4l2_ctrl_handler_free(hdl);
> > +		return ret;
>=20
> I'm afraid this was better in v3.
>=20

Ack, I'll use the return value of v4l2_ctrl_new_fwnode_properties()
as in v3 and won't check hdl->error directly.

> > +	}
> > +
> > +	link_freq->flags |=3D V4L2_CTRL_FLAG_READ_ONLY;
> > +	sensor->ctrl_exposure_auto->flags |=3D
> V4L2_CTRL_FLAG_EXECUTE_ON_WRITE;
> > +	sensor->ctrl_exposure->flags |=3D
> V4L2_CTRL_FLAG_EXECUTE_ON_WRITE;
> > +
> > +	/*
> > +	 * Exposure is read back from the sensor in auto mode, so it has to b=
e
> > +	 * part of an auto cluster: that makes the core mark it volatile (and
> > +	 * inactive) while auto exposure is selected.
> > +	 */
> > +	v4l2_ctrl_auto_cluster(2, &sensor->ctrl_exposure_auto,
> > +			       V4L2_EXPOSURE_MANUAL, true);
> > +
> > +	sensor->sd.ctrl_handler =3D hdl;
> > +
> > +	return 0;
> > +}
> > +
> > +static void isx031_remove(struct i2c_client *client) {
> > +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> > +	struct isx031 *isx031 =3D to_isx031(sd);
> > +
> > +	v4l2_async_unregister_subdev(sd);
> > +	v4l2_subdev_cleanup(sd);
> > +	media_entity_cleanup(&sd->entity);
> > +	v4l2_ctrl_handler_free(&isx031->ctrls);
> > +
> > +	pm_runtime_disable(&client->dev);
> > +	pm_runtime_dont_use_autosuspend(&client->dev);
>=20
> You can drop this actually. The autosuspend is re-initialised now before =
probe.
>=20

Dropped pm_runtime_dont_use_autosuspend()

> > +	if (!pm_runtime_status_suspended(&client->dev)) {
> > +		isx031_power_off(isx031);
> > +		pm_runtime_set_suspended(&client->dev);
> > +	}
> > +}
> > +
> > +static int isx031_probe(struct i2c_client *client) {
> > +	struct device *dev =3D &client->dev;
> > +	struct v4l2_subdev *sd;
> > +	struct isx031 *isx031;
> > +	unsigned long freq;
> > +	struct clk *clk;
> > +	int ret;
> > +
> > +	isx031 =3D devm_kzalloc_obj(dev, *isx031);
> > +	if (!isx031)
> > +		return -ENOMEM;
> > +
> > +	isx031->dev =3D dev;
> > +
> > +	ret =3D isx031_parse_endpoint(dev);
> > +	if (ret)
> > +		return ret;
> > +
> > +	clk =3D devm_v4l2_sensor_clk_get(dev, NULL);
> > +	if (IS_ERR(clk))
> > +		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get clock\n");
> > +
> > +	freq =3D clk_get_rate(clk);
> > +	if (freq !=3D ISX031_INCK_FREQ)
> > +		return dev_err_probe(dev, -EINVAL,
> > +				     "External clock %lu Hz not supported\n",
> > +				     freq);
> > +
> > +	isx031->reset_gpio =3D devm_gpiod_get_optional(dev, "reset",
> > +						     GPIOD_OUT_HIGH);
> > +	if (IS_ERR(isx031->reset_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(isx031->reset_gpio),
> > +				     "Failed to get reset gpio\n");
> > +
> > +	isx031->fsin_gpio =3D devm_gpiod_get_optional(dev, "fsin",
> GPIOD_OUT_LOW);
> > +	if (IS_ERR(isx031->fsin_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(isx031->fsin_gpio),
> > +				     "Failed to get fsin gpio\n");
>=20
> Can you drop all references to the fsin gpio? The driver now sets it outp=
ut at low
> level but does nothing else with it.
>=20

Dropped the references of fsin gpio.

> > +
> > +	isx031->regmap =3D devm_cci_regmap_init_i2c(client, 16);
> > +	if (IS_ERR(isx031->regmap))
> > +		return dev_err_probe(dev, PTR_ERR(isx031->regmap),
> > +				     "Failed to init regmap\n");
> > +
> > +	/* Initialize subdevice */
> > +	sd =3D &isx031->sd;
>=20
> I'd just use &isx031->sd where you need it. If you prefer to keep sd shor=
thand,
> then use it consistently.
>=20

Changed to use &isx031->sd

> > +	v4l2_i2c_subdev_init(sd, client, &isx031_subdev_ops);
> > +
> > +	/* The sensor may not be in reset at this point, so reset it
> > +explicitly */
>=20
> The reset GPIO is already set high and presumably the sensor isn't stream=
ing. If
> you want to support operation without reset GPIO, then I'd be looking at =
software
> reset. Probably DT support will be added at some point so it'd be good to=
 keep
> these calls balanced, too.
>=20

Agreed. In v6 I've dropped the isx031_power_off() call before
isx031_power_on() in probe. The reset GPIO is requested asserted, so
probe only waits for the reset hold time before releasing it.

I've also balanced the calls. If isx031_power_on() fails, it puts the
sensor back into reset itself, and probe returns directly. Probe only
calls isx031_power_off() on error paths after a successful power on.

> > +	isx031_power_off(isx031);
> > +	if (isx031->reset_gpio)
> > +		msleep(ISX031_REG_SLEEP_50MS);
> > +
> > +	ret =3D isx031_power_on(isx031);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "Failed to power on sensor\n");
> > +		goto err_power_off;
> > +	}
> > +
> > +	ret =3D isx031_identify_module(isx031);
> > +	if (ret)
> > +		goto err_power_off;
> > +
> > +	ret =3D cci_multi_reg_write(isx031->regmap, isx031_init_reg,
> > +				  ARRAY_SIZE(isx031_init_reg), NULL);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "Failed to initialize sensor\n");
> > +		goto err_power_off;
> > +	}
> > +
> > +	ret =3D isx031_ctrls_init(isx031);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "Failed to init sensor ctrls\n");
> > +		goto err_power_off;
> > +	}
> > +
> > +	sd->flags |=3D V4L2_SUBDEV_FL_HAS_DEVNODE;
> > +	sd->internal_ops =3D &isx031_internal_ops;
> > +	sd->entity.function =3D MEDIA_ENT_F_CAM_SENSOR;
> > +
> > +	/* Initialize subdev media pad */
> > +	isx031->pad.flags =3D MEDIA_PAD_FL_SOURCE;
> > +	ret =3D media_entity_pads_init(&sd->entity, 1, &isx031->pad);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "Failed to init entity pads\n");
> > +		goto err_ctrl_free;
> > +	}
> > +
> > +	isx031->sd.state_lock =3D isx031->sd.ctrl_handler->lock;
> > +	ret =3D v4l2_subdev_init_finalize(&isx031->sd);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "Failed to finalize V4L2 subdev\n");
> > +		goto err_media_cleanup;
> > +	}
> > +
> > +	pm_runtime_set_active(dev);
> > +	pm_runtime_enable(dev);
> > +	/* Booting the sensor out of reset is slow, so avoid it between strea=
ms */
> > +	pm_runtime_set_autosuspend_delay(dev, 1000);
> > +	pm_runtime_use_autosuspend(dev);
> > +
> > +	ret =3D v4l2_async_register_subdev_sensor(&isx031->sd);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "Failed to register V4L2 subdev\n");
> > +		goto err_pm_disable;
> > +	}
> > +
> > +	pm_runtime_idle(dev);
> > +
> > +	return 0;
> > +
> > +err_pm_disable:
> > +	pm_runtime_disable(dev);
> > +	pm_runtime_dont_use_autosuspend(dev);
> > +	pm_runtime_set_suspended(dev);
> > +	v4l2_subdev_cleanup(&isx031->sd);
> > +err_media_cleanup:
> > +	media_entity_cleanup(&isx031->sd.entity);
> > +err_ctrl_free:
> > +	v4l2_ctrl_handler_free(&isx031->ctrls);
> > +err_power_off:
> > +	isx031_power_off(isx031);
> > +
> > +	return ret;
> > +}
> > +
> > +static DEFINE_RUNTIME_DEV_PM_OPS(isx031_pm_ops, isx031_suspend,
> > +				 isx031_resume, NULL);
> > +
> > +static const struct acpi_device_id isx031_acpi_ids[] =3D {
> > +	{ "INTC113C" },
> > +	{}
> > +};
> > +
> > +MODULE_DEVICE_TABLE(acpi, isx031_acpi_ids);
> > +
> > +static struct i2c_driver isx031_i2c_driver =3D {
> > +	.driver =3D {
> > +		.name =3D "isx031",
> > +		.acpi_match_table =3D isx031_acpi_ids,
> > +		.pm =3D pm_sleep_ptr(&isx031_pm_ops),
> > +	},
> > +	.probe =3D isx031_probe,
> > +	.remove =3D isx031_remove,
> > +};
> > +
> > +module_i2c_driver(isx031_i2c_driver);
> > +
> > +MODULE_DESCRIPTION("isx031 sensor driver"); MODULE_AUTHOR("Hao Yao
> > +<hao.yao@intel.com>"); MODULE_AUTHOR("Jonathan Lui
> > +<jonathan.ming.jun.lui@intel.com>");
> > +MODULE_AUTHOR("Wei Khang, Goh <wei.khang1.goh@intel.com>");
> > +MODULE_AUTHOR("Yew Chang Ching <chang.ching.yew@intel.com>");
> > +MODULE_LICENSE("GPL");
>=20
> --
> Regards,
>=20
> Sakari Ailus

Best Regards
Vunny
