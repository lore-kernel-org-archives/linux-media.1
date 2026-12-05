Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796448039;
	b=T/8RKs+mtQgQT2pyQxpu+ETL5CTnDKqHA0jZCImMrYUEkIwCsKZVkgwGgIuwXTR21J8s
	 RMy5ROX/xs4wzjCmMA7J1ExTRhOKT+eklKq1OnnM3w424aQcohEgtVoEMOjtpwevDesSZ
	 Gj3yXqAYQao/4m/GaewF2pxs6oocZ7Jui92kpdJsM6AeuwlAKZA1gm1zrSrJly3jAwcj3
	 hYrdM0YnwR80nizr9UTBXNZrHLJDHJ5TGL5Rp12F5aT2ESCVtemPedjAr45thc6knSGGc
	 EycvbbqcBDELRCkeFyErAemrP6sQ1kuJdFqOHAzWnLlfInLqQpJrf3Mj1upF+c4B5wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448039;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DwMPQB0kxZMJ1LlO6a6jgZuUZg/UZribeL1EJm68Qxw=;
	b=WTcovGUagXJxqgrEmcW9iUBKkcraqeUQmm9JaNEZPjRVKovsSGlZAWhwL3bMb2HRhK1W
	 199uamRv3UKzGe8T0/U9l4PTpMD4eGCZgmvXAkqEEkkRSSEHqBpK2XKyVl3AmviMHd2K3
	 EsTVwdJJ/DpuVbUqQcKgNR8k/WwPviV2T61DVRzwgJRuAvfGhE6UhVWu1udxa0bRDzAWB
	 HX52BfZeHu9moaTHjx4RWjnpU8dsoLwq4ASaPO2Cdn0chVyuW34q6qYjB6vUMwA/mgJie
	 m2kp4ybxN5ppWJTar73MVC5BCsVx2xT7UCJw2fKgJ2nt/+GlOwRaOruqEO8mh+fNvuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=TkEbHR8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.17
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010017.outbound.protection.outlook.com [52.103.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BF4606A322;
	Sat,  5 Dec 2026 05:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=TkEbHR8V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bVAA4QSOfL47EjtKimAJpIKvCgepzi+QOlY3S4dYYaRgduL7auBWoOK02rhvaFrE92axzAiKPcraRXvTvDDBmo3n7VmCgFnv9kJFP6bQQ6Sw3Ti+cPu/9CR4eyRttk7ZAqpQzqL6q1G12+mWneJWXoundEVSANzwKlU0zpcUVMvQU0kFYrpSUHmfzwZGSeRKUAnOtq+xfP1jrWH7vgg5byGYs7KIhtGsx/lh6eG2cK5F5IWVFvSrWh9EO0XuMrC3x6l0x6utkJkvoc7EOEgOVXZ1qrJIG3ak8W2ONwUJRSmUZXVvPHcf4k6yRQ6h5y+vBaqeHe30Vp8XtDJ4luReqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DwMPQB0kxZMJ1LlO6a6jgZuUZg/UZribeL1EJm68Qxw=;
 b=QTIrSfOmpLSBZ0USigLXH0oImxaEL4HK4AfaizgDNEHqgNu9ubnRNbMy7PTECWWeFAC8f17WAGDl9TMWZ6O9p4NXVhGFd0vUA3VOer8KB/873hccJg98BG/Z0U/Ud1VHU5xmu1ujgqgqXSiCcEH81MPA3NzRw8+vo0TQzIzhTUN7TzVDZbsSaYHW8GfYLI9JWoHk+kmJk/ohBhZaGRUu7EWCRALi1l1YdrshjQx0+uHt3bkKLfZ1ZmvRkxIZU75FnhgA7NrmCCmmoyjJssc6kPsMSaJDZ8YRDmogo0FkWa/DNe9Kk+6SwbKWV+203i8O0MyY5FqQJ6quNJ+271nZDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DwMPQB0kxZMJ1LlO6a6jgZuUZg/UZribeL1EJm68Qxw=;
 b=TkEbHR8VIX/l9YN6Y87NmQCiFFHcdz6XilvwhQeg3jZn+7EwDEHfzjW7oRV23AP0r/6OFsdCdkMYKmiGpld+wlF9JubrTFd0xd3LYQEM1J3Lxfx7FQWh8zoif0q+imYIA+Jsy4GFWfiaCqhu9tyCjvQ76Vonl0vChVONcN4o1fTj++Wo0+QGzHftSJl2oQgNNiE/l9OyoUi4jM2FoQtQ/ukY0AKn0U0h0p5bVpm7DCxnUpEIiYN7fBkk7e1+8Q3lW9AyOl4kvcI+R+iufviy9qLyXU9AEUUha+ze8I+vdFHUOUo2NCg/qi15uWlV0s1hwgbjjECvdH0DkCyWfiOtsQ==
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 (2603:1096:400:37f::12) by TYRPR01MB12806.jpnprd01.prod.outlook.com
 (2603:1096:405:1b3::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 05:20:35 +0000
Received: from TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64]) by TYCPR01MB11607.jpnprd01.prod.outlook.com
 ([fe80::def3:5bc0:3bf5:6e64%3]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 05:20:35 +0000
From: Zou Jianqiang <jq.zou@outlook.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"byu@xidian.edu.cn" <byu@xidian.edu.cn>, "25181214217@stu.xidian.edu.cn"
	<25181214217@stu.xidian.edu.cn>
Subject: [PATCH] media: dm1105: guard zero-length I2C writes
Thread-Topic: [PATCH] media: dm1105: guard zero-length I2C writes
Thread-Index: AQHdhHhbJVLAenZ9r0WdAdKQuFQOHQ==
Date: Sat, 5 Dec 2026 05:20:35 +0000
Message-ID: <20261205051421.22330-1-jq.zou@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB11607:EE_|TYRPR01MB12806:EE_
x-ms-office365-filtering-correlation-id: 53c0e505-7a4c-494a-a13f-08df528f7dfd
x-microsoft-antispam:
 BCL:0;ARA:14566002|5062599005|51005399006|15080799012|24021099003|12121999013|19110799012|8060799015|38102599003|25010399006|8062599012|31061999003|26104999009|102099032|3412199025|440099028|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?WWtvNG1MU2paNmNmT1RSbUtqZHhEeEhqNGFZcmQrTEdMcVlJYkVIeGRnYm5m?=
 =?utf-8?B?ZmdnRXFZc090bHBPK0VYNEN6WUFxV1NCZTR4L3lhU0FTYkNiUG9RMmc0VHo0?=
 =?utf-8?B?cWNzUStsQTJ0N29WR1BJbHBhdnNuYVFKTjkxMkhyQkdVMTY1dGFRb09OMWlx?=
 =?utf-8?B?TnBEZk5Fd2pRM2hVU1pldlorV3NoK2h6bnNPU21LWE5OaGZSQURNQ2pOcnhX?=
 =?utf-8?B?cHNsY1NSa04xbEE0bVZOeG8xTGtBdjUwYUtnTEZHbVM0bFh4NlA2a3NkNzVx?=
 =?utf-8?B?Z1VSNHFmVC9TOXJTZ1k3WVZOSmppYVJuRFZpeUgrUjg0WUE5ZDJRVUcwRnQy?=
 =?utf-8?B?UDl3eDNkL3BUTEdMY0ZFeU9senUwR2psaEhzeG8wVVA4ellPaXNsQm1iOFE2?=
 =?utf-8?B?VlptbWZQMHIybWxnYmo5UUx3Qk5JNUVMSDVMaXo5RjUwYXQrY0ZOSmVGTzM1?=
 =?utf-8?B?Z2x5UktvSTNyQUN3Y0V0OC9lTVB2WStPdTNTcTVkUGluMDlqMkt3TDZ6N29z?=
 =?utf-8?B?dXlLVmlIYXhERXZJTXoraWpIUGs2VzU0RWZWVGhBdXBlKy91djdlQS9kS1Vj?=
 =?utf-8?B?WThBRUpROXVrNW5vQ2JuT05hWXcvankveExYRWdvZHU3TlZnRC9jS05qTU9v?=
 =?utf-8?B?NWd6TjRaQzk4ZWY4VERYb0c3ZHdhTGdCODl5aS9PeXE4aXdKdS9ZVnltbnZI?=
 =?utf-8?B?MGtjVXBSMU1DQVBOR2w5TnJtYXRGNEZKZkxQWGxhQ1Fpa3dnMkJLbWs3aHMv?=
 =?utf-8?B?cmEzbTJXRjhkR0VOVUtoVDhwU1p0ZXpuaWpWVE9aVXROYUppQThPY1BnOVVC?=
 =?utf-8?B?eUdBekx0a1F3cFBsYy9XckltYXpnZm5VYTgzVkNYR2hPeG1DZUhGOFZIb3kz?=
 =?utf-8?B?LzZXK2g1QnBTbmdTaHVWcXVhVVpTQ0VGdWREKzdQZUsxeFhvcnhEemdZQzMr?=
 =?utf-8?B?ajQ4T2c0VlpjV2FJK0xkeEVGc1dCdGROVXBhcDdCY3kyejRJMExlMDJ1YTgv?=
 =?utf-8?B?WGEvc1dDWGIxK0dDMGVXbDVUM2lqN2xSK25GbUtRVE9udmFRcTlWYjg5UENo?=
 =?utf-8?B?WVN6RDVVcFVpL1Q0YU9CemUvTkJoVEtTZGVHOFAydUdWUzFhZWFmQXo1TXA4?=
 =?utf-8?B?cnE3YlFqbjV3NTJCTFhTY0tkajFmdW9OcXE0ZU50RG0velBTNFVYcmY2SnQ1?=
 =?utf-8?B?b2lpZEFqV2diVHJvd3MzOXMrOU8zd3JEb0YyZktzMHgxb1A1dkVKd3UwNFhC?=
 =?utf-8?B?eERxNU5odEVkcHhzcGtnMCtNZW5rODRnOHRjUDBnRWtuZEw5U3dDSzZyODFn?=
 =?utf-8?B?OHMzUERVanoxT1pyOTlKcW0xTW9HY21vOUpyRXBxTVVxUEM0cWRaNE93MnI5?=
 =?utf-8?B?SEVPSlh4VmdYSkE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?U2tOVVhBK2oyTW10QS9RWE5CZi9IYlVUdGRKc3Z1akhFZjR6MmZOS2ZQMVF2?=
 =?utf-8?B?TTl4b3ZyZXUwNW43ZDRNZW56c3hCbW1oQXJaWDBzZjRxdEx6ZlA1WlFIUGVw?=
 =?utf-8?B?a3lPMENtbVRkR3pSVjluSDhzUkRLMWZYb3lwQkU0cklsTFJLMzd3NFEyY0RC?=
 =?utf-8?B?UEVOcDBxMFZiRjBRWHdTS2pPWkRxa3ErSXo3dDVSSTJsWUVSNTJMdWxkMXRW?=
 =?utf-8?B?NHQrUHN3ayttcXhPR2ZIT0h4dXlHcncwOVZpdU1NK1F2UCs4RUtGTEdKL3p6?=
 =?utf-8?B?YlkrNFFwVk5qaVJkRkVFZVduemtLUjJYcm1QRVN4Zm9DM2JxK3k3akRrNUtU?=
 =?utf-8?B?NGNjSWFsdk9WeGFKR1ZNekRxbGxmNjRBK0hmQVBLSkh3a1pnUWVCb01wS2hY?=
 =?utf-8?B?TSswK2JCN3FPUUc2MEVmckpDbWY3YzUzdldGNkJURXV0WS8rUjdjNGpsT2hI?=
 =?utf-8?B?ZG5NNTBNQ3FmK1NUaitDZDUxZHhzQ004VW5HdlZkU1pIMzl4UE9FT25idjls?=
 =?utf-8?B?T1FnbWkwOXZST01pZHhSOGMxYWVtWkt5VzBUSml4VEIxUEpQKzlzcDA0Nys2?=
 =?utf-8?B?TjRHQ08rcVk2ei9BVTJlVFBhYnBIUWNIdklNMzVtQU9LdXdoVGVPMnFWb0h2?=
 =?utf-8?B?cFV1Z0ZvWDNlQllNL2lISENOWHhiVXcvQjdEek9sZFNRSGI1NTJUUmFib2Fp?=
 =?utf-8?B?RFNOMUZDMFZTdmVFR1NBanBRYnRMeUhkaUdxRTdiOHRCMk5zSWV5aitOUlI4?=
 =?utf-8?B?SUhrUGFIcVFCR1Qzdm1Db1dTb3pjYWZVU0tDUXdtK0ZxaEgxVkx6MGszaGUv?=
 =?utf-8?B?ajdncGJwdTR5a3pqWFlHdlZ5OWZJVmgweHIyVFgvWktoYm5Sb2FBUE9FVnF2?=
 =?utf-8?B?RmdNbEtpQnozcSt5dTJLcG1GUjdDT3pGR0JEVkI4ZjIwRy8vK0xUNUVzQXY5?=
 =?utf-8?B?NXZaRmJoUGQwMjJnbGRoWXJSVTdaL0QrM1c3NXBxa0twWllNWDlOM1pXbTRi?=
 =?utf-8?B?REdMT3p5bjJIOENDQ2RYWVRaYTFlZFo4V1cyVzBES2VoZjcvclJ6V1lqY3lx?=
 =?utf-8?B?MVh5UlFZcjVZMWhOMXpIb2d6YlN5WVpmc2dMalpmdTl6STlEV3grWEFRYy9K?=
 =?utf-8?B?VmV6QktuRHZnbytlOWkrQXY3M0loeExxVWovVmVQc2YwZmJpaVF4YlEwbTBq?=
 =?utf-8?B?SjI2dm9iajdpRWdjODYwOXk0aS9xeHhmakxETE9WbWFMTEhPelhJaTVHdWhq?=
 =?utf-8?B?cC9qNGRHbTYzc0RubDNMQWh4cXUvSzBSdXltZlZKSGh3L3o2R2RMdUE4NHZG?=
 =?utf-8?B?WnFpZkdrWXQ5d0dVWDY2UVdWZDJjQ2pVNzgzUWVYQ1NNeFpXelRQK1FiKyt5?=
 =?utf-8?B?RW9qMi9BczVrUzVlVE0rOUUrZ1h0NTVFajNwYUJkUW8yRC95VVNqQ1Mvc0tY?=
 =?utf-8?B?WitwUjh1SHh6WWNyK0pua1dOSFFBbkZqMWt1Wmg4NElNVDIzOEF0TyszMzZq?=
 =?utf-8?B?dE9CaWdDYzJDVVdTejQydTlpUFpyaVV2K2JTVjR0U21DOEZLTGpqMFd1QTg4?=
 =?utf-8?B?YTBqM1g5RFdmaXJHR2lSc0VVUnZ4TnA2Vi9qVUY4VnNYZTE0ZjI2UTlHUk1I?=
 =?utf-8?B?TlE2ZjNKM3g5YnpEb1l3N2hveG44RG12WVJ3d3c1cS9PQnhGcnNVQUtmSmgr?=
 =?utf-8?B?TldrKzVUdlVhbWpVUS9aRlFLKytOZ05Wbnk3MDFhSGhxSjNOUXF4L0NGdmhy?=
 =?utf-8?B?WnRaWlRtbUIxdGp4aHk5NjUza3RyUUtIanBHb3RoSmwwa1pPeEd2NmVVVUth?=
 =?utf-8?Q?paW9rTC4DVK+ojTk2NZgO76Txx2k6s21DcGEE=3D?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB11607.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 53c0e505-7a4c-494a-a13f-08df528f7dfd
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 05:20:35.7409
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12806

RnJvbTogSmlhbnFpYW5nIFpvdSA8anEuem91QG91dGxvb2suY29tPgoKZG0xMTA1X2kyY194ZmVy
KCkgcmVhZHMgbXNnc1tpXS5idWZbMF0gYmVmb3JlIHZlcmlmeWluZyB0aGUgbWVzc2FnZQpsZW5n
dGggdG8gc2VsZWN0IHRoZSBDWDI0MTE2IGZpcm13YXJlIHBhdGguIEEgemVyby1sZW5ndGggd3Jp
dGUgY2FuCmNhcnJ5IFpFUk9fU0laRV9QVFIgZnJvbSBpMmMtZGV2LCBtYWtpbmcgdGhhdCByZWFk
IGludmFsaWQuCgpDaGVjayB0aGUgbWVzc2FnZSBsZW5ndGggYmVmb3JlIGFjY2Vzc2luZyB0aGUg
YnVmZmVyLiBUaGUgZ2VuZXJpYyB3cml0ZQpwYXRoIGFscmVhZHkgaGFuZGxlcyBhIHplcm8tbGVu
Z3RoIG1lc3NhZ2Ugd2l0aG91dCBkZXJlZmVyZW5jaW5nIGl0LApwcmVzZXJ2aW5nIHRoZSBhZGFw
dGVyJ3MgZXhpc3RpbmcgdHJhbnNmZXIgYmVoYXZpb3IuCgpBIG1pbmltYWwgcmVwcm9kdWNlciBv
biAvZGV2L2kyYy0wIGlzOgogICAgc3RydWN0IGkyY19tc2cgbXNnID0geyAuYWRkciA9IDB4NTUs
IC5mbGFncyA9IDAsIC5sZW4gPSAwIH07CiAgICBzdHJ1Y3QgaTJjX3Jkd3JfaW9jdGxfZGF0YSB4
ZmVyID0geyAubXNncyA9ICZtc2csIC5ubXNncyA9IDEgfTsKICAgIGlvY3RsKGZkLCBJMkNfUkRX
UiwgJnhmZXIpOwoKVGhlIGJhc2UgZHJpdmVyIHRyaWdnZXJzIGEgS0FTQU4gbnVsbC1wb2ludGVy
IHJlYWQ7IHRoZSBmaXhlZCBkcml2ZXIKdHJhbnNmZXJzIG9uZSBtZXNzYWdlIHdpdGggdGhlIHNh
bWUgcmVxdWVzdC4KCkZpeGVzOiBhNjExZDBjYTAwNmYgKCJWNEwvRFZCICg5MDEwKTogQWRkIHN1
cHBvcnQgZm9yIFNETUMgRE0xMTA1IFBDSSBjaGlwIikKVGVzdDogUUVNVS9LVk0gd2l0aCBkbTEx
MDVfcGNpOiBiYXNlIEtBU0FOcyBpbiBkbTExMDVfaTJjX3hmZXIoKTsgZml4ZWQKICAgICAgZHJp
dmVyIGNvbXBsZXRlcyBJMkNfUkRXUiB3aXRoIG9uZSB6ZXJvLWxlbmd0aCBtZXNzYWdlCgpDby1k
ZXZlbG9wZWQtYnk6IEJpbiBZdSA8Ynl1QHhpZGlhbi5lZHUuY24+ClNpZ25lZC1vZmYtYnk6IEJp
biBZdSA8Ynl1QHhpZGlhbi5lZHUuY24+CkNvLWRldmVsb3BlZC1ieTogTWluZ3l1IFdhbmcgPDI1
MTgxMjE0MjE3QHN0dS54aWRpYW4uZWR1LmNuPgpTaWduZWQtb2ZmLWJ5OiBNaW5neXUgV2FuZyA8
MjUxODEyMTQyMTdAc3R1LnhpZGlhbi5lZHUuY24+ClNpZ25lZC1vZmYtYnk6IEppYW5xaWFuZyBa
b3UgPGpxLnpvdUBvdXRsb29rLmNvbT4KLS0tCiBkcml2ZXJzL21lZGlhL3BjaS9kbTExMDUvZG0x
MTA1LmMgfCAzICsrLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlv
bigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEvcGNpL2RtMTEwNS9kbTExMDUuYyBiL2Ry
aXZlcnMvbWVkaWEvcGNpL2RtMTEwNS9kbTExMDUuYwppbmRleCBhZTQ1NDQwNDIuLjE5NzQzMDcz
MCAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZWRpYS9wY2kvZG0xMTA1L2RtMTEwNS5jCisrKyBiL2Ry
aXZlcnMvbWVkaWEvcGNpL2RtMTEwNS9kbTExMDUuYwpAQCAtNTA1LDcgKzUwNSw4IEBAIHN0YXRp
YyBpbnQgZG0xMTA1X2kyY194ZmVyKHN0cnVjdCBpMmNfYWRhcHRlciAqaTJjX2FkYXAsCiAJCQkJ
CWdvdG8gZXJyOwogCQkJCW1zZ3NbaV0uYnVmW2J5dGVdID0gcmM7CiAJCQl9Ci0JCX0gZWxzZSBp
ZiAoKG1zZ3NbaV0uYnVmWzBdID09IDB4ZjcpICYmIChtc2dzW2ldLmFkZHIgPT0gMHg1NSkpIHsK
KwkJfSBlbHNlIGlmIChtc2dzW2ldLmxlbiAmJiBtc2dzW2ldLmJ1ZlswXSA9PSAweGY3ICYmCisJ
CQkgICBtc2dzW2ldLmFkZHIgPT0gMHg1NSkgewogCQkJLyogcHJlcGFyZWQgZm9yIGN4MjQxMTYg
ZmlybXdhcmUgKi8KIAkJCS8qIFdyaXRlIGluIHNtYWxsIGJsb2NrcyAqLwogCQkJbGVuID0gbXNn
c1tpXS5sZW4gLSAxOwotLSAKMi40My4wCgo=
