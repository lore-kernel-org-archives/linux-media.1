Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348447;
	b=apqWnxwSWczbetrye6WzluYg2b3qCf8vd8lGHtRr1bKN4vihBeCM4CaqP+NGSa3o0zYi
	 Bp8Yi21qf5InEL22LEl/2lijJ9tdYPo9x0mnQjkKLpCj4gZH8TUya2uMEAfOnVJ35Kx6u
	 tZn+IdH+hTK701saMoQI/8oxOTijkVwshUzMwPx4Av5TlK3+1ghbUpnT1EfaYoDqS6oDA
	 TDtChkcdoi1fkjBGSlnPRkqSLfo/IBvnoYaJy8bgDddlZch2yREhPU+yKqTREeHEAOixN
	 q8qRXWlzSitxMMU6VgVIkvd7rwObOpVJjub9ih57GvhKF603GsZcZEnZAfTTgGtoiAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348447;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=HREj4pNCi/IM8Ek3ceTkrC6ela2DX4WJuy//mgGnOQY=;
	b=aSzAiWMROJhsJxwmBruea4MNxw2FMs0oxv+9aY882hlTmE3TeHFf+42XBFTwHe6de94I
	 TT4HnZ4RjyBxoTWXxPsI9ZO1ez4whRVivUSTUl2Gi2UHfhGieiKvLTKHaS+N1NofepfcX
	 H4FALeqzeoqcD/w1oD+DJ8G6+PAcqMSaC7llwM+t9biwLBFrq9nUiB+q8AYbhzgYhlS+O
	 nm+FF2vPiFWI4GuUNJ/cxhLUFfw4puRrpSZvaxcDVM5t6R7JlyYfPkoNPWKQkegEg/35R
	 1at+kFg5Byqa/9Co7Scl4uO9GTpFIiqLTW2dVx8HOnPPeaE3Eed2ZN2YdkWJROgK1oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.132
Received: from MA0PR01CU009.outbound.protection.outlook.com (mail-southindiaazon11020132.outbound.protection.outlook.com [52.101.227.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3950606A31D;
	Tue, 15 Dec 2026 15:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fr/i4mXPT5PgLLnLowrX2s7SkyY00IHNFSR8r/diLU8Swk1DuryGPU+x10MDZXNSr4HEKHhL8nQqUU4pf5JrAgMfvFRDpJ2W8kW/oqvMtrt4Kgq78l+THiQHliABRwVtILlGUACRh3kb5/7a6gCv37VzzIdVhRqsLNfb48KyT9QXpzuwmjprd80oWMoOcummfTSAWtH/7zdH67fkjR+9tqMFl76515kyQ39fK+nH18MhJgLJm7xZQ0KH4jis4dZ3X3DOMpBmq+Pi7envmik0RkjRe+MovaB1h9bZNlVIHkG3qgK4XP1QAjhTzvsks2f7lT7qG+P0WoyBDG79h6uvaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HREj4pNCi/IM8Ek3ceTkrC6ela2DX4WJuy//mgGnOQY=;
 b=USf9vgWi+N2JnHBft6k2nb38QBwgJjAyjSUNS8sbm1kjweWma26MwvejKsUtdWOTvwwuUFWP0668PU596x7UuwM9VgL9he18FDf6uaTReLX7boDgvQjqxSrjDJf802Zn9DBBJcoV6BTo5rvpfOoxAMt7xXA+udwj5Tgk7CGt2JpaOhYp1gz4HJrz7jhGU8sKfYy2bJApqEoTqzaFbp5rV1H90eM40gROYMM68SgLssb0PPtqVCWwPTkDsdLyCV3whrDDFQcUhC1iur79VYGXXgN4CoEzegjKwGzdp16oRbhor9WihVx2lIMBHOuJbfZMA3cXDURTHsTmxSkkn/dnxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Received: from PN3P287MB1829.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:199::7)
 by MA0P287MB1808.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:d8::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 15:27:21 +0000
Received: from PN3P287MB1829.INDP287.PROD.OUTLOOK.COM
 ([fe80::ce63:5749:b390:508b]) by PN3P287MB1829.INDP287.PROD.OUTLOOK.COM
 ([fe80::ce63:5749:b390:508b%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 15:27:20 +0000
From: Tarang Raval <tarang.raval@siliconsignals.io>
To: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	"sakari.ailus@linux.intel.com" <sakari.ailus@linux.intel.com>, Laurent
 Pinchart <laurent.pinchart@ideasonboard.com>
CC: "jai.luthra" <jai.luthra@ideasonboard.com>, Himanshu Bhavani
	<himanshu.bhavani@siliconsignals.io>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, Mehdi Djait
	<mehdi.djait@linux.intel.com>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 11/15] media: i2c: os05b10: add 12-bit RAW mode support
Thread-Topic: [PATCH v6 11/15] media: i2c: os05b10: add 12-bit RAW mode
 support
Thread-Index: AQHdeYYv2ipv+uHQX0OyfffluWpm1bdcfISAgAG672Y=
Date: Tue, 15 Dec 2026 15:27:20 +0000
Message-ID:
 <PN3P287MB1829CA9F183318995DEA90988B5F2@PN3P287MB1829.INDP287.PROD.OUTLOOK.COM>
References: <20261121070107.1768-1-tarang.raval@siliconsignals.io>
 <20261121070107.1768-12-tarang.raval@siliconsignals.io>
 <MA0P287MB217821F9E79801627822986688502@MA0P287MB2178.INDP287.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0P287MB217821F9E79801627822986688502@MA0P287MB2178.INDP287.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN3P287MB1829:EE_|MA0P287MB1808:EE_
x-ms-office365-filtering-correlation-id: 23b2a497-73a7-4a19-8c21-08df5abfe904
x-ld-processed: 7ec5089e-a433-4bd1-a638-82ee62e21d37,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|56012099006|261009223027099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 QroWdwck42qdq7Jfbp3NqDf0arLeGhSEV8qA6NFVng3VBclRofwegW+Skwz1jDdp0ogh+jezcP9zmzXghO//AGUO16nb8T4nxks0VRYX69kD36O/YAjKvkpsLLAKrq+bwigieQy/xpHcmexFtkBQBrOtyOsB1JUVm3Pe/ko5XmeVYLp5Ayg3Rbt2hJAT9HAsYqjd+iJUHv66rSkR3IQPx/fs9EyC71z1w8TNoSdx5eHJ2w+Pxm0Z/J7kJ0vzMm3PA9qAr/+9hrTxzTURsZajgr8l4256fTZ6XGrzE65dhH1fJJUHGBmK0V2gY5P+/7pyCUSJtSv4EJVSTievk6ugnIMTdseLZ1hj54EsDSPZWWv5d1A1ZjWXvXO8jB5FoQqfxCnqAP9v+j6rt3aunc81aErAWbT2U6B/Ad2xxQbMqNmD7kUk9Pvav1zC/wxV9oof4xCrPC7jnUmmloL6v9gHYhwq3sYGqm1t3UFiaqegrz5aM/5zf9oBsJDPwwqzgHRiqXC2Lqf7S2ZK+3QXFkKTvvtSkGMx0HM11o2VqR5X8IRHc7TU9hImpqYDyy/YfKPUYR53ruS35GjlhkW3OaqmnZmw4H1FXXjFxvPTJXcLimJXuehzUYO5w+HdVhVviKPY0WeT+63W+2JSW1KpU3bdBDm5IIJCA04h6jx/kaqzY2HvD61NKcLbNOyr75Bj0BYnQBladbihjdSQ/SPJPTLCK32klq4Lu/CpYodbSUVaMgo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3P287MB1829.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(56012099006)(261009223027099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?IhuEoJZ2Ppx2C0N+PtBkTt6YexSHk5lSf+VFcUnGcEVhx6uq/9X1aHcdUw?=
 =?iso-8859-1?Q?ucNbB/DRHm2y9ulqoM8EcenTUukC1RAUzbmgh86paIonaVHEW4KLEUZy2H?=
 =?iso-8859-1?Q?rdgdNesudNoDoo+1edRy2SP2vLopqniambGXo478nmM96QOHaDl/HcDEWR?=
 =?iso-8859-1?Q?6cR00M3UnpjTY3fMR2MoaxP5ivAJrdJsyUhL45SxTAu5F7061HaZwL1wqR?=
 =?iso-8859-1?Q?q37BTv0TiCLficD8ryLQGerFMJt1cxImy0Rk/5wcozEVX+auiS+dOBOMUO?=
 =?iso-8859-1?Q?5ycjCvrxr77xTUm3avZqvHEYEM7iOia8RSLeBGv28kmIjMv1qq0uvk8BqS?=
 =?iso-8859-1?Q?mpIhnoDCEp7Nop7QC2uUzWq3iSAv2gUqh41uppjRX+hvKeeUOZqX5zSyWg?=
 =?iso-8859-1?Q?IHrhPUVg6WhAy94UNY+HImmnr3wN/WBDqo01IUtKCMWTp3hHw0nOCUD/fB?=
 =?iso-8859-1?Q?LicnTsZdkAJJVrDx45qsRH33yL64N3tAa8psO0UAs8nWIc0hsJvUNnm9PP?=
 =?iso-8859-1?Q?M4THtt6gjW47CfQ4KtKuTHbGD6NFsDGYZoGGb+244YG8I1vvGTZsxC2mO3?=
 =?iso-8859-1?Q?Br2BB2lj2aOYTimrNGoZEoc2KfOxQfv0bfvOeTKt98eAxzcHFzEJ1dPGho?=
 =?iso-8859-1?Q?pFzNVEbzStDkbUiuLg1OQRPfa4B733T+UaqQNpxRAYHLH8jTEAw3xJMoEB?=
 =?iso-8859-1?Q?/Y7qjpCk6LMhUdfdY2AoF1zkisrqL0RbcjXK5nIdCjlO3D2qjX0i9Qgu7q?=
 =?iso-8859-1?Q?gQTehDOxvRMDjcUZaaQ6Yiktfhlolmvn/lWDdymMftDsHTZQlwQMRsvKaU?=
 =?iso-8859-1?Q?mWuoi/grkd4vfXUJyXnKwltiXQSuTiOCFKyjE1CFjY9J+XaPtaySTj2Lp3?=
 =?iso-8859-1?Q?05HBrEcAWGliYk0qZjkDgc33edOmh4YWpz6hxU87VKg3fQw7rUs/FuZpYf?=
 =?iso-8859-1?Q?AFAPKPzhH0mLVDUGjeug5WDO0HBSuFpnJPXJPbZ1lMNaUM8ucy8FjpTErk?=
 =?iso-8859-1?Q?0l/yblU05NgGm7fRK5k5zT8vhNCyLxd0LqGc/GI7yXrd3gSSCjLH2EDXpQ?=
 =?iso-8859-1?Q?EYWcKcJh1g6uSeju4IjtZDUkf3zuJ3vc+qCTd5yX1n6Wk7Di3en3aRGnVI?=
 =?iso-8859-1?Q?+WH15CIQMnHCmSbio7RCoc2fAHbRW4+4Muk9wnrzt+j4jle/omZdV0F6oL?=
 =?iso-8859-1?Q?5O3SX0my1igguM9/I1D1ezoNlC68QY6XCF7U1/ihoC9ZMA8vlZ14dNPD1y?=
 =?iso-8859-1?Q?WDk9q3lCHJAmvwcKTPJ+XmUlIejQkCsgFFa04J7aU2VrgHsF+ecY89n8HO?=
 =?iso-8859-1?Q?kVk5XjEWUO1jNBEBP5fnZAAnNhKKMcYA/aduruGJQ4GrcPfFnDqHJG1jW8?=
 =?iso-8859-1?Q?CMEwIuc153kSzxL50Ls6OeBzzoZXRYXtJAuqFjti7nNR/SXGpswfsjvvJC?=
 =?iso-8859-1?Q?9skMSTCwhBRK/rdCh0A+/B5Yl3n+o3Jt0RPWHedvgTBxWE+0ZjU5HDWpLo?=
 =?iso-8859-1?Q?40E5CDE+Fsm60OsUmWBPb8VIpieiNPsL/EZVXaPeXBq/9ZB/bAVZqwkq+u?=
 =?iso-8859-1?Q?fBN+irTGQc64sGXG38tjiQl832TbCUOpJcqh2SXP4Vhn16VAUwc1/2yMJP?=
 =?iso-8859-1?Q?ce9HrowHxsfPEeFU2oLtd3wdgQF2BJYBTA810vRXT4wAmO6hOqxWypC9Sh?=
 =?iso-8859-1?Q?Z35HgetjbKGbSAglgHIpj6eleoRk6w1gKqBXEpPdjxytPSF6Qq/jSXXglg?=
 =?iso-8859-1?Q?Eu3UNMwgve5UX7hIqeKPtVpW/ZBDrHH9K/YjEj8+kJyfaVYcnl32mT4GeX?=
 =?iso-8859-1?Q?HhWWRnlC8QwU7WwskiAjK+emIT8KHRE=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN3P287MB1829.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 23b2a497-73a7-4a19-8c21-08df5abfe904
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:27:20.4085
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: USfalUYNBM9OL2FxhQON/I9NgeRT0J1rM9PLBGa1H8IiXmSONYoM45Vbpjg6ZnAOGEmFgf+TSUwYoWysC8N6gFWWJcamhdVSwM5zL/yC3RY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0P287MB1808

Hi Elgin, Sakari,=0A=
=0A=
++ Add Laurent=0A=
=0A=
> Hi Tarang, Sakari,=0A=
>=0A=
> >Expose a 12-bit Bayer output option in the OS05B10 V4L2 sub-device drive=
r.=0A=
> >=0A=
> >Add a 12-bit mode table alongside the existing 10-bit mode, extend the=
=0A=
> >enumerated mbus codes to include RAW12, and select the correct mode tabl=
e=0A=
> >based on the requested mbus format in enum_frame_size and stream enable.=
=0A=
> >=0A=
> >Signed-off-by: Tarang Raval <tarang.raval@siliconsignals.io>=0A=
>=0A=
> I noticed an issue here. According to the vendor OVD file, for 12-bit mod=
e,=0A=
> register 0x4814 must be manually set to select the data type at=0A=
> which the camera streams. This ensures that the frame header is set accor=
dingly.=0A=
>=0A=
> While testing on RPi 5, CFE rejected the frames because the header=0A=
> reported 0x2b (10-bit), even though the camera was configured for 12-bit =
mode.=0A=
> As a result, libcamera streamed black frames.=0A=
>=0A=
> This was not the case on i.MX8MP because the data-type check is skipped,=
=0A=
> or perhaps it serves some other purpose. I'm not sure :\=0A=
> you can check this in imx-mipi-csis.c, in the mipi_csis_set_params() func=
tion.=0A=
>=0A=
> The following check must be valid for i.MX8MP:=0A=
>=0A=
> if (csis->info->version =3D=3D MIPI_CSIS_V3_3)=0A=
>         val |=3D MIPI_CSIS_CMN_CTRL_INTERLEAVE_MODE_DT;=0A=
=0A=
Elgin, you're right about 0x4814, confirmed on RPi5 via RP1 CFE's=0A=
csi2_errors: Last DT =3D 43 (0x2b), with every RAW12 line discarded=0A=
as UNMATCHED. I missed it testing on i.MX8MP, where it doesn't show=0A=
up.=0A=
=0A=
0x4814 alone isn't enough for real 12-bit output either. 0x3022=0A=
only sets the output width, not the ADC precision: 100% of pixel=0A=
values coming out divisible by 4 confirms a 10-bit ADC result just=0A=
left shifted into the 12-bit field. The real fix needs OmniVision's=0A=
full "Linear12" register set (around 30 registers: analog/ADC=0A=
timing, black level), not just the data type tag.=0A=
=0A=
drivers/media/platform/nxp/imx-mipi-csis.c, mipi_csis_set_params():=0A=
=0A=
if (csis->info->version =3D=3D MIPI_CSIS_V3_3)=0A=
        val |=3D MIPI_CSIS_CMN_CTRL_INTERLEAVE_MODE_DT;=0A=
=0A=
INTERLEAVE_MODE_DT is what makes the CSIS compare each packet's=0A=
CSI-2 data type against ISP_CONFIG_CH(n)'s DATAFORMAT and reject a=0A=
mismatch. It's only set for v3.3 (i.MX7), not v3.6.3 (i.MX8MM/=0A=
i.MX8MP). I couldn't find a reason for the restriction and wanted=0A=
to check whether it was deliberate.=0A=
=0A=
Laurent, was this a known issue on v3.6.3, or just never revisited?=0A=
=0A=
Enabling INTERLEAVE_MODE_DT for v3.6.3 on its own isn't safe. It=0A=
surfaces something that looks like it needs the same per channel=0A=
handling: UPDATE_SHADOW(n) is per channel, but only channel 0's is=0A=
ever committed. On i.MX8MP (fsl,num-channels =3D <3>), channels 1/2's=0A=
ISP_CONFIG_CH/ISP_RESOL_CH/ISP_SYNC_CH writes never latch, so once=0A=
interleave mode starts validating them they immediately report=0A=
false "Wrong Configuration"/truncated frame errors.=0A=
=0A=
Changes I have made (please correct me if I'm missing=0A=
something):=0A=
=0A=
- __mipi_csis_set_format(): configure ISP_CONFIG_CH/ISP_RESOL_CH=0A=
  for every channel in csis->num_channels, not just=A00.=0A=
- mipi_csis_set_params(): loop ISP_SYNC_CH over all channels, and=0A=
  OR UPDATE_SHADOW(n) for every channel before the shadow commit.=0A=
- Enable INTERLEAVE_MODE_DT for v3.6.3 as well as v3.3.=0A=
- Read CMN_CTRL back after writing it and fail the stream (-EIO)=0A=
  if the bit didn't latch.=0A=
=0A=
Verified on i.MX8MP: with the fix, forcing 0x4814=3D0x2a now produces=0A=
continuous Wrong Configuration errors and the capture fails, as=0A=
expected. 0x4814=3D0x6c streams cleanly, channels 1/2 included, with=0A=
no regression.=0A=
=0A=
I'll send a patch for the OS05B10 12-bit fix as a separate patch,=0A=
instead of resending the whole series again.=0A=
=0A=
Laurent, for the CSIS fix, could you confirm the changes above I=0A=
mentioned before I send a patch for that as well?=0A=
=0A=
Best regards,=0A=
Tarang=
