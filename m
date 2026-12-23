Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010292;
	b=EuOdVmx5HoWyf3pnFOhWI88NYSA+ZelIzcHn8LIBFOIOmj1/5JJuocawAvk2TFszOLze
	 FyrXt+gZcunexjDLj3q1iXvjsa1+dk/ggkwfdvk5zpGQOmMKs3/UQ3EaxPmjKD1R1oDpN
	 lacQ+cZ7zQ7UZweGefgAbQVjwmrHqqi0QwDO6bbyO/hX+m3NEY8PgQy0jfuEKTANBSIdZ
	 pRIf8VPEyNWG0Zyrq4GFxJiT7S15NqkZXFPebDiZsA+st8w0ZOV2aMsVTdo03GAVloKKk
	 3AHC2Gy8jrP2uvS0xxLaZhbGHUjDvuXq2txzwXfIZUbL3EDcikTs1kt7eQmhsniymjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010292;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=48uc2Jtci/gMirW9taNTgqvmLoj3CFv0DpVFwJZOO28=;
	b=ME9I4dPS1wic24L5oANMMaXZg/aAeT58y6YJf2iRqYnS0oeQeIs0ZP7OX7oA1FWa118G
	 kpqSNaW/BMBvq2qsybtUGlzbGfqndBRWxFx62tXhD66Y82IaBKEddhGu/dP0z2npYrJkF
	 cpFjO4iiyCo7CsmfR5HS3QGzXU7zYBzHLxX7rBdCKCQ31o7KHQwZa6XC/m3U0i5G4OfNB
	 mP3Y+CMiVy3OLd1Ke6DSPnOH7WkkoA4DEtU76nnV0PUBy0nDQxpDMjWa+/a9beMrWPOEQ
	 116FqUL3/YELE0K/usW5H5hD5GfRfBwlHjpYpO82yD7LmuUzoPweDoR/dDrFmQBFaRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NnUEV2jp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010033.outbound.protection.outlook.com [52.101.229.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3AE606A31A;
	Wed, 23 Dec 2026 07:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F3AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NnUEV2jp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W750D+h1n2/5AD/ntoWj+HDPMQAyPPhfmSHmzhxiM3o8+T8zTgHgV3Ssltt56z2yxd9ZBzBoEneixCh74KobvGKf2wFHS3mar1BpIpqr0/wt5g+PugiP5SPofXU7lphGlFePR5kpZWroDafxrGx8JR/6kKgBPKmIZ6M14bnA9j2f9PxuLN+3oVpQydQJdrXYOkA+OLcEYZaDQIfyRZhb56IdMyU4pSkapmhbniOx5th48OirNwU6Kg3xHCMS+XIHVqcUEbbJpVWJgtJNN6nP9yqRVtZrvxG9+X1kqusDbzlCsGvLSe/h0IPXI4RMIFOEFOyYGS6bWdlNtwLUdOze6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=48uc2Jtci/gMirW9taNTgqvmLoj3CFv0DpVFwJZOO28=;
 b=mkmJ0u0AnSCn4nGKc5yYe2a4tBr+qaXjc7ZrcIZjc2pPEJsKzO6KyokBGt0ODBEhhkXASnrMvowfFcHP+Yjuquj1HGfpWj/vTkPe+ioz3QOUDli24OWxb5JgB5273UYUn1+4YqZn3GVVODBeFHFkkZtvLyi66AMRflDnn5e+5vAlVpOhXdi5J4c4R0WOK2ne/Wbo93jeNTqICNmKX2oRRKfRxfc1DCbJSuy/2qeHOxht19qKKIiw0pKfmu2lyGN4TTinZN016rYW7kS5f7aG8Vm3gJcDXex9EhE4pBnGk5SFrGw4ZEUnR3idY+aGmjhMHj2mKBLh/pj7/4TH+YeM9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=48uc2Jtci/gMirW9taNTgqvmLoj3CFv0DpVFwJZOO28=;
 b=NnUEV2jprpqMnX8FlX7TsiF5yG0PHlxqvDvzrMKgVB1tHvphYP5m/mgPM9xda/MYKPwPV9Vlalr1VfppEtlRuxcWG3oyP9sU6KUoPwdHk+M7prxh8++1PMKA51QMhJZ7l1oRIKa5RncYqln9wpHT2tYC1Enyqj3qXzwx70Jo8VA=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB7265.jpnprd01.prod.outlook.com (2603:1096:400:e4::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:18:01 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:18:01 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: "biju.das.au" <biju.das.au@gmail.com>, "laurent.pinchart"
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, geert renesas <geert+renesas@glider.be>, "magnus.damm"
	<magnus.damm@gmail.com>
CC: Hans Verkuil <hverkuil+cisco@kernel.org>, paul elder
	<paul.elder@ideasonboard.com>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "biju.das.au" <biju.das.au@gmail.com>
Subject: RE: [PATCH] media: rcar-fcp: Suspend the device on system sleep
Thread-Topic: [PATCH] media: rcar-fcp: Suspend the device on system sleep
Thread-Index: AQHdklSAIDlHMo915UK5No3V3gtFkbdqNeyw
Date: Wed, 23 Dec 2026 07:18:00 +0000
Message-ID:
 <TYYPR01MB6603C72806643124F7B9CF398627A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261222203904.1216313-1-biju.das.au@gmail.com>
In-Reply-To: <20261222203904.1216313-1-biju.das.au@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB7265:EE_
x-ms-office365-filtering-correlation-id: 09ce30fe-3853-485b-42a8-08df60c4e0b5
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|10067099003|38070700021|261021121427099003|261022075727099003|261026140227099003|261102130727099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 Bzg6Mdj/mwDNCGhcRz3+Y0oBpXHDTshv7KHc5lzBaateE4rQkW2ceQ1vp+43SaXcpFgtj6tw366xn3hTLY0P3BoJNz06W18BcBdK0C796Qshin2oR6f6P6cvBcDoCUwMrgzV8+PsDomgqw6yWIaoTet/B5wf7KaFIrntmXuWp8VrijB52MIODYQuE9HC0aqlUEs9DsQNqOEzl88fYA2p7Rd+to3IVVbpmpm1kJc3W21phNsoUr1eVv1wGaIUfj9nMruzLbZog1zquLL16MK5mrr//Hn39GxJGUhv3WgGjg+V9ssQYyeOYX2V+zAjkhEHgf8z7cPEjYOlBbDG5mNw2PBthwUwmxzU39FfzkH9RLDs7FKSC+6BDGOwUmMTuyeVPe1lhFzLAbuvHmjwa086SPtd+bAq168my3NzKo4vVt7cRBzBNMjAXhl0kgbCgKrnLLpenMxTXqqQ14Ynah26OQGzoK701dK3uBYbPw2D/le+FgRZaKSYmaws/cFwmLfOmycel6JCWrIiuKwIicW2eOvwTm1UJVYYxqsPzsYwqTkNTNSOBQRXZ9vnbw1c8w/VzpJMIcaxNTKC4JeKBOeQayTbN3OHsbE27GG6ZyuiAvRVNlbjX8ChbY4roel/yhaDqluEpipl7jxz1fmG2DhcmAw65RmqLgQM4fkDgpE2DHJjit7i5hd/y4bvC9+VJ5CAvbXzltD2Z8Itx4g/HbSohDh6pDCS1w+V/XDzrEwCpS8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(38070700021)(261021121427099003)(261022075727099003)(261026140227099003)(261102130727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Qp7Q7C0EyS+DJnk5m6OmXs15GZPHFBLrQk2RiCU331SUNFXS/GyRDakgXFAh?=
 =?us-ascii?Q?ag1HAzWSLFoV6L94ysoMWOVxCnoqh0G+J9uL1LhaVwpSjTrTF/IU2c/pMTqS?=
 =?us-ascii?Q?jNRNUQWJEt9wk7QaWCH9YtSXC30gf5bEk4xxfqfQ89sjzNTav0FmVG7gpsVo?=
 =?us-ascii?Q?H3X0+9iUCNkBc9Lf6v+e1STGoum+VjwJDT50tGc8LmUYIsKlRPy/KY7kXHr1?=
 =?us-ascii?Q?zSYaZZRDIQAh6kyqEKLvZKRkVefd3coZemXNr4NEOR2zqu6tKnre4aJv828q?=
 =?us-ascii?Q?ynzwsm56ark7vS4abEYwa9SRt7lTPNfTW1Ne7tazDXwquA9C6jgyrDmdV6JF?=
 =?us-ascii?Q?zOXpHXJsiuMLYhTYmEvSq+As1/F5WyQSHbKfaCYlgvjcEe0AOesTa0maYmD8?=
 =?us-ascii?Q?FPoMYhDGO+QutIZst0X3MFOCjh+4u+7lDyZCSZQnvPtj7c75nGJjW97Bvu5z?=
 =?us-ascii?Q?UoTXy07F4Xjy1dQqi5PUMLGXx1JYPCaJOfxiAR8SlzE8+czcukFvuYiy5NyD?=
 =?us-ascii?Q?Z9QQcMpcFrtm0vRzT+osMPW703z5S6RTq7lO/65nlyka3EqjcAdtZnWMKc4O?=
 =?us-ascii?Q?yLZslUFKjzY879hoBOA9ymU60lHKmluUUApSWiq9aET5griMMUK8bfi1uz3e?=
 =?us-ascii?Q?87fFWYcPKg59wJ0iQ/465iP+qziAlBQLyn0mHNWE6KNTputtwmjvXHeuC7oi?=
 =?us-ascii?Q?oEYlce2i+CdNAP1HZIHjlO6Hgi5I2cw1IeVg1epTFmKAD7sAjJOVETH0EOIE?=
 =?us-ascii?Q?QftvmTlcmGXMvAvuIUzAEshGWycbDTfebtf4fnOE2z3IYrYW9n5ob3nWTTNo?=
 =?us-ascii?Q?o1+4ZKh2twIuPfsus4hzCyhowO0kCmyekKRz1snj0wqqgC4gIMuxPzM0e3gV?=
 =?us-ascii?Q?ilmz6APJC1FxImeNYLJI/1gv6ogI9F5mLEu5GgbXhCiLuzMwMigLXPrnOi/z?=
 =?us-ascii?Q?s4JNhCvJsx2fdG2i+p7YJKwE3e3ZoPuJymYxsSg+2ZkV6E/HFtE84sVtq0Nt?=
 =?us-ascii?Q?5dJ9LzEGekP/kLsZoIO8Xcnn9YvPA5qmJ3ZduDUdjAbkUW05cGPYeeuVUg+n?=
 =?us-ascii?Q?98G7GqkiwmbT4shNtzDaZg7vqIiqfaGbaxf2kbJ4WMODbwT6mr/ySPltYsen?=
 =?us-ascii?Q?8Z3dMq+EHiXSfgbEHKzj8wDBcfnQku4P2ETpNDw8F/xUssYnTGoWB5M5XX+5?=
 =?us-ascii?Q?mXiQyZJdJ8IMCizpe3CSXJ6x2xT3ZP6xUT5fBVhnXVCiAiB9OS3jApTRGoEa?=
 =?us-ascii?Q?TdDRSaG69U1/7lwEZXcHgdrQ0evbqMq7V7J8nGdBCNYhlCMHJENbycvFN/a2?=
 =?us-ascii?Q?/nZIC8c8fdluTyKaJq44oBvL+Ky5WuSkYaRSZUtbvlN46dP/Hjutzx4sOJgP?=
 =?us-ascii?Q?HI0N7OdijIpUKGH+awSRUzBHyG8bA4AuwA5LG8sPjUPJoCfUiZsXiHsE+ugn?=
 =?us-ascii?Q?sRx8tWTugv5F1G+IjeCeMvb5tjKY6Tv8vVZB0EUYt3NH3/YcaNpdjMdjpRfi?=
 =?us-ascii?Q?5bjKi3dyr5rRjm/s6QCWiMezPPXGgIoXtVV0TdJ6oU6UURP/2F2OYowUPY12?=
 =?us-ascii?Q?ACIJ7YUXd2aOuzi4puPvxM1ydROB7FEYzw70Ph8dkS3cBnSSbeiJYYCylqSC?=
 =?us-ascii?Q?LCu0CWIygtG3itqkeav38ZddXppxwy2tOqYOpI0cE06IdP+hj7E/d9deqSD/?=
 =?us-ascii?Q?fyNfymrkZDV+DOoCB8WUAGt0Cbl0To517xDO4soVWJLpiczsejiIrvcObPFY?=
 =?us-ascii?Q?uWitD9DvpQ=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09ce30fe-3853-485b-42a8-08df60c4e0b5
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 07:18:00.9501
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2VSY+8mU2mQJidxSXiXIThfL2Xg/jB80GA30PuB8CEGHlg1Aupl7tqX74zYxcBTS25ZpD8kLPDTb9VV33TltcQmLPP2ctMOWL1nlD8amyzE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7265

Hi All,

> -----Original Message-----
> From: Biju Das <biju.das.au@gmail.com>
> Sent: 22 December 2026 20:39
> Subject: [PATCH] media: rcar-fcp: Suspend the device on system sleep
>=20
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> On SoCs where the FCP, VSP and DU share one reset line (e.g. RZ/G3L, LCDC=
_RESET_N), the FCP now
> requests it as shared. A shared reset is only asserted or deasserted in h=
ardware when the first
> user deasserts or the last user asserts it.
>=20
> rcar_fcp_disable() drops its runtime PM reference with the asynchronous p=
m_runtime_put(). When
> this happens during system suspend, the PM workqueue is already frozen, s=
o the FCP runtime
> suspend never runs and the FCP keeps its deassert reference on the shared=
 reset. The hardware
> reset state is lost over suspend-to-RAM, but the reset core still sees th=
e line as deasserted. On
> resume the DU and VSP deasserts only increment the count and never reach =
the hardware, leaving
> the LCDC in reset. No VSP frame-end interrupt is raised and the DU fails =
with:
>=20
>   [CRTC:45:crtc-0] vblank wait timed out
>=20
> Add system sleep ops that use pm_runtime_force_suspend() and pm_runtime_f=
orce_resume(), so the
> FCP always releases the reset on suspend and reacquires it on resume.
>=20
> Fixes: fe39b5f05004 ("media: rcar-fcp: Request the shared reset control")
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>  drivers/media/platform/renesas/rcar-fcp.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/pl=
atform/renesas/rcar-
> fcp.c
> index ab5d792372ad..0821ed7fc769 100644
> --- a/drivers/media/platform/renesas/rcar-fcp.c
> +++ b/drivers/media/platform/renesas/rcar-fcp.c
> @@ -211,7 +211,13 @@ static int fcp_pm_runtime_resume(struct device *dev)
>  	return reset_control_deassert(fcp->rstc);
>  }
>=20
> +/*
> + * The asynchronous runtime suspend queued by rcar_fcp_disable() may
> +never run
> + * once the PM workqueue is frozen. With a shared reset line the
> +deassert count
> + * would then stay elevated across system suspend, so force the suspend =
here.
> + */
>  static const struct dev_pm_ops fcp_pm_ops =3D {
> +	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
>  	RUNTIME_PM_OPS(fcp_pm_runtime_suspend, fcp_pm_runtime_resume, NULL)  };
>=20

Another solution to fix this issue is to drop fcp_pm_ops and
handle assert/deassert of resets inside fcp_disable and fcp_enable

--- a/drivers/media/platform/renesas/rcar-fcp.c
+++ b/drivers/media/platform/renesas/rcar-fcp.c
@@ -110,10 +110,21 @@ EXPORT_SYMBOL_GPL(rcar_fcp_get_device);
  */
 int rcar_fcp_enable(struct rcar_fcp_device *fcp)
 {
+       int ret;
+      =20
        if (!fcp)
                return 0;
=20
-       return pm_runtime_resume_and_get(fcp->dev);
+       ret =3D pm_runtime_resume_and_get(fcp->dev);
+       if (ret) {
+               pm_runtime_put(fcp->dev);
+               goto done;
+       }
+      =20
+       ret =3D reset_control_assert(fcp->rstc);
+
+done:
+       return ret;
 }
 EXPORT_SYMBOL_GPL(rcar_fcp_enable);
=20
@@ -126,8 +137,10 @@ EXPORT_SYMBOL_GPL(rcar_fcp_enable);
  */
 void rcar_fcp_disable(struct rcar_fcp_device *fcp)
 {
-       if (fcp)
-               pm_runtime_put(fcp->dev);
+       if (!fcp || reset_control_deassert(fcp->rstc))
+               return;
+              =20
+       pm_runtime_put(fcp->dev);
 }

Cheers,
Biju
