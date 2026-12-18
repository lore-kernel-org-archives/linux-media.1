Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589357;
	b=qiVjRVITSfuphSmsvobdwQOl7NkmMnoskQgDHW5VxRUs281Uy6urJDu1vsgaK6SYuzN2
	 EIMsTx6bObebyE5Vv8omUivsGhvJZcirxy0bNy6hHU978cqSR4ZCqNhSTQ3cgueXJFmc7
	 ssGUgMFXdQHLai7nEANcLYE/Br8nchYFuclC3ILTVnX0fSK+3T9Hbv70bXZJdqFFxSLOj
	 7ltSPM38Czc+3VgRJtimdScCjZqSkpDF/8RaM325tnsKiviqeuEmfI4QW4HTUkrPqpF7r
	 PFsN+JW6NMjrvTw/OaWdbIqLrHrVBQAFcN1eZAck1YxCzFlY2PO/b8L7D/AYFSe+VKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589357;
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
	bh=I/N8xCC5U5j78CfdF727R007IapNfC3zilASMruf6WA=;
	b=Y01ncTXhZhd2zEGXFSLJtG5b4nUfo8N54NTnDj4lwV5FSAzOQZA/9QUaRv/RN4hpFDUG
	 LooKGTVIzIR7dRmVlmPP3Uvzx57kcNLFm6ogOPKfapEdg4UPoy33SmTNv9K62U0iw0YKd
	 PIow3h9u7VlHDUyN68XdoyZUpoC28G78rT/vN7/lMgR7o7OZwvnAbsUMMLRbSGLt/4/gf
	 zbksXbO+lL2BCgL9afM9cYI/gZijHq5xGl/Tcz8HLj0fAOIYKIu1vxMmw/ArKf5SSobOp
	 yfI8vHkeIiMJbmKO3Fs6shlZcWJuFieqFMUFBG4QB3HwcRhcIB2hZo43Djke0etrd3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.131
Received: from MA0PR01CU009.outbound.protection.outlook.com (mail-southindiaazon11020131.outbound.protection.outlook.com [52.101.227.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAA5606A32D;
	Fri, 18 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAA5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpuzeAKKFdtYOuyWa3TC+qaaBPDXeZrXfzv76gTwqa+qrrGBWyAifSi02bkxm5+Qm7FhE6tpin2Si9GeAuyNXNeK41QVH+yXVDyalE4P+NvChFwgTxBqM5Z7apnK1vNeeXyuATwRLraPtl+lxr2D5nXZicgMSibiznyK1xNy3MW0WEPhbil1xDHywV30TgU3Q/LSRrZRznEzcDYvn8oTpvI44Y0Ksijr8W3jxi0yfFthUotJvi9pG/fc2jSGWVSFuKDA5RyztxnJzUhOwICaxZ+SYSClAbdrJm2dA9IRrKFo4heSynyeg1RFiJr65fibGjp5gb1SOS6KnYsb2hHLIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I/N8xCC5U5j78CfdF727R007IapNfC3zilASMruf6WA=;
 b=zLAs/oo9MXWzYIGSZyeiV1G6WKd6ve0JZsYoiA4NseSg55xUKzw70jwaqCCG7gZ5OaqzllBQo+oe/Wnjn75Ymy5YBA4xnDrX2odjlZ3Za05d5tzgpfxegXSzp3P4Nj3jUcjLfML8EgDsX44zx9W8kNfxioEKA9xt/6ua6ywSqLX1GYBVbEqzqcpjhKQhPaB0f78g3PxpSzwC679SOK47KIbfhCvNHE9B5Tth7ld3IzCDuJZGrjjl0dM/Jf5iypyKY/tKxBra3AAmFVoM5w3w4FaNJiSm5B/ONWk3I/GZZRb4obLnUQu5fKQsfYvz0eUCRIt8SBEMWDuXuS82GOiIpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:320::14)
 by MA5P287MB4500.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:193::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:22:33 +0000
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3]) by PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:22:32 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: "sakari.ailus@linux.intel.com" <sakari.ailus@linux.intel.com>, Tarang
 Raval <tarang.raval@siliconsignals.io>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Rob Herring <robh@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, Vladimir
 Zapolskiy <vladimir.zapolskiy@linaro.org>, Hans de Goede
	<johannes.goede@oss.qualcomm.com>, Cosmin Tanislav <demonsingur@gmail.com>,
	Kate Hsuan <hpa@redhat.com>, Hermes Wu <Hermes.wu@ite.com.tw>, Walter Werner
 Schneider <contact@schnwalter.eu>, Bartosz Golaszewski
	<bartosz.golaszewski@oss.qualcomm.com>, "jai.luthra"
	<jai.luthra@ideasonboard.com>, Miguel Vadillo <miguel.vadillo@intel.com>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: media: i2c: Merge os05e10 into
 os05b10 bindings
Thread-Topic: [PATCH v3 1/2] dt-bindings: media: i2c: Merge os05e10 into
 os05b10 bindings
Thread-Index: AQHdi7kFIa7PkN8izkiTqgzY6BGuNLdiWg2AgABBiTk=
Date: Fri, 18 Dec 2026 10:22:32 +0000
Message-ID:
 <PNWP287MB5428E7B1FD7DDA561228122BF25C2@PNWP287MB5428.INDP287.PROD.OUTLOOK.COM>
References: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
 <20261214105015.77205-2-bhavin.sharma@siliconsignals.io>
 <20261218-esoteric-adept-degu-ea277f@quoll>
In-Reply-To: <20261218-esoteric-adept-degu-ea277f@quoll>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PNWP287MB5428:EE_|MA5P287MB4500:EE_
x-ms-office365-filtering-correlation-id: 4005b76f-5a49-4219-b6ef-08df5cf0d3bb
x-ld-processed: 7ec5089e-a433-4bd1-a638-82ee62e21d37,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261022075727099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 Ie8k8/4FDwJTxCMSyxr+hk38+vinIIyv7NiDrNxp6+B4JUbYKwmijfRYceMEft7VANzk+rv0ZmoUlNjNBSTvInfvFfLLl+rYoSgcu9m572SlIrbiZWXbubURhiMmKw2Vv4TJOBVj66dr/U48emutPdiiC2RKim4DX30t7nEMDNHaR1aqesuFLqwnbsmvxfT0zBVV7bmkjeyUl+by0D0k2CyTZQywyzUtVMGj0lzMkjWhNKEsvu6g+liybgEqsYTaJqOepWMOWhlLrmVACemfC5uRU5nfgbS+l9ctYRwRv5Ud4OIxN6ipSFbNOAUBQLk12EC2ta/tj/DHrAwxFJDxPCvr1n3cbYEPTlLzR9errOeYZk4o0lIBLB3PT+uNLlqmPA5IvJT1YcKlHIoN07jb/Ck7tI6errdwdLBgaRHicPAxmK2fNSs0TiJWRuRJfUD9pnlm5InALvHoNDLAFj8pSU08zljXJ1WOgIYjP0ColgO1lnRxPB7hHWk7CJlQc/FDmqSkvofwcwZEiBVZWTNlNvDW8lAQbXAoP9fOM5eiQJEGbNEI/SvJZWjqU2QLbwMT+tWwUaL/IIacNA6Xyf0RlHnLFaj/Yi4D0h1/XqFPqmuuK9MzT3loPxWHU7H+3AzU6PB7NrAeZBwCJjc8IQsrHrEaoen2tPAtDl0Z8NbMn6M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PNWP287MB5428.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4+MyPsVmtRm/JTTjhFTMVLrG/2VCCmoszkdQp1L1UrgQ2D1wQs0D2AKZXX?=
 =?iso-8859-1?Q?7oGyYIzK2w8E8j3HovhksSHQbieb5XFOFST4BsU5rZ71zcW0YW2EJZXOMy?=
 =?iso-8859-1?Q?QjYa7B2wsEaYc/qRHSa0jYid86uoDRZuHWbomUY8zsDE3kBRN9gtHY9itb?=
 =?iso-8859-1?Q?tkame8cdWBLKkFDLVRMiJdgltgkCq8svaI/6/nPJ3u3KKv/6Z/o0ccMEyp?=
 =?iso-8859-1?Q?nOKEIFmD/Ztwh4sh+6J9v7Tu/1qOy6VEBtcMI2seSlyfiFNNqXq81rgyR8?=
 =?iso-8859-1?Q?FgzMPUoz/5GPduA7DkKr8x0UdSxKCaL8WgpibaiiylVaLHS/szXdSsZn0O?=
 =?iso-8859-1?Q?hAS/Z92qyn7ZubitmsDeeB0xjZJUbc6bWaz+JszjPbyF26GJRlLAuoX5CA?=
 =?iso-8859-1?Q?0YV9aIQuo5IBbPxrb8gf/2dS9/rqLn19i8aUvKP0puXdE4pjR+ST7L4+W3?=
 =?iso-8859-1?Q?8gojsWcXKkHdxk//Qp4aJuvwN9ZQ3gB34GUAMc/2hPslYatpYqelorLdrQ?=
 =?iso-8859-1?Q?6o7LsLE0XGyd7Pfd2vMyHeilLYusJqkaE2sPXpQlNV3LDbmEjtD2ucgvuH?=
 =?iso-8859-1?Q?vk++LKbB81L4mbH6DAmchCRyGtCPgZvQ+cp8PSS20DjTcpAjVMOEK6Kb0a?=
 =?iso-8859-1?Q?nH10SWzcngNrHzgaGxNUCudNghAOyZo0AqBx7iWIc0x7WXCAYuQgwVWc6u?=
 =?iso-8859-1?Q?9Q5ZqSVggEC+BQEjWlw0YarO6bzTH+V5/E3OCHXIohgyDakGWuvqljyezE?=
 =?iso-8859-1?Q?YDwtP5tQNaiwZOyz5lf1zjAOY37NG38gjSh5AnJXyL1hDF64EbQMRYPEuu?=
 =?iso-8859-1?Q?htkI1AMdo/yqiIHEUEY9xNEcz2tpy28kK4b+KT4zm80ygnmu8Em2/YbeXa?=
 =?iso-8859-1?Q?2SQLUUoRlPQxwfieAln/WYml5uaEx4NWLj7oB14GhCclHUoAxE0hGpj3jX?=
 =?iso-8859-1?Q?23R8otvQ0Q3Ivs9OZtMe05hA0BmLxF/ss2IlMZVAth7+hVJdbykkVxPOfD?=
 =?iso-8859-1?Q?LV/rUqlxvH8hDdPs+A/a1s01deGIedtVeLcm3VS0705WWxQzW2V75a03aJ?=
 =?iso-8859-1?Q?HGuoa3uOVL2wlZsZ6uMj9ii4w1VdsKBtCPy5VZpitKyCWDI28jQaC1nJlI?=
 =?iso-8859-1?Q?4vmwd2Gv0YYJKCnYTE/m+JG8YI/+ekfjN+hXtwRhuVUHUuHEi6DClIhSjD?=
 =?iso-8859-1?Q?JUbOTK/QuHsdoTJetep9MnrqA335J60yI1lt+hUhdF/6baK09SwqzYyjND?=
 =?iso-8859-1?Q?8QgCbu9Nq/2mlTc2rX/7FQCFbVJINA92EnJDVthyPEFbvgh6FjtrFucB4c?=
 =?iso-8859-1?Q?LpawrI10qnx5sDGfNsyDQEsHCe3+w/vtqUxF9qoaVNFeTO9rpt9Sl6CsW0?=
 =?iso-8859-1?Q?nCUFFEvZ2l44uSaEl/jfAiNldhH6a0LtZ9R3ab4Teapmyxi7QXvi1R0E0k?=
 =?iso-8859-1?Q?qlZWak2j6Hu98DgQov6MnMxdOtppWn4e+Wr4VM428nJXtlLGT6U9wmmYAM?=
 =?iso-8859-1?Q?JpvpyZcp/QvP2AbSKNFofsha7bB982ut0Ra9TS+LAiy56FWxLkQSKHmxr1?=
 =?iso-8859-1?Q?3MD3xovz/XHaSzhtCQJZKdMXcY8daa5+sHClHMhFe7ho5Dr+m+RSihnMMm?=
 =?iso-8859-1?Q?BCfDCzEeUxd7X+21e4F22Ian7nxkIawrzJQ0ywM30OpW7x5O0S8YR94WMW?=
 =?iso-8859-1?Q?9+mkd74Pd63dRS0VH0pAMledXM81Jo6Fy5QIS/5X7Smz208WkTWGjcg6+y?=
 =?iso-8859-1?Q?DR4ierE/uZHH18HHf1ByxfWwObAx1nDb8IZafSajecGz8zFtg9piAR5Gk3?=
 =?iso-8859-1?Q?kVlKhHIbBg=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 4005b76f-5a49-4219-b6ef-08df5cf0d3bb
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:22:32.3804
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1xpiqbZp/k5uSo9V+tjOqdGQlB2ZuwWA9i7tP+PEU3A81mMWg8BlnQzKXG1Gp2GPXhHNqN9DVz2c0BLbhnYSg0SBI9JORauZ0eBp6sYZLlE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5P287MB4500

Hi Krzysztof,=0A=
 =0A=
>On Mon, Dec 14, 2026 at 04:20:08PM +0530, Bhavin Sharma wrote:=0A=
>> From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>=0A=
>>=0A=
>> OS05E10 and OS05B10 share the same Device Tree binding=0A=
>> requirements and property structure.=0A=
>=0A=
>So maybe they are compatible?=0A=
 =0A=
They are not compatible, the register settings differs ,Only the DT=0A=
properties are identical. I will add this to the commit message and=0A=
fix the subject in the next version.=0A=
 =0A=
>=0A=
>>=0A=
>> Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>=0A=
>> Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>=0A=
>> ---=0A=
>>  .../devicetree/bindings/media/i2c/ovti,os05b10.yaml | 13 ++++++++-----=
=0A=
>>  1 file changed, 8 insertions(+), 5 deletions(-)=0A=
>>=0A=
>=0A=
>A nit, subject: drop second/last, redundant "bindings". The=0A=
>"dt-bindings" prefix is already stating that these are bindings.=0A=
>See also:=0A=
>https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/=
bindings/submitting-patches.rst#L23=0A=
>=0A=
>Best regards,=0A=
>Krzysztof=0A=
 =0A=
Best Regards,=0A=
Bhavin=
