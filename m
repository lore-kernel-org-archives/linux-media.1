Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635515;
	b=ORNNPRRb3BQkq1AYuvJzYGSPI7oAtoMUGc7+oyz+bsjXXCjUInK2DO8cWAE27FrLTo1E
	 fFmmm1p6oUqStxXzyobCVExcsBJDVVfgJa8w1mi0npk56NzhYbsdcVByB1peQf1dEnHYB
	 3HP/JTXINgwe3ohmkBz2ruUJDYNDb380/fgyUXBTsJ/H7Yk6rovz+fSBXpKPCljOAYe2f
	 k68kqeUZGMO/AkHmyI4m4nXIMycJy0f9w1eeaSOQvd+dvwSfVqAaGCU6JB9ZRkHTnpUK7
	 A6oYvfywI6+JcFFNJBlETVRvJ89hi/FaRlJWZzSTzqhtpBNXC3uRjQR3lXlHxLHN2YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635515;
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
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=suMD/TZ6fRuNQWpzyjrOy2PzkTEiTbYAKTBoMShM7y0=;
	b=NSPQUWId5FtBWZyRSF1uk+j4D59CUOXeUB7h0PB22WeoQh6oX9zfu6IfINTB4LE7Jqg7
	 ZrEpT4LpAQgraDKI2bKXmRgjllptu2UnQ48gq7WBFvcfMAPoZW3K3M702plZ+06OA+Icj
	 FzTVaMsjOuB37e0CnTOMBvoudHl5fwqG1CoZ7y+boZUmzR9b2TJs1eW0s0JJ76gM8aCXY
	 WdEf7i0J+1+uzPBWvoxgy6urqmCjOgufg4RLguAKQoGR+neP5CyBbdVwgjFnMONbBGdVJ
	 cephaf10BpoDzl5+XbcrB+SytdMtKcSCIJ8tC4128okyxjLg4jrnhn5bERJEemx+QLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lPVIuA51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A627B606A68F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 09:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A627B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lPVIuA51
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796635514; x=1828171514;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=suMD/TZ6fRuNQWpzyjrOy2PzkTEiTbYAKTBoMShM7y0=;
  b=lPVIuA51Fq/OBHeV0Mt7DsxW/6IpJ54or94bYHC08x6GDU3ZhKp2HWPA
   UoUbhAirRAiUnvU/8pcYuZHiMsKWWUg/p+fbZGCnnWD7DpZ7IS1NryCBo
   McrGQ1s46kun4WNbwpC+8C5Jqjr167c3QVnKQj+OjONMiuMhbQFwS1xcq
   ffmu0afPQ/cyryOkw2uQ/uos57Cc23Cx7K1sTgTtWPShiAlaY4h+/hsdQ
   40X0mycvHWaGXTeLCdkFDJnPvkSAycLwuwtU41qaM0ss1zHAJ0dx0iN8j
   sZUr40WbJNwaorGg5KbpjmYzkIRKKm9+Miipvd3n+zTJFyPybaBvvVn8R
   Q==;
X-CSE-ConnectionGUID: 6XN7ynzUQt+I9bEcZL+l+A==
X-CSE-MsgGUID: FLJmc/caQB+DCw15jNxNsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5442808"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5442808"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:25:13 -0800
X-CSE-ConnectionGUID: Uy9L1p8JRea1yYjP52Y9IA==
X-CSE-MsgGUID: hRQ0Y1AKTDqvMdzhiAa3GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6119965"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:25:12 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:25:12 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 01:25:12 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:25:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K5VadnGnVbS9zLKu9KDa5LbieUXjctTPDpvEWbLAjB2FQemKHaYdcMKgZR2rkgVCQoSFzM8nY+dm6etGu6nt2BxBBVpLGx21UR94snNfc8lo58laNgdBcyIlJiBQZQKpxBV8DFkRj6yhiZRTOJAfV+t+5krxPebivrZ7lXY6aXCxrIIx8NULx936X+QDJQjUHziJDPMZYw6xfwJ5DZXMOgVHjnDv2zjY0KKGnE0bOpv/oDImSZzPGIiwFAFg0AFq/04p6C6zAKIsrKltAvHhbie0xFmieKH3BhxMbbpG4h1392yspKIzBfoUK9yUfgK4NigsKl1CIcNiGiyCIH4URg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=suMD/TZ6fRuNQWpzyjrOy2PzkTEiTbYAKTBoMShM7y0=;
 b=EfBmYNnmP7+IOEAyMHg2y0bcIzNua/JrV5PsIc2NgUN2m8umieoJIQ2Prz4OT2gVG9wSEYAtAlnGWrIqRkbSHe+DcP4AY5g7WHifENvqa+vp0PAIWr73Ilm87swjLFHsUKgQ/nHwyj3BLNcqC9pMOcSiYmoxjhXbUCsQLnDkwik9X2k8XvQ/7ki1GKOMUakt1gLph9WVlfyGaYUiTnCrloJCH6uuzb2hDk8lRHMaFq461safTSxKIgnHhtYa3V+3hD1V+9bWnmeGwz+T7YJ0GzCkwV0eANHay8i+IOYNDsiShlDeKm5p3vY0QdMuewMN87PG8lZ0VAF3gFvjTXI6hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVXPR11MB9707.namprd11.prod.outlook.com (2603:10b6:408:386::12)
 by DM4PR11MB6191.namprd11.prod.outlook.com (2603:10b6:8:ac::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:25:09 +0000
Received: from LVXPR11MB9707.namprd11.prod.outlook.com
 ([fe80::cbb7:bb9c:b139:ebeb]) by LVXPR11MB9707.namprd11.prod.outlook.com
 ([fe80::cbb7:bb9c:b139:ebeb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:25:08 +0000
From: "Sodhi, Vunny" <vunny.sodhi@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"dave.stevenson@raspberrypi.com" <dave.stevenson@raspberrypi.com>
Subject: RE: [PATCH v5 2/2] media: i2c: add isx031 sensor driver
Thread-Topic: [PATCH v5 2/2] media: i2c: add isx031 sensor driver
Thread-Index: AQHdgw8pFYVTgJEQz0S0eVn+xZpQW7dMD1iQgACVwQCABK3nYA==
Date: Mon, 7 Dec 2026 09:25:08 +0000
Message-ID: <LVXPR11MB9707684211F639B9BD4D9A48E2572@LVXPR11MB9707.namprd11.prod.outlook.com>
References: <20261203052944.1059314-3-vunny.sodhi@intel.com>
 <axFBGGekQMq2h_te@kekkonen.localdomain>
 <LVXPR11MB9707D17CDCEEB63A087D757FE24A2@LVXPR11MB9707.namprd11.prod.outlook.com>
 <axKOGEqQ8lI9of16@kekkonen.localdomain>
In-Reply-To: <axKOGEqQ8lI9of16@kekkonen.localdomain>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVXPR11MB9707:EE_|DM4PR11MB6191:EE_
x-ms-office365-filtering-correlation-id: 3a0bf6cf-c5fc-49b0-c488-08df5443fc74
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|10070799003|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|11063799006|4143699003;
x-microsoft-antispam-message-info: tGR4GA7orWtwP7TS+39+KxrhYEOv+4BZorfCjr+62UmgEGJTZy29f+fVijcStCvjkc8/dcNU2t8UA8+36z0MmnY8VOxfvtj4AIjFaCUOoHB8LDUXkE1nWA/flowYtFz8JhrscVWkIjnK1k49Q55kzhWUBh9lai/GVRX+Fj1TE+o6BTYj97ODFKEk7v1HjHzXXalWCVjQu70TS0oraB6plDLhcpZobeZb7MFi3Nc0LlgomJ5NlI78ODJcG0yY/FOYBkSvF6bxLCn3V/se8L9CRlwVe2tzTllKJs9Jlr3pvIGONRXspSNSUVuAd03o4hbVMRc3zml97PKuihhDFsTy7nGFBq5xzpimG6GYf0UmgNeBLT6Bz4evz7NdHFnA+MNsiV07SCD5yjGX7Z4n1LHfbpLfUjpsMCslt1qGtaCjhqqRhC4oGw7p/HnX8SNne28/UVMEPRzRZ79us9t02CiU8+957CHS80W3p699gxT0WQFd6/zeljUkwUKt/ttWaCIp9yYKZ2bJ0q5i9b0VcWUIZcpZDAn1niGHeGHY423bmalscnWKxku81hRj9xVFSIpvR3xWTYooCF5JUuN78LAizSRbxFr7hSUyXn7tSHXR9jA91Y13vNPum7nYwWinE++p4Jj0+ygwjFiP5dsc5nHAux8N5Ju2NaQwPcAnXkiecGNqj+GCekUjPwYoSCRxpU0Yj7HI7dfVLJD3R0XhlVPPkoNvOIVFYdAhL6E4z35i6Yc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR11MB9707.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?I0V2aVzEpHHgh5Y60IT0LgmanGzweYvH8/yU9SuX/beIsMc0dIclOGZMH1RS?=
 =?us-ascii?Q?XT6XSCxKOdNgcgO/qFe7er+ynEnhgML5NtWxNBymAMqnLnMwRo6K0yQd7zqd?=
 =?us-ascii?Q?owZInzKdYlUGhOis6tKZgXS2Y2fB9w6LZ7FwyKH3rzPoTqW6XQ+WeG6bgO6i?=
 =?us-ascii?Q?RIyiEWIRXN2qzQnRdK8iiH7XYZcBxTQPiCdfSGqnKC4ji6vXKdghfVXerH/X?=
 =?us-ascii?Q?VDLc008JB9L1YsUs2cfocpTzCTQb0eqNcvyucD9avTqjGEjoYpIDmRr0QbRb?=
 =?us-ascii?Q?TfuE8hJRf0NHXLGRFfvFFQmC5NSe2kMEyI3qp10E4uAyeKDlCqd6t1Ch8lv1?=
 =?us-ascii?Q?zkMYcfxCdRaAzAgv/RtaMTUTuc6sh6SgbMM+/tep2zgQDmg7v5MQuJOy68hk?=
 =?us-ascii?Q?sTMrn8gb4cesAap1v24zXpTHyef3//Cvr+dhBKDrq+BKVj23u47Y8JHRiaCY?=
 =?us-ascii?Q?ncMLIl0nHeXPCQh/h9Psm6EgpzJqcxgAFOW0pzRC0OhrBjslJgKVgeuCvJq7?=
 =?us-ascii?Q?TBF1w8XlTG5w/glFaud/aNDh3mc+y0ZcQwi+kZJuOf0U/8RFdeIMUUEDQw9L?=
 =?us-ascii?Q?IvqeSVndPpop/dNQK/ylSZRLpHQWfxVLql7MQe7cwil4PCimiYsb5Wv1DEOQ?=
 =?us-ascii?Q?4Bc5hY2ixd5OaMcuIn9k3/76PSSTaIrnDvfd3/3m7W5bMo9qAwlVPEb3evIx?=
 =?us-ascii?Q?Yzwnbfn7/bLYKdOlck3xRr5AGvqMY0H5k5wYIYUEb7gnOHj078M1PTTh0Kh9?=
 =?us-ascii?Q?P5nbpA4pUY+ezmIYTqJHp7Pt8CfUqjbF42FLADA7SM4W2NCstot352lDRgwa?=
 =?us-ascii?Q?EnsiK/pmOwduD0FzImWzcux54gStCHtPXg5EtGE3C03v9xcSa12/qlKk4Ayn?=
 =?us-ascii?Q?d9xSzdvHY6YUDKI9Ol0mzxa1k4FV3pg9FIxboCf3NVlMI0cYknzNpz7iWc02?=
 =?us-ascii?Q?gFsq557eks8qijLloKX3AriDMrbwuTGCOeD5YjzTICjsSnzXQqO0yKzl2dm8?=
 =?us-ascii?Q?+UNuizbHQEM1NwZBwkS17741tb/aqB31ctkYocsWHTr5V0Ovh0kB5SJb/jzU?=
 =?us-ascii?Q?BkV5VMPjL02m73nBOpTkP/VUHasmgSH2r2VkgaESBtHZoOWAOHVXuwjCT3WC?=
 =?us-ascii?Q?GDADghGCS1TWxZdfrz8hslR47Z7Qr5bG8kOF0hIuygthVTbFGp6rNbUCkQzU?=
 =?us-ascii?Q?RvZWrFzA+ODkVHUCnRk/+ViX72zsxjybYfAPzO88+IVEvlNFVsfUsxc2b2Ti?=
 =?us-ascii?Q?4sC3+eHgnhtW1vsvE+nUgf6jyi9gmoDxXRbpSY8bghPRTT5VJaVWvL4znoIT?=
 =?us-ascii?Q?vsU9KRZBKWu+NAK1MVC5+UO1h30KfjbEAeqQW5pPJ2CxF6T4br6sLxNrotWn?=
 =?us-ascii?Q?LXNvkG1hEH+NZCdWnVKKVRMyPkWTnWf1ySITFcm55qBRuoS8HNqVl4sPV4qy?=
 =?us-ascii?Q?TewxnhXKVPMtCUSevEIfiLDpG5vvz/RcfFPTw9TnGWLvRrevm18Cig/BhnV6?=
 =?us-ascii?Q?az5Vw/fLCQh3JP+aep04cDhxxxmrX9FfnSXc+3vtTSzyMSjFmD8H7LJQMnJ7?=
 =?us-ascii?Q?dYnxn+vMyL99p6UVxXd7nSbNAkNTt36DybQf2YMcSbfEtIML/9QSAcZbMpb4?=
 =?us-ascii?Q?dNiv/20HKRZ1Y/OyWpIS4+KYNfCdI6+50kZxP9Z9QTk1zP4ru2o9I2upvdcb?=
 =?us-ascii?Q?dqVxIgsyElQCq2d8ZJUn5LDFoq22PZq+kJHnQP/sXe2PIrrLj8cSK0+me0Dv?=
 =?us-ascii?Q?cwzIG1iiq7pWk+zfr9eVb2Cwt0RL+48qy1vkc6xG2LwSeEmWPkToo2g14nhv?=
x-ms-exchange-antispam-messagedata-1: aHSrQwfMd2pocg==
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
X-Exchange-RoutingPolicyChecked: Fb8eTBIX5MAC5QcgJjVqlB5izRaTDYUBliKPXuSZwBrLT9Yh7uVQqvaZUQuaRBGoDaL1QWEQQirA9HvejmOZWaTn8b79WfbryKAkiG8K9mnjBVmch/tN1/92gc7e1FKEYCevqklWKAviwz67rQF5JD4Z3UFkbGa6WNG0NmYVmPvR/a/Rf1ZZ0ygbTG3gUwqnLlsm66qJa/U9bLPa27DkqvFd0y1fMDEMDBxKDCj1fpDg9rLeo9mEUo6zl2lvlJUgXxTdB29/v1IhVkXwQ6rKgL39l1oiLjFgGFB28nChfYShXXzhvOHOi/jTNMYd/qow5tn0n6Gjme85Hi9QR/C2gg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVXPR11MB9707.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a0bf6cf-c5fc-49b0-c488-08df5443fc74
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:25:08.4830
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HnsUKHMDZAy6OSQLQhhsOc+CHyh6u+148E7TZ0CiNhF5po6YB38DwjwIbp56WVaG2ID87PtQ0Mg5QrdpZnJ/RA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6191
X-OriginatorOrg: intel.com

Hi Sakari,

> From: Sakari Ailus <sakari.ailus@linux.intel.com>
> Sent: Friday, 4 December, 2026 5:56 PM
> To: Sodhi, Vunny <vunny.sodhi@intel.com>
> Cc: linux-media@vger.kernel.org; dave.stevenson@raspberrypi.com
> Subject: Re: [PATCH v5 2/2] media: i2c: add isx031 sensor driver
>=20
> Hi Vunny,
>=20
> On Fri, Dec 04, 2026 at 05:10:39AM +0000, Sodhi, Vunny wrote:
> > > > +static int isx031_resume(struct device *dev) {
> > > > +	struct i2c_client *client =3D to_i2c_client(dev);
> > > > +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> > > > +	struct isx031 *isx031 =3D to_isx031(sd);
> > > > +	int ret;
> > > > +
> > > > +	ret =3D isx031_power_on(isx031);
> > > > +	if (ret)
> > > > +		return ret;
> > > > +
> > > > +	return cci_multi_reg_write(isx031->regmap, isx031_init_reg,
> > > > +				   ARRAY_SIZE(isx031_init_reg), NULL);
> > >
> > > Are there cases where the init register sequence doesn't need to be
> > > written to the sensor?
> > >
> >
> > Yes. On boards with no reset GPIO.
> > With a reset GPIO the registers are cleared on every power off, so the
> > sequence is always needed.
> > Without a reset GPIO, a runtime suspend only puts the sensor into
> > standby, so rewriting is likely redundant. However, the
>=20
> That's not quite true. When the device is in RPM_SUSPENDED state, it is p=
robably
> powered off -- whether there's a reset GPIO or not.
>=20
> Btw. someone said the reset framework should also work on ACPI but I have=
n't
> tested it. We probably should make it work on ACPI if it doesn't but that=
's out of
> scope of this I think.
>=20

Ack, reset using ACPI can be taken up later in another series.

> --
> Regards,
>=20
> Sakari Ailus


Best Regards
Vunny
