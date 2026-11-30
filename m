Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021453;
	b=RmGwHs2YR31d0OwQRBtuT0tqbWiKUNA5NnyIaXS32iWGbZkETmaJKLfzOXPBnAS1E5Wz
	 fmjZ1R7fqqdGkjOP3yHB9uf1L57Uf1OV44S9Yxk5jCBDYHtJl4/dZwS8Sf40zuqFtbVM9
	 dF/8lATwRocSMFZirXZdLUM7R4zieTBCNYUzleZ7ujT7H7yGXAaYOSR7a/O+EuKJa3qfD
	 VO7/qy8DHMR095evVTm/5NgyvqOjFh4cuAo6/cV+iK1CEsynZEUPhPk3QsKMtg3VFgDtt
	 ZhSfPpCb8EiFeRDtYa0Sayy/IOnAWDM8vBClB9+85DswRbPerjfAhm/bubn29trysUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021453;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=IdwDmuVAQlBXvEUV1MMxIEGJdpqLc/RLiXhKeME2K6A=;
	b=FhVv5uzfdtxHIZQOvTJl3hpQV66fp9jiruegSs07bctcLgOhvC4JIPadaxmGEvtkgobd
	 ln3Y+KVs4QN4NKvvN2+WivlPnPx+wZGSour0IP9Y8hHUHkG/xaUau31tZFTdnrSj3Cq3p
	 2zvugooB3lvZwG5CPY3Qr2614zd+DhBxz/nub5nF2r7kLkAX9Kubomnu7YnVy5MOHTcYJ
	 mkktLQi9kHdeWm37KPkKJo7g4+yT8eW50z1iX/K1i6NqCUrukvyGK+e2Zf+9BrjmxK43J
	 Kt1WD+JEsYVAPDKoXtBaByx0EqY6Hz0ot1k5AkPgSqivk4C/gIUuys+GAy4YhRg78Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.103
Received: from MA0PR01CU009.outbound.protection.outlook.com (mail-southindiaazon11020103.outbound.protection.outlook.com [52.101.227.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBC2606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 06:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBC2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oHbUnMn/cnH4hda7sn+Of+1bqG/af08KGE48AVJRq1M4y7OJ4NQkPZpWgrR3TIqtC3cwy48zPa+aOIEMdLKZLVtaSjRezVwHeci0rB+r76b8a8mihv7XGkvk60cdIsZPqEmm2nAN+MJ6EBT8Me91PyAzogyy4LXIZbDVVA1zP0/mTDf/g9ZRU1HfaMFSVh9pZDqWkZmoK32gkBVmz2bTpxAUocHO0yL9I8ArRGGWIZDbmwhs96Fg8lkVs9lB+J29HkCcFY68xCgcc3xWg8Wr7wPy0m+pco/Yb2Mb8TXky6cdU9g/JSP8d+l9XbDUlrDQkBSTlnrJhLZq9aWUrtLAqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IdwDmuVAQlBXvEUV1MMxIEGJdpqLc/RLiXhKeME2K6A=;
 b=MS9hUbMGw0Gv++Y6sTzi6qPfhmx+tLWiYYt31Pm7VXTQCUcDiCYgczlmbjlWY/bUsq98tpg2jW9kUmfcGA04NuQW5Qec5jaakaOP7C51W3vEaBwW/AbuZQ9Dqn6SO7qTLJGzoOBBe5fFWbsM09yKxwCc+WNz3qkvWraViEfPbGRt6ESdaGtUUSgAjsaY3+ZRTiUwb3+3AYYqYPcuxpywaWAdU6NJnYgRfRqga+FxQAIkYF/JqTcG/SnpRneycafiDW6AEF0iQziihd5nIfuSJHWKyvxUJX0y2q5e+Q08YguQroZhzYuzUqlnlA6F/OgWrVJpkocjpIWA/gYQv0hvog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Received: from PN3P287MB1829.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:199::7)
 by MAUP287MB5971.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:50:46 +0000
Received: from PN3P287MB1829.INDP287.PROD.OUTLOOK.COM
 ([fe80::ce63:5749:b390:508b]) by PN3P287MB1829.INDP287.PROD.OUTLOOK.COM
 ([fe80::ce63:5749:b390:508b%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:50:46 +0000
From: Tarang Raval <tarang.raval@siliconsignals.io>
To: Lin Huiyi <xinghui79@qq.com>, Elgin Perumbilly
	<elgin.perumbilly@siliconsignals.io>
CC: "mchehab@kernel.org" <mchehab@kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>
Subject: Re: [PATCH] media: i2c: os02g10: Fix digital gain control maximum
Thread-Topic: [PATCH] media: i2c: os02g10: Fix digital gain control maximum
Thread-Index: AQHdgCTJ7cOzYctAZ0G8nA9L6sLJMrdGIrgX
Date: Mon, 30 Nov 2026 06:50:46 +0000
Message-ID:
 <PN3P287MB182954EB15932DCA41A017F68B4E2@PN3P287MB1829.INDP287.PROD.OUTLOOK.COM>
References: <tencent_A42A7DC5FA0672EB55892601EE3C33448305@qq.com>
In-Reply-To: <tencent_A42A7DC5FA0672EB55892601EE3C33448305@qq.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN3P287MB1829:EE_|MAUP287MB5971:EE_
x-ms-office365-filtering-correlation-id: e523d052-49f8-41ca-0c8e-08df4eae42e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003;
x-microsoft-antispam-message-info:
 qklyg5AjwnWnNQg+cA+woierLxmxyK4FbsDlrOLZfl7WRSO1j4FBHKsSoH9wewrk4HHj8/lJ3Myphvr0P24MxNdpYdmXmKGbqhjealU7gnOG4IGIlOanFBUwo3ddwYzuwx+5RoeEkqiLP7FRGQUVfmuXrx3SHfyYALCrhMLyOXAGUwSYlimRWmnzy2HrPLvlVFxdIciWvDCBq04PSwvmeSvc/JzX0U0//f2S4k8H3jZQsvFJDCfJjTqb7buYmlytKn5WMrUGhkNQxocHBy6MV8wmux6FJxAXbPuK3Y6ukvX4u9FzJd2waiUv/jTSj2WdkRcNztQ2CLpyPFvVtnb9/9wUZMviXv5skk2iwyWwUjCEMuqC1saC+W1PK8ANUW1fjKjazjytXw+PLGoMP8OIn6Ra/mbcbBkqMDTg8pHjMGG5ZiX8LLEOmxTbhqRDFZMnJsCM4RhIEBo+8Z1KJhSebaFZOy5oDVE0r/+bee5eCOvDOZrtj4zcu+lh7BxJnN6NP8twwO97KcYlYuxgT8FukZARtM/GDUfr9czsqN5ldcLcMMzfV65McXgZ0D/u3EtBmJkli6jeYzl9zt0+DrYU5pU8nJI3AI+LXmG2M47f575UM0IFjuhRMbJ5IP92JmZvP+MZSFWTkHVrpj3N3xql8dHTeh0NBoc89WsvqfjRXyqWGpqVbOqWasoyUolLZfsh4t7pxmajMG05Mz9wlNgpBYxKkqCekD7nRQZ/d+IcQw4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3P287MB1829.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?CqGv9DQSyHxhHBNxZPe8FQqxkzWwGfzWHjY2LDMnL6nL9BTJGJci4wQL5N?=
 =?iso-8859-1?Q?2Z4CGLJy5UdogjwR8xxy0m6v1+Z6e0j//MEvCeFSZhDvdFbxOm51BuEzmi?=
 =?iso-8859-1?Q?0yXOFEI8v0B4CYAkq/f+4aiNl6NZF6DBMKY33TUKRAyrd/h9goC92tIAbM?=
 =?iso-8859-1?Q?SahQ3ueGJcgCXO674JrtUwUuu2UElaRAPYbtaEIVZwDaLLiBeX9jubidIP?=
 =?iso-8859-1?Q?gt/qR3N1AxV70/tKHaB6TtbAUqyyX0Lqxnd0/aCwnWG9LZoA8Vs7OuMhwd?=
 =?iso-8859-1?Q?XJq85EKFurwaF5VHpRJxIvu8HjvxTpmV6PpVIe4JOj4TgmWkBou/s4r+Y5?=
 =?iso-8859-1?Q?knezUzg2ONLSFmQfx6UCLhYdR3CwZMwQ7npppT3zG28SAtoEHVhSWdOwJd?=
 =?iso-8859-1?Q?ORcHyBCOXK+y73wXY7hNGaWPqC/oN1d8yBpbLrZLWlvwwk9JLENIVuzFIq?=
 =?iso-8859-1?Q?1ndr3q7Jf93x/xGE6EA7isFyiDlRbIpix98yGNLWiuttRJhNT6HVuCIH0u?=
 =?iso-8859-1?Q?UUUm0OdqMet5i6itnlRnfc3V/HJJdNgB3QnO03YYp5XyydUGST0snxAV5H?=
 =?iso-8859-1?Q?9EZfsOlDskgkvff+Cl2m19tZy3qoVkdI5X77/XB44WmOGTbF3XcaxWgJ3k?=
 =?iso-8859-1?Q?NDWTAJuC7uhTg8ZxH+ZXdjqiC4bZvJZ09FzMWOa16hGKtO2QC3L3LwGjWq?=
 =?iso-8859-1?Q?G1Gmen0Kd92ExB0SJDZzonymhJZlvF8XvOIfcmedr1SZ63vCSSzWJIlIuS?=
 =?iso-8859-1?Q?5whJQbStIu7EImZmkTG8QFW0N6OvBq1Vk8+6F0wTqbBcsbczynSn7xHqeG?=
 =?iso-8859-1?Q?7SWcwFtALCgadcY26mdNFgDLFbAbd7m0/h1+cxF6Ex84ANFmkbJMC8LFfM?=
 =?iso-8859-1?Q?8qNcyQ5V6c9qkHbWg0VJnKbq8pO5HfsCk1q5WlJiKg5jtHj5yGEGHL3J5K?=
 =?iso-8859-1?Q?RFgv9OmyzWlGZiRBt0/rLk18lwptA8SJmA7qD7rqB4Ib4TJljTuwgXvDjP?=
 =?iso-8859-1?Q?F2TFjHwA/3BzhKaB2JgpJWXWnxruCtZcOiKlFi3vVbz97DC7fihFPM8zdY?=
 =?iso-8859-1?Q?KiDsSUGYFG0zviRI0THOKQq3u/txOr15uzkAJCHmsQFTqzbZ+YeCMAYC6J?=
 =?iso-8859-1?Q?5RRtoyiCG+bhH951rbxkrlAYeozSQfkmEvYhm5xdCZVr412OzwDIrRdgxP?=
 =?iso-8859-1?Q?nLZfNoqVNOaQ9e4d0stMliSq3bOZBGfglbuifXoXh/PJkXR0djRnLN0azr?=
 =?iso-8859-1?Q?q1vhSfwEP40I3wXD9L7D7Ir/WXYbapWlVKd2Woti+onFPUkTmkh45UzZf3?=
 =?iso-8859-1?Q?XDnhL2Bmq9VJwRc6erov7Ry6fQgBCDSBHCqZgYgEEA9srAtVxOgz7LRuV5?=
 =?iso-8859-1?Q?8eDG6xk+uf8VFm9Yw8PU+lT6kqShr2LK032ztZmjk1Xk93VReQ4K5zgQOU?=
 =?iso-8859-1?Q?y5BRUW6M0ajjKdwCid7l2bmKZ+ZtsrFYw50d6b3wck43grEklVrjV49sUE?=
 =?iso-8859-1?Q?MZmoYnan8//8K27dnOT5EEQsOP4Or8M91HoPpfmfkUHOW05RlURNIoTOY7?=
 =?iso-8859-1?Q?mN80opi+dFparbMlfYrJnALB4jPhmtykE00ipCDLnUuep3wuBOSsveYYZO?=
 =?iso-8859-1?Q?OsiyBfaVTcUM0FevD13W8olSX7rThKjlIuN14t4Si2hUHxbJzDYjxy4jmu?=
 =?iso-8859-1?Q?18wgm/RozkzNFnJecUu92vhDugsraI6qmpvPxxRBa/0h6OOCfSctXzY/MA?=
 =?iso-8859-1?Q?6z8jeZLV3i7JHISoL1JTKYkFAk81d44n2UsJi5gfcIXxzLlecagq3VaYA5?=
 =?iso-8859-1?Q?dPBxUE74rv0d+Q6q+WtBwkYD3xm5fEQ=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e523d052-49f8-41ca-0c8e-08df4eae42e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 06:50:46.3184
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ov3JSAu9hSQ/vWil5KM6dJaNh1Kx26MNn1VQ3jAJYw3IEN9eFhyzGTqzkPt0UDyhc8JK/rQ9e321nSPSwxcnm902OpkCSqpYOXQpAjqAnyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MAUP287MB5971

Hi Lin,=0A=
=0A=
Thanks for the patch.=0A=
=0A=
> The digital gain control advertises a maximum of 2048, but the=0A=
> registers are written as an 11-bit value: the low byte is written=0A=
> to the DIGITAL_GAIN_L register and bits 8-10 to the DIGITAL_GAIN_H=0A=
> register, which is masked with 0x7. Setting gain to 2048 therefore=0A=
> writes 0 to both registers, silently applying the minimum gain=0A=
> instead of the maximum.=0A=
>=0A=
> Cap the control at 2047, the largest value the hardware can=0A=
> represent.=0A=
=0A=
The overflow is real: the datasheet gives an 11-bit digital gain=0A=
(0x040 =3D 1x, maximum 0x7ff), so 2048 writes 0 to both registers.=0A=
=0A=
However, the fix is incomplete. With STEP left at 64, the control core=0A=
only accepts MIN + n * STEP. A request for 2047 is rounded down to:=0A=
=0A=
  64 + 64 * ((2047 - 64) / 64) =3D 64 + 64 * 30 =3D 1984=0A=
=0A=
(see ROUND_TO_RANGE() in v4l2-ctrls-core.c). So the control would=0A=
advertise a maximum of 2047, but 2047 could never be written to the=0A=
sensor, and the highest gain applied would be 31x.=0A=
=0A=
Please set OS02G10_DIGITAL_GAIN_STEP to 1 as well, and  also add =0A=
the fixes tag.=0A=
=0A=
With the above changes:=0A=
Reviewed-by: Tarang Raval <tarang.raval@siliconsignals.io>=0A=
=0A=
Best regards,=0A=
Tarang=
