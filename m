Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796551437;
	b=cwOT+pPHakQpclMmaQm/SYV27hsXnabpfgJy8ekis1UW7o5i1yP388oq/3Gb8DwocJro
	 NXhQwGMKOaWyqc8l91GBtz1t50g6B40LDp5jbzzNrudlc4M4crVMzyU9V3+mXJa67sY72
	 b30gczsRCWNaHKs5dAeSfiJj30G+V/nOhjJj38l5LN9StVYNJ9feBINDAnc9350wlO8C4
	 KretBlccsFXKW5nRV1rNYS9rLVl6u/mTLXVOdU729Y0NqUXYzvHMmNZ9J76aWf46EvR+X
	 hFEixbkL05V5uPQsBZRfUBnDd/53HlXmaG9o6XDRW2ljLTh5ZQz/LMqN5YOJAWYW2Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551437;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=s9DC2msMsBGBJtFmsHPC01JnCE0+ihBZjYTu12j/ras=;
	b=MJ95u1/AWG+9N9EHMtq5GKO97hkQppZAFdHbN8EqiYo5om6Huii4M2ihTgunHBG7yJTC
	 YJjycmLDdkt5g6HZhkXrV0HxxVIIMMCVoFUUwJpx5/RIpwuxEjGJXmr9de/J9wyYz8m83
	 +KtXFJ+x5NeM6F0PXp6Khc37k+hOriqChUWwRnLlu5Vtm4PUd/hLqEsSP5gXLUm3hYIcz
	 VLacFG5NCGjPQjcvAF/zPxA3z1ObMv1YSv17cXap1IJwMXiOtpM5INuPVWv64jGInVtwD
	 CkkAdpb+TePUo0i/JMCB2VClQ82Dc/pKcWLBwoS/2EvBYCbd3vsZs7IUxTr5BDTYHsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=doany.io;
	spf=pass smtp.mailfrom=doany.io;
	dkim=pass header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=spssdrzH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.112
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020112.outbound.protection.outlook.com [52.101.228.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BD6606A337
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 10:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BD6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=doany.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=doany.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=spssdrzH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQvAnRazD5aKx/M4NUuwuJ0kk+RtWpNGtpu8CKuAH/zv67MedaCQuhjQ6gHBgr0HM/vbw6nLpafzx0lVp5lXXBUlzAlJzraF8oBcX3WqHQa+KgIYVp4pzE5mvaLtCA5E4fQLTzMyBRTGhITZz3HINEFy433Q+b3tCC+dXV8VMezG/PTrj2ie1l1e1UYzIMoSkB1clN6JFQ48jS6bf0TFnPnf6PX35rs2swQ+BnRdXAvq2WZYf1vFOckv3/dzWr4wJH+k4iGTcQh/VOsPyIiFWArY1UyAfVJt0eaOb133YCtzsfWp813AJdEOcmAf91weSOU5z7wpDgXwachW0WcFEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s9DC2msMsBGBJtFmsHPC01JnCE0+ihBZjYTu12j/ras=;
 b=A78DILRZJN7mBZUJ6U4WizsnxSS8KTeGOzQp2iOKDr3noGXYuceCFZi2YlqDM7Qtb0R5G+G+3mXMvHcJ3OR1ggXd+jb1gutGe7jjLrsZleh3q9m5sDNr4Sapen3taEY9CqLzvaAblt7uFwyIA2D3wDbVX+q2+eL7VTXqvPEv8ZMTxPvj0KwJBPNGOzD+hzZuiasbTtSrifXi/BRz53qeLkw/JXnEbxvz6/JwaeKPxG4tDDwkJ2G0lB6IVSaVwJuUkeJUDrmu+eJnlQOz6kbY2VBnz/GvKkPNeRpJkc4uE3w/lHTvCNu5a4E7LzfK2hz52nJcvt9MRTVz5O8jLJT7Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=doany.io; dmarc=pass action=none header.from=doany.io;
 dkim=pass header.d=doany.io; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=doany.io; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s9DC2msMsBGBJtFmsHPC01JnCE0+ihBZjYTu12j/ras=;
 b=spssdrzHQrnrKu9WPlTnlcm430QwsGMNUL/tq2vOiK242CN/A78WA7Xf0D1PFGgPdOnHZrHzX9+7IZGj66fT1c90WVX0G6e860Q0BbFSRLtgL/3G+ZiNybYXdlT9dTyf/bVWV0vwb7/NTyrTSiHS+tY0MDGRTSGKkR7H2zCmcDD0G7vHSakQx9HqZiZBCU4Bkv2HUeUXnb1KTO9JXMOh5thQF+wrSABOg322fVg8cdWgmnqQIfgLNii7yuAX+JtXxbWS+ujV8anETIuP5M/DEoCz9+KfsZZ9DkFuTh4wY8bhVRouVFUi+4kWOp3vYuiJU2vYFxgwaXh/801tXUz8dw==
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com (2603:1096:400:18d::13)
 by TY7PR01MB17152.jpnprd01.prod.outlook.com (2603:1096:405:364::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 10:03:53 +0000
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362]) by TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 10:03:53 +0000
From: Ryuki Maruyama <info@doany.io>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, "tskd08@gmail.com" <tskd08@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>
Subject: Re: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Thread-Topic: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Thread-Index: AQHdcehRPQh8YU+E9kiZkPyWjytllbdP6swAgAADjwA=
Date: Sun, 6 Dec 2026 10:03:53 +0000
Message-ID: <20261206-isdbs3-rfc-reply1-8d41b7c2e9f3@doany.io>
References:
 <TYCPR01MB88506BC7FF73705F292AAE80A1712@TYCPR01MB8850.jpnprd01.prod.outlook.com>
 <20261206105104.58f73ce5@foz.lan>
In-Reply-To: <20261206105104.58f73ce5@foz.lan>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=doany.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB8850:EE_|TY7PR01MB17152:EE_
x-ms-office365-filtering-correlation-id: 3636126d-4de9-4c19-39c6-08df53803bbf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|38070700021|10067099003|56012099006|7055299009|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 nQVCEHGM+1tc2RlPRmdhyt7MmhehK4iOXk9PqH8EyZ8T+WENlyEhw1X79FTf4BJ2cjYQmBJ19M+rozmgy6VYHp9oGlNKCYiA3+sNXM6SZtE85szDxMs2nfjYfHEI1slvg7IqhKqz7BRAdcIRxfP9MHPMluUTR6U7Jwzco4TNKGpq/gJduz+2J6FZ01X0+YzFU3ayGid9oxE/yHIDajezkET1lQSw3G7gQMaBDl8Ay8jG00+Qdx3Woyd4RSQs7DybuYMRLSUNnYg4j96DWqHwO1qqSOZGC+hWWwBWfo90OsLiKvH0wl5x6UD6A20po6xG5QCPoTBDM5mK2+acmrDnPhyl34ZlnjL4jYk9UaxNsuldtbbjDhdHcU54OPWtgw0138+3d2Yw/4OGC7M0LC8MYUwLhaV/RXemKjMpQetIrBU4HDFzqt9FHlXhALEmSFmKAB6jhTAhjtoS3mYpc4CAdvcwx1AhOPev+rYYNnkJh9M6u9cUiG73wJF2Xk0j9VCcQwWXQvsH5LuSsvMBZkMT1oFdcIfVIzep/n2eDtIeZNyLIlHS9BvnHUdyeNw1MQk091RUUWWj5PhIQUiyIOVVDaVYdFX4vUR/fAEor+1pZb95gLAJG6nScJoLghYBaTnWOAKZAgSGglkyFtt3j/yOYngmdnbsAB745HHx5wqbfZQ1vftlN3poUCeHn9BLxDs2B3l92lGhRgpRzd1bjQJq6sBbSEhRA1LGw5orqrnE60e2nyKtQa/KArhxUTb1Yn54
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCPR01MB8850.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(7055299009)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cUVzTDNaOXVKU2JzMHNNa0JSeFNxMUplUkxIcHJGdHoxdUVCOE54a1lrdHAy?=
 =?utf-8?B?VDdqdXNkVWxsRmRJMkticUVHY1FFdXZTV0FlbFJNY1VqeWJKRUlNQTROdWll?=
 =?utf-8?B?elFPNDZ5a1pvM2hDTVF2Z0srVC84RlF3aElWQU9QMzc2bVk0RlVLSGhzVnQ2?=
 =?utf-8?B?NnRQSllWSjBxTlhmV2huVEwyTnBKa3pESWRJc2N4WTB2RG1OMlFKemo1Nlkw?=
 =?utf-8?B?enJCR0FISnRyeXpOcUNDeGphV2RzZ0FSUVpaUEpRWGpVc2VPYlJWTzVxRTFB?=
 =?utf-8?B?UktnQzZTUml1cE1nUGVDWFpuS1RXTlQwR3dyM3lLWGc1L09FU1BuK3F1NWdm?=
 =?utf-8?B?cW1waTNNRzdYeVlKZFh0ZXZ2MEJhUUVUdVg1cXZ3U1k5WGJHRU9iR3FXcmdi?=
 =?utf-8?B?R2JBemVPT21BamxsUWk0QVdXTG9YZzJOVVJLaVpDNzNBMWh2YS9mblJ6ZUpE?=
 =?utf-8?B?ZmRpK3dZbnZuVnJmN2YyTWxwdjRpQU5GRDIzOE5XZk1HbW1PMlQ5UDZCbjAv?=
 =?utf-8?B?T01mNklPa1d2UThIdlFITzcybVFTSTJta0JINkQ0ajYwSmx6ZldDOTRLcnJM?=
 =?utf-8?B?UTA0SWVwRGR5YmtYaUkrTVpnZGE4cStOckVQTS9XZ00yWEI2WmFMYUVkVUsy?=
 =?utf-8?B?ekdKTTQzM2ZQVEpyVEwrNjNuYnhnVzhxZW9yMURZQVdIMytUN0lubHk2d1pm?=
 =?utf-8?B?aVNmSFIxQWd5aUsrMmZvdEpXdGxEQ2haR0daRW1xQTg5Q0NBa0ZBNEsvZUg5?=
 =?utf-8?B?YklRenRNdWJFc3hvanZ2dXNOcFNxVXZzbGVnbVZ0aDVGVnIwSFdic3FYd1FU?=
 =?utf-8?B?NXZuVHd1QzBBd1hTcTFIS0VNYjhKU2laM1Z3MjZjM2dHL1k0VE5ScFlwZDg5?=
 =?utf-8?B?RmMvSWYwR0hQRm5ySjUrNWY1bVNWS2pHaFcvYmk3VjhjajlOM25BcVNJVjNG?=
 =?utf-8?B?NWRUR3FBOFBubUlESTlvc0NhZnk2TWc4aEYrdnIzUmFNWDRYR0R3NjRqaThO?=
 =?utf-8?B?bEJxempqSDNER1JSdTIvOEVNTXJCV25jUENQWG9IVHZ2c05rQjBnd295czVn?=
 =?utf-8?B?ZGY4VGo1SW5ZWVAzTW1Vd0Q1RnlFRHFUNFU2c2piTk5JRThwZzdKR2lpUmxD?=
 =?utf-8?B?NzA4eFNoYTQwRmJ2MnpQNFFaQVErRHlESTZMTnB2eGdmM1lRYXVGYnA0ZGtj?=
 =?utf-8?B?V1RnWnY1bXdQcG9WcU1pWXQySEJlRjU0VWlXQkQrWDZMTHd3dnlqZ093eWcy?=
 =?utf-8?B?T2FPekx2cXFMbkRBeExjUGRiUjZJdHh4c2YyaGZ5SUpOOWtuTFg1N3JpN0VW?=
 =?utf-8?B?SkVUanpXUUNSekJSbDM2WUx3OXMxWVFJRXVNeEYrRW15K1pIUzB5RHZTRUFK?=
 =?utf-8?B?cWMvZ0FaWkdXSW1DcWhpb2QwcnI0RTRXc2U1MDVLemc4dWlHOHp1WkxPd3F3?=
 =?utf-8?B?U3JNYmFhclh2cjRMamIxaTV6ZVlWQU1EQmFoOTFOeVp1RFpIQThvUFFzZnBF?=
 =?utf-8?B?Z2NYMkNHNUNGd29UMGU5d2hBVTVnTVk5aTN0N3RjZmFCRzlzRC9mRzFwMnda?=
 =?utf-8?B?WTg2R0tkNXVhVkoyY0s0TzEzNFozS0FIdlhLWmJaQS9ocHNIUnBsc0VXKy85?=
 =?utf-8?B?N0E3N20vbERPeEJCL2xtWCtxcUZHMU5NbDJDZG5Xa0RUM3I1bEV2UHUzWTFY?=
 =?utf-8?B?RWlDWmdKWmJlclRjbnFBT20wYXg3QW5EL0c3WkRiR2NCR3ovK29ZZk52d2ov?=
 =?utf-8?B?SGk5WFZwZWZvc2ZvUG1YNEppRE92RFdZMjdvdVV3RVlKVVUvbGp4R0o5cDcr?=
 =?utf-8?B?dEdNZU1EQXVuYldzR2UvdDluc0ZBa2pkMWtlaHBJUXRJUytLb0NsRm9DMzM5?=
 =?utf-8?B?S0M0a3FoSTJzZjllM0lpcFJ0OWtEbXlyejBRbmFyaUxLR081S2trU0lBNk8r?=
 =?utf-8?B?TlVKNVh4QXNNb1ZDVFZKbG5wSmt4bHhia2trYkZTcjkrSDhEdXpNNllFUXJj?=
 =?utf-8?B?bGMrbm5Ha0EzTjVWQ01RM2cvenNYQXNQRElxRmJLNzBqQjVESXZvcDlTSGsy?=
 =?utf-8?B?TnZIclpQbG12dFQ5T290UzE3ay9aeFk4N1Job3dPR0p5d3RsUjNQNXJxTDhl?=
 =?utf-8?B?TytDU1l2U1R6V1VMRkNmcW9ERC95Qy9JK2VIV3VTYjhKeU10NThINWN5d2lm?=
 =?utf-8?B?WjZ4bWc3SXFBS2dnU05iL2VKRzFNa2p3YkM5YWRaSld5NU1GakhDVnhBaUtt?=
 =?utf-8?B?YnpxRFFaZTgxNURkVEI5bG83Z3l2Y2RuTG4yWlVaL3MyYjBibEJKNktJbFhZ?=
 =?utf-8?Q?AYCVk3wLJ3VKVJMmO5?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0A01A4D95614B241B74DD2BF602400FF@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: doany.io
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB8850.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3636126d-4de9-4c19-39c6-08df53803bbf
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 10:03:53.2854
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 22ac977d-b140-4dc8-8150-90d645d3475b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: p2zdGrA4btrx0nm+EEPVpFeuWG3Os6SC25HnU0fMW1V883brGFWPgVbyGhz44Gb6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB17152

SGkgTWF1cm8sCgpUaGFua3MgZm9yIHRoZSByZXZpZXcuIEFuc3dlcnMgaW5saW5lOyBJIHRyaW1t
ZWQgdGhlIHBhcnRzIHdpdGhvdXQKcXVlc3Rpb25zLgoKT24gU3VuLCA2IERlYyAyMDI2IDEwOjUx
OjA0ICswMTAwCk1hdXJvIENhcnZhbGhvIENoZWhhYiA8bWNoZWhhYitodWF3ZWlAa2VybmVsLm9y
Zz4gd3JvdGU6Cj4gTWFrZXMgc2Vuc2UsIGJ1dCB2NGwtdXRpbHMgKGxpYmR2YnY1KSBhbHNvIG5l
ZWQgdXBkYXRlcy4KClllcywgdGhlIFJGQyBzZXJpZXMgd291bGQgaW5jbHVkZSB0aGUgbGliZHZi
djUgY2hhbmdlcy4KCj4+IC0gRFRWX1NZTUJPTF9SQVRFOiBJU0RCLVMzIGRvZXMgbm90IGZpeCB0
aGUgc3ltYm9sIHJhdGU7IHRoZSBjYWNoZQo+PiAgIGRlZmF1bHQgd291bGQgYmUgdGhlIGV4YW1w
bGUgcmF0ZSBvZiBBUklCIFNURC1CNDQgKDMzNzU2MTAwKSwKPj4gICBqdXN0IGFzIFNZU19JU0RC
UyBkZWZhdWx0cyB0byAyODg2MDAwMAo+Cj4gSG93IGlzIGl0IGNvbnRyb2xsZWQ/IHZpYSBiYW5k
d2lkdGg/CgpUaGUgYXBwbGljYXRpb24gc2V0cyBEVFZfU1lNQk9MX1JBVEUsIGFzIGZvciBEVkIt
UzIuIFRoZSBiYW5kd2lkdGgKaXMgZGVyaXZlZCBmcm9tIGl0LiBUaGUgY2FycmllcnMgaW4gSmFw
YW4gdXNlIHRoZSBleGFtcGxlIHJhdGUsIHdoaWNoCmlzIHdoeSBJIHByb3Bvc2VkIGl0IGFzIHRo
ZSBkZWZhdWx0LgoKPiBXZSBsaWtlbHkgbmVlZCBEVFZfUk9MTE9GRiB0byBhc3NvY2lhdGUgYmFu
ZHdpZHRoIGFuZCBzeW1ib2wgcmF0ZS4KCkFncmVlZC4gSVNEQi1TMyBhbHdheXMgdXNlcyBhIHJv
bGwtb2ZmIG9mIDAuMDMsIGFuZCB0aGVyZSBpcyBubwpST0xMT0ZGXyogdmFsdWUgZm9yIGl0LiBJ
IHdvdWxkIGFkZCBST0xMT0ZGXzMsIHVzZSBpdCBpbiB0aGUKYmFuZHdpZHRoIGNhbGN1bGF0aW9u
IGFuZCByZXBvcnQgaXQgdGhyb3VnaCBEVFZfUk9MTE9GRi4KCj4gSG1tLi4uIHdlIG5lZWQgdG8g
ZG91YmxlLWNoZWNrIGhvdyBleHBhbmRpbmcgbGF5ZXJbXSBjYW4gYmUgZG9uZQo+IHdpdGhvdXQg
YnJlYWtpbmcgYmFja3dhcmQtY29tcGF0aWJpbGl0eS4KClRoZSBwcm9wb3NhbCBkb2VzIG5vdCBl
eHBhbmQgbGF5ZXJbXS4gRFRWX01PRFVMQVRJT04gYW5kCkRUVl9JTk5FUl9GRUMgd291bGQgcmVw
b3J0IG9ubHkgdGhlIG1vZGUgdGhhdCBjYXJyaWVzIG1vc3Qgb2YgdGhlCnNlbGVjdGVkIHN0cmVh
bSwgYW5kIGxheWVyW10gd291bGQgbm90IGJlIHVzZWQgZm9yIFNZU19JU0RCUzMuCgo+IFdlIG5l
ZWQgYSBEVFYgcHJvcGVydHkgZm9yIHN0cmVhbSB0eXBlIChNUEVHLVRTLCBUTFYgb3IgQUxQIC0g
d2hlbgo+IHdlIGFkZCBBVFNDLzMgc3VwcG9ydCkuCgpBZ3JlZWQuIEEgcmVhZC1vbmx5IHByb3Bl
cnR5LCBzZXQgYnkgdGhlIGRyaXZlciBvbmNlIGl0IGlzIGxvY2tlZCwKd2l0aCB2YWx1ZXMgZm9y
IE1QRUctVFMgYW5kIFRMViwgYW5kIGxhdGVyIEFMUC4KCj4gSSBwcmVmZXIgdG8ga2VlcCB0aGUg
ZHZiIHN0cmVhbSBmaWx0ZXJpbmcgaW4ga2VybmVsLCBhcyBpdCByZWR1Y2VzIHRoZQo+IGFtb3Vu
dCBvZiBkYXRhIGNvcGllZCB0byB1c2Vyc3BhY2UuCgpTb21lIGJhY2tncm91bmQgb24gVExWIGZv
ciB0aGlzLiBUaGUgZGVtb2R1bGF0b3Igc2VsZWN0cyBvbmUgc3RyZWFtCm9mIHRoZSBjYXJyaWVy
IGJ5IERUVl9TVFJFQU1fSUQsIHNvIG9ubHkgb25lIFRTIG9yIFRMViBzdHJlYW0KcmVhY2hlcyB0
aGUgaG9zdC4gQSBUTFYgc3RyZWFtIChJVFUtUiBCVC4xODY5KSBpcyBhIHNlcXVlbmNlIG9mCnZh
cmlhYmxlLWxlbmd0aCBwYWNrZXRzLiBFYWNoIHBhY2tldCBzdGFydHMgd2l0aCB0aGUgc3luYyBi
eXRlIDB4N0YsCmEgcGFja2V0IHR5cGUgKElQdjQsIElQdjYsIGhlYWRlci1jb21wcmVzc2VkIElQ
LCB0cmFuc21pc3Npb24gY29udHJvbApzaWduYWwgb3IgbnVsbCkgYW5kIGEgMTYtYml0IGxlbmd0
aC4gVGhlIHNlcnZpY2VzIGluIGl0IGFyZSBJUCBmbG93cwooTU1UIG92ZXIgVURQKS4gQSBmaWx0
ZXIgaW5zaWRlIHRoZSBzdHJlYW0gd291bGQgc2VsZWN0IHBhY2tldHMgYnkKcGFja2V0IHR5cGUs
IGFuZCB0aGVuIGJ5IHRoZSBjb250ZXh0IElEIGZvciBoZWFkZXItY29tcHJlc3NlZCBJUCBvcgpi
eSB0aGUgSVAgYW5kIFVEUCBmaWVsZHMgZm9yIHBsYWluIElQdjQgYW5kIElQdjYgcGFja2V0cywg
bm90IGJ5ClBJRC4KClNvLCB0byBrZWVwIGZpbHRlcmluZyBpbiB0aGUga2VybmVsLCB3b3VsZCBh
IG5ldyBkZW11eCBmaWx0ZXIgdHlwZQp0aGF0IHNwbGl0cyB0aGUgc3RyZWFtIGludG8gVExWIHBh
Y2tldHMgYW5kIHNlbGVjdHMgdGhlbSBieSBwYWNrZXQKdHlwZSwgYW5kIHRoZW4gYnkgY29udGV4
dCBJRCBvciBJUC9VRFAgZmllbGRzLCBiZSB0aGUgZGlyZWN0aW9uIHlvdQpoYXZlIGluIG1pbmQ/
Cgo+IENhbiB5b3UgYXNrIGl0cyBhdXRob3JzIHRvIGV4dGVuZCBpdHMgbGljZW5zZSB0byBHUEwt
Mi4wPwo+Cj4gT24gYSBxdWljayBzZWFyY2gsIGl0IHNvdW5kcyB0aGF0IHRoZXJlIGlzIGEgZHJp
dmVyIGZvciBzdWNoIGhhcmR3YXJlCj4gdW5kZXIgR1BMdjI6Cj4gCWh0dHBzOi8vZ2l0aHViLmNv
bS9vdHlhMTI4L3RiczY4MTJfZHJ2L2Jsb2IvbWFzdGVyL0xJQ0VOU0UKClRoZSBMSUNFTlNFIGZp
bGUgdGhlcmUgaXMgR1BMLTIuMCwgYnV0IHRoZSBwZXItZmlsZSBub3RpY2VzIGRpZmZlcjoKCi0g
dGhlIHRic2VjcDMgYnJpZGdlIGZpbGVzIHNheSAidmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBv
ciAoYXQKICB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24iLCBleGNlcHQgdGJzZWNwMy1h
c2kuYywgd2hpY2ggaGFzCiAgbm8gbm90aWNlCi0gY3hkMjg1N2VyLmMgaXMgR1BMLTIuMC1vci1s
YXRlciAoaXRzIFNQRFggbGluZSBpcyBtaXNzcGVsbGVkIGFzCiAgIlNQWC1MaWNlbnNlLUlkZW50
aWZpZXIiIGFuZCB3b3VsZCBuZWVkIGZpeGluZykKLSBjeGQyODU3LmggYW5kIGN4ZDI4NTdfcHJp
di5oIGhhdmUgbm8gbm90aWNlCgpUaGUgYnJpZGdlIGNvZGUgY29tZXMgZnJvbSBUQlMncyBvd24g
b3V0LW9mLXRyZWUgdGJzZWNwMyBkcml2ZXIsCndoaWNoIGhhcyB0aGUgc2FtZSBHUEx2MyBub3Rp
Y2VzLiBJdHMgTU9EVUxFX0FVVEhPUiBpcyBMdWlzIEFsdmVzLApzbyBhIHJlbGljZW5zZSB3b3Vs
ZCBuZWVkIHRoZSByZXBvc2l0b3J5IGF1dGhvciwgTHVpcyBBbHZlcyBhbmQKVEJTLCBhZnRlciBj
aGVja2luZyB3aG8gZWxzZSBob2xkcyBjb3B5cmlnaHQuIEkgd2lsbCBhc2sgdGhlbSBhbmQKcmVw
b3J0IGJhY2suCgo+IFdlIGNhbiBkaXNjdXNzIHVzaW5nIGEgUkZDIHBhdGNoIHNlcmllcyBmb3Ig
dGhlIEFQSSwgYnV0IG1lcmdpbmcKPiB3aXRob3V0IGEgZHJpdmVyIGRvZXNuJ3Qgc291bmQgYSBn
b29kIGlkZWEuCgpVbmRlcnN0b29kLiBJIHdpbGwgaG9sZCB0aGUgdUFQSSB1bnRpbCB0aGVyZSBp
cyBhIGRyaXZlciB0byBnbyB3aXRoCml0LCBhbmQgc2VuZCB0aGUgUkZDIHNlcmllcyBvbmNlIHRo
ZSBsaWNlbnNlIHF1ZXN0aW9uIGlzIHNldHRsZWQuCgpUaGFua3MsClJ1awo=
