Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804633;
	b=UBdruMLaOm+XNN+selO/gSN4UtYXMA6o1noVphaq/4jxCXytHpfvVidkeEO0W1a53ZIt
	 J0dvNowKURFnLPtsyt001sT0zYa8QkdUtgyFxtUaTZBUzzEqBfXkicXpTlKyOCQ+vGphV
	 QFdO3sZuEPVE47rTUnwX0AthdV0RWL7zc9rKKT/lsb3hhIb3rouABFsuX54ZA/KzmFJ3i
	 HLvh23BeYa8uHxX/+pD2UYztrl00mvpuBbg+L3eRXGVZi97IgeARxbD1L0VkqWE1k4EtI
	 jfSnajktTF+Gyt201xsmrdC3msbVGj01Gu758s/XqsnSMyIavcrL51ZioO+qRA/BlIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804633;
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
	bh=amfrR5hThP/F+CdfH+jsij2eA4FAbzYJ/hIHrGWtmkY=;
	b=xghZr/sGwi2EB0zlT7OE7GLY3ggvjZRh96Dz8ynvdzAS77hf1YAkM47MRW8QPG1vGh1m
	 wJkDs6WRxm/F5x+HqortPviDvuzPGepJRqyzbRKGWF2jGblxhmLESiO1kqDXCkviYlbsf
	 gO+VKutD34uWxqBz84vPggwaMXazFRyO/eWPfiGpK/eD8fuXxtUmGLDfxRP4bbjY26PGo
	 AYePRAovCQjsbBzTmnhFPXOriAN2pb8pZblsBDnVdgrQub3ZKC6EG2kZ2J6nNfiRr8DaK
	 r9NszRd5HGBD5XeZMulZ27cfF04bbXq/NpORz9ueqRjQiyG9YcUzZYgnf9+dLfGcdYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=doany.io;
	spf=pass smtp.mailfrom=doany.io;
	dkim=pass header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=TjP+wYt0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.99
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021099.outbound.protection.outlook.com [52.101.125.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21941606A32F
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21941606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=doany.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=doany.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=TjP+wYt0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qchah3kEayxD2aBnCx3659U4gwf70zxcwreON4xzhMu9vlJs6QklhsmY5luDpvrw65SCn5W22NW69SMiLaDe3hh0UDHff2XSKC9LGK6aIWVHcP2ihYs4ZJzFew4xv6KycaTyCe1cYFwCB7jEG27pjGbvOOK+jIvKWyCfASFTrfWYf3TSRQX/KX/lMRPsA8Pde1ldnV8pkMnYJaHc9j5zVmDT6o4FqKySWEMM2rqZ7spFSz86NHyJpD+KYmZ1pkvnv5+rAJU6qffZ48qM8iZQsTX8rJvHSj/rL4VrVaPtLnBckJ691EvN+MqpWoQbM6bLfr4iR4Y+LFVrzW1/VnAXKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=amfrR5hThP/F+CdfH+jsij2eA4FAbzYJ/hIHrGWtmkY=;
 b=T/opQwCJ5czBnrLOhN1M+NqA+wvr6s1q3/L8q752SyNrH4CHywXsNzJNGeiclIa9GmHpxIKXwO0MTAWGfTaOZbwEnAXHoy5Pxwzw4Qzr9yalBCSxYSyuN8+hSScjQNEOmRuyUSnKVp1nEsIM6ifOV81J3niupPwga3BNIif7AF4ZCjBvVNl1j+Huu+fUIJOolP0WVqGsfn+Sn94GwKWcCI9jfB++B6+uUu7nTRiuExh62XCgIWMxLv7cseOGNf9V1gz0/NBYtnFgMulEfBpRgx9nfHfWt3/AXf1dY9yLlsyCEUBM5RYy/HWvM8QVwq/xudz274fcb2jZIzT3saTCMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=doany.io; dmarc=pass action=none header.from=doany.io;
 dkim=pass header.d=doany.io; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=doany.io; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=amfrR5hThP/F+CdfH+jsij2eA4FAbzYJ/hIHrGWtmkY=;
 b=TjP+wYt0ZuqM0XHJrxf2ZWSi1I8UcgrFGLudFiU1WsuXAxiN8Af1EisJCn5j1+jSMQHx1Fq651vxHjzWRCdzJK3uQfrANVXfzBkboRo/oeC8On/mKxMzxLtYvz5PVrDCMWPCuZNszIh+FZVzpsKrrA98DXMEof92q3M7U6RygAclizXDMSi8WFUdyt6AMzxEw6pZ6p6AcCQp0byLf2ORSFWOHTbmyNfneMDuVmrTTj+gF5Flsh8oYOY5a8ivmLL1VQ4YwPNukl+wsmvYXp6u8c7oe7rSEkhWYcaXtZC28576AK5Y+Pl8+BndacTDDeTGo1jcxiuJ6r/ibA5t+TV+HA==
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com (2603:1096:400:18d::13)
 by TY6PR01MB17299.jpnprd01.prod.outlook.com (2603:1096:405:35a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:23:49 +0000
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362]) by TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:23:49 +0000
From: Ryuki Maruyama <info@doany.io>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
	"tskd08@gmail.com" <tskd08@gmail.com>, Luis Alves <ljalvs@gmail.com>,
	"otya281@gmail.com" <otya281@gmail.com>, "davin@tbsdtv.com"
	<davin@tbsdtv.com>
Subject: [RFC PATCH 1/6] media: dvb_demux: pass raw data only to TS feeds that
 are filtering
Thread-Topic: [RFC PATCH 1/6] media: dvb_demux: pass raw data only to TS feeds
 that are filtering
Thread-Index: AQHdh7adla3JWvCWLkOoy4+jJS+iZw==
Date: Wed, 9 Dec 2026 08:23:48 +0000
Message-ID:
 <1bdfe0d8e5538c21191a81f5128026fd9f653ddf.1796804557.git.info@doany.io>
References: <cover.1796804557.git.info@doany.io>
In-Reply-To: <cover.1796804557.git.info@doany.io>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=doany.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB8850:EE_|TY6PR01MB17299:EE_
x-ms-office365-filtering-correlation-id: e8c96e28-ea0c-440d-1b12-08df55cdc01b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|7055299009|56012099006|261021121427099003|261102130727099003|261102123227099003|261026121527099003|261009223027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 WAbIMElvZByJqmBusfH0oiIiNagF5Pib/8TmpsmkUZP1vuKRUIAMOiUJ5HYCvD0S+LB9kA6N9SWzORrnEBbhGOhCoNPLUjLq86YpspgTC4lbAOW1hDipRsZaxC6n6KYpLc4NsAzgxU43HUu9abKziZc5NH4thwGKdWyDOi2J7W9r1Nnwh5o7AF2yWfnrNK5oHfOIG0E1azwUlQWCv2i6qdcvgiskf7jFWolkCyQ7smHATyCRZaio2nKNiN48bGsq/uNrOYIgrmVKtW2aZXCKzfjBEPZvWbiUbKfRpENz6zokqMkCk02tfYJ/Dl9QEjsOgN73KoaVXAs7rXXVEM5xJ9l+6mnOLpSFXOEaMFAzoZ4X5at5ERgC9GaxNha2IcnnnEWpvezVby2m2c6/Cj47pOHW2fd85Kvuc4iC9Gp/0smFzAhKrq/1OMjyMLcnL/Gw4LCR6bebyuyT9GUepF7F9IFKWT4sYYKEUdz2tN0VngWCCi4xgnUQGWa7z1w3qoInLK4RlC7q3V1c6mCp2Mo9k7jdQKR+kYMXof7sCmVUcZvbPIc/Bsu0ANrobO/Oqd9FB96+WZbR/66wbzmjE7x7qouK7FwWB3qxerbBrsC3JDT+AQE/4TNec3eayvhYRhY+ArlT8/r+Axvag2OmESnIMURjZf8lMsqKaKkjDkONQ9dckUBbpsz+1ESUYCbJaP+SDRP+7aKCYAw/QUmVBIURRH4/emkCcLujlzljrdVqLDR2/01xFYtalFbg0vD83h5K
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCPR01MB8850.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(7055299009)(56012099006)(261021121427099003)(261102130727099003)(261102123227099003)(261026121527099003)(261009223027099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ckVnb24yTkNNaHFmL0NuR2hYelZkQUF5cUJPNUJldndubU1jQkxPV1B5L0xk?=
 =?utf-8?B?V3VwR1RLcVhQVHk1a1k0RE5zWG5jM0hjdjU4aDR5Rnhsc2NnRmN3N3pFcnFW?=
 =?utf-8?B?UEFLSGFPd1hLejkrUlB3ays2OHNpMks2VUkzaU5sVlJNRjNRb0hPSEpQOGha?=
 =?utf-8?B?eDlQbGIxVkhtZ2pWeG5wNklDM2I5Zld2S0dnUU5IMGdwZDZQbU4yTHMxTks5?=
 =?utf-8?B?d3doSE5RdEZnaFJlaVFra3BtS2xmdnlac3IyT0dPMFRnSHRNUktFTklmUDkx?=
 =?utf-8?B?bHduRldLQ1Y1VDVDRjFjNkZQUUhCMVNhMnlNdGF6eGM0SXo4UG9RZHc2TXg2?=
 =?utf-8?B?VFhKQyt1OWtvNGtJUnZHN3Z2dU5OVU1TQXJuVktIWjV2VFhVQWt0Z1A3MkVk?=
 =?utf-8?B?cmRXa281SnN6TERtVGJwNEJFblRtOUl5cFljcWdQZGpqMGwycEtTNFM5YXlQ?=
 =?utf-8?B?cFJUanpzQjFMQjlhVzJRdVl3UEVReGY0NXZ0NFF6TjNTVlNTQ1ZBTTJGck12?=
 =?utf-8?B?NksyYktoTm9vNlZ3cFA1dURKTUdhL09XSWw0QndUSlZ4WndDUWlieWNKWjRO?=
 =?utf-8?B?UnljcFhpM2xHWkJ0eEphOVFnVUZQL1pXbHVDRFBNTjEyZ1Y4UFZEaDNnRXJI?=
 =?utf-8?B?M1VXRTJjTzZrY1huTmpoTmVtQnpPVTlpZ21SM3pmcUwyWjZwY1c2d3pJWTJV?=
 =?utf-8?B?dXhpcGRtY1J6N2NONElBS3BaOXFNK2FpSUlSbG9jMHZ4RHM1Y0xQcUl4Vkxk?=
 =?utf-8?B?V0x1NjdyRWpTVDlQc2dsb2dOaytqamptK21CbVpBSVAzdEtIUE1aekR4SVJY?=
 =?utf-8?B?Y0tIdTBpOTUyakdqQ2hadVZZU1NreHM5QlV0K09CT2wwTjJ4VkdDamc0dCts?=
 =?utf-8?B?MVRBQkpZN1M0RFNtL3I0R2RyckI5OFJYNmVwUVRWWVA3OXZwbjVYaXhyOUpn?=
 =?utf-8?B?a3krMCtkTVY3OTVrQUtYWVNEd3VLRDJCRVpacjNjZ3Z5bUcvZjU0Tm55UUxC?=
 =?utf-8?B?c1p3dldOL3grcnlQdHBCck9ldWdQYjlTN2JFZnByZWNKRER1cHdrZTh4ZXNp?=
 =?utf-8?B?TDMrbzZVQ29FMm5KRjZQdHdGK3Jxd2F2WHhKbXR2WGo4UDhoUFFNTjZOd2tY?=
 =?utf-8?B?TGFtaHlSbGxUZDl0SDZPV0dhcUNUYWdVNVBuL1prRUl2S3BtbFlMU2pITU1s?=
 =?utf-8?B?NkRJR1QycnA5RnZMaVEzSFhjY2NnZzloRHNVQnNiV3dWVGxIYkdNcFBoTjBk?=
 =?utf-8?B?VDJrYVhmR29lMHZrWWltV2g0U2JMcVdEdGNPVks5RlpyazRucEQwdHkwTHFv?=
 =?utf-8?B?YURHelRSZ2ROVCtsVVJyV2E3YjJpbDFEN1ZVUTF6TTVrdG8xT2Z6eWYza1Ew?=
 =?utf-8?B?TEJLeTR4Vk1seTRHQkl6TStKNnpPZDBhQm9CV21pcW1zSlJXdUxrQ3FkVytC?=
 =?utf-8?B?K3N3d2tyTHRhS0RSNk85cTcwRklaQ3p0MDh1M0FIYkdOekpkRVpPNXFzLzNm?=
 =?utf-8?B?QnIzSzc3NGU5eTUrWEpBMEhNb2tTZzQ3YVlzbEw0YlJzSWtrUit2SVRoVVhZ?=
 =?utf-8?B?MTFLempNQW1wdHFlQ3BNdExxczE0MlVSRjJTcGYrNXgxWEUxWS9QZ2UzZ3pD?=
 =?utf-8?B?S0hjdG9Sc21JTkdRdExqVmMwVGIyMkN6OU1tenlBSzlKS0R6dFpRVTR4MXJz?=
 =?utf-8?B?bFV5M0h6NFphTXhLZTYraGg1dzE1UHRvZ2NDUnp2b1hJcHhjZXUvRUhEU1Vx?=
 =?utf-8?B?aitZV2lqQmxzdDNPbzQvNEF3Sy9RV3UwbFZud3huUzlQa2EwSWVoa016a2VL?=
 =?utf-8?B?c0dScUpLOW9KNEVlRmJLdjlERWh0elF2VTNUOHNLTVJiRllnUjhzNk1CdUxP?=
 =?utf-8?B?Y1dlODlNQWtUUzN0am9jK3JXMjljRC92TmpHZFg1WUxUWXJZWVdQUHZmTlJW?=
 =?utf-8?B?Y0FFWm9IaUVqV1liK3ZIdk1wUndKeUhBVlFvaGVTSGRUSGhXK3RSMTZTVmY4?=
 =?utf-8?B?eWtUOTZUMzJ5QU1VMDBhbzBCY2tlRlZ5MC9Qc2NiWVZ3aGEvOWJwSFFMVUIv?=
 =?utf-8?B?OXJRUmxGaEdPclNRQzNVb21BVTltZS81RVRLUXRzaXRQN09UT0x0eG9GSEEy?=
 =?utf-8?B?TVpqUTVHQjVlZ29mTVF2eHVnWWN3dFAvazc3Wk5aUVpETVhlQjVHc0tVUzh1?=
 =?utf-8?B?QnpZL1k1Rm1SazdaUUtXZE0ybmJudGRpUVl3MEtzRkdFcVFhMHJzU2M5Vnpv?=
 =?utf-8?B?MDlORGp4cHhTTy84Q0xGM1RVVjliakpDVnE1aW9MenUrdWhkMVVwSEZhRDQy?=
 =?utf-8?Q?CVCMuS6s90ynomk916?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A22FDDF945B86545BBEB6938340A0146@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e8c96e28-ea0c-440d-1b12-08df55cdc01b
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:23:48.9180
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 22ac977d-b140-4dc8-8150-90d645d3475b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gogSXSOfDpSXBDRhhY3EgfZC238lnv4QsmBqFWQG6P7fzyM5AAj8SiY+CcVNHs9b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6PR01MB17299

ZHZiX2RteF9zd2ZpbHRlcl9yYXcoKSBoYW5kcyB0aGUgYnVmZmVyIHRvIGRlbXV4LT5mZWVkLT5j
Yi50cywgdGhhdCBpcwp0byB0aGUgZmlyc3QgZW50cnkgb2YgdGhlIGZlZWQgYXJyYXksIHdoYXRl
dmVyIGl0cyBzdGF0ZSBhbmQgdHlwZS4KY2IgaXMgYSB1bmlvbiBvZiB0aGUgVFMgYW5kIHRoZSBz
ZWN0aW9uIGNhbGxiYWNrcy4gSWYgYW4gYXBwbGljYXRpb24Kb3BlbnMgYSBzZWN0aW9uIGZpbHRl
ciBmaXJzdCwgdGhlIGZpcnN0IGVudHJ5IGlzIGEgc2VjdGlvbiBmZWVkLCBhbmQKaXRzIHNlY3Rp
b24gY2FsbGJhY2sgaXMgY2FsbGVkIHdpdGggdGhlIGFyZ3VtZW50cyBvZiBhIFRTIGNhbGxiYWNr
LgpJZiB0aGUgZmlyc3QgZW50cnkgaXMgZnJlZSwgb3IgdGhlIGZlZWQgdGhhdCB1c2VkIGl0IGhh
cyBiZWVuCnJlbGVhc2VkLCB0aGUgY2FsbGJhY2sgcG9pbnRlciBpcyBzdGFsZSBvciB3YXMgbmV2
ZXIgc2V0LgoKV2FsayB0aGUgZmVlZCBsaXN0IGluc3RlYWQsIGFzIGR2Yl9kbXhfc3dmaWx0ZXJf
cGFja2V0KCkgZG9lcywgYW5kCnBhc3MgdGhlIGJ1ZmZlciB0byBldmVyeSBUUyBmZWVkIGluIERN
WF9TVEFURV9HTy4gTGlrZSB0aGUgVFMgcGF0aCwKY29weSBpdCBvbmx5IG9uY2UgdG8gdGhlIGR2
ciBkZXZpY2UuIEFsc28gZG9jdW1lbnQgdGhhdCBjb3VudCBpcyBhCnNpemUgaW4gYnl0ZXMsIHdo
aWNoIGlzIGhvdyBib3RoIGNhbGxlcnMgdXNlIGl0LgoKRml4ZXM6IDhlMTU2NzAyYWFkYiAoIltt
ZWRpYV0gZHZiLWRlbXV4OiBhZGQgZnVuY3Rpb25hbGl0eSB0byBzZW5kIHJhdyBwYXlsb2FkIHRv
IHRoZSBkdnIgZGV2aWNlIikKU2lnbmVkLW9mZi1ieTogUnl1a2kgTWFydXlhbWEgPGluZm9AZG9h
bnkuaW8+Ci0tLQogZHJpdmVycy9tZWRpYS9kdmItY29yZS9kdmJfZGVtdXguYyB8IDE1ICsrKysr
KysrKysrKystLQogaW5jbHVkZS9tZWRpYS9kdmJfZGVtdXguaCAgICAgICAgICB8ICA5ICsrKysr
LS0tLQogMiBmaWxlcyBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEvZHZiLWNvcmUvZHZiX2RlbXV4LmMgYi9kcml2ZXJz
L21lZGlhL2R2Yi1jb3JlL2R2Yl9kZW11eC5jCmluZGV4IDI5MGZjNzk2MS4uNWM2OTBkZmEyIDEw
MDY0NAotLS0gYS9kcml2ZXJzL21lZGlhL2R2Yi1jb3JlL2R2Yl9kZW11eC5jCisrKyBiL2RyaXZl
cnMvbWVkaWEvZHZiLWNvcmUvZHZiX2RlbXV4LmMKQEAgLTYwMiwxMiArNjAyLDIzIEBAIEVYUE9S
VF9TWU1CT0woZHZiX2RteF9zd2ZpbHRlcl8yMDQpOwogCiB2b2lkIGR2Yl9kbXhfc3dmaWx0ZXJf
cmF3KHN0cnVjdCBkdmJfZGVtdXggKmRlbXV4LCBjb25zdCB1OCAqYnVmLCBzaXplX3QgY291bnQp
CiB7CisJc3RydWN0IGR2Yl9kZW11eF9mZWVkICpmZWVkOwogCXVuc2lnbmVkIGxvbmcgZmxhZ3M7
CisJaW50IGR2cl9kb25lID0gMDsKIAogCXNwaW5fbG9ja19pcnFzYXZlKCZkZW11eC0+bG9jaywg
ZmxhZ3MpOwogCi0JZGVtdXgtPmZlZWQtPmNiLnRzKGJ1ZiwgY291bnQsIE5VTEwsIDAsICZkZW11
eC0+ZmVlZC0+ZmVlZC50cywKLQkJCSAgICZkZW11eC0+ZmVlZC0+YnVmZmVyX2ZsYWdzKTsKKwls
aXN0X2Zvcl9lYWNoX2VudHJ5KGZlZWQsICZkZW11eC0+ZmVlZF9saXN0LCBsaXN0X2hlYWQpIHsK
KwkJaWYgKGZlZWQtPnR5cGUgIT0gRE1YX1RZUEVfVFMgfHwgZmVlZC0+c3RhdGUgIT0gRE1YX1NU
QVRFX0dPKQorCQkJY29udGludWU7CisKKwkJLyogY29weSB0aGUgZGF0YSBvbmx5IG9uY2UgdG8g
dGhlIGR2ciBkZXZpY2UgKi8KKwkJaWYgKERWUl9GRUVEKGZlZWQpICYmIGR2cl9kb25lKyspCisJ
CQljb250aW51ZTsKKworCQlmZWVkLT5jYi50cyhidWYsIGNvdW50LCBOVUxMLCAwLCAmZmVlZC0+
ZmVlZC50cywKKwkJCSAgICAmZmVlZC0+YnVmZmVyX2ZsYWdzKTsKKwl9CiAKIAlzcGluX3VubG9j
a19pcnFyZXN0b3JlKCZkZW11eC0+bG9jaywgZmxhZ3MpOwogfQpkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9tZWRpYS9kdmJfZGVtdXguaCBiL2luY2x1ZGUvbWVkaWEvZHZiX2RlbXV4LmgKaW5kZXggM2I2
YWVjYTdhLi44ODQxZTJjMTggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbWVkaWEvZHZiX2RlbXV4LmgK
KysrIGIvaW5jbHVkZS9tZWRpYS9kdmJfZGVtdXguaApAQCAtMzM4LDE1ICszMzgsMTYgQEAgdm9p
ZCBkdmJfZG14X3N3ZmlsdGVyXzIwNChzdHJ1Y3QgZHZiX2RlbXV4ICpkZW11eCwgY29uc3QgdTgg
KmJ1ZiwKICAqCiAgKiBAZGVtdXg6IHBvaW50ZXIgdG8gJnN0cnVjdCBkdmJfZGVtdXgKICAqIEBi
dWY6IGJ1ZmZlciB3aXRoIGRhdGEKLSAqIEBjb3VudDogbnVtYmVyIG9mIHBhY2tldHMgdG8gYmUg
cGFzc2VkLiBUaGUgYWN0dWFsIHNpemUgb2YgZWFjaCBwYWNrZXQKLSAqCWRlcGVuZHMgb24gdGhl
ICZkdmJfZGVtdXgtPmZlZWQtPmNiLnRzIGxvZ2ljLgorICogQGNvdW50OiBzaXplIG9mIHRoZSBk
YXRhIGluIGJ5dGVzCiAgKgogICogVXNlIGl0IGlmIHRoZSBkcml2ZXIgbmVlZHMgdG8gZGVsaXZl
ciB0aGUgcmF3IHBheWxvYWQgdG8gdXNlcnNwYWNlIHdpdGhvdXQKICAqIHBhc3NpbmcgdGhyb3Vn
aCB0aGUga2VybmVsIGRlbXV4LiBUaGF0IGlzIG1lYW50IHRvIHN1cHBvcnQgc29tZQogICogZGVs
aXZlcnkgc3lzdGVtcyB0aGF0IGFyZW4ndCBiYXNlZCBvbiBNUEVHLVRTLgogICoKLSAqIFRoaXMg
ZnVuY3Rpb24gcmVsaWVzIG9uICZkdmJfZGVtdXgtPmZlZWQtPmNiLnRzIHRvIGFjdHVhbGx5IGhh
bmRsZSB0aGUKLSAqIGJ1ZmZlci4KKyAqIFRoZSBidWZmZXIgaXMgcGFzc2VkIHVuY2hhbmdlZCB0
byB0aGUgJmR2Yl9kZW11eF9mZWVkLT5jYi50cyBjYWxsYmFjayBvZgorICogZXZlcnkgVFMgZmVl
ZCB0aGF0IGlzIGZpbHRlcmluZywgd2hhdGV2ZXIgaXRzIFBJRCwgYnV0IG9ubHkgb25jZSB0byB0
aGUKKyAqIGR2ciBkZXZpY2UuIEEgZGVtdXggZmlsdGVyIHdpdGggc2V2ZXJhbCBQSURzIGhhcyBv
bmUgVFMgZmVlZCBwZXIgUElELCBzbworICogaXQgcmVjZWl2ZXMgb25lIGNvcHkgcGVyIFBJRC4K
ICAqLwogdm9pZCBkdmJfZG14X3N3ZmlsdGVyX3JhdyhzdHJ1Y3QgZHZiX2RlbXV4ICpkZW11eCwg
Y29uc3QgdTggKmJ1ZiwKIAkJCSAgc2l6ZV90IGNvdW50KTsKLS0gCjIuNDcuMwoK
