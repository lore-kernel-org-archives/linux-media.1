Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785332;
	b=Pvjldmw6aFUZjOlksiP+v5sEtWdpoIK7de+a6yGXI8VRnCl3sIsgL+jhzAVNRo01sesi
	 8IcdFb5qt6bhWKVDd7WUQqRG8Ir49s94WEzHFOpYqrLbYnXQCHsjo8XwgglCZiSRXem/4
	 S1Pg8LuScxSvwJ+5exdOG+ZyhzcTY7ZnSds2B0YmsUxivyc1aigDuwcv3p79a28hKY6NR
	 RR/aAABMdBBmmqS4Ulkf/6almr8yWmceQC807z6RlMe5aifpgOHqQa1QD3cAX/apfzK+o
	 W4pxJ3VGDMvxrb9AonTV7FSU917a6JxF8HfqrCPMdvi8sS5QNXwItsiXHlkSpPjgL/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785332;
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
	bh=Yrtu14Bg4c17auMIxALwy5yoRIeHiKPVdrhJ5Cu16Co=;
	b=drM5L9hlxOf899VkMQPygZu5Qe6PVH0eX5XyzYwtVhwOIapmx+cZVV3UC7OTZrXynGtM
	 VThU0zQggXC00uzVJt30MO9bQuIx98n3+pHDfX5PLRpdSAtZ4CFbTdIQoQH6qQC0iRPPW
	 JafQCP5c7B/nL6Ro+qUzjtQ378hNc6l9hsQfxsNKiszI4uKR8QjTuKgvxBBwCJlKWYp4Q
	 6dd757pygMrURFZupX7XHkQsG4J+1V/31KYEiJOqzZskU5b1BrmM3VDO1+G90Jgk68P2+
	 U7jjEHM9ja5j2XYiL7xcNsBt4hAGirHjTNtoRhs+86thsLGfyZ/jvAykLLjc/aqE8BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=doany.io;
	spf=pass smtp.mailfrom=doany.io;
	dkim=pass header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=cQWVKETI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.86
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020086.outbound.protection.outlook.com [52.101.228.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3625B606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 03:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3625B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=doany.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=doany.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=cQWVKETI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EYHLdmpSvn05Ggh5quqSoD7+qYf5VNZ7fIPLe60e9OHFWXUut8WAVch+lu9l9HcqqQSw98HQLKCM8qIwmoLAGoW8WJH4OR8KCOzueQPFgCSHUydOEsNbeWC/4LZLZ6wO/yGh0Qi4dBLiPuc859cR5kAemN9tFLnSeinPOIs1Bxm8sCFdGaYmghOUSAOBwb7AMqfyvXw/Rc9oT6RUNGk/UVLy8NQjyEpEX3Lb6uYLXtgGiplHnyispAPCznH9dYlfXEOBem1G+g2G5ui5fdqFIpFH5vKvdOYjqjdIxlVY7kOR8TQL29KhbUqTcepMH2iNjJJcxV8uLSdmZ+4H4Zwnyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yrtu14Bg4c17auMIxALwy5yoRIeHiKPVdrhJ5Cu16Co=;
 b=LkDJtKxmBK6XDBBzgqcU5UOyHVpfR/ME2DUm08WoC8/aLoMXoTO1zmesh+qRpbUjnG4pwykzdvd9n2pla38b2iTGriemPXWEEzdSk7MzjVFGJMJC+fs0mZdSiXWSLQiMgonC1qV+i5Kfai8Y755ge7agitmW/gBMpPzie9Et1QcwBLI/rSaeRsffEV6iV+5zzcE9nCskG4k+2iBTzQ+tB1iATImZ4JnC0K7Ee+/4xS+oRpwDCIJHLaEmLer9sEzBgYh+oRuixscg5zvTITOFYsVkRjHl02qRIR+Ktgd9PGU+BZP626MOHLAaGfo8zsSveDZFJeSIz73hzqSFis1Wvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=doany.io; dmarc=pass action=none header.from=doany.io;
 dkim=pass header.d=doany.io; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=doany.io; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yrtu14Bg4c17auMIxALwy5yoRIeHiKPVdrhJ5Cu16Co=;
 b=cQWVKETImzKNC9XvFMgEBbNqhQhOT2smsRXsV4WE5nYYKD30EyykldxLdpvCcBpsszm2KHtVpP/kXpzg6AZclDQUVJzeI2NIurtilpEk6eClMBVHHStSiAmXyEDXdwNRlgvAFPAV1ChKoeMzfm4HUCPRmWUZ23x7uElQk8krbRu1wGaEg5jxNVPAt/mn3CW97FJZPQDV4jsUtFW5anFOmhHZoBkpBKYdrr1sI/XujCty0RBlXMRExU+yRxrubbxtq/wsu5c6CXJbFj449LF12Ar+QGmAPx0P73OLmcRVKSG2SXwlZ1/o3P0ZvKrSgAiNVRh0hasny9DeAO+hA/GR1g==
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com (2603:1096:400:18d::13)
 by OS9PR01MB18569.jpnprd01.prod.outlook.com (2603:1096:604:4a1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 03:02:09 +0000
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362]) by TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 03:02:09 +0000
From: Ryuki Maruyama <info@doany.io>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, "tskd08@gmail.com" <tskd08@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>
Subject: Re: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Thread-Topic: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Thread-Index: AQHdcehRPQh8YU+E9kiZkPyWjytllbdP6swAgAADjwCAAC5jgIAEEsqA
Date: Wed, 9 Dec 2026 03:02:09 +0000
Message-ID: <20261209-isdbs3-rfc-acks-4b7e19d2c6a8@doany.io>
References:
 <TYCPR01MB88506BC7FF73705F292AAE80A1712@TYCPR01MB8850.jpnprd01.prod.outlook.com>
 <20261206105104.58f73ce5@foz.lan>
 <20261206-isdbs3-rfc-reply1-8d41b7c2e9f3@doany.io>
 <20261206134949.1f8a6d49@foz.lan>
In-Reply-To: <20261206134949.1f8a6d49@foz.lan>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=doany.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB8850:EE_|OS9PR01MB18569:EE_
x-ms-office365-filtering-correlation-id: 03982de9-a1d1-473d-5ca5-08df55a0d0b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|4143699003|261009223027099003|18002099003|22082099003|3023799007|56012099006|7055299009|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 AHjoglLycweGjTuuJ2SpARLMJ5dzus+EUn66KJXbLHBFFNxirGieDPDJaSpzpMawXb5Aoo/IDMhQF8eRFG3tBdSKEeZpkZlOtTxY1NCFa68el1XAMMbPGk2r8ps24ro/oxlB+vc0PJvrolemEvGeH+OzJAaZQCR+FxO8VtSzJhMJPh1e6khlTOtOzInQd5l01bMHwPo7QbGwxc2t0NGGADurHx4Vp+LQFihikOdMaF88fDiIdw0NTAOp508rZmeymHwLq1A+NeZZWiPpEVEmIAf5hHavUbslHAvkhP6vi+/WE1q0Xwa7CQwrBMx+OnvimnhxY/gyBwcvkVn0IpkrrJqCnebEZZyF6YFWVvRzxmUIK1um5i8dEIv4GOGlr7090kjiTSQtLQaaaK4fqWgJLbsvPU1PXcg+foGBPvTEipp5sOUUx33f8qS4DQcp2oQghQJ7PfL90NfSkpF6YJhBMmUHE3UiIe5QopnbCcpQPii/YELmLzIKwHiZ4++13rizLWRVOwHyXUw5SBlPma8hhZzfXhauF8IfKyyEXR8Kf7bb1/EfphJhflgMpd/kFhYb1J0uv9JDdbuvVlgHpGoxm/ObCv9gtvolfQEnRxeZJGfruhubo6A4QFnSS8qg5ef9vl9DyIuX22Y/yeez2IdqUBNh068ks/UjLkGwrF6N2yAy6N2ef8CosfpXw8LjZoXXlwfrItxR5I8u1wOiXBFlBMK8SbJl6RqLcDZ2Sj5vthXZLK6hcHgSO6vlki4fNTEn
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCPR01MB8850.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(7055299009)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K3hMU1lZa0FGMGZuaVgwQkJLa0NNRXR0VENRNU16TXBnVU0wR0RsNlhHTjBU?=
 =?utf-8?B?OVFZWjcvS2pZTkQxZVNZVVlTdDNmcGt1WWhnZDJBeGxHbkZGcng3YjkyeDFh?=
 =?utf-8?B?VUlUR3htR3F6U1hWVzlDQUZ6NWxwanNtY0JYek1hMFNyT2pzU1lSZnNOa1B3?=
 =?utf-8?B?c2lkNjBKL0taL2dEdXFodmhia2xVOEVDUUlheUF6SGo4M21NN1lKQjNMYXlU?=
 =?utf-8?B?QmFQUkdnTzdnMXVtVWV2RkdmN1hhR1ZoSS96dVRjRnBPYW02Zk5ETDQ5N3p5?=
 =?utf-8?B?UnVBNzdOMEM5Zkc3T2RpT2dhQ2F2bnV5c25OOG14NVJ4SnF1UTNmeDFRb2R2?=
 =?utf-8?B?RGVVSG5MSEFZemxFdTRmbnhYRkhDTTVzOXFGWDQ1QlJHSFlUZDZ3b0xPZ29D?=
 =?utf-8?B?UVBKQTNzKy96UnNKVnU2YkgwL2tRNkFpeFlpWUlKci8zWU80a1dSR1preTlt?=
 =?utf-8?B?L291Qkt0Z2N3U0JEbWRxRG14QTBsNnBNTHdhU0pFWG4yMXNJNkNDdC9lL2lI?=
 =?utf-8?B?UXk1aUpEUzhQak9QSlF2T3d3SndmeG1PUGVMbDRWbk1WQktSZ1NpVFRaSll4?=
 =?utf-8?B?ZW1yeXhHUkNsb1kwSUdoZWc2OTQ3MnA1WkdkSm9IWnZKUjNTVk5vclpJSXVY?=
 =?utf-8?B?c3YxTkplREVHSWc5c1VTOFVsNEZIeVorMGZKUVJyNjUveFpkVWRjOXZBc1RV?=
 =?utf-8?B?cmJiaVZmK3Nya0ZHM3JHTDJEcWpPZXRBbVQ3bWJJdlFPRXM2VjJxczd0ZmhV?=
 =?utf-8?B?am5LSGg0ZlVzYlloSTRlTm51bHpCUjc2UHFiVWRUb1pqQm5wVElqZ2lRS09W?=
 =?utf-8?B?NUwyak1EQm5GZmRIY29yYmpIdHJsZEl6b1FlNk9wNVNrNllCaEJ6ZzZJaDls?=
 =?utf-8?B?aXhqRHVKQ0VoU0F4ZGRMRWhhcVpYVFdNbkdjRXBGTVpvYlZkc2lmam9KOWJm?=
 =?utf-8?B?Y1VDNW9GZ1hnMCtkWDUvVmgyMnNyMXk4c3BtUlVVMDIyOENMK1pjK2QycXJT?=
 =?utf-8?B?QmJrdU5KNnYrTDlMaXVnREVucmdCcXlkNVRwcGdXZzNibU0vV3NPQWFQQXU3?=
 =?utf-8?B?dVBqOFBoOHIyYndRTEYxNGljMmlPREUvdUg0TklpWTNUVG9tbi9pbis3Wkh6?=
 =?utf-8?B?aTM0dDd4Mm1FSWc1RHV3eUh1MWxpalRhSFU5bVVPUTcvYk5IUmdaYzBYelpG?=
 =?utf-8?B?RU9wZ0N5WWlueXp6cnZiQ3hiZkNwdDVadXk0SzFqR1VWWXVhNTJYend2ZHJq?=
 =?utf-8?B?Q3U1dGtsZElTWE9yTUlzeHNyQ0lHWTRPdHFvRG5ON25tZCtJUnRVMXpDZGF6?=
 =?utf-8?B?WkJ1VDdVeHJPR1c1N3Z4R0tHWkJTcVBjQzVkSzNhOHZpelkwYzMvV0NyUjAv?=
 =?utf-8?B?aHY3UDM3T3J0Ym1ub29neHd6emcvVzVyNGhGQWFhemI4TEt1cnduanBFS0lL?=
 =?utf-8?B?T2dUVkpKbVRmWWpaSllkV2lpMWMzNnI2aXFwL2NDQ2ZPamJBempPZmJwNWQy?=
 =?utf-8?B?RnY4WG5Ec3ZXOFFsTlc1RlFvdHplRjJGWUNwT2g5cUdEdGtPa2VOZkl3MHdZ?=
 =?utf-8?B?emsyd3NhVEhpRUthcHdWTThhS0RvZ3FkR3UxTncyeDlrU2Q2aFZtcDRhdFRO?=
 =?utf-8?B?UkZJaDRpUm1QWnZNOE1admw3V2MxUmxQU1UvQ2hDdXdCTnJPMjdDK0srMFJx?=
 =?utf-8?B?Zk5EemF5VmJqc0ZBYnFIcHNuMm13TXFnSVNGNUxDRnpjVndMVnBZbFBIR1Fu?=
 =?utf-8?B?UnFmT1hvRWFXcHdzWHBnVDJLMisyZTZkMHBSa0ZaVzhKMjQ1dUFGNTVudHdN?=
 =?utf-8?B?K0hjSEI2QUt0cDBqa0ZmQkova2R6VzVoQXpMSkppYUdybnVZK25uMXViaDNX?=
 =?utf-8?B?T2lCaGM3Qm1rbEtpVXErczJxOW1ObzdhV3BBQ0tJSndFWFN0alorUi9vNm5U?=
 =?utf-8?B?WnRPSGllb1RjbFFCcjczd2lXclFneVY5NyszOGhNdEtSeWdad3YrVUxlWHlW?=
 =?utf-8?B?NC9EaHFLTURiWVg4MHk5UHUwa2Q2L3ovVTFzaFZQTkFDMFVwTGQ1djd2NERr?=
 =?utf-8?B?dkM5UFdiejBzVExDbTNpazZKVUw3cFNEZDBrVEo4YWdGQmFoL1dDMmdtblU0?=
 =?utf-8?B?U205a0ViR0hwWS9PM1ZrOU9Sdk5xVFBDYmxjUFhab2ZjR3VxYzROSmc5ZW5S?=
 =?utf-8?B?U0dhc2hvUS82NjR1NExtMklBMmo1ZHJEbXhhNFczUXNRbGNKS3VHVjZzQmN5?=
 =?utf-8?B?ZHpRTnVYZ0RJQkhEZTNrV1NpRlFDM1Jvci9qOE15LzdsdWFKaTFDSkZQdnpl?=
 =?utf-8?Q?TYs61bBbo7Gi3KCy7K?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E3F5E2815EB75C45A04607A274B06765@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 03982de9-a1d1-473d-5ca5-08df55a0d0b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:02:09.3832
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 22ac977d-b140-4dc8-8150-90d645d3475b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iB7nCIisQ2/6J6nIJF0uEqs4/ynjV3IdSW5i2EeOKdgGH77/iQHski9fQZ3BRISA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18569

SGkgTWF1cm8sCgpPbiBTdW4sIDYgRGVjIDIwMjYgMTM6NDk6NDkgKzAxMDAKTWF1cm8gQ2FydmFs
aG8gQ2hlaGFiIDxtY2hlaGFiK2h1YXdlaUBrZXJuZWwub3JnPiB3cm90ZToKPj4gVGhlIHByb3Bv
c2FsIGRvZXMgbm90IGV4cGFuZCBsYXllcltdLiBEVFZfTU9EVUxBVElPTiBhbmQKPj4gRFRWX0lO
TkVSX0ZFQyB3b3VsZCByZXBvcnQgb25seSB0aGUgbW9kZSB0aGF0IGNhcnJpZXMgbW9zdCBvZiB0
aGUKPj4gc2VsZWN0ZWQgc3RyZWFtLCBhbmQgbGF5ZXJbXSB3b3VsZCBub3QgYmUgdXNlZCBmb3Ig
U1lTX0lTREJTMy4KPgo+IEluIHByaW5jaXBsZSwgc291bmRzIG9rLCBidXQgb25seSBpZiBhbGwg
aGFyZHdhcmUgY2FuIGF1dG9kZXRlY3QKPiBhbmQgYXV0b2RldGVjdCBpcyBtYW5kYXRvcnkgYXQg
QVJJQiBkb2NzLgoKQXMgSSByZWFkIEFSSUIgU1RELUI0NCwgdGhlIG1vZHVsYXRpb24gYW5kIGNv
ZGUgcmF0ZSBhcmUgbm90IHR1bmluZwpwYXJhbWV0ZXJzOiBUTUNDIHNpZ25hbHMgdGhlIHRyYW5z
bWlzc2lvbiBtb2RlIG9mIGV2ZXJ5IHNsb3QsIGFuZAp0aGUgcmVjZWl2ZXIgbmVlZHMgVE1DQyB0
byBrbm93IGhvdyB0byBkZW1vZHVsYXRlIGVhY2ggc2xvdC4gSSBjb3VsZApub3QgZmluZCBhIGNs
YXVzZSB0aGF0IHNheXMgImF1dG9kZXRlY3QgaXMgbWFuZGF0b3J5IiBpbiB0aG9zZSB3b3JkcywK
YnV0IHRoZSBzdGFuZGFyZCBnaXZlcyB0aGUgcmVjZWl2ZXIgbm8gb3RoZXIgd2F5IHRvIGxlYXJu
IHRoZQpwZXItc2xvdCBtb2Rlcy4KCklTREItUyB3b3JrcyB0aGUgc2FtZSB3YXk6IHRjOTA1MjIg
b25seSB0YWtlcyB0aGUgVFNJRCB3aGVuIHR1bmluZy4KT24gcmVhZC1iYWNrIGl0IHJlcG9ydHMg
dGhlIHR3byBJU0RCLVMgaGllcmFyY2h5IGxldmVscyBpbiBsYXllcltdOwpmb3IgSVNEQi1TMyB0
aGUgcHJvcG9zYWwga2VlcHMgdGhlIHNpbmdsZSBtYWluIG1vZGUgaW4KRFRWX01PRFVMQVRJT04g
YW5kIERUVl9JTk5FUl9GRUMgaW5zdGVhZC4KClRoZSBvdXQtb2YtdHJlZSBUQlM2ODEyIGRyaXZl
ciBtYXRjaGVzIHRoaXM6IGZvciBJU0RCLVMzIGl0IGdpdmVzIHRoZQpkZW1vZCBvbmx5IHRoZSBz
dHJlYW0gSUQgKHRoZSB0dW5lciBnZXRzIHRoZSBmcmVxdWVuY3kpIGFuZCBuZXZlcgp3cml0ZXMg
YSBtb2R1bGF0aW9uIG9yIGNvZGUgcmF0ZS4gVGhlIG9ubHkgSVNEQi1TMyBkZW1vZHMgSSBrbm93
IG9mCmFyZSBTb255J3MgKHRoZSBDWEQyODU3RVIgaW4gdGhhdCBjYXJkIGFuZCBpdHMgcmVsYXRp
dmVzKSwgYW5kIEkgZG8Kbm90IGtub3cgb2Ygb25lIHRoYXQgdGFrZXMgdGhlIG1vZHVsYXRpb24g
YXMgYW4gaW5wdXQuCgo+PiAtIHRoZSB0YnNlY3AzIGJyaWRnZSBmaWxlcyBzYXkgInZlcnNpb24g
MyBvZiB0aGUgTGljZW5zZSwgb3IgKGF0Cj4+ICAgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJz
aW9uIiwgZXhjZXB0IHRic2VjcDMtYXNpLmMsIHdoaWNoIGhhcwo+PiAgIG5vIG5vdGljZQo+Cj4g
T2suIElmIHRoZSBhdXRob3Igb2YgdGhlIGJyaWRnZSBhY2tzIGFuZCB0aGUgbWFqb3IgY29udHJp
YnV0b3JzLCB0aGlzCj4gY2FuIGJlIGNoYW5nZWQuCgpTdGF0dXMgb2YgdGhlIGxpY2Vuc2UgcGVy
bWlzc2lvbnMgZm9yIHRic2VjcDM6CgotIEx1aXMgQWx2ZXMsIHRoZSBvcmlnaW5hbCBhdXRob3Ig
KE1PRFVMRV9BVVRIT1IpLCB3cm90ZSBpdCBvbiBoaXMKICBvd24sIG5vdCBmb3IgVEJTLiBIZSBh
Z3JlZWQgYnkgZW1haWwgb24gRGVjIDcgdGhhdCB0aGUgbGljZW5zZSBvZgogIGhpcyBjb2RlIGNh
biBiZSBjaGFuZ2VkIGFzIG5lZWRlZCBmb3Iga2VybmVsIG1lcmdpbmcuCi0gb3R5YTEyOCwgd2hv
IG1haW50YWlucyB0aGUgb3V0LW9mLXRyZWUgVEJTNjgxMiBkcml2ZXIsIHNhaWQgdGhlaXIKICBv
d24gY2hhbmdlcyBtYXkgYmUgR1BMLTIuMC1vci1sYXRlciBbMV0uCi0gQW4gZW5naW5lZXIgYXQg
VEJTIHJlcGxpZWQgYnkgZW1haWwgb24gRGVjIDkgdG8gbXkgcXVlc3Rpb24gYWJvdXQKICB0aGUg
dGJzZWNwMyBsaWNlbnNlOiAiV2UgYWdyZWUgdGhhdCB5b3UgY2FuIGNoYW5nZSBpdCB0byBHUEwy
LjAsCiAgaXQncyBub3QgYSBwcm9ibGVtLiIKCkkgaGF2ZSBhc2tlZCBUQlMgdHdvIGZvbGxvdy11
cCBxdWVzdGlvbnM6IHdoZXRoZXIgR1BMLTIuMC1vci1sYXRlciBpcwphbHNvIGZpbmUsIGFuZCB3
aGV0aGVyIHRoZSBjb21taXRzIGJ5IGNyYXp5Y2F0NjksIHRic2x1Y3kgYW5kCkRhdmluNjIyIGlu
IFRCUydzIHRyZWUgd2VyZSB3cml0dGVuIGZvciBUQlMsIHNvIHRoYXQgVEJTJ3MgYWdyZWVtZW50
CmNvdmVycyB0aGVtLiBJIHRyYWNrIHRoZSBhbnN3ZXJzIGluIFsyXS4gSSB3aWxsIENjIEx1aXMs
IG90eWExMjgsClRCUyBhbmQgdGhvc2UgY29udHJpYnV0b3JzIG9uIHRoZSBzZXJpZXMgYW5kIGFz
ayBmb3IgdGhlaXIgQWNrZWQtYnkKb24gdGhlIGxpY2Vuc2UgY2hhbmdlLiBFdmVyeSBmaWxlIHN1
Ym1pdHRlZCBmb3IgbWFpbmxpbmUsCnRic2VjcDMtYXNpLmMgaW5jbHVkZWQsIHdpbGwgY2Fycnkg
YW4gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXIgbGluZQooR1BMLTIuMC1vbmx5IG9yIEdQTC0yLjAt
b3ItbGF0ZXIsIGRlcGVuZGluZyBvbiB0aGUgYW5zd2VycykgdGhhdAptYXRjaGVzIE1PRFVMRV9M
SUNFTlNFKCJHUEwiKS4KCk9uY2UgdGhlc2UgYW5zd2VycyBhcmUgaW4sIEkgd2lsbCBzZW5kIHRo
ZSBSRkMgc2VyaWVzIHdpdGggdGhlIHVBUEksCml0cyBkb2N1bWVudGF0aW9uIGFuZCBhIGRyaXZl
ciwgYW5kIHRoZSBsaWJkdmJ2NSBjaGFuZ2VzIHNlcGFyYXRlbHkKdG8gdjRsLXV0aWxzLgoKWzFd
IGh0dHBzOi8vZ2l0aHViLmNvbS9vdHlhMTI4L3RiczY4MTJfZHJ2L2lzc3Vlcy8zClsyXSBodHRw
czovL2dpdGh1Yi5jb20vdGJzZHR2L2xpbnV4X21lZGlhL2lzc3Vlcy80MzQKClRoYW5rcywKUnVr
Cg==
