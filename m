Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211489;
	b=c8X5fUrpVilSkYAlQnHh3CccnFTmxMdNUyBKbLllQGp7pvqkM7TKiYl9dPuIT/1fdDRm
	 YWdqFP+4Yt72adp+1OfxszbhduYGfp0qxjMTmARs0DDXdiN7TnBd5Iv/RlLJ/uFmC3F0n
	 VzqB1Ywcn/I/BlEnCTnsg1oRFV777nqAsH3g/PWo9Bd3wk1Gv8Rs4cMmqxsTSuG1SaN7D
	 rnE2MJyW/6w5l56E7afLIC5DVqfHQj8PpeitE9tlejMfETkR92/GCiUvoBEGRPPIqFNo0
	 WGd3+Qra4/eNDZqxvGICyhrvjzq0miB41ybP2dkHuVW9XLKVQS3uEph9AnRdW+J6UwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211489;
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
	bh=rvVzT044hVFfPRIzkfUlvvDJNcPBaYpo/tMyU5R4kP4=;
	b=Zyfnx3XtxA95lE9nnRtogVnzhCESbkLZBfekisl1xY5KsaB9bi5A7eqBmOZjrvYmj06S
	 y8e8UM+pdKdQWCuFhzOaNsbotaPTyElvevGTQ0i+L9AjRQCQWGRUgKjFZifDjOGYUf0yF
	 z7f7aeJ4QRRob1dfa1QJBobMXMu8o8FDMKlUQCPSWq63NoGImmpfG5417PfLardybNv4h
	 IJvxOmpQiL72xcBdyx7vhXOihfQqRaKcc+TZVj3LDF+d75ZXw9uTZAgwnnkzMnxV+JWrh
	 i04mwZ60KkmQhz12n6jErBpqycPT5d7D5SozfQBtukFkCyACaALdHGpOWoE9Sf1KrPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6IPMVvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5192606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6IPMVvb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211489; x=1827747489;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=rvVzT044hVFfPRIzkfUlvvDJNcPBaYpo/tMyU5R4kP4=;
  b=m6IPMVvbMXiT/BaDadxaPkKOaa1k/b4iL2DA5xjp3mTZdfw4nWSGM3sI
   xnwPdwWfUyh0NgaECrdUiZaRUeHOnsjd0mvzpF97Jr7DJTVwnjegRAu/d
   DyQlYs9ZRGNBaS/Q6/6u1IIM5v3ua4pSkjXx0lkioDYqHA691Ejvigp6M
   wy9SX6KfpX/UxlQ9oHrG/y+mAGFNbQps/hgk8dVRrDJnRGOOOymuJ9Zc0
   MvZA1wWf1A6YT4MYvclhAEwA6RDl/i/AOdUxn80Tuz9cYRiFOid5TC2Ht
   QEcZjZYY/3aZ4RX1LPRkUD22elwo3XtLYtiNOoauRwH5GrAc+tshAggb5
   g==;
X-CSE-ConnectionGUID: 1iYVpBwBRnqir81Wt2htIw==
X-CSE-MsgGUID: Sz8799C8Qle7GGrbsGpg1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5135146"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5135146"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:37:27 -0800
X-CSE-ConnectionGUID: 4yefOjjWRFOC4udManpicQ==
X-CSE-MsgGUID: JZOf6W8tSr2meiH5/B69tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13360695"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:37:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 03:37:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 03:37:26 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.31)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 03:37:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yhgll5/oWSSGZYRxO+J7IaTwD5s0jsGp5dsbWRBlSGyxUY84rSMr5IRnPY+zSwH0mhxkh9NtWopllUeOqoedofnAK7nbukZrEJqBJM+AUOoh0Tcu4SSqDKKFg/vFLJ+C/J2RBLTlVrZqBW2LaegYWUTrtU216T5aqHRGK/1bbeKgaYtzMYJqtVfd8yucI8TnJ7ubBnrP8mHaqcL+h8P627BH5NWzIi2FhUW0W4Mf4kK47x/cSqguhG0G6VndHmxUPqs/tSBaQpo6e5vVdqgnDmAr2uYT3S62PjgJANetPx2QEu2QjgljBddcxYRZfJqKX6vhkCYotXfAahdehc/WyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rvVzT044hVFfPRIzkfUlvvDJNcPBaYpo/tMyU5R4kP4=;
 b=S4r/2EkCVcSMGNDyk97CBnEFRWZ94sxeQSTr2DzHPIiuz3gDvvXUek1TseYOjUCy/vpAqQx5BND5QmD1PiO8GSFYIE702EQEIc9df+T06RzbWGBgWup+8RkKq2nVvc3ggaFcVCj6QvgTyxEe67GH/GoUI7aZm5mUoLMm4RNUUNYUKJvDOaAFrU+wOuneQB6Qzl5ErFb28b1vH2fDRM/BD/x5c1Ajplsc77RGJDHI/q6QsHxaDo+Uy1t0JNCdaW3Sj6R0fZteUW92qgWG3pr79soHKjmd/FbznFMt55Jen8WispTdDPUQDtTvFdr7PHZKI7qkRuW4oDfcyOpLIRp/wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DSVPR11MB9694.namprd11.prod.outlook.com (2603:10b6:8:34d::18)
 by SJ0PR11MB4944.namprd11.prod.outlook.com (2603:10b6:a03:2ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:37:24 +0000
Received: from DSVPR11MB9694.namprd11.prod.outlook.com
 ([fe80::2623:8832:a697:1a7b]) by DSVPR11MB9694.namprd11.prod.outlook.com
 ([fe80::2623:8832:a697:1a7b%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:37:23 +0000
From: "Sodhi, Vunny" <vunny.sodhi@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, "Yew, Chang
 Ching" <chang.ching.yew@intel.com>, "Pan, Kris" <kris.pan@intel.com>
Subject: RE: [PATCH 0/2] media: i2c: maxim-serdes: fix format and status
 handling
Thread-Topic: [PATCH 0/2] media: i2c: maxim-serdes: fix format and status
 handling
Thread-Index: AQHdghCZMGUSFp1znUax3LG2iuBodbdJlKqAgAAGKYA=
Date: Wed, 2 Dec 2026 11:37:23 +0000
Message-ID: <DSVPR11MB9694BDFAD961C15A6F3AC0EAE24C2@DSVPR11MB9694.namprd11.prod.outlook.com>
References: <20261202015806.3283319-1-vunny.sodhi@intel.com>
 <aw_6ZQexv5fhgGFn@kekkonen.localdomain>
In-Reply-To: <aw_6ZQexv5fhgGFn@kekkonen.localdomain>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR11MB9694:EE_|SJ0PR11MB4944:EE_
x-ms-office365-filtering-correlation-id: 9f78f2cb-9b8b-4af8-cab9-08df5068a223
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|22082099003|38070700021|56012099006|261026140227099003|261028144727099003|10067099003|261026121527099003|261022105027099003|11063799006|18002099003|4143699003;
x-microsoft-antispam-message-info: NLxd9SbTJRT4pm8aDI2nz1Aq1f9EJEG8FPP3/PXKVsIJ9eo9xxGZjRCLefffiBXpugTXHWo1yOiQKFCJEEH1iM5BJYyrdVtt7Y5xjF04eRvzyI/Kmk/SlymENcnnW0srk7WwZJKi2sEidP8/OvS3CJIFqtY9UVeNXq23Pbi3mxBC3e+ap1amXuwToUrbcWJ85uqZ6W1F2jY229zcNEVeH54DePbQJ5RXcqcnKYmb+TXbfOiAYWC6VkARwS7um7btswhD7Zzj6NcgAxTewi+MFvUjO/MR6xvhsgtNcQziC5l0UTvLP/KESNgoIqTZBwNH3J//ckNwz0iujUTX9Ee8JEmjOBg+5axjZQSunu9uja/8KBJUyALFfSnKR6yHC2HKVhnS+141ylbp4AFcRrPYnZiVR052Z7RASxMM5mmS5oXth/xSCvZBGUFdwDlFZ3nxKd0ItXmHdoFLiQ6V3pHNgBVhverEdodpjlj0WSmi0uiS7ny668CbrbRNKG1WfiLQr+V5rE0cw5SpNTLQSgD0gnRxzQNphBDPnJfGzdox4iVUnT7/Rb1jQpMb7G+Pre1oaeGqUfUaKZhOhuASSQLOyCMTDEh+AKbkbZa4uh4yydMXt6KuBDkmYVqUCXZvPkUW3KHL5Sbb6pr40xTzB8Jff9/6XOWpgHnyCskZTUSpW2W6fvxz/vbXi8hH9JtNjKC94Ppu+hiERTP2/hmeow6ApegMWOUP7h2hX46eY/iA1/c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR11MB9694.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(22082099003)(38070700021)(56012099006)(261026140227099003)(261028144727099003)(10067099003)(261026121527099003)(261022105027099003)(11063799006)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?EWzCjwu9ycq5vcDxs9dSsJxnblPJ8Eq0j7mXUiNTZhka7i1r5RybTtN+OHBv?=
 =?us-ascii?Q?/54SbOQ3DOxeA7nt0vU3hCf2mezf6wkYPxiMrWW2BP1o7N6QG/kVSStBFBVe?=
 =?us-ascii?Q?NX5kR+BtOwOLiL+rzfLXuHk/71dM9I/ea69K45epJ+6CNQUcqWI3mOdMQKaG?=
 =?us-ascii?Q?F51GJ7yX8r9oxwllWUG1o4yJfSZ4ZaVbhpGrBM+nbApp8HMKmRTGJdy1ATvR?=
 =?us-ascii?Q?iHLsQwWH+B0bvkARGQWB8Z/c1ncsF+D+U7Ul0tVv66cgufqOOgWo33bvjGuo?=
 =?us-ascii?Q?E+5CRbL7Azajmv0mVVVsYMs6NCxkTODilsr6GexVNMr9Iwl9NCFgcY+n2o94?=
 =?us-ascii?Q?A9kMAX+3EDSmZMboswtmqubzPoF7HZ5vzxK1lCQqT3zUIyLLCvnbuz0k0/DQ?=
 =?us-ascii?Q?hfNMz2os6USxRq24hqhQKceDJSn4VixQrjjeJQR7oYucWNKMK7vR4rbRzWhN?=
 =?us-ascii?Q?hO+P6dd8qiGRs5dpwtg55P0OrhwXhMnSirRyMnpPgGejQ0JL1gh2+tUqEUse?=
 =?us-ascii?Q?ABdZ10tEprZu+JE0fMfbgOHuALZOUtR5F5CUBMF4YD4tNxgOkK5nyeojvraX?=
 =?us-ascii?Q?l6QPqK8uOfYu3U4fO+DzZIMKWeyKKy7A5JezOHdkazIV/jUKg5nsyxbBWBRY?=
 =?us-ascii?Q?sIEhNu26/RSyzqxQhIRVBAl1WtRrKQGBCoYCzu/U74QzQur71hUvfEhyyUe5?=
 =?us-ascii?Q?E52wX5H+8nepNE2eo0zT2uqpY9h0DnO29O35NHfIwSlRaepJewS37IQE6f+k?=
 =?us-ascii?Q?BIE8pvskb2CEQwHEGCZPrLRDF32YLQ5C1UGCHo6NTdkW96jFMbfJzzSaX61g?=
 =?us-ascii?Q?LON6d70l4iSWZXEkVsFhZ1Y9V5VqTiHT3ppijM9vc26ilbXMAjgeeRCH48w8?=
 =?us-ascii?Q?NhKMgzh7stta+Izy5cdyH0oXEiX3gpbgt+5sG7iNcScQ89leq1b3QYo9g9kg?=
 =?us-ascii?Q?5Hg7ME1C4CtmVdbZ/7kU+5qlyrjjVrMvbekHX0tKeX9Zh+NKWT2CXJOxQCKB?=
 =?us-ascii?Q?ir5avAwDpHnwf8ghDYIV/C97aumC/1++/8jrz4Y0dIwdwcBNwvDHXZNytflY?=
 =?us-ascii?Q?APhOT+gTRqQIGoY1F7CZ1Gle9N3+PwrWH/DqHy5T4kFBeO230N0SQHMY5lKj?=
 =?us-ascii?Q?Z4CWq2H9ynkUEIFJ9mxI2UN0845837V0zfjrlJ/Pzp/8dV0fRJ9UVQ1KQqCA?=
 =?us-ascii?Q?KaX+kAVqmEU0FZIBj2e3KYPn89LizFErDqldtzDf649BE/Yn2ARZNPSG382V?=
 =?us-ascii?Q?+DM3LCEWZ38yFXP2/xrPpjP6mKdEng0fIdKH8mrko658+Sin86g9KmZKejfG?=
 =?us-ascii?Q?J+yzKBU6kVQyR7Y2WONQbpeSNr8RYo9oCb5c5d2cfv9c9G9l2S2NTRKOoyIq?=
 =?us-ascii?Q?VZEeY5ezSVkRXJXGHeJGbBpRo0JsF3GBwbIe/WECkpw32xgGpJK9l1PSchwj?=
 =?us-ascii?Q?TCyODlb3h0P5E3UD7yfClOMelPak/TMp0ATwpkGk5Xiz22Olb84GAuP+f06a?=
 =?us-ascii?Q?l3/au6ASVkW7Hug85g4P/9JElqVQ7mWfuD2LQlUA8FCA/CotS1VUQmFutuS9?=
 =?us-ascii?Q?1oL0INc0ozQnqnEjuMLC2x01LB4KqcHA9YVFWEaoFdemeggWzy814CMPL9u/?=
 =?us-ascii?Q?WabpEYe3sBSyKrdyq322OxS7+l03UQNlQ31VUhNXQ66WcMNsnR70RKNlFpfi?=
 =?us-ascii?Q?uKddbLCM9jda8Rqk20jQ0Y9wWRBV9PKkyKVDWOayaE539eC60w0Z4GKSXeFE?=
 =?us-ascii?Q?dqIdGqt9/bBPxoVIKLRELJekH+nHqiOGQBJKAgxXAq3Wqho9OlEN?=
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
X-Exchange-RoutingPolicyChecked: KV4QXj7xtO3/pVDG7uED5hucp/+L14LR3oP26+1fTNQ3Bb9ZBz6MJUnPDRmjfX2iVbXS5wOasxvgx9NooJJ4CkScyRUeXbIA8FT6BUy/HdqdICkMraeCDIrWrcUYhAsv/VOOdI5MUHYVJI8eAEwOwudm+2R4bWaY9ZKsvcN3JY614nTAKbplEGEWQNQsrOeahuilVYwW25BnhEDY+Hh476PysagDDBQ/gTzYP/PiM3+18oPHn+3+UsvLYwSrN5XKOg/3Uni/O6FG8tHZv822IiIXAV6Pv3L5PtVULIX/ySRg4NhcKIRahEt7Vq4dxguSytyMwRbva9CbTnLvj0pHlQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DSVPR11MB9694.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f78f2cb-9b8b-4af8-cab9-08df5068a223
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:37:23.6458
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bflnGSf7M08NVRtFq7ZgV7IHQ53KHS65UCO6OwMlYueELdZPvWFzsINQrXEByf7t0S8UvhAc1UxvBs9ngYR1Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4944
X-OriginatorOrg: intel.com

Hi Sakari,

> From: Sakari Ailus <sakari.ailus@linux.intel.com>
> Sent: Wednesday, 2 December, 2026 7:01 PM
> To: Sodhi, Vunny <vunny.sodhi@intel.com>
> Cc: linux-media@vger.kernel.org; Yew, Chang Ching
> <chang.ching.yew@intel.com>; Pan, Kris <kris.pan@intel.com>
> Subject: Re: [PATCH 0/2] media: i2c: maxim-serdes: fix format and status =
handling
>=20
> Hi Vunny,
>=20
> On Wed, Dec 02, 2026 at 09:58:03AM +0800, vunny.sodhi@intel.com wrote:
> > From: "Sodhi, Vunny" <vunny.sodhi@intel.com>
> >
> > This series fixes two issues in the Maxim serializer/deserializer
> > drivers:
> >
> > - Correct the MAX9296A video pipe status register offset.
> > - Resolve V4L2_FIELD_ANY in set_fmt.
>=20
> Could you resend this, cc'ing Cosmin Tanislav <cosmin.tanislav@analog.com=
>?
>=20
> The subject prefix should then begin with "[RESEND PATCH".
>=20

Done.

> --
> Regards,
>=20
> Sakari Ailus

Best Regards
Vunny
