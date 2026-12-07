Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646362;
	b=DeM8GYJl3EwIyQnoRKg++/cpBCheKktnAVWoxR1IGKKGtS5eqoVsFBiMpTS+/WgHBiGP
	 hXVVk7xNoYjZ8nALC6ZOKi078PSD1LA5JgntoBdUmB1egaRUrJFRlmlk7ZWwlb4+AgufS
	 H0mCxKM+v6lIjKpTCW8GdvA803mRmdWhITUWs+V8PE73vNd3APx5I1LRoz6e6sKfJd0KS
	 yxyqfUWQZcs6gZDv1z9kiXKG/zoRoj2Py4XcrzbMCbnEWBMa8K7ilh2/TN8YjnpZ/sD8+
	 +Fgamay9B+23fGJr8jr7BFvJXczxyEacag/xlhp5PZJaAqBo+4+yn+t3gZkn6sCdTHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646362;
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
	bh=ooBnTlUODiz4pJbJmUNAU+TY7ibB2Hd3GeLNRMPIU9Y=;
	b=0wUvRpD8Z7ZAK0EJbLO2fUJ4kBAI92FFyUSvwwM5dejnZ1Sc4CnwqhFihZ7EtHkKLrV3
	 s+5SLq1WZnStanacw1/840c5adS3X+pCdMmXV81tUzS0Buz1Cu12J68Tr8YHqpN4BTpuQ
	 M/021xVQf2UeMvzpcWtcqF9XUKq/PPpJLY5UkM15kp15ne1x73d551sSNVMpmpoiT5TAy
	 AELPLiyrF04Kr7jE6ITF2kNDqWLANgK5MJZgyxSVATmTCccsxzH6Tjk3RJ4ZxF/hTm/I9
	 2XKp1x/svRY8xFeD3HIbUSwKdmIF9d1XU0q70KoESBaviFbxcQXp9pwAVWbpQyxI5pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dppu3yIu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E85606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dppu3yIu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646362; x=1828182362;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ooBnTlUODiz4pJbJmUNAU+TY7ibB2Hd3GeLNRMPIU9Y=;
  b=dppu3yIukaaqMaWh0wie5hunvcq21qpsXVqHAnLSNdHyYofwnYpjcau1
   IPjftRvN9kjj0FVRhZPGJ/RNAosSkaJdPXMOHZE1K4jWM9EqrGhzPaDk1
   wmWTYkAcLQoteKWiOJ93ohzLGa8pcUOiUvNvr9PfM8O9rvpPt4wfxUOkw
   an+VxkxFP5zk2v+KAPjXQwU1JMVdfs4DK/H2Cg1tobLnIekbRb1tpXXZF
   9qZ/l8jqnrzL22XU7A3ezvTE+ES8BPeyYyB02wqMuQwS5KXeTPTqdS163
   zZyHw86gqby+37Cu8ctnCair6ueLzUFUCNU8m9299xVP55JGWIeK/Jxew
   A==;
X-CSE-ConnectionGUID: MlX4OWAxQs2BO6kV+gMgBQ==
X-CSE-MsgGUID: 0fsOcAipQc6V1umXPmbkYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5566688"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5566688"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:26:01 -0800
X-CSE-ConnectionGUID: x01zkOKGSH6eJoeADL2cdw==
X-CSE-MsgGUID: NBbBVgAuSHueFEx8P8RqOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16445313"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:26:02 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:26:01 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:26:01 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.22) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:26:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GtElpmWv1W52kzQKjwZywGr5pTJR2GRj6vDrFdiIPmYIj0yZ6OEbK7sKpYL8UPYBhyHDCC6fGDPN+yOrnt1GWlbHbYA7ZQGhANE+ejzYyPVvm3j/7jVQMbP7+hYubttLFZFexfeKe8Oc7mhATmXRH1S4F9Re2TSld/DxzbILdw6NUL99BAqoUKSsb9pD88u0Lax/lzSl4BIGTEAXfkNN8CozZjkPhcNCtKzM00B9TP6olG8vUUBUuL+sEHOlzbeDrlp1Mssu4bluxeoD3IcmisCfQWBZy1f84M9onbu7uiJ9DRBXOgDH+fDn6hMlr0+KHcgRwDs29dKSlnqsqA1R1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ooBnTlUODiz4pJbJmUNAU+TY7ibB2Hd3GeLNRMPIU9Y=;
 b=l8VH/wgIWFZr5qNTOKAWBsuhNmU9th6uCX85g2Sxs0NTy3ttck3BFjgkQq3ne+UGhtHusyrh7CYr0P+QrlQw+3JGB0NvgeLQupU24Signn9aGQhCDsZ9DYXKl4K3OgnhkOjaH7iR1ybswWRX1Du0T8vt9aPCKk4m0XlE5RPbZuU9GwAT1JbR192AlyRDhCXtPhFkxPUDMYbXHmH74YWay+X0vSVXfYasUtUBV2MoRjgfpXCFKKflxt+jpeUOYW8hs9J3bY+OP+vY5TX6imR+/aAf8pY+xfLy5ZWdMEQBgv0EUK5rt0MJQfELmajHzjMP2VD63cXbm3LIMo9bwmI/cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LV2PR11MB327953.namprd11.prod.outlook.com
 (2603:10b6:408:415::7) by MW3PR11MB4619.namprd11.prod.outlook.com
 (2603:10b6:303:5b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:25:58 +0000
Received: from LV2PR11MB327953.namprd11.prod.outlook.com
 ([fe80::799f:2a0d:e5eb:4899]) by LV2PR11MB327953.namprd11.prod.outlook.com
 ([fe80::799f:2a0d:e5eb:4899%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:25:58 +0000
From: "Yew, Chang Ching" <chang.ching.yew@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: Antti Laakso <antti.laakso@linux.intel.com>, "Sapre, Sarang"
	<sarang.sapre@intel.com>, "Tripathi, Divyamani"
	<divyamani.tripathi@intel.com>, "Bajpai, Manik" <manik.bajpai@intel.com>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>
Subject: RE: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8
Thread-Topic: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8
Thread-Index: AQHdg+TcfgXA2cufBEWM0rBRBZEog7dRg1Gw
Date: Mon, 7 Dec 2026 12:25:58 +0000
Message-ID: <LV2PR11MB3279530012F1958B6BB84466BAAC572@LV2PR11MB327953.namprd11.prod.outlook.com>
References: <20261203054404.688784-1-chang.ching.yew@intel.com>
 <axKnoT-D-dxNs9ZQ@kekkonen.localdomain>
In-Reply-To: <axKnoT-D-dxNs9ZQ@kekkonen.localdomain>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR11MB327953:EE_|MW3PR11MB4619:EE_
x-ms-office365-filtering-correlation-id: 074f8830-1ce3-4055-f6e2-08df545d3f57
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: y6VOl3gRH1zZoOdAH67w75yEIHE+4X+qig/6DfzheXpUz1eFBCfsENGCq8RPaulWa7t6s+AFLQS8uyTRjyt/DVR6cPdgZVLY9CX6neYfjPn2S0Vg05UxwQ2RQgq/Do6yPkuxW9dX/lkFxkwsOzd+6H2U6RFlKrOfDKuYYsp3XDxeh7JpDcMw0bUwlJhkYZPHaphUhduzbkjtaP3oNImT91HKuOGkm6NVImwN0uBC6CV4zVLO4Sf5YTSqEJFNv/nVbf9KrVJS8i7g/Oe0n0xq10m8G9tTvFTv6SO8oIQEmaVMrZvKfC5XzqKRz4Uy1DwotMJWbO/hc4j6MV0hKs4WO1WnSKLdnW8Zk721u5KBqWAYcX4Saa/rVEO1Ynn1DOBbAH+8HJOHo9u+BEbbOXmuM6kdxq75E2JdnFpfSNU9jmtOGKpMPtRrUSy21a0g48xTwmOie32LWPwT/IlTCL3M76rwOcRyWNQ+U94JQZq7OzbFP+ErEJetqOUVcXUctFYsxw6RJNJPr/Q//HLRQXwqwGjqWXMU/edV5n7uFuJw5bPSEOpKi/5aWKfLzK1DOcWvzotAZINcA3r+TU59MGkDTgJLSJuGh3zowqT7+ZDwKPejNuILllOTtqH81zCI+cE01nIPypCnLavIt153gJHcev3XeBDVK5Rz3AGy4EIDyxeX9IDpJVtJWJDhX5TF+7pw8Duuj5qS8Xh+jY+R5v/TC9ZetJQRhk239ZzhsKqTMI8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB327953.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3EPPHoijJ2VLXLVk0nx35r9ZxhY+I52SJ+czbXQKIFTtezIIk4q9dpxlGZt3?=
 =?us-ascii?Q?j8y3/1JIUysRb0eQqQ2dE5K/1/7yDd60Z7mINm0g8pIiTEgi+YxH3d4NATfV?=
 =?us-ascii?Q?Bm/qkkSGDa6oaC5be0GOu9yuDC1WAauz96KIvISzARRhO866cGjUGpUkLqxp?=
 =?us-ascii?Q?KgiPXQlOBGD/708T8jLihxPpzuKcp40VSqo6UBVbELXH7v5abQIc/R4wUiJq?=
 =?us-ascii?Q?SCekGnDFww6gQcHUBU3tYobVdqxUUENw5rkrmy0bIeeV6u1an+ehEH1qiZLf?=
 =?us-ascii?Q?gBULI5lxt15ZJMFVEcoPfW/9/NSINhSOlH2wB2xvRzNUjJywYno4gQqUXz3X?=
 =?us-ascii?Q?wXqE6ToX5LjBlKDoKbkyqmCUegfjO7XqEKCKbgbM8pUvXmdNJlg0quCKbuKZ?=
 =?us-ascii?Q?XHxVplkJpYaxhfpVzybVusekaICumrQN2UhjWAX1oZaWY4hFa/t2RhiNEb2S?=
 =?us-ascii?Q?y4fbj52AkGY1WPb+bzYZm7yjgK+U9RDLkilRLG7lcbSHcyNsO4gQwEMsp3Yj?=
 =?us-ascii?Q?uPdNbSIp7Z9n8LdWQxSwmpfoq9G3EO8+WL/KoiI+uRnwNPJ1PZx279wmvYOs?=
 =?us-ascii?Q?87tki4BBrISfqgZubBc/EtP46TXPNMcWQ73xP9D72Hn8RFnJDwUkU0YZ/GlW?=
 =?us-ascii?Q?nqywKS6o3UwJHo2iqsCL9yI+qZCLyu86jl3gdXsz5ZygTW3jG51yWb+jw8Yv?=
 =?us-ascii?Q?0ePJsDuMDltf7E4iN1Gsrx3B+hKqM01/NWYXVlKzF05QCHRHG1VpH+vy2imt?=
 =?us-ascii?Q?HtA8t9x5d+ds0d4uPLF7jCBfATYtkqAcJUf+1lmXrjYMIdnyg+YoBOeUlZ4e?=
 =?us-ascii?Q?/pXpknaxacQDOBRfii5eg5fkIAtAzZH6w9ODgr8xzJE+ziJU+cc344/M5aux?=
 =?us-ascii?Q?yscdrsSZMJzTiFAQ1nby96DWFFZM53NCggRJIX8BmS3Iv9wEeVGeUgCBOOiB?=
 =?us-ascii?Q?I4HV88j69JXMGq2fcAfAhXitMO1MOZeH/sNJG6cx2iwuTSiq8/OU7XTwdEUQ?=
 =?us-ascii?Q?USIraX2TTvtvqw7kXJhfun0F0KmSQMUiHRL9lZsBz7RO9J5xTL8GHQQ1P01n?=
 =?us-ascii?Q?4v7gQvmc6YGniPCSzXxTVqDRWVcVsZoB9/yghzM/z2BiFjO9Q8D6pZaJRJhk?=
 =?us-ascii?Q?pmRGgBjFRbFmTF5LBkfQiORAIG5DDrN+XWND4WyxaQ1KwFoQ2V9YnmMjujRw?=
 =?us-ascii?Q?we2QW3Brqf6ERmyfu8fuDf2fuwSrvdsiirj0dqkHkwiQ9OBrgz6H04yo9Mie?=
 =?us-ascii?Q?NcAzeRxIu49gBwqQt9rFgVYGdyUcyVLTRMRRJoFI13/8tcrHybs7txo74EWe?=
 =?us-ascii?Q?UMQFxPdY8w9kCXAyg5RC5x1bIJ9MsWIddAShvDJelCYt+2OBsapvH6cvDZp2?=
 =?us-ascii?Q?71aXGlsyCV298bccEOplRedMeWm2fj4VTecFFRQnbjMNsuG4A666NTWEMFYI?=
 =?us-ascii?Q?ZOeZyC5HPPBSblFy5IXop9f5IAPUh1r68h/77tHcnYFQP5LPDDIYaEmf9qEf?=
 =?us-ascii?Q?m7FHMYG9Wi4tkAyvBebnYzJuezj7nbosCyo/v4dYymWC5kLY+msOMpDzJ3sv?=
 =?us-ascii?Q?HREokn5Djs0sMAZJ/fDFCjXaCD5ph4cuhzhtSfmHWEp8UkBsJiSiVeT85tOC?=
 =?us-ascii?Q?9PH021xr48FEsgfJFr2DYX6qzDeDQT+HixI9WKWPJ0wBFEip6xjKePR+KRRZ?=
 =?us-ascii?Q?nF9Qph+fT0yCwPfWpxIgBAq6vkLbABkGeOHZiO6rxh+nANFg4T8BZE1tu+Xx?=
 =?us-ascii?Q?zC48nwZiNQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Gg8ME9TFYm4t2frkXN7zCx5WxJr5AC72GtNrTjrw1rZAsdnfhzxnmkqDnV94J0GuNezYEE44XKbCvgsqH/MSk03c6rnWpYaxJr9o/kn4iIM6+EyUT/PQTmkTXC2Vw+lg80bCrnZUJrh1fkKo5ba42pAYHt3Om49cJQQgOJoOoxS9/l4kGncu2R0aAD9jvLYLYwcrpvbOewNulPuYqBP4ZXpWZcSE6XHfyZVw1L03pMwlJqqMArOCiczKZRTMEnZqm2ffrvQCjkY6VjFrrz2AqVFhUi0NwkWhlFEsVPjIvtXNTd1lYYX8I2NFwagBQd89tD1GQiS8LHvJfL0vANJ8BA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB327953.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 074f8830-1ce3-4055-f6e2-08df545d3f57
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 12:25:58.0957
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ff32jQLaEFhRgPBIfYijoLLu9R5VAIRd8YEnxalM1mX9tPPXNey8GaZwTipf9+uxR1aKIWy3LDxHBVfWxIa0HCfKXXBftA0OLFxS7GIe4P8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4619
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Sakari Ailus <sakari.ailus@linux.intel.com>
> Sent: Friday, December 4, 2026 7:45 PM
> To: Yew, Chang Ching <chang.ching.yew@intel.com>
> Cc: Antti Laakso <antti.laakso@linux.intel.com>; Sapre, Sarang
> <sarang.sapre@intel.com>; Tripathi, Divyamani
> <divyamani.tripathi@intel.com>; Bajpai, Manik <manik.bajpai@intel.com>;
> linux-media@vger.kernel.org
> Subject: Re: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU=
8
>=20
> Hi Chang Ching,
>=20
> On Thu, Dec 03, 2026 at 01:44:04PM +0800, Yew, Chang Ching wrote:
> > Set the CSI-2 port count to three for IPU7.5 and IPU8 instead of four,
> > so the driver registers only the available CSI-2 ports.
> >
> > Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
>=20
> I'll add Fixes: and Cc: stable here, too.
>=20
> Can you either add quotes around your name or remove the comma in the
> future? At least b4 in Debian leaves just the tag there, removing everyth=
ing
> after semicolon.

Somehow checkpatch.pl cleared and did not flag the signed off. Will remove=
=20
comma in the future.=20

Thanks and best regards, Chang Ching

>=20
> > ---
> >  drivers/media/pci/intel/ipu6/ipu6.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/media/pci/intel/ipu6/ipu6.c
> > b/drivers/media/pci/intel/ipu6/ipu6.c
> > index 09e6d2a4e2a0..2e0b78fe6220 100644
> > --- a/drivers/media/pci/intel/ipu6/ipu6.c
> > +++ b/drivers/media/pci/intel/ipu6/ipu6.c
> > @@ -399,10 +399,13 @@ static void ipu6_internal_pdata_init(struct
> ipu6_device *isp)
> >  		isys_ipdata.csi2.nports =3D 4;
> >  	}
> >
> > +	if (IS_IPU7P5(isp))
> > +		isys_ipdata.csi2.nports =3D 3;
> > +
> >  	if (IS_IPU8(isp)) {
> >  		isys_ipdata.csi2.gpreg =3D IPU8_IS_IO_CSI2_GPREGS_BASE;
> >  		isys_ipdata.csi2.gpreg_stride =3D
> IPU8_IS_IO_CSI2_GPREGS_STRIDE;
> > -		isys_ipdata.csi2.nports =3D 4;
> > +		isys_ipdata.csi2.nports =3D 3;
> >  	}
> >  }
> >
>=20
> --
> Regards,
>=20
> Sakari Ailus
