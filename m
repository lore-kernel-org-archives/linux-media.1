Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710604;
	b=34gXHRbumCVR8H8XnSwEhnwE5k2e5NI5YWy3no/9nR6o63lT1KRgboquPjpy80QhVW6U
	 piUG+uHVQB9LiVBXWjnyQx+Au1CDFg4BsewEWvgsXT/G1svXyvNJZydMk1+62Ib6cfbH9
	 fVkNiH3y3M715ckJpyPTwupUQFIrMqMEWvvtlD1fpEcz89Q9c/SK3D70py6fFBYiau7Sp
	 32p49IMTVyipUe5CQ6E72QFAM/u/Mz2YD/IlnEaSFc8QF7zxT/wc1+YYwnEahG9GZJDYV
	 ipwACIEELBBYZa5nI95T24e99T/geYqVzQaK//1rrTzJ0MP2u05M4LoBPUV7fnPn8Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710604;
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
	bh=Csv/xf5LsbW7e5ZHgSjECn6JPq9wJRs1yDtANo2DPI8=;
	b=qwlDENaOrJpr3jXs9gMXLXPUhZp/2RC4Thbe2oAHSEkBlvJc+EaMrb6AoK0fbJZ4yFR0
	 X84RfgM2cFW8kQEu+Cp98Q6o0XR85lzQ0c8GevA9B9vRL23/bTSAOzEVuQqH5OF5RIIGH
	 8us+RNEYMtmGks8N2qJd0QNGvTWMdK9FPxGlXJ7XUHpqR6/5z5Hq1LjiEhrDTEBaSdWK1
	 Z3aeR6c8UPFwDjm/JOmG70qnV1zalUzaG7ceOo43eao9b1J25/RsPR4V6Dcwy6Y+veDQ/
	 37Mu8ECR3p/jgolhOE1xbX3j7XJ+72YCK8P0Wc7Oevo1lQItTGUSxasEF0JDJaxhxqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=bWoLzjpc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.87
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022087.outbound.protection.outlook.com [40.107.43.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21EC606A31D;
	Tue,  8 Dec 2026 06:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=bWoLzjpc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VCAp2RxBef/VhzUC8/PyiI0nAQT1cskLPcc2AdvFHbXCOaPDklHjFK7kCJFiwlukHbgSN8KmlbnasCXualmBiWJ3xvELkq7D6uwNyJhg8GEmgUMpGy9c1O3bhwZoPWiFe30JZmHh7IYDPuHGeP4DUCV5PIu19EhinCKyAdYyCre0SnSnt36SPLF6w4iuQ48xstlKDaiwMThOMfw4jisIZu/HhkbIvL1tCl2Rrsk3yWg6fMVQe8fJy9G9mwOS0vB8Cco9E6WSA4oy+EfKOu6qIuCeQ8DwZzLMObZRSdTq3ewAjYDU/NJZOV6AcQgqhtgijbKV1zfltD4UeF/aOayjQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Csv/xf5LsbW7e5ZHgSjECn6JPq9wJRs1yDtANo2DPI8=;
 b=wBuLq9t8Z9JF2VKq0pHY4FrObPub+be5PqYuvHdZgsWvxCsLmuT9+PhZU+lIfRbBpl56//KiTqQHO1TwKGWKLogqt8QoZeVM4Myu/dSMlI0xWeZIeX376Xb8QllLOYYQQDBhtw1+SFQF4vHi9b1wIeFaHUt+CrW7ijv9ysbJb0tUUlXZunpnrbYKvqANxfQhBY/ntv84GF8+oV1cwhzFEa52ZBh4JE/JkoZ42K7+C2nlXiduvVNtdgod59WIIA9jgsvzhUrZt/SYGAMWRJmvcs1NctHM3PTvHa87yhM7ab0zE2ND9FjnORcOq/YxnKIkV8DtNm/iXnpQ2x7bLvKtZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Csv/xf5LsbW7e5ZHgSjECn6JPq9wJRs1yDtANo2DPI8=;
 b=bWoLzjpcDm8mPOw6uqcAFFHSGPxVn5f+b+czYObWtExwC3AQCX9NZM+r4bngNCMJblfz+h0VBz4MvyOte/jkbRUP93HhkIhBe9xkBHvl7k3LcQhCgyPhCqbOXve26B7BS8mzSiRe6Wqik3jW/8UUWnPmuDQjpKzxVImoKVLm4c5x0eVr/RTT1wa/eLH+wBswgNfoO3mGnPoiOsC5X6wtq9jSZ+oEoNSvt5mkHFaJAlW8FWKzgi4nBp99HPvy/YCMIAZT6HvHDpfpt7eIOyZlk5qfJRi0TTO6Ha/fgJPZY6DcssxD1GDitKyR6WXuEpokk0r7Vy9e2Cdu/1b+/ZjbHQ==
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB802459.KORP216.PROD.OUTLOOK.COM (2603:1096:101:30a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:16:39 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:16:39 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Nicolas Dufresne <nicolas.dufresne@collabora.com>, Hans Verkuil
	<hverkuil+cisco@kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "jackson.lee" <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: RE: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Thread-Topic: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Thread-Index: AQHdhhi/Cg1CX8i3pUmgsD6JMTAzZ7dSo+8g
Date: Tue, 8 Dec 2026 06:16:39 +0000
Message-ID:
 <SL2P216MB2441D120AE8613E385B88266FB562@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com>
In-Reply-To: <20261207070100.2593211-1-shunsheng1218@gmail.com>
Accept-Language: en-US, ko-KR
Content-Language: ko-KR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SL2P216MB2441:EE_|SE2P216MB802459:EE_
x-ms-office365-filtering-correlation-id: 48014e38-fc7b-46c2-dd85-08df54f2d1f0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|261009223027099003|38070700021|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261021135927099003|261021123027099003|261026121527099003|261022105027099003|261022075727099003|261022113327099003;
x-microsoft-antispam-message-info:
 /esSe+Qvg+ztKIM5EA9j/W3GPfcGBW7N5lY2mW5J0ld3Beq6wGm4iJPioBBPrZ9fICskGeUvndhzCKV26pdY3OGMaITE9tVvZKC6BRpZn6UKqce6dB9eT8v+G91IOG3RnZHRuwkUe5prBwjc8IybS9fPaRluamq+w2yIMVYVtpVIQx1J5IrOtejwGs3roMltjxt9Pw9KeHygTtMtGpv9YiqOKppH3te5LjOamIdzp55sJxv48LtrI9QsMBAOXvnYOZSnZojB2asEq2ZZrkbyZJziCf2dHSeMfEZhlvQAX5J35dP9ksLmy06+kWYPwiZmer8fdTwQ0bsVDYoGI2G1UpWChaiYeMG0EiMReG0/Xt8SHSE7sGO6SWgJ+qmr2XWBe6FeRLkBF2UJbkVHdu5Dar5b1lRhml4gfyjrR5EIFFzDkmdAh5cg5gij4b1Fm/8giUt8o61fwTiP9k9XPEeZVF6sPgZB9J2K+tLuNQSvULbHmQn8OJDPcuhko/ifdayyvHJV0yTHo55zQ5Idc0Rig5OyLbSTP/qDDo8yAU7VvnFeJtCCiPcdOzl3E8QNgxjrXjge7BUWRflqWFhuPN7uPzDqvWKNff/ph+Xd9Mbl7VqyiYy2ojnuqF/1nv85HVTagS+yO1pKg/6lX3QryHZZSDDgJcuclATmLABWS4s3JAz9XMFLeVOgLaeay00d9vunDINK5aHiAKqpU1ArKAIAPw2qCjuKxyBPFUiWZPqVLfk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(261009223027099003)(38070700021)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261021135927099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022113327099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?HqCwLZqcFhG7PPahD8Zih1GsoP2uGbET1ghoetHs6rS01/wHiynF3ix0FNEO?=
 =?us-ascii?Q?6nnC2FqNOq3x3c/2h6fuXjYs9VOGjk1s1cOCXeLPNY/Mz8GDg23p1LZi9Kv/?=
 =?us-ascii?Q?VbCO83K0ox7KIlVnzPsU9vFET0QA/VvptvtdJ5rK2Gl1uURq1LfFivlzAOt7?=
 =?us-ascii?Q?jUneR7LYI8cSRVlBF3uoVFIU06bx9KKW4lf8H9vW6ex9pJfxvHqLnFZhAkwl?=
 =?us-ascii?Q?hxR4Zsya5yWGdn3gViwTpbKT90pBehVH9f7UEeFg12jRr5UHrhXVE1bydeng?=
 =?us-ascii?Q?3ZRntVsTATzmFDlmfuZo3RotPT32tKQl8gU/+hNMfxjhbaP0SXKF5Ja2W5w2?=
 =?us-ascii?Q?mWq7anpl0G10C77u1PNHSWeDXxE5GgnSy0xUyxZq0iO5x2NOd8Vdo4IQmpaM?=
 =?us-ascii?Q?/oj9I7siVa5i/RLTHXEZJ8PS16S5qD5tJON4P82s1fKEfAug4tPgq24GiuPQ?=
 =?us-ascii?Q?SwdoBLuBsYe07UGGeSGnOp0W3kest1oUMgzGQoB4rb02VTIQX/nevVeJWyzi?=
 =?us-ascii?Q?Q6YokUcy7nkqZkDdHy8TciLOOGGiWEVf1WcsZIvfEz9Ogz+OwOSOOcuF036T?=
 =?us-ascii?Q?esbmg0Iqo2hJibAGJyVjNLsaz10EWy5CxDlNzGer3dV6WMGrdF3vTJLKCGGQ?=
 =?us-ascii?Q?pOjBpOGckmD8cChVLqEE8EYilodhE+57IZkxs+P/lwicuyPoyqPjCFRTX8ae?=
 =?us-ascii?Q?L0KWr3SrxAz2R1+AYANJx5JjJmqy7ZdIdZ+7eslXEfek1iLh2mArMep9EZjo?=
 =?us-ascii?Q?IK16wtyC2QWT7f+IdjvhOAX3RETbz2i4qW5OnqYuSGrGD/GVeIs5cAlzFEgy?=
 =?us-ascii?Q?CSFMcxs8V+5EEcapT+xgww/KcIVHnsII/wjm5P3zW3GLby7U89DCuN2y2tK/?=
 =?us-ascii?Q?whcV0lAy8w0nZc8RYL42VXaiiaAZZvwYGW4Ko4mWE20qR214D2JqLB2kr4e/?=
 =?us-ascii?Q?Eiw+d+dpvws2tFSO7ugtWjXSGsmrBcho2+Loat7LjoZsIj4x3mnrpyxVaQp4?=
 =?us-ascii?Q?bVxer1T5tW25DNTSaR6OtUd613h5qV2Rdz4Me+swDYbuIgd+BWPXYXgMNgQa?=
 =?us-ascii?Q?6eRaUmlmc1RxP6zSp8YKGW48tQzm6IFnO1MkocVq2WU+HC8QLID1GEglA1ec?=
 =?us-ascii?Q?qtQ/htAlFBz71DnuU+UF7mVtMnFzkLq07kYtuI7AwNWXjNrZBHAUxB5fX4uA?=
 =?us-ascii?Q?vCavuhL3meLo/Ar/cSXiAi7huFuhEv0XMyRhZlG4s636AdQr33IEQeDRPjoX?=
 =?us-ascii?Q?LZSp9qLoKLTl2z4DU37LSvF0rKCDrr4TgIumfFImKBFmjP/COON0Nc+8Rpc8?=
 =?us-ascii?Q?FN4k65yWJetMEqPMLxhH4LoV1mvPWvHHd6YDWiaVuhhCmtzd5hPiqgVlQQbo?=
 =?us-ascii?Q?B/37YHzelT+gLli0yFiR3yhpSOOFqQEJdQcvtvv6avaDCC+P8m/VkF0rQLHI?=
 =?us-ascii?Q?LL9Ts5gCNZsZxT//kvv95MaeuCn/qvkCp7Eot/KWWBN7XMjGSCLLVQezTPPl?=
 =?us-ascii?Q?6XyREj6738ePGnOZ5uWHwYhQTAbYNw3d/gDMOF1BgCzI5LMcpCe5/g4Ap6lF?=
 =?us-ascii?Q?H9jzmQEjnbiR75sWBgmuFdJdjv8LMXYv+qhIBTU552pgBfP4qiurkpryKcaB?=
 =?us-ascii?Q?HK6qWmuPGIZGsog4Hx6MNEbD8Q+FFTgmff+/MUC/Z3D5A5kKH6XuC0Ahx/n5?=
 =?us-ascii?Q?YwEsKst35PBRR5whhj79EELeuV1l9ISBi4Z87kZHCSZ9rF8kkXuhueT5pVAp?=
 =?us-ascii?Q?LJoKdA+xgg=3D=3D?=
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
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 48014e38-fc7b-46c2-dd85-08df54f2d1f0
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:16:39.0568
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8izynlwOXvyzLl4jgsk1VzCtgQov2FQMwejJS3ALpNRZ5WlZH+/ZoBTDDYbspEOWrkhDyjB0XwxRc5SaiGyDxm41PhH9bH+W+FUzZPf5NSg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB802459

Hi, Yaohan.

>-----Original Message-----
>From: Yaohan Li <shunsheng1218@gmail.com>
>Sent: Monday, December 7, 2026 4:01 PM
>To: Nas Chung <nas.chung@chipsnmedia.com>; jackson.lee
><jackson.lee@chipsnmedia.com>; Mauro Carvalho Chehab <mchehab@kernel.org>
>Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>; Hans Verkuil
><hverkuil+cisco@kernel.org>; linux-media@vger.kernel.org; linux-
>kernel@vger.kernel.org
>Subject: [PATCH] media: chips-media: wave5: protect instances insertion
>with irq locks

...

>---
>Compile-tested with W=3D1 on x86_64 and arm64.  No physical Wave5 hardware
>is available; tested in x86_64 QEMU (KASAN + DEBUG_LIST + lockdep) with
>wave5-vpu-{dec,enc}.c and wave5-helper.c against in-kernel
>videodev/v4l2-mem2mem under concurrent /dev/video{0,1} open/close and
>IRQ list walks (unpatched hits list_add corruption; patched passes with
>zero warnings).  Scope is limited to open-path list locking.
>Assisted by AI (Claude/Gemini); all code and testing reviewed by the autho=
r.

Please use an Assisted-by: tag in the commit message, see
Documentation/process/coding-assistants.rst.

>
> drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 8 +++++---
> drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 8 +++++---
> 2 files changed, 10 insertions(+), 6 deletions(-)
>
>diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
>b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
>index 180aac74884e3..274e96dd6a143 100644
>--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
>+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
>@@ -1894,6 +1894,7 @@ static const struct v4l2_m2m_ops
>wave5_vpu_dec_m2m_ops =3D {
> static int wave5_vpu_open_dec(struct file *filp)
> {
> 	struct video_device *vdev =3D video_devdata(filp);
>+	unsigned long flags;

Nit: move flags to the end of the declarations.

> 	struct vpu_device *dev =3D video_drvdata(filp);
> 	struct vpu_instance *inst =3D NULL;
> 	struct v4l2_m2m_ctx *m2m_ctx;
>@@ -1987,13 +1988,14 @@ static int wave5_vpu_open_dec(struct file *filp)
> 	if (inst->dev->product_code !=3D WAVE515_CODE)
> 		wave5_vdi_allocate_sram(inst->dev);
>
>-	ret =3D mutex_lock_interruptible(&dev->dev_lock);
>+	ret =3D mutex_lock_interruptible(&dev->irq_lock);
> 	if (ret)
> 		goto cleanup_inst;
>
>+	spin_lock_irqsave(&dev->irq_spinlock, flags);
> 	list_add_tail(&inst->list, &dev->instances);
>-
>-	mutex_unlock(&dev->dev_lock);
>+	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
>+	mutex_unlock(&dev->irq_lock);
>
> 	return 0;
>
>diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
>b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
>index 34ec681feb166..108fa61f7c830 100644
>--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
>+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
>@@ -1586,6 +1586,7 @@ static const struct v4l2_m2m_ops
>wave5_vpu_enc_m2m_ops =3D {
> static int wave5_vpu_open_enc(struct file *filp)
> {
> 	struct video_device *vdev =3D video_devdata(filp);
>+	unsigned long flags;

Same here.

I reproduced the hang on TI J721S2 (Wave521C) with an open/close loop
on the video nodes while decoding and encoding. The same test passes
with this patch.

Tested-by: Nas Chung <nas.chung@chipsnmedia.com>

Thanks.
Nas.

