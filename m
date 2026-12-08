Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796717527;
	b=1q2Cr4bLKi0vNhZyYh0qz9UE2J7O92+xxYqJU0/hd3FWE/tvdkwA2DJc3H/IomcsVfaG
	 1w/sB2hxhhOqnDzvbYW9EKftAs/wLOCyhNYmNuXrI2UICUGCFJG4DrXFtEoVVNC8Ofg9j
	 BGOU71KymYkSt3VHRr3pRyrzGZF7zFJ60Z2lODKG8grkhIeI4SIeBH2UA7bwWNnW57CWx
	 Vgq/qIcjtpWOCZ4HhKXJZgmbRBUegsJA51dhhp2bQAXuBrkkYpIbrNnBDtIxJk1VH0AOq
	 gA/CU6eBbqH9/enoSQ7aCZIIPsH8s1sBWaNVljTQWFboFVOXb4i1B9IqLAadckYUKLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717527;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IrdH+Tax+bnXGEO63h5WnlVsZgW+fFZ2MuIYwVyDeIw=;
	b=4OZtDWEY933QZ+YdOzYlqLL6CSqaq2ZHKSoaMxj1aiqLfZIRMdcGW5epvo6hn8oHwhJl
	 7pROSiGY2cb9/TDBj8vQSd51zXc9F8hhIdZ8rz3lN48MHdRpsfwKeCw/1pMuxBjYW5IPo
	 ndvGkmCjgUx1x+73JqRv2Xxrd3CiH8MRBUsdXwjwP+W4CmK92NraGG6U+J+PFSQYcJllx
	 vTVhuZ2mFIDVzlQPt9jq7XkZ7KHbw7RkPRpBeIMmfioCQF84GM9BCCPjd2ANHY+adkdYC
	 VugieVRjjP/HtL1b+9gj5y2Ob8dLkmcIURt77Z81/hMyNhC6udI3Vw7zO1wwFWxkVgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=g64fgznr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.103
Received: from SE2P216CU007.outbound.protection.outlook.com (mail-koreacentralazon11021103.outbound.protection.outlook.com [40.107.42.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D2B606A31D;
	Tue,  8 Dec 2026 08:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=g64fgznr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KHPyqEN7GZeGBflNvxWqUrFRuE+sp24fykkijuFvC4oY0f3T0I7/aGWQFDqx8qUTP3JkzIo0kB46XVqbMSdvzxF2qFBUVZrCqexKV8IiUxDvHw+1l/Z43b8eXt27Oa53KbAj3muxz2tyzNX5PHovzPLC9f0ltimeWXP9KH2sFBrVNXoxUF80e4BRNC2wGCMVJGcQW9xk1R8T19bu0wCIICNd9G9PL3dKtZKblXvPLXciNzrQHXs4jqHRoVWl1IdVRdtAoNzeR6G1/5v70tJhwJiCrpa9+BaYAQMpuGudZEmxzxD8Efa9FXoJxX0T1FqzWYIrg/508mNG/E/4CmkJwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IrdH+Tax+bnXGEO63h5WnlVsZgW+fFZ2MuIYwVyDeIw=;
 b=JDi3jbr2r9LjiZ/ZjXq0yXX0XTNjoOZ4hgBBRWrfKgcAKG42ILq209h0QG69umzyMR934SHR+h43N47xIHRKKKfdlo5np5QUdj0p++yNstSWEMg17P7fv6H5nyHLNWpU9BVrH1z/qRjYv0J9DRcP6fCqvOf717taYIYyciQNddMGessX8T+fh0to5Wm4h0bbSx+ACX/siaju8vqeHlN5rOvMF36v3T13Ccj202wYw48AnVSpN+QKwY99NpZRilxbJhI/DwLHlN4rAhEuNzidp94m1Pjdrc2YADUNcf6N/scWldWjrgreZpAItlzyfgHf1DQxgMcoMtp5LRmMpATD6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IrdH+Tax+bnXGEO63h5WnlVsZgW+fFZ2MuIYwVyDeIw=;
 b=g64fgznrRYG0aoqHoz9P9NdNFPZnH7kAeLjhXTpoB5hbZThEabrrGNoBIu1AleZvM0BQV0jh4gAsQC30KtO5DEKYcKTWZ+xmjbb5a6tSOz6DjO7xtR4QSiCguIbSIl51uxbqkeq97NHk3Un7f+Nr+/Ifw794YGFvy3w+HwV+ljgiQE482ZAIEFuVxj3ZmkArcUG+mWyJDgKq57y/kdnkMQCb9cJWaI8Qz9bav5fK3KvT/gmM8MDHgGHJ+JbTGeSoaPfRjzHHNFoiJ6SaYGWcXWX0Rgr27KUhPhJX4hJLHjo1JCqU6AdV14yprKNCptbUZutXnR8FdoH9dF1DEdyriw==
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SL2P216MB2868.KORP216.PROD.OUTLOOK.COM (2603:1096:101:287::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:12:02 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:12:00 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"kernel@collabora.com" <kernel@collabora.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Christopher Healy
	<healych@amazon.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Nicolas
 Dufresne <nicolas.dufresne@collabora.com>, Benjamin Gaignard
	<benjamin.gaignard@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, Heiko Stuebner
	<heiko@sntech.de>
Subject: RE: [PATCH v5 2/6] docs: media: add documentation for V4L2 driver
 usage metrics
Thread-Topic: [PATCH v5 2/6] docs: media: add documentation for V4L2 driver
 usage metrics
Thread-Index: AQHdhmD6f5fO5jVMZ0CNGOxd1Ap13bdSs7Wg
Date: Tue, 8 Dec 2026 08:12:00 +0000
Message-ID:
 <SL2P216MB24416FE1D8812D989B5D7870FB562@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
 <20261207-v4l2-add-fdinfo-v5-2-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-2-635dab3d0e5b@collabora.com>
Accept-Language: en-US, ko-KR
Content-Language: ko-KR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SL2P216MB2441:EE_|SL2P216MB2868:EE_
x-ms-office365-filtering-correlation-id: 71b14569-5629-4fbc-c963-08df5502ef49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261021135927099003|4143699003;
x-microsoft-antispam-message-info:
 EdCsW4FtfM1/QZ6itRmfUcSIcQHgRZIWZyLZOt0SjucyKTCk2dCJtcE8KPe5G+OnnJ5pHL7S9FgvjwPa6nAe+2tmfNnTfK3miT4fZUn/35zi6k0bKA5tAGxrXvlUeW7Y8wuYJoaOQII2AQ8bmpLot759zZ+wZiCsR1We1p1fuaBWFHGxdj02UfubLEK/pGG4wNq/o2V61qZg5hpMzdvCRwJuJfw5A4mymTsuDVLbAuLJRKiBuC+FdzXK3N54UMUYzB4NVcLYBPMBgKCRrQpSynutYy0Uqzz0qCCgi+ev3ThFludGNMljQ6mL1amRs98+6VgddTF+2Z4U4iY1LsC3XZg+r2xXTWPa/UU8kv5XIlg9h9Wc2knSIEf++lQ275l2373J861qvNUFewdd36zhdDxunOsYHeYe36bv/9d/lQF2rg6GgQWhn3kYBT8BBOTnnLxCwO2APXa0VimvJ2wken21/RiSGMbkTTqQCR13hxSaTUebYMUlUoHxNZqyLH+oIE2UMZEH2DGF0Q2SxBxNPgDWzip5OGAsDAohubGe2veD0zzRlfzHejjKRWTzRNDhpxZ7Wr90eIPAXqkjrOAcZatvr1ASmKcHbip8pa3yVcGyM5qRd2elkvqCyZCpDitgV1m2r+jljNPuiDcj0pYU1nR3PlThNDDhOp/OsOYCyHrevcRc51OwMIqDuwH+NqPjxc2+dB531751bQz6UxB6yAAG6nc3PrKsXFKDcj4a5Bk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ko;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TFRYdWNBVlBFOXp3bkpMa3RFZUlvbjdNZnJqbmU4R0VxSDhxSjdtZ0NQOVBS?=
 =?utf-8?B?aERHdnlBQmM5OFRLaUpiY3l5YlpGdWlRTmtqSDBBQ2hGOStuSEtyY1ExelFH?=
 =?utf-8?B?L1lyZUN4QkFjaDA3eU9DdnJkWUhDTDRLRG45SU1KaWk0aW10bXMzUzhBcHRJ?=
 =?utf-8?B?TVFqTG9uTWZZQVNib0dxWFN0cU1OSnFtR3ZhUEFIdnZmTkova1ZmdDh4MmI1?=
 =?utf-8?B?SnNXcFJwMU4wbmZJci9oanNzSVdjeS91dk90SUlML2RHMEZ2a2JJbStJd09u?=
 =?utf-8?B?VFZZNTdPVk8yNWcwb2RBZDU3aStFdUJTby9RbTMxMU1neXBuOG5jL01Rc3A1?=
 =?utf-8?B?MGRaSzZtc2E4MUFPUkhGVVNCSTVWVmZoUXF0R256Y28wUlRvNmR1WWw5eGND?=
 =?utf-8?B?ZVpMM1g3RDBtK0x2OU9VSVNNR0RrQXhiS2t0aEl1QTk5OWlLQWNCKzU5dklQ?=
 =?utf-8?B?SENBQllhWkNSSnRzN2tDQXJidzYyRE5qTUFPblcvRXpodXFDWHFjMHlGajVX?=
 =?utf-8?B?cTgzbCtPeHlRR0RCTUx1MjJORHd6Mkl6MnZQWVl6OVVLU3YyZnYrbkxYT084?=
 =?utf-8?B?SERKVFBlMVpkWm0xWGxCMUNsTDBXMzNKaHV0TW03ak43aWdNeENuL0wycjFm?=
 =?utf-8?B?L3BwYlBDU200eHY0cys2bnJobldFa3lLVFE0dWsxNXF0L2tOUU5Jc2RvdHE4?=
 =?utf-8?B?LzlQOWtRWGdFODkxSExTMlVXMTB6Ry9CRzZKQ21VZ3QrUDRYQkJEOWRIdEVu?=
 =?utf-8?B?cHJUMFhqUlRFZDhXSWZKdGZjSi9hNDVtSGFMNXhnUVRSdFlPQnpSZDkrL2hS?=
 =?utf-8?B?T0lGeS9hRDJDc1VoUEh0ZmJpV2E3Q05MOFRJMnc0bUhxOGM4blNPQlVLczUz?=
 =?utf-8?B?RnJtZEN3WG03eXR5TWxJcjN4WHJoeXFEZ0dHV0FWL2J4dFRuUGhLeXdEU3U4?=
 =?utf-8?B?bFM1TXhSRU9vN04yVE9wekVlMU5tSXluVjlqRXhiK3A3Nk9zc2s2QmVyN1Ns?=
 =?utf-8?B?Rm50bW1DSnl2Z3NPRXdJTmRzN3F3L1JmODRNK2RjaWxKLzBjMU0wMStWWjdY?=
 =?utf-8?B?bkxyUjJubFpzWjBUbGg1WUhTVEhRRjh1bmIvbTFqcVRQdktLVlBTcm90Wis0?=
 =?utf-8?B?L2xKTklOSWFSdU54ZE1ISUVEU2xoOGNLS013S1dvN1cwSCtrek1lS0wwUnpj?=
 =?utf-8?B?WkRxSjRNWURWcGtsSGpLN1NjbmJDVk9wVW5wOE4vVE81ZURqTy9iVkdRNTdx?=
 =?utf-8?B?bUZiNFBSRHlOVDVMaTkydk9RR0ZIdEdEVmc5RzFvVkpXYUdxVm8ybDE1ajho?=
 =?utf-8?B?QVZzdVd5b1ZjdG5iY0FNLzFZSnBlMldBcCtIbUR5TzFEOUlpTzQ2dnhPL1RK?=
 =?utf-8?B?K1FibE1rdkZwNUhBc2hEOHE0UVVLMlZGQUd1YjFmQUNKaSs0WFFoaWFPNHdR?=
 =?utf-8?B?bVl3WVRNR0xma0hWdEJHTmQwRmRXeXlHNGpKcnRzVGd3WHdFbzc5cWl2Q05M?=
 =?utf-8?B?VGpLdVNmWjBiV2xzNlAvSm1SZHVCMjExMnV2ckFtTnZKSFpaR29DQVQ5N2lz?=
 =?utf-8?B?Mjd6WWFqTVVlWEtSYmtwUlRvWXhOOGlmNkJTZGZEQlRMVFV1QXZvZEpLbTls?=
 =?utf-8?B?YTJ6Y0U1ajRDek5OeSt1S2lvQWJTWUdiY1NSbDhjakd0eEs4aHp1T0FSTDN0?=
 =?utf-8?B?azhMYXZBdm1vOGtkSDFOc0EzbnhYbTdQRGJPTTNpZUllZXl3VUdlOThmUFh2?=
 =?utf-8?B?TlQ3czQxWGRPbHFQZ2NYYXFKOWppTXJXV2U5b3BMVDFQb2p1UUJZdGVEOEhC?=
 =?utf-8?B?VHdsUjZ3cXZLNXJnbFh3bDAxV2ErR1IrL2xXMFFDYVVUL2NSaVQwTmN6Z0lZ?=
 =?utf-8?B?YzNaQW9LWmlOeUU4bURxbXlMem1HVFFKaGdYM0QxNm1NazFsT0JBbE1kOW83?=
 =?utf-8?B?dUoveThQVmVUWjZUUE0vY25jdEZhRmpIeUpZR1lUS1dFM1B4YWpueXdmVXBT?=
 =?utf-8?B?Nkx2cU5MTkhaNXlvMXZ5dVBZbHNuZnpaaGEzUm9LOWRadFJvZEFvMjZDK21i?=
 =?utf-8?B?UHcrQlBpOFB3ckR1Uk1jTWYwNytNd1JMMTJzaCtjUGhnN09RcFBKNWp3STc1?=
 =?utf-8?B?bEczdGFGK3NZZW5NRk13MkFEdjZ1SDNTbi8zb0RKcFNEeUtLcXUzek5yMTFV?=
 =?utf-8?B?cHJBK2loc3FEM040UWtiMVhlTHpnT3p5b0hES3c1UGNycyt3akZEa1VWNC9p?=
 =?utf-8?B?RjlPYnFPc0lXT0lFN3JzQmRrM3RQbE1nY0tJWXY5TjBGZDNLSUFhWFhEWHJZ?=
 =?utf-8?B?ZklZTUJ2SkhLZkgva21ZampJRjlsR3JTc2hZNWlHMHJIZWpoTzNrUT09?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 71b14569-5629-4fbc-c963-08df5502ef49
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:12:00.2156
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GYHLh18ip2T6XgIyq04YKeb5dQR3TCjhT2Dc5xCo7Vc/HgYEboXoQqfd3LJpIkJpo8Fluq8vaRMk37xo8SCjFUyFysuwGs5ZZYAlDO9m19I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SL2P216MB2868

SGksIERldGxldi4NCg0KPi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+RnJvbTogRGV0bGV2
IENhc2Fub3ZhIDxkZXRsZXYuY2FzYW5vdmFAY29sbGFib3JhLmNvbT4NCj5TZW50OiBUdWVzZGF5
LCBEZWNlbWJlciA4LCAyMDI2IDEyOjM4IEFNDQo+VG86IE1hdXJvIENhcnZhbGhvIENoZWhhYiA8
bWNoZWhhYkBrZXJuZWwub3JnPjsgTmljb2xhcyBEdWZyZXNuZQ0KPjxuaWNvbGFzLmR1ZnJlc25l
QGNvbGxhYm9yYS5jb20+OyBCZW5qYW1pbiBHYWlnbmFyZA0KPjxiZW5qYW1pbi5nYWlnbmFyZEBj
b2xsYWJvcmEuY29tPjsgUGhpbGlwcCBaYWJlbCA8cC56YWJlbEBwZW5ndXRyb25peC5kZT47DQo+
RXplcXVpZWwgR2FyY2lhIDxlemVxdWllbEB2YW5ndWFyZGlhc3VyLmNvbS5hcj47IEhlaWtvIFN0
dWVibmVyDQo+PGhlaWtvQHNudGVjaC5kZT4NCj5DYzogbGludXgtbWVkaWFAdmdlci5rZXJuZWwu
b3JnOyBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBsaW51eC0NCj5yb2NrY2hpcEBsaXN0
cy5pbmZyYWRlYWQub3JnOyBrZXJuZWxAY29sbGFib3JhLmNvbTsgRGV0bGV2IENhc2Fub3ZhDQo+
PGRldGxldi5jYXNhbm92YUBjb2xsYWJvcmEuY29tPjsgbGludXgtYXJtLWtlcm5lbEBsaXN0cy5p
bmZyYWRlYWQub3JnOw0KPkNocmlzdG9waGVyIEhlYWx5IDxoZWFseWNoQGFtYXpvbi5jb20+DQo+
U3ViamVjdDogW1BBVENIIHY1IDIvNl0gZG9jczogbWVkaWE6IGFkZCBkb2N1bWVudGF0aW9uIGZv
ciBWNEwyIGRyaXZlcg0KPnVzYWdlIG1ldHJpY3MNCj4NCg0KLi4uDQoNCj4rRmlsZSBmb3JtYXQg
c3BlY2lmaWNhdGlvbg0KPis9PT09PT09PT09PT09PT09PT09PT09PT09DQo+Kw0KPistIEZpbGUg
c2hhbGwgY29udGFpbiBvbmUga2V5IHZhbHVlIHBhaXIgcGVyIG9uZSBsaW5lIG9mIHRleHQuDQo+
Ky0gQ29sb24gY2hhcmFjdGVyIChgYDpgYCkgbXVzdCBiZSB1c2VkIHRvIGRlbGltaXQga2V5cyBh
bmQgdmFsdWVzLg0KPistIEFsbCBzdGFuZGFyZGlzZWQga2V5cyBzaGFsbCBiZSBwcmVmaXhlZCB3
aXRoIGBgdjRsMi1gYC4NCj4rLSBEcml2ZXItc3BlY2lmaWMga2V5cyBzaGFsbCBiZSBwcmVmaXhl
ZCB3aXRoIGBgZHJpdmVyX25hbWUtYGAuDQo+Kw0KPitBbGwgY291bnRlciB2YWx1ZXMgcmVwb3J0
ZWQgdGhyb3VnaCB0aGlzIGludGVyZmFjZSBhcmUgY3VtdWxhdGl2ZSBzaW5jZQ0KPnRoZQ0KPitm
aWxlIGRlc2NyaXB0b3Igd2FzIGNyZWF0ZWQsIGFuZCBhcmUgc3RyaWN0bHkgbW9ub3RvbmljYWxs
eSBpbmNyZWFzaW5nLg0KDQpJdCBpcyBub3QgY2xlYXIgd2hpY2gga2V5cyAiY291bnRlciB2YWx1
ZXMiIHJlZmVycyB0by4gSG93IGFib3V0DQphZGRpbmcgdGhpcyB0byBlYWNoIG9mIHRoZSB1c2Fn
ZS10aW1lIGFuZCB1c2FnZS1jeWNsZXMgZGVzY3JpcHRpb25zDQpiZWxvdyBpbnN0ZWFkID8gQWxz
bywgZHJpdmVyLXNwZWNpZmljIGtleXMgbWF5IHJlcG9ydCBjb3VudHMgdGhhdCBhcmUNCm1lYW5p
bmdmdWwgcGVyIHN0cmVhbSBzZXF1ZW5jZSBhbmQgYXJlIHJlc2V0IHdoZW4gYSBuZXcgc2VxdWVu
Y2UNCnN0YXJ0cy4NCg0KVGhhbmtzLA0KTmFzDQoNCg==
