Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.225.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244940;
	b=41S0AFp3DeWp2qE80sehXkgxe4pajg6AABeW7je/pVT5vUvZNUd8EH+JrHbhHqHU7vlH
	 wVFbEPwK7ey1x6YlMgdk+uHY3I9+YYyBHTxR6TVYZfXgaGmQDmca73UhbKtKENimibecY
	 jju8jUCZJC0HJ1hk7Jkehyhgejo9+gofQ+KgfMQt4e5o6JvN7lkouUgw6v1HXWG+8huay
	 oR0EM/4yBvMdyl1O0jM+Y/fOUXagpLW8+/aq+Li2hYSaG9lyy24QuegCRauFIhH++UVQw
	 Xhxy9/vai2HEs9BAUAW5jYWbM200xIW7C9nx1u4ykQK2+csPv/bb/EwvQG1qdokV59Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244940;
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
	bh=PcyFhVeGU+nQvIDhWNcCxdyYG8KnlcLQxWFdy/1aQMA=;
	b=HOKCUNAd7VGM5ALnHYAEUtZd66NBiaJ1w2K3nCXtpXyVOJBQtzs9EKQczDOUOERvve+Z
	 RpOHW42HBijYxaM8M2XpNgHk++F3kk4p01dofwOKLq12NH4/MidG+nt70cYYXvX1pl+yt
	 craNPMjJWcn3enBKFs6B+JH1NHSPmpTkwD2NBB+JJbTZQ9NZqWSoL+fdvR21EMLqpWyvF
	 w5nZ2Kx+6KtUmgrkajwI14NbTRC2GR1DZgznoLGG4R2XXt6I5wlMImFV8BdfeSkA2Wo5B
	 BsT2vU6s41rWDE1UdK24ywXzepMqkrzSztvYNSsi0nozDoLpxGcwBDmaMFGfNUHnwiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.225.80
Received: from PNYPR01CU001.outbound.protection.outlook.com (mail-centralindiaazon11020080.outbound.protection.outlook.com [52.101.225.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47B5606A31D;
	Mon, 14 Dec 2026 10:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HucniKfoo9fTQzXr5KBzxHBwlNHiVKDJBpTO83TAza3U5ATFtL78TagusrlCqWyuIMxGldmidMjxg9cvWlbKcgOTu5eN6iSJDOpeLB/kUTxixjwWdUfgw1X2Fbi1RJEzykETU+ymyqT0A3ZQt7GDBl/K6qHM1kDnBTW8s4jVCLSsLyNL7isBNhHSzvcu7e2UYGHorM2K/mFWX3U2E32LWxowTLi1nd/98sgpCRxB1+L/CYvGQNDAg7Zrl+OIuhNeXEXK4QB41qP8pcyAzBHcbZVXM639baW0lFYlfRPRf9L9lQEK126yINthy3EWye6LRAPVhXmznoaGC+JgeLFj0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PcyFhVeGU+nQvIDhWNcCxdyYG8KnlcLQxWFdy/1aQMA=;
 b=YGzAQcMoOV8qba1wjZ4G3H/EEi4XQEPN/vZIDCb0avfOHZH3oF3X+oiGUNQBFgVxGn8a1wqGMiJZYsG29SGkSnsWoD8t8SSiZKO3gcphkdx8+JYe4dTlKMdPe+j1la6ci7AXe233Uz3P7B6PyUtt6gQiIzdm8ngyYCe7hEJOn67a4N5GObVpTEW786fRqeT7bpybiunvh0yYja6PHwL+UnlaC3Fy8tMWSPVyEeHxJ8fGcpaNXA1WqTGIAjGuHrdZohX6xzWKfy0jCV07i4bvtLjblPG2V1H9KAXtt1oLxBzNYwzvKpFri3w3XVboZi7hVtZdjv5rWa3ZvNo/056s3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Received: from MA0P287MB2178.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:11e::14)
 by PNZP287MB5404.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:289::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 10:42:15 +0000
Received: from MA0P287MB2178.INDP287.PROD.OUTLOOK.COM
 ([fe80::f8da:c075:cde1:e167]) by MA0P287MB2178.INDP287.PROD.OUTLOOK.COM
 ([fe80::f8da:c075:cde1:e167%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:42:15 +0000
From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
To: Tarang Raval <tarang.raval@siliconsignals.io>,
	"sakari.ailus@linux.intel.com" <sakari.ailus@linux.intel.com>
CC: "jai.luthra" <jai.luthra@ideasonboard.com>, Himanshu Bhavani
	<himanshu.bhavani@siliconsignals.io>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, Mehdi Djait
	<mehdi.djait@linux.intel.com>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 11/15] media: i2c: os05b10: add 12-bit RAW mode support
Thread-Topic: [PATCH v6 11/15] media: i2c: os05b10: add 12-bit RAW mode
 support
Thread-Index: AQHdeYYw0x5BrbvevEi00Ok6euhlgbdcfD+L
Date: Mon, 14 Dec 2026 10:42:15 +0000
Message-ID:
 <MA0P287MB217821F9E79801627822986688502@MA0P287MB2178.INDP287.PROD.OUTLOOK.COM>
References: <20261121070107.1768-1-tarang.raval@siliconsignals.io>
 <20261121070107.1768-12-tarang.raval@siliconsignals.io>
In-Reply-To: <20261121070107.1768-12-tarang.raval@siliconsignals.io>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0P287MB2178:EE_|PNZP287MB5404:EE_
x-ms-office365-filtering-correlation-id: 536d19c5-d6a8-4e76-2ac9-08df59ceeb66
x-ld-processed: 7ec5089e-a433-4bd1-a638-82ee62e21d37,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022115727099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 Tq+IKlMieE/j8le1RX5ny7BUMqgGfibUEh51xhTG0kWWvjanWY+h8AP+UnZHyUukCDAt4DVBCu4iu7cTdTZ5Vpi0AIy4xbmJyXyXWTBgsDfsPmxIHKggYVecIsMTm2bOuzw77NUHk8gvEMkxN/WgmrFam/b953C/1ktEkSp0xWjPnN5pqX1VpmWQFnrPUfO4oKZm9z6bAAj/enUu9h86+2ZlkhnBEzHxwtkzsb49hkXxVumiOzy8icFpbpL/8Y2j8RXJyoglVbvWxaayGs5VLFrVOj8346DVGU+nu3JtMqEFOhMBbCj8amYvieNjBoB6dFixwZ7M7nFhFjUyUOGC+n9zqqXofse2oX9UUNI4FCK5W+9RjtWZuf33A0By8HK2bQ4wzBUTGCPfg2P9O//krM+muS5Ke/IlzQYlMmNHZnCo0NBpZKYlRMoGqvWW0PZtibsewgVJyEywzT69i6AKRx9gcX7jS3WGtQHy2ISS1JARZKZhyVzG5uNXGKj1b0iV3hcw+5JAE7RxuOpx465vWFFmh1zWOjzneSI4dJfrD9ytFipy50lVosAV3Q6SeOmqpQTgGHS3Db/p2tQ1HR2STuVQ+iWvZ/Bi/UEtDmpz/3998ogTuo/rEeDZ/7X9GsrLbfheUeOxyyDuGctCtfbJS8HccDixnNRl+ea2kAT9Rmwo5ye6y/QAlapOOKMcp1ZTanBqtBgv7Zg/s3vyv6x3cWO26AsjUFKB962ObDBKkxY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0P287MB2178.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022115727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?G0N8nmnzV2EcF3tddLN6Q45LCNe3GXxz6DZJ+/mFnz3UlLmFYoa39ePg2h?=
 =?iso-8859-1?Q?t8awsYacXczr1MAoG794/NgSSB3juZKtNTto8iSyBthDmGKjfXQtBb09Dz?=
 =?iso-8859-1?Q?o2GRuAaUBGb8BzbxQKdHXBefgHb8EbwrqZZsJTCUfK4NPdAbELxoVLSHPO?=
 =?iso-8859-1?Q?p4mF8uF8Earp25+i9SQNdPE7fVBWB+7T7oFhNcTZ9FFn37hYb3QlFDdum+?=
 =?iso-8859-1?Q?7qmH9TxOh1fvn4c3b+u+0+Bhb8pvJfClmSZqBfANk9Ac+Cp5g9raNwtrGk?=
 =?iso-8859-1?Q?ZYv3nY8TLTYU3aWZUnPIzlacF5ZOZHd5PTcdEQ5Ze3HSliundml5APv/jk?=
 =?iso-8859-1?Q?aTm/B/zZNqGkNs+Ti0dE5GiM5IjW+mLlQHB3b53nSnAjkJxNkx4zda5L4P?=
 =?iso-8859-1?Q?Iwtfn4Pm4a28fAZBBK1GOLvwLPThUI8ZmX4PUGaSLLITqqGbvnHxXTL7/T?=
 =?iso-8859-1?Q?QAEgH5d9BFvDn9tbjauU5B33gBP0rVTehM8+g7s6CBWQv16IWR4Idjzf3J?=
 =?iso-8859-1?Q?cgsUN2sBHqyHwbfhlseL/XJ6hF/tg9b5HMQfjtMA/tc0yuA5cQuP4qyEQC?=
 =?iso-8859-1?Q?L0scItFhrjZE5OYQijLlkmPKA4hcop7LqwgIfuNyde9nihNUnmhl0IeSR9?=
 =?iso-8859-1?Q?I7a9Uxtp2Tu+11oX3szYhXvAB0D2GuvZrO/IK+AdNEzmpTC2rgFMj8U43H?=
 =?iso-8859-1?Q?fWvcHX4wKDs3O9UtaxRjuMIXNHG9N4jkqTMicjCo9+XH1w+bnGqyS9xUvs?=
 =?iso-8859-1?Q?XRuMhF832NcAUbvquDtPi8DQwjePDi+wlZDU0XcJ3fSOFRn6kZkFNQwKsn?=
 =?iso-8859-1?Q?t2BPuLQBCIQ6Gze7tsB4b+BMUz01yTIPqxYmgQAy1T9JgKdNBF9XVZcG6O?=
 =?iso-8859-1?Q?sbtIP2YXpXJouhr6B6sRjg/nNwGILzG4oAYm9rbnsnIYP4mL5ykUfBw8FI?=
 =?iso-8859-1?Q?wAmT+qONqV/+6PSj3Ba6pR5Nm+X+C0DWn6Jm0pBhf3R+cUsapiubIscS8P?=
 =?iso-8859-1?Q?aHuVNa540S7JnqkRHY7iNYtWXUll3uTELYWag0V7ch31rqK5wvp/UG/2JN?=
 =?iso-8859-1?Q?LhleuzVhzIG85wt8HKjNfLXHDAr1plVkb797VhYvBzhEtfGwBvGMY6Ssg3?=
 =?iso-8859-1?Q?87mkxGJDg3bhab2XLj+OCNpxpRcDxezjRBFvwSrO0Cg8WeM3Bw4ietVmN8?=
 =?iso-8859-1?Q?AsPYm++a6gGjJtvV2u91TzhRgIRCb41wHSKioBEGdXLV/awlx8WqGLBj/1?=
 =?iso-8859-1?Q?fPh0m0Y0BIVfrb3STZdRLdxP6cv+mxoLu/DhlOzKtYa/lcCuFbMWcQeWPO?=
 =?iso-8859-1?Q?XHS4ETOnm2UXYRWiv+KtrPVkDhh/M+HN87JXzJR9H6zKZnBn/1JdK7nYO9?=
 =?iso-8859-1?Q?x8cE/cyv3Eou+RhCKX0nHUiHoLN6077zKOQTHJLJTpo9Vk/nbSlyOgkygy?=
 =?iso-8859-1?Q?QPWwU8OZZGYnIG5XxzvRlkgafjKvpZWq+tEg/SeDKZD47Yrw4vbwlwIy+4?=
 =?iso-8859-1?Q?LvsOH3mJU8vmUZ07NZTQ6uWz0fx8Hmjwu6xCZIX334LS9OH+Dhj6/VEvoU?=
 =?iso-8859-1?Q?jTatP56n7Akza+R55U3TzQhH+BvhDn0ca6ZkshX/dikrS63Mw//rKKGtBd?=
 =?iso-8859-1?Q?DnUvd67GWbo7xyrcP2HRY0UUI16eSGRIcGPT/Z8XLPalf+3s68pUFxaHcO?=
 =?iso-8859-1?Q?V/R375K6VcHfDdbHOAzIWcOtcnz9KoFmw+Rb7kBi9MehFOECMheQtbWioB?=
 =?iso-8859-1?Q?xHS5lPO/uZhHpVTrOSuihwGEmlD8qME3p30VundKsHZrZHqJhpc905iDMs?=
 =?iso-8859-1?Q?oEBn3AfAqONa+gRQxEPHsZjoHDnvauI=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: MA0P287MB2178.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 536d19c5-d6a8-4e76-2ac9-08df59ceeb66
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 10:42:15.6597
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mqi93ap+yh+c+EE1hTFlrCEom3ZMq+5PIWBH1gcVJe2MqG4GTi5o8GrMQmZ2PCnDTD8EMP9VeHHI47tqlZHfGg+o/X2fRv/u363pO4IbOKjdTm/1RMZ5k3kD4NOSGJlj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNZP287MB5404

Hi Tarang, Sakari,=0A=
=0A=
>Expose a 12-bit Bayer output option in the OS05B10 V4L2 sub-device driver.=
=0A=
>=0A=
>Add a 12-bit mode table alongside the existing 10-bit mode, extend the=0A=
>enumerated mbus codes to include RAW12, and select the correct mode table=
=0A=
>based on the requested mbus format in enum_frame_size and stream enable.=
=0A=
>=0A=
>Signed-off-by: Tarang Raval <tarang.raval@siliconsignals.io>=0A=
=0A=
I noticed an issue here. According to the vendor OVD file, for 12-bit mode,=
=0A=
register 0x4814 must be manually set to select the data type at=0A=
which the camera streams. This ensures that the frame header is set accordi=
ngly.=0A=
=0A=
While testing on RPi 5, CFE rejected the frames because the header=0A=
reported 0x2b (10-bit), even though the camera was configured for 12-bit mo=
de.=0A=
As a result, libcamera streamed black frames.=0A=
=0A=
This was not the case on i.MX8MP because the data-type check is skipped,=0A=
or perhaps it serves some other purpose. I'm not sure :\=0A=
you can check this in imx-mipi-csis.c, in the mipi_csis_set_params() functi=
on.=0A=
=0A=
The following check must be valid for i.MX8MP:=0A=
=0A=
if (csis->info->version =3D=3D MIPI_CSIS_V3_3)=0A=
        val |=3D MIPI_CSIS_CMN_CTRL_INTERLEAVE_MODE_DT;=0A=
=0A=
=0A=
Best Regards,=0A=
Elgin=0A=
=0A=
>---=0A=
> drivers/media/i2c/os05b10.c | 128 +++++++++++++++++++++++++++++++-----=0A=
> 1 file changed, 111 insertions(+), 17 deletions(-)=0A=
>=0A=
>diff --git a/drivers/media/i2c/os05b10.c b/drivers/media/i2c/os05b10.c=0A=
>index 79d497e6c1c5..b1b1cc2d8fc7 100644=0A=
>--- a/drivers/media/i2c/os05b10.c=0A=
>+++ b/drivers/media/i2c/os05b10.c=0A=
>@@ -142,7 +142,6 @@ static const struct cci_reg_sequence os05b10_common_re=
gs[] =3D {=0A=
> 	{ CCI_REG8(0x301e), 0xb4 },=0A=
> 	{ CCI_REG8(0x301f), 0xd0 },=0A=
> 	{ CCI_REG8(0x3021), 0x03 },=0A=
>-	{ OS05B10_REG_MIPI_SC_CTRL_1, OS05B10_10BIT_MODE },=0A=
> 	{ CCI_REG8(0x3107), 0xa1 },=0A=
> 	{ CCI_REG8(0x3108), 0x7d },=0A=
> 	{ CCI_REG8(0x3109), 0xfc },=0A=
>@@ -494,6 +493,21 @@ struct os05b10_mode {=0A=
> 	struct os05b10_reg_list reg_list;=0A=
> };=0A=
>=0A=
>+static const struct os05b10_mode supported_modes_12bit[] =3D {=0A=
>+	{=0A=
>+		.width =3D 2592,=0A=
>+		.height =3D 1944,=0A=
>+		.vts =3D 2007,=0A=
>+		.hts =3D 1744,=0A=
>+		.exp =3D 1900,=0A=
>+		.bpp =3D 12,=0A=
>+		.reg_list =3D {=0A=
>+			.num_of_regs =3D ARRAY_SIZE(mode_2592_1944_regs),=0A=
>+			.regs =3D mode_2592_1944_regs,=0A=
>+		},=0A=
>+	},=0A=
>+};=0A=
>+=0A=
> static const struct os05b10_mode supported_modes_10bit[] =3D {=0A=
> 	{=0A=
> 		.width =3D 2592,=0A=
>@@ -515,6 +529,7 @@ static const s64 link_frequencies[] =3D {=0A=
>=0A=
> static const u32 os05b10_mbus_codes[] =3D {=0A=
> 	MEDIA_BUS_FMT_SBGGR10_1X10,=0A=
>+	MEDIA_BUS_FMT_SBGGR12_1X12,=0A=
> };=0A=
>=0A=
> static const char * const os05b10_test_pattern_menu[] =3D {=0A=
>@@ -546,14 +561,33 @@ static inline struct os05b10 *to_os05b10(struct v4l2=
_subdev *sd)=0A=
> 	return container_of_const(sd, struct os05b10, sd);=0A=
> };=0A=
>=0A=
>-static u32 os05b10_get_format_code(struct os05b10 *os05b10)=0A=
>+static u32 os05b10_get_format_code(struct os05b10 *os05b10, u32 code)=0A=
> {=0A=
>-	static const u32 codes[2][2] =3D {=0A=
>-		{ MEDIA_BUS_FMT_SBGGR10_1X10, MEDIA_BUS_FMT_SGBRG10_1X10, },=0A=
>-		{ MEDIA_BUS_FMT_SGRBG10_1X10, MEDIA_BUS_FMT_SRGGB10_1X10, },=0A=
>+	static const u32 codes[2][2][2] =3D {=0A=
>+		{ /* 10 bpp */=0A=
>+			{ MEDIA_BUS_FMT_SBGGR10_1X10, MEDIA_BUS_FMT_SGBRG10_1X10 },=0A=
>+			{ MEDIA_BUS_FMT_SGRBG10_1X10, MEDIA_BUS_FMT_SRGGB10_1X10 },=0A=
>+		},=0A=
>+		{ /* 12 bpp */=0A=
>+			{ MEDIA_BUS_FMT_SBGGR12_1X12, MEDIA_BUS_FMT_SGBRG12_1X12 },=0A=
>+			{ MEDIA_BUS_FMT_SGRBG12_1X12, MEDIA_BUS_FMT_SRGGB12_1X12 },=0A=
>+		},=0A=
> 	};=0A=
>+	unsigned int is_12bit;=0A=
>+=0A=
>+	switch (code) {=0A=
>+	case MEDIA_BUS_FMT_SBGGR12_1X12:=0A=
>+	case MEDIA_BUS_FMT_SGBRG12_1X12:=0A=
>+	case MEDIA_BUS_FMT_SGRBG12_1X12:=0A=
>+	case MEDIA_BUS_FMT_SRGGB12_1X12:=0A=
>+		is_12bit =3D 1;=0A=
>+		break;=0A=
>+	default:=0A=
>+		is_12bit =3D 0;=0A=
>+		break;=0A=
>+	}=0A=
>=0A=
>-	return codes[os05b10->vflip->val][os05b10->hflip->val];=0A=
>+	return codes[is_12bit][os05b10->vflip->val][os05b10->hflip->val];=0A=
> }=0A=
>=0A=
> static int os05b10_update_test_pattern(struct os05b10 *os05b10, u32 patte=
rn)=0A=
>@@ -565,6 +599,34 @@ static int os05b10_update_test_pattern(struct os05b10=
 *os05b10, u32 pattern)=0A=
> 			 os05b10_tp_val[pattern], NULL);=0A=
> }=0A=
>=0A=
>+static int get_mode_table(struct os05b10 *os05b10, unsigned int code,=0A=
>+			  const struct os05b10_mode **mode_list,=0A=
>+			  unsigned int *num_modes)=0A=
>+{=0A=
>+	switch (code) {=0A=
>+	case MEDIA_BUS_FMT_SBGGR12_1X12:=0A=
>+	case MEDIA_BUS_FMT_SGBRG12_1X12:=0A=
>+	case MEDIA_BUS_FMT_SGRBG12_1X12:=0A=
>+	case MEDIA_BUS_FMT_SRGGB12_1X12:=0A=
>+		*mode_list =3D supported_modes_12bit;=0A=
>+		*num_modes =3D ARRAY_SIZE(supported_modes_12bit);=0A=
>+		return 0;=0A=
>+=0A=
>+	case MEDIA_BUS_FMT_SBGGR10_1X10:=0A=
>+	case MEDIA_BUS_FMT_SGBRG10_1X10:=0A=
>+	case MEDIA_BUS_FMT_SGRBG10_1X10:=0A=
>+	case MEDIA_BUS_FMT_SRGGB10_1X10:=0A=
>+		*mode_list =3D supported_modes_10bit;=0A=
>+		*num_modes =3D ARRAY_SIZE(supported_modes_10bit);=0A=
>+		return 0;=0A=
>+=0A=
>+	default:=0A=
>+		dev_err(os05b10->dev,=0A=
>+			"Unsupported media bus format: %#x\n", code);=0A=
>+		return -EINVAL;=0A=
>+	}=0A=
>+}=0A=
>+=0A=
> static int os05b10_set_ctrl(struct v4l2_ctrl *ctrl)=0A=
> {=0A=
> 	struct os05b10 *os05b10 =3D container_of_const(ctrl->handler,=0A=
>@@ -625,7 +687,7 @@ static int os05b10_set_ctrl(struct v4l2_ctrl *ctrl)=0A=
> 		if (ret)=0A=
> 			break;=0A=
>=0A=
>-		fmt->code =3D os05b10_get_format_code(os05b10);=0A=
>+		fmt->code =3D os05b10_get_format_code(os05b10, fmt->code);=0A=
> 		break;=0A=
> 	case V4L2_CID_TEST_PATTERN:=0A=
> 		ret =3D os05b10_update_test_pattern(os05b10, ctrl->val);=0A=
>@@ -646,10 +708,11 @@ static int os05b10_enum_mbus_code(struct v4l2_subdev=
 *sd,=0A=
> {=0A=
> 	struct os05b10 *os05b10 =3D to_os05b10(sd);=0A=
>=0A=
>-	if (code->index)=0A=
>+	if (code->index >=3D ARRAY_SIZE(os05b10_mbus_codes))=0A=
> 		return -EINVAL;=0A=
>=0A=
>-	code->code =3D os05b10_get_format_code(os05b10);=0A=
>+	code->code =3D os05b10_get_format_code(os05b10,=0A=
>+					     os05b10_mbus_codes[code->index]);=0A=
>=0A=
> 	return 0;=0A=
> }=0A=
>@@ -684,11 +747,20 @@ static int os05b10_set_pad_format(struct v4l2_subdev=
 *sd,=0A=
> 				  struct v4l2_subdev_state *sd_state,=0A=
> 				  struct v4l2_subdev_format *fmt)=0A=
> {=0A=
>-	const struct os05b10_mode *mode =3D &supported_modes_10bit[0];=0A=
> 	struct os05b10 *os05b10 =3D to_os05b10(sd);=0A=
>+	const struct os05b10_mode *mode_list;=0A=
> 	struct v4l2_mbus_framefmt *format;=0A=
>+	const struct os05b10_mode *mode;=0A=
>+	unsigned int num_modes;=0A=
> 	int ret;=0A=
>=0A=
>+	ret =3D get_mode_table(os05b10, fmt->format.code, &mode_list, &num_modes=
);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	mode =3D v4l2_find_nearest_size(mode_list, num_modes, width, height,=0A=
>+				      fmt->format.width, fmt->format.height);=0A=
>+=0A=
> 	fmt->format.width =3D mode->width;=0A=
> 	fmt->format.height =3D mode->height;=0A=
> 	fmt->format.field =3D V4L2_FIELD_NONE;=0A=
>@@ -732,12 +804,21 @@ static int os05b10_enum_frame_size(struct v4l2_subde=
v *sd,=0A=
> 				   struct v4l2_subdev_state *sd_state,=0A=
> 				   struct v4l2_subdev_frame_size_enum *fse)=0A=
> {=0A=
>-	if (fse->index >=3D ARRAY_SIZE(supported_modes_10bit))=0A=
>+	struct os05b10 *os05b10 =3D to_os05b10(sd);=0A=
>+	const struct os05b10_mode *mode_list;=0A=
>+	unsigned int num_modes;=0A=
>+	int ret;=0A=
>+=0A=
>+	ret =3D get_mode_table(os05b10, fse->code, &mode_list, &num_modes);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	if (fse->index >=3D num_modes)=0A=
> 		return -EINVAL;=0A=
>=0A=
>-	fse->min_width =3D supported_modes_10bit[fse->index].width;=0A=
>+	fse->min_width =3D mode_list[fse->index].width;=0A=
> 	fse->max_width =3D fse->min_width;=0A=
>-	fse->min_height =3D supported_modes_10bit[fse->index].height;=0A=
>+	fse->min_height =3D mode_list[fse->index].height;=0A=
> 	fse->max_height =3D fse->min_height;=0A=
>=0A=
> 	return 0;=0A=
>@@ -750,13 +831,18 @@ static int os05b10_enable_streams(struct v4l2_subdev=
 *sd,=0A=
> 	struct os05b10 *os05b10 =3D to_os05b10(sd);=0A=
> 	const struct os05b10_reg_list *reg_list;=0A=
> 	const struct v4l2_mbus_framefmt *fmt;=0A=
>+	const struct os05b10_mode *mode_list;=0A=
> 	const struct os05b10_mode *mode;=0A=
>+	unsigned int num_modes;=0A=
> 	int ret;=0A=
>=0A=
> 	fmt =3D v4l2_subdev_state_get_format(state, 0);=0A=
>-	mode =3D v4l2_find_nearest_size(supported_modes_10bit,=0A=
>-				      ARRAY_SIZE(supported_modes_10bit), width,=0A=
>-				      height, fmt->width, fmt->height);=0A=
>+	ret =3D get_mode_table(os05b10, fmt->code, &mode_list, &num_modes);=0A=
>+	if (ret)=0A=
>+		return ret;=0A=
>+=0A=
>+	mode =3D v4l2_find_nearest_size(mode_list, num_modes, width, height,=0A=
>+				      fmt->width, fmt->height);=0A=
>=0A=
> 	ret =3D pm_runtime_resume_and_get(os05b10->dev);=0A=
> 	if (ret < 0)=0A=
>@@ -770,6 +856,14 @@ static int os05b10_enable_streams(struct v4l2_subdev =
*sd,=0A=
> 		goto err_rpm_put;=0A=
> 	}=0A=
>=0A=
>+	ret =3D cci_write(os05b10->cci, OS05B10_REG_MIPI_SC_CTRL_1,=0A=
>+			(mode->bpp =3D=3D 12) ? OS05B10_12BIT_MODE :=0A=
>+			OS05B10_10BIT_MODE, NULL);=0A=
>+	if (ret) {=0A=
>+		dev_err(os05b10->dev, "failed to write pixel bit registers\n");=0A=
>+		goto err_rpm_put;=0A=
>+	}=0A=
>+=0A=
> 	/* Write sensor mode registers */=0A=
> 	reg_list =3D &mode->reg_list;=0A=
> 	ret =3D cci_multi_reg_write(os05b10->cci, reg_list->regs,=0A=
>@@ -832,7 +926,7 @@ static int os05b10_init_state(struct v4l2_subdev *sd,=
=0A=
> 	format =3D v4l2_subdev_state_get_format(state, 0);=0A=
>=0A=
> 	mode =3D &supported_modes_10bit[0];=0A=
>-	format->code =3D os05b10_get_format_code(os05b10);=0A=
>+	format->code =3D os05b10_get_format_code(os05b10, os05b10_mbus_codes[0])=
;=0A=
>=0A=
> 	/* Update image pad formate */=0A=
> 	format->width =3D mode->width;=0A=
>--=0A=
>2.34.1=0A=
