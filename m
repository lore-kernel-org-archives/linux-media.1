Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183310;
	b=0M3wIqVLq8fqKYhFVdsf8UWRNlAVCJ+x2S1PIzz6xa3orc5Pb8tzmtHoWA4/Nwfu3Fzm
	 idhbs5UbIGeXDt47ZxXuul26jiQ3DlZWOqhVcY9Hv5LAkcV2yEKJqkGRoL8aPtXqQZHUQ
	 v8U7ashtaZ7zCNYUamrlpi/Sx9APjnL47ZlKpj29JDV1S3834d0n2vaHVg4THHEmpVES1
	 eHzO3kFregcc1wW0HfwvPP1arsX4Mp3w4t0finWVsVk6bTxZeOwLBzCvy3Ig7l68Pm9+g
	 xgbSgNCL2hFq4hlpBWZqP59xqKn+I3+m2LSuomxe7kISqbkt/nZb3iQvrimiRe2JK6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183310;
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
	bh=hSYeJ07quYHIvZ4t22J3PsPq1Vpv+9wyLzSHcCIHStA=;
	b=zQI9adLBRoPacpAPh8uU9mw4fp4v6Yvnu6Py6GsrZkp3zWtytMJ9FEnoF/jSiFG9IycH
	 zwgoA6PRaFkMIAdNBxo3Nb1rv3vbHikUYWPx9cl9Abn2yfdSRDNsukSSv+Ek908lq+Nuq
	 8ps+yR3pCzcGx2yjArwaTBOni2jVgE9WAfr/cTbhyj2HfolI6bvRl7aVUlCtbjFVlut44
	 Z8w/Qjkz+7PuEKaOxZDFmcEoo8j9qmiqbGOim+Fxdqd47Gj9C0rvnzKoesdptLG51zjyv
	 3eCnr6pkoAROgNCyKq+kGR3Va8oCDSO5bwBlKAB1PNHwvYwd81GJxOD4peRT+14nTPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k38cUsSq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CC4606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 03:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k38cUsSq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183310; x=1827719310;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hSYeJ07quYHIvZ4t22J3PsPq1Vpv+9wyLzSHcCIHStA=;
  b=k38cUsSqAITjvgO598s/WxvZEkgqlKs1+NCEpSMorSh7Dv5A6mz4ckmi
   vHrEioy8e2QfMkDAulKBKnz5peJvni+qgCmvtsVjIApbK4dXDSwW0XMZJ
   GvtpsRQLFCH93RUNjOY5SMbkMUGsfusFZtpaKfUF/h8KGSN7Ad8ddTabs
   ZndiQzUbXnW5SOPMXuanHQFy8ec4e2OxvogTZ4eR/W92EE752Evh5tSo+
   WTrrM2C+O+LvA5SmzutnVZbcpoJcGKxeOiL8xh1p+B0wIhoXt2EcoDEHT
   iuLQgidIPd+ZNklexTZD75foEX98+8GFyw0YdkyhCXoA5jt0ZruHAF7rx
   Q==;
X-CSE-ConnectionGUID: guhZeKoLRJmqZlGtmS2GxQ==
X-CSE-MsgGUID: rU4l0OKfQAin5z+rIMbqwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4996258"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4996258"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:48:26 -0800
X-CSE-ConnectionGUID: H7DbvEtbSbewgYea7DouqQ==
X-CSE-MsgGUID: d11fW3lVRturO16KJiqFWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13784015"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:48:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 19:48:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 19:48:26 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 19:48:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yHzxCFq7j/GpXugUtyX0EORG3VR/SxSPp4YUf+TEdlPiqtqzgOxOzqVrd8iqS6LcYoZqY2RqSKXWtiPdttktGejETECha7SeR30yRzZzVx9pkpH3fPjA707PR6Zmq+OYhn8r9oL9wIMq9Lg3em+meELbR+8YpBx2roFWZUCSSvmlVXmc9cA8dsbnHPsd08v9nhLJUTHOAPv45DjUrPIVOKW3Ox2SFbMhD8al3kvZKSWYnILUPHhtjuy4TOhGwpdahFVQSzg8FdYLEnlTBmGWP7IlH/mFsR4KvLw/gGQbPYGPdPO9fcbar85j7jwsLkMnIxcTxJ4BnGl41ZYi1u7ZsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hSYeJ07quYHIvZ4t22J3PsPq1Vpv+9wyLzSHcCIHStA=;
 b=qwDzHM8tOQzGK+3XmCtutUPj0GQvbpRuHSIttgj6Wgv3U4DtjzH2OQB642vUDvak/4ZI8hcrM2jRfvKce1tznOWazLFq41I77K51acJVGSS3vtJwm0fwszXpwd4YfWAKQNlakYBFCIS3DW94udfXklO3Zqjmjc2XmhERRJixThXyTiEZx0fT1Bq//xM3gy1uGa8w76TquCMQTEACoEuGsRDQ9ms10Q7QINpnDBEo2R4vG3ArxP545Ym3KIdtaZrEt+nmyH8dJeSRxyLQnOwyqsXKNW5d8Q9kOaZK+v9t93WCHdiuLUOyoHBzlCBAelVtnUbLE0gPYu8evQ7pY9dyog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVXPR11MB9707.namprd11.prod.outlook.com (2603:10b6:408:386::12)
 by PH8PR11MB8105.namprd11.prod.outlook.com (2603:10b6:510:254::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:48:15 +0000
Received: from LVXPR11MB9707.namprd11.prod.outlook.com
 ([fe80::cbb7:bb9c:b139:ebeb]) by LVXPR11MB9707.namprd11.prod.outlook.com
 ([fe80::cbb7:bb9c:b139:ebeb%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 03:48:15 +0000
From: "Sodhi, Vunny" <vunny.sodhi@intel.com>
To: "Shevchenko, Andriy" <andriy.shevchenko@intel.com>
CC: "linux-drivers-review@eclists.intel.com"
	<linux-drivers-review@eclists.intel.com>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>
Subject: RE: [linux-drivers-review] [PATCH 1/3] media: i2c: max_serdes: fix
 uninitialized doubled_bpp on zero bpps
Thread-Topic: [linux-drivers-review] [PATCH 1/3] media: i2c: max_serdes: fix
 uninitialized doubled_bpp on zero bpps
Thread-Index: AQHde0KiOWtb/PeFF0ysRkcy5tqAUbdJKGgg
Date: Wed, 2 Dec 2026 03:48:15 +0000
Message-ID: <LVXPR11MB970723FA7792E487AC53E1BAE24C2@LVXPR11MB9707.namprd11.prod.outlook.com>
References: <20261122234313.327866-1-vunny.sodhi@intel.com>
 <20261122234313.327866-2-vunny.sodhi@intel.com>
 <awQrUJTFbaXXZvmi@ashevche-desk.local>
In-Reply-To: <awQrUJTFbaXXZvmi@ashevche-desk.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVXPR11MB9707:EE_|PH8PR11MB8105:EE_
x-ms-office365-filtering-correlation-id: d03fe917-2d97-463f-930b-08df5027186a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: LKFTmOcuFpTMIZPdSFh1Sm0JPQ9mkE4OB7aUf3MwQ8ZsmcTQ3R2HchZxdVSeiErffJTDxhgpUpg6/SDIbPR/vd1UO5bQ8x6apcrSNOKf2aOIem3fsItD06y0FmraxkynMOUzm1Ts+H/mgIS8OOm0JooNcepuvrUBrQkyUG45IYpwjPGlG9VkagttEVnnd1hXN8wUR6STO7npY9Ygc3jG2ISmkiJV6gMB+JsU/eryMkx8cBFmliwhAN0Cr/e1WXSgOQVvOQRXgZhp2Af3tTUNyD4Qj0W/cCRnriXma4YcISeMh0Sf/4ATqTGuidkIzyqpjRm2k5hOWi2Jst+dqQurdYGh3yrpUECE6Fg2/wRK5ApHRPLKvu7ug4HY3AkKO80zDrNcu4fQIZRfKmCzm+eLAhpxXQ43S/Dm8AwmUIHuvJ76qXWhT8jl/EEdrMLNZkK3frQB46EDtRHC54341PIPUpBCnBuS28rwzoGy4aAguWl5lLzLHYaZU/Wsx9hl7T68GXY8QVilTJeshjUxnKisaBcGjA96GZ763475eDi5tUrTslE9l+B1gIdsVPbD9w8f7T6VzT49dmEecgRMj1lv8AfaW6EmVfCW7J/qhDsKYkms3s5VepHqIAmKx+191ZTJREv5T1FHHFyDkfammj+SanRNFXCY8Eg+sDeN0SulOS8ZE9mK390wCwWBE4OMh+pPCcqMRHb2y+LwYClV4O47BA==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR11MB9707.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?y8NrYPPURRLPzlKy/1U5oEGP/FijZDh/wOi41aO/XkAQjJPgHovJs0unyEI8?=
 =?us-ascii?Q?KXToLojYHaMMDIlLqZtUGiWzOeadVrc79s7p2iSO+VaktOpEe1TrXH4rgN8V?=
 =?us-ascii?Q?Wqel5j2Dh/UyX/bul8a0cThrbun8nmPEvhmO9cuiZ+pgLvWe5XgTGmaYVJTB?=
 =?us-ascii?Q?gZo24nPqCsBwbzKJHFDxcebQ+TpZOqtD3fbYHjgLNvUnLxJtAnQEI1aEfzLD?=
 =?us-ascii?Q?/jC7VMmHJsiwGqhrnACGRJ02h7G30jsd8Ggp7fdblBGEkr1gNGcNrNvK4kWI?=
 =?us-ascii?Q?BKX/GNHEf3bFhK7FIxCjJF8VLbrw1vD/DS6yGjEl7s7QvgwrGVKhIsHDuscd?=
 =?us-ascii?Q?TeyqC6bgB9GslLnD+rnbm7wRegClyY4yPLYajM9clK8s5IXD9sTUmeZ+1iK7?=
 =?us-ascii?Q?4KTPaVgVwG093fQ3olHFgb9Xo0bIx50El4ytHZe3BPlcL6b3kUzaKcFnKamA?=
 =?us-ascii?Q?52w8FZ7BIiuDUKDzoFGIpctkoYTKA3bLDyHWnzSbPjBWsklb3tgoe4rAS900?=
 =?us-ascii?Q?x0rCfMnBVxvgQ/Y0LVzEyIpF8pwtMLRMOVKv8Dl77F7Y2RJvE3tOTcgiafLX?=
 =?us-ascii?Q?a1MK8cmmHGev6w3Msrpzjpgyk6F25lWZWeC/7p81v7kaUgWg3wKxFTcXRyrI?=
 =?us-ascii?Q?BvP1WOwFa2FNHoHOF+/5EfjT/30XH2q3lt/6/3aRRM2fiw2yXjbrxaHwOuVY?=
 =?us-ascii?Q?yAqheVhAzExX8A+tGS75RRw7JcShMYy+qRm2xMsRCOYft/MDHYKzlk+mCMoZ?=
 =?us-ascii?Q?Z5maQOPkBLgeg1wjw6iiPQ15mA/MDxyOaGPgdN2Y5oUO290Rk+aP9Cd+ATwQ?=
 =?us-ascii?Q?kKaC1Rx2VRqNpi7MXY70F78GBtx2LeX2IWOu6xNdrI701y4pGlg3v/IiYGI4?=
 =?us-ascii?Q?n/ML58szwsMcPWm0pCYWgFrx+c4ZnTL2wwU7iBS/6rMeNOmAFVrzWQ/vM7tH?=
 =?us-ascii?Q?AbLwrO9ZIAd3jX/W+Ac6eGsgU3qsogEy/nlPA736AGRXkVvJ0Ynwyh1O+iF0?=
 =?us-ascii?Q?aVVwvpoMvN7XnAIInSEb02ma7j2LJ7OwOtKqshnvB1ZEukiN/1hm5YcQz8do?=
 =?us-ascii?Q?PwaOCrWDLMz1vXMHkKTaOcq5mMKubskrrFUr36Z96ICb+0FUTEWl9FrnOFj+?=
 =?us-ascii?Q?WGA2blTloB2Lk/IN/6gki2mkN6AJ16zlk86h+Eqs5jSs1fl59pDhmlk/8CWV?=
 =?us-ascii?Q?IaE6pxENVd89M72Q+uVX8Yv9H/c31Ln0H+L8zDZk/ufmbINDcm+Ik9poA8tK?=
 =?us-ascii?Q?Tqna478KHjoSYoE/RqrB23MVmFBdqYJvJaSRSOq/JmozeJJeaVvvng0o9esW?=
 =?us-ascii?Q?jgzs2oS9H2lSUJhrH31Bg5Wfnq29VvlLnSTfeDs/Xk/VYWFWsPT9FCX05GiH?=
 =?us-ascii?Q?h5pJl0eZShTBppd1DuH41bby5wB7/g5Rt/mRe6vQODxEt+r6NbSbT9bdABLH?=
 =?us-ascii?Q?+RhhCygBfkzf4AfeGOmEHIDBrXx3RJXzTu+YVP0fD5NblOvRSvXG+Yz2c7xz?=
 =?us-ascii?Q?hLXYiDmHK1dwbBdYsLHoDPxd1U/GgnykVSIz0X/LfDt4/i8y4+rDQBX6EKUQ?=
 =?us-ascii?Q?1d+hZTJmXbOv/cWxLsMMfnYlrStFR9fFSBNtuVNbxmSkbPemPuXIMXpULlzG?=
 =?us-ascii?Q?hcUQw06b+R/1oLLlv1lPYU7Apg0SIosdZ6kxelHJ2v7tHN6EgvTqT8YIeoyq?=
 =?us-ascii?Q?AWxtzOFc/NucRyFDDRsXn3nTrOhD2Bgaq/sLR/VBnjHb87o9r4ObYTDu07z8?=
 =?us-ascii?Q?RUTlEm8URQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: BKNrIP/qqhSuQknFHNkmMhkTf8oGjOyXli3Ma1e4T7KUA6NjEYuPA7GgzB6Y25g+kyzg20UU0bmrSy60hcnk2vseS3bAhdG9MAWQ12rL2bwYnpT/jLb6Ypn5cqmgTyRPef/COtcI9W2b1Na+qWS7Wqtjj4tFLWJH2ipCKjZipwU21RQAXp9sbD/vpApGK4ePMVxQNfitZPiOZBNR4akqaEexqCaUtsNycKn6vhE/tAIWenBLRlOLDkGKMfrx/wqlUY/j4H8yNQJLZo5ra3SfUTbhd1VQV434nwQ/HRlAbZkKGnXEv24prRNowEQ+DojNiUwVa1jHsjFfdL51kLfHvQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVXPR11MB9707.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d03fe917-2d97-463f-930b-08df5027186a
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 03:48:15.3459
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 29Gfao1Q4ds53PQm/IkGC/2K6OdJTToHtpQZruROVw3wD8RNC1ThBahSpOJapvXCgoessGhpmcVKMDKuDEf4HQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8105
X-OriginatorOrg: intel.com

Hi Andy Shevchenko,

> From: Shevchenko, Andriy <andriy.shevchenko@intel.com>
> Sent: Monday, 23 November, 2026 8:02 PM
> To: Sodhi, Vunny <vunny.sodhi@intel.com>
> Cc: linux-drivers-review@eclists.intel.com; linux-media@vger.kernel.org
> Subject: Re: [linux-drivers-review] [PATCH 1/3] media: i2c: max_serdes: f=
ix
> uninitialized doubled_bpp on zero bpps
>=20
> On Mon, Nov 23, 2026 at 07:43:11AM +0800, vunny.sodhi@intel.com
> wrote:
> >
> > max_serdes_process_bpps() returns early when bpps is zero, leaving the
> > caller's doubled_bpp uninitialized. Callers then read doubled_bpp and
> > may act on garbage, misconfiguring double mode and data padding.
> >
> > Initialize *doubled_bpp before the early return so callers always
> > observe a valid value.
>=20
> Why do you think it's not a caller's issue? Maybe the
> max_serdes_process_bpps() has to return a (dedicated) error code in this
> case?
>=20

Dropped this patch.

Thanks, you're right. This was carried over from an internal fix against an=
 older revision of the driver.=20
There, max_ser_get_pipe_mode() left doubled_bpp uninitialized and a pipe wi=
th no enabled routes (bpps =3D=3D 0) made it use stack garbage as a bpp/shi=
ft amount.
The current driver initializes doubled_bpp to 0 in the caller, and max_des =
never passes zero bpps, so the issue no longer exists.

> --
> With Best Regards,
> Andy Shevchenko
>=20

Best Regards
Vunny
