Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610818;
	b=4nq3qHPYgiQlNwhMNh7asYakKmT1aL2u0yH0c3m+0XsKjeGx3bZrSDAbyrthL1JrjRDI
	 ELjotrWFc/bb4XSMaBQSW4KBAwhVIzI870L2HRaNr3E78FL1AJa4MLZ97fmHxQt6GD2+4
	 RF5I/R22QDWQWs+RzbeOv1Y84yXwcJNp5xbCvMWj94gtvFM2uxSemYgyptvGTiHnX2hsw
	 n7T+Nqx/9pUsdtNToONX2owBtDX3JYpy2+k14yVEtmiZCLKwhUNxkMkx8re6NmFOXkGrQ
	 yJg8CQ16pSJiAAAFx/bO+eun6QnWjD8I31xSy5//XoMDZlg7Fmbev5YTEvSxc+ErTqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610818;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=OMM1ikmRUVybTcUhIfF4mKF7zA9Sr/C5Uh9Uhe0HMzc=;
	b=knu7WMep2ucpQiYY73EpPAvzuKNyHJEN+jmV9hlHlm7KlNOgPSubrY0WQyVRlFN82+wj
	 lI7G6nIcVgDY6t2FIjy7vzVd5J6SswYLq50VsnrdRsJgt9niL7zwyh+ZqxXVJXT6UuXei
	 nxK1d+nNJf5/z56838Ysfcw4+sJv5XWi1O/+5GU0Og/1l0IFLCcY3n04Cd2TNgVVcdzuF
	 y/KHCsYZjCOaUmg6yBMuh9Iy7H2qH95CE6t6tyR3+YyzPyBGpicn1A0lYMSRJ2wGjH8jz
	 zrCGq+vlw9vx5sF04t2d4xaXgNnIu+X4VaELfyX5m3p9Pnn0w8Pd5hEa+YZ7lYYuAyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="X/dVN2qq";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="slniu/gz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8937606A31F;
	Mon,  7 Dec 2026 02:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8937606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=X/dVN2qq;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=slniu/gz
X-UUID: 938e4e78f1e611f1b9cf3d4034dccee2-20261207
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=OMM1ikmRUVybTcUhIfF4mKF7zA9Sr/C5Uh9Uhe0HMzc=;
	b=X/dVN2qqjQ4soNSRyMBdx156tupKHsBpco1jtJlRUIfc3j7Lu0d9Yfvbu2/ZnyV1TtZyeGYAVpu6doxL8EvpLQo1g+SI7E+sHpbJwpi/T1BCCrXTzlT5oMl7N4QTRaG3NjxEQQfBWrARPyqLRFI5oS7IsNwpHUglMXcj/IULTyo=;
X-CID-CACHE: Type:Local,Time:202612071033+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3164cadc-935c-4c22-833b-d218f1397140,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:303c8c1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 938e4e78f1e611f1b9cf3d4034dccee2-20261207
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 888738041; Mon, 07 Dec 2026 10:33:24 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:33:23 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 10:33:23 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DupVSGkzRGUcw61K5PFvQSNaXF7SeaQ2z9jYFIN/4YtMTM30/BH5BCDd/JzWA3Ee2ocnHBwL93d1GiJXIwwAnRkeKfX8gcbFGv7WuJgUMzwEMKr/TzSR450UZOnqG50C8CDm/mgvkgV8FYsQBrGeDu0UdBfMXaGBfkjGbUVsQBeoIYBAQNTZrRIRzwiBl+h71x0MWo8Im2Dwy6QjX7OHGhDrQbtxnZGeDe3phbd4GGEegdAstL1LMhmAQVNGHvIxVerR2Rq3zMo4+GQ0dDepIoO0GXBaAAgyaU2/gEqw2zOBVRH3eP0FhJV3rRvhFCMzXgIlA1aO6vRr86l7Rp/aJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OMM1ikmRUVybTcUhIfF4mKF7zA9Sr/C5Uh9Uhe0HMzc=;
 b=ibJ1jRGqXxz9VAvl9fpHMmQlUXdPfwWk1CyWGUptqv6fRGqvnt654DKuttHf0wLoFkC6gIfS3VOyGc+wHkfh2LK7ch6dwfcMNJ+5YoPC/zCjvsfLt+/PNhc2Zi6f69ZSgqHxw5ZvdZtu+GLX5/tt/q9LCTywnVYS38sYm7TgqNXaZvcH1cXMBs+Y/ALfklcusfd82/aKiRGnoL8jut/tZfM3Onc1NRaIfU94HRWnHR6wDW1sknfSFvQln5+ysuZJmfVZUkqsfHnG7O8+Y+bxEY5hZIhG0UuGq0y8pnSEByoxnJRWb2efySnU83U0oXWqQO0Mf7gwy6yQ/czp+1Fmlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OMM1ikmRUVybTcUhIfF4mKF7zA9Sr/C5Uh9Uhe0HMzc=;
 b=slniu/gzNYAVU2v9aYzjFK6ml6DuABnS4Rmz9OtQrgSkpGEsxI59r+r7o9vqFOouiossjf0QcOCQmt+pu3NN5O2XzfiWWvW2YpPGfHKPiW8XZ+bPkmYoGXM8Xyyo5jhMmUOHeR2A7JCcKT62Tuch1Yg7deHdBy2b218F1oKl6HA=
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com (2603:1096:301:a3::12)
 by TY0PR03MB8224.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 02:33:15 +0000
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1]) by PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 02:33:15 +0000
From: =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?= <Kyrie.Wu@mediatek.com>
To: "robh@kernel.org" <robh@kernel.org>
CC: =?utf-8?B?WXVuZmVpIERvbmcgKOiRo+S6kemjnik=?= <Yunfei.Dong@mediatek.com>,
	=?utf-8?B?R2VvcmdlIFN1biAo5a2Z5p6XKQ==?= <George.Sun@mediatek.com>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"nhebert@chromium.org" <nhebert@chromium.org>,
	=?utf-8?B?WWlsb25nIFpob3UgKOWRqOaYk+m+mSk=?= <Yilong.Zhou@mediatek.com>,
	"nicolas.dufresne@collabora.com" <nicolas.dufresne@collabora.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?utf-8?B?QW5kcmV3LUNUIENoZW4gKOmZs+aZuui/qik=?=
	<Andrew-CT.Chen@mediatek.com>, "mchehab@kernel.org" <mchehab@kernel.org>,
	=?utf-8?B?SXJ1aSBXYW5nICjnjovnkZ4p?= <Irui.Wang@mediatek.com>,
	=?utf-8?B?VGlmZmFueSBMaW4gKOael+aFp+ePiik=?= <tiffany.lin@mediatek.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "hverkuil@xs4all.nl"
	<hverkuil@xs4all.nl>, "arnd@arndb.de" <arnd@arndb.de>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "andrzejtp2010@gmail.com" <andrzejtp2010@gmail.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "neil.armstrong@linaro.org"
	<neil.armstrong@linaro.org>
Subject: Re: [PATCH v13 01/10] dt-bindings: media: mediatek: decoder: Add
 MT8189 mediatek,vcodec-decoder
Thread-Topic: [PATCH v13 01/10] dt-bindings: media: mediatek: decoder: Add
 MT8189 mediatek,vcodec-decoder
Thread-Index: AQHdfx3jE/iL/7TnJ0W4G3Qk4Q5KhLdKa8aAgAZ8m4A=
Date: Mon, 7 Dec 2026 02:33:14 +0000
Message-ID: <90baa55051b4195cf4d2a2ace3fb4a34d0ec77e1.camel@mediatek.com>
References: <20261128095014.3128536-1-kyrie.wu@mediatek.com>
	 <20261128095014.3128536-2-kyrie.wu@mediatek.com>
	 <20261202232941.GA2039525-robh@kernel.org>
In-Reply-To: <20261202232941.GA2039525-robh@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: PSAPR03MB6396:EE_|TY0PR03MB8224:EE_
x-ms-publictraffictype: Email
client-request-id: 6365cdd8-a932-4631-899c-b721b011939a
request-id: a0e3b21d-535a-49b5-84ec-08df540a7200
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021135927099003|261021121427099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: uzWvjkKL0wexG3P4dQ7PG4QeSZg37rGs61niHYABRmvHQP205xFdlAKm+TsdjhICEc4d2VH7yF50mUlyCKDi+RN2NTGWoQlPAI64JNutJIb/TIJTyq98x0Uj1FukjD0lJ65dq/H5lY7U6QQOkD0vQbrCwChkWaPoZsXRdocIjNCFoobZThrgOvoSH3e1cWLZYojnDkEzIUHrt1QU88C23ZC8RthU3UmGUog7oqXUbLcRSvwOZOtH4iTbNEs1RFvVwUR2FnzkUmbZmdHHUX5qjTTdAIVXqHgf88L4KRTV4OB9iApGeEX1JQCLiHHHuyDms/G1rbfA6b6xIkOQRTFds8wN8ewNAeCYiEAeOEKLo+afw0OCXJ0Rb/Klk3REiSATXHKJi8QVvM2DEu1hMO5fRrmp3FhG5Bi2fZGVpeG23UqqL13P05LnVTz/Uh7PWhR+ouB6jfqYDVYo31rVq0NyyK3RoKVi4P88Xs3uE55Gp5Qx6VPkRVcYQdsuqAIGqhvTaNXHAbxqYxCzrhHOk6cnt/+BL/W2G9NpcLnqNP5Ckvpg57vP5+FE5oQNXiZubC5m4gdy9nAsSSUAqRPyj86VKgV3rYxO+pTGeHWeaKZct6GSvk0lpvxaM90yQi0MfpskFvAaa3rjIf5bGua59r0JE4uA7ydyo4WZmqrxAA/wivc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021135927099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MCtLTWgyaWNVWllxSDdlQzQ0ZEh3QXF0c1B3TmhSdDhQSkQvOW5EVXQ2bHJG?=
 =?utf-8?B?bktwMWtFQUdWaXVwWmdUYTkvVDV2djJYbVVvVGUrZGNUVXJoZnlhejVkaXVS?=
 =?utf-8?B?a3dsNFYyamxpcmtVRWpNZFRFbklTeWwwdTJHaGgwaGkwbWFUdC9zQzd0bVdZ?=
 =?utf-8?B?YThPVVRDUVdzT1VyT3dJMm5mQXJYUVE0UkpUSms1MzM5eFEzZElPNDFyRktu?=
 =?utf-8?B?enZwa1JKS3E5WGJVRkhWS2xqcVlkVlpvYWRrRnRsMGtvT2lhT0xyQzhXM0Vq?=
 =?utf-8?B?eUpHaEhuN1p4MDQvY3daYjNpbjBZSE5RN0xQZXBQSXNBeTBtd055Ry9hTjZu?=
 =?utf-8?B?blRFL3Z6SHY0SUF1cUYrZjd6UnZlWTMyVFNudDdUcE9VWEZqYXJYRmJEV1Zx?=
 =?utf-8?B?aWVEd0ZrSDNTZHpMcTZzSkYyeVU0Q3FRS2t3M2pDK3djc08vYmtCSy9wMFhX?=
 =?utf-8?B?RytuamcrQmV4QWdPWkJRSTNYdW4zOGZ6Yk9YNUZCVGVKQWtQRElSd0J3dWlQ?=
 =?utf-8?B?V3ZkRUVqY0tGd0xNb1pIYzFhVmxUWHQvbnViODZpNFA3MVNYQjExRFhHQWRX?=
 =?utf-8?B?YitpNW5Ga1ZDWDFwSmJVbTduMHFjaXRFWEJqazZyRWViVXVBZ1FPOVlEZlBo?=
 =?utf-8?B?aWR5NUZUTzBSQ092UTN3TXc3MFA4YWU2L2dYWjZrQm9EMFNGdS80Q3VUTmNH?=
 =?utf-8?B?WUp5R2FEV0tZL3RVSzNlTE9Jb1ZIZU1QSi85d0xHZ205WVRmbUJUamU2VCth?=
 =?utf-8?B?ZE9XU1RwZ2hrdEtzWS80VGhJKzJnaGZTU3lmREJXV0dEa3A1cXZlSEhBS3NP?=
 =?utf-8?B?L1JXZTY1R0VxeGQxZWdxOTFOdnBRdmt5d3lEMUx0RUh6VVhJSE8zM1BPM2RZ?=
 =?utf-8?B?clFIb3djbHMxTFdhTGY3ZXRHQnk2K0lDTUtnc29LbVJwcnBzR0hidEg5WDlH?=
 =?utf-8?B?YmhnQThMU0tDL1BycVJFMGwxRFhmNXozbTU2QzJkY0VQdUR2cHNCOEJrbkJp?=
 =?utf-8?B?VXBLWXpZdjJlZEVVYjFvd3VNR01RMTdiWHpCWVI4NG9EcUxLVTA3OXgyK04v?=
 =?utf-8?B?Z05IS3V3SzNjZWVxaVRHMGtCN0VrK1VwdXBZV29yV0VrMjZpSWdaWFlEbWNr?=
 =?utf-8?B?bUV6SWtmdTlldGJIQ201VkU4ajYzSmRQS3hWQ3l6YUVCbE9DaEh3Ym12WUlj?=
 =?utf-8?B?MUVnSDBETC9lSEw1Y2xmaURtTkZkSEE0QzJwVEg1M3o3b3l1NVRzRUd1ZDNj?=
 =?utf-8?B?ZHg3K2NiSldhTkFEc1VyaUMzcGwxQ29CNkZ2UjJIMFFyc3VOenR3S2tzT0ds?=
 =?utf-8?B?TFBZRE91Rk51WXRhSVhEOGZqYkJ0YUxNRU1OUGZUSlUvdDVmdGZodjNqRW10?=
 =?utf-8?B?ZFJvQW5mSkg0NEhmczVZdVlRWldiOTB5bUtpVWFCMW9heXFHM1pxYUg4b3Bn?=
 =?utf-8?B?QlNkaGdBbldmRGFPOFlhK3Bhd3QydzUxdmgwUFhXaEtlM0U5bGttYzA0aGtE?=
 =?utf-8?B?NFBTM1JSczY0V3NHcCs3Sk9mbTM0Zmx1RE4vMExXYklvMldjVlJmVWRKeFhC?=
 =?utf-8?B?VExzZHF4N0hoK3pqZG5wKzU4c0V1OVpDVmtsUVVmNEo5Yll6bUpIc0xqQ0R0?=
 =?utf-8?B?clBUK0xvTW5JVHR6cndyYUpvUzVYTmZqbkh2dEFtdWJEMlFoR3dGaXRnYmJs?=
 =?utf-8?B?Y20rZVovdzU5NVBnZ1V2NVBjM0J1UllhU0g4MWlwdmhrZ3dYZXpaZTJxa0Fk?=
 =?utf-8?B?Q1JxMGtPdVZ0eDJVUjVJdDdDN3JEVnoyRmNYajEvU2ExbHJ1NVJLM3lEKzcz?=
 =?utf-8?B?SWQxaU40SFFtZ2JHNFpsVW1RcGlleHlsb0ZoV3pmL1l4ajFMTUp1anM5REJT?=
 =?utf-8?B?a0UyZkVoeVduWVNRYUtoeUlEVHNicTR5SC91REhmWGFJRkUwcjFtTkRvWGhp?=
 =?utf-8?B?UTBWOHp6WUxOSmFlQTJPNEZJVC9KeDNnR2NUd3hjaDVZbWtObDZPQ1pLbDFX?=
 =?utf-8?B?OURkZWFlZlNsTXpyQmcvbU12ci9CbisrQU94VWlPQzJDRG1CWm54WGplMkVD?=
 =?utf-8?B?WG1iR0dtSFA1UWxoSjJ2Y3dPazJzVVNhMTJ5NSsrTFV4NmRvbDJLQmlIY0tz?=
 =?utf-8?B?ZlhvT1V3aG9KUmNLcmN6eWhSRmo1MnNEWUNScHc1WkdTREF4TkFuSFBBclFY?=
 =?utf-8?B?QTBwb0dhUVNBeDNIaU40d3hRTGJIcUZ6ZFFiYlFhVUQvRGdOeGJyS1hwVUl6?=
 =?utf-8?B?MW9JWXZRWXorcklsbjR6Tkt2TTFrdnNpTFdYM1BYSjk5bllNTkZFQ1pNMGVZ?=
 =?utf-8?B?azhHZnU0RlViRVNLKzl1alB1b3F5YmxsMVBVVlFtTDRPaUNTekNLUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E02A4A399317F54DB4E500C24236B562@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: CxdzD75hLvpFHxX3qmyCLd/oUmvp2fuQ9k4iKxsdlBCJz1z15dCr2+NASuYsrlGPANbGu8Y3o0U3y5wlwE2nqewf6PlU2SxXQJ8MTOHlSe73vCdpDk8rnKT0Eu/P42lfqFxYt31pMhPuL1/eQ6Bf58SpRWkNJZtoqhBxrsGOR8O2SHQ4WQJvMi8dM35xT3LZSf4rWerIEJOuRIiiGUWi1AK2TJJ9OIkQQ8x9pEvlm8x2kXffNV9BvKvBIO0Re5ZNtjVore8vcHrK/8N9j4xhA/vjbtIMV9u/EmviF3QjYD9ftVSacZJqJTca6guZIFkFwT8Qji6hXw5uemrK5rJnlg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB6396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0e3b21d-535a-49b5-84ec-08df540a7200
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 02:33:14.8332
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XE+bY7ciBlkd9+U0MEMvVtncz6tAKnk83UDbt6ataet6wAIbgJVUUdreT9MthvzRN8TXo+YdhlwJCAu8csWfIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB8224
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTAyIGF0IDE3OjI5IC0wNjAwLCBSb2IgSGVycmluZyB3cm90ZToNCj4g
T24gU2F0LCBOb3YgMjgsIDIwMjYgYXQgMDU6NTA6MDVQTSArMDgwMCwgS3lyaWUgV3Ugd3JvdGU6
DQo+ID4gQWRkIGNvbXBhdGlibGUgZm9yIHZpZGVvIGRlY29kZXIgb24gTVQ4MTg5IHBsYXRmb3Jt
LiBDb21wYXJlZCB3aXRoDQo+ID4gZm9ybWVyIElDcywgdGhlIE1UODE4OSBkZWNvZGVyIHVzZSBp
b21tdSB0byBpbnN0ZWFkIG9mIHNtbXUsIGFuZA0KPiA+IHVzZSBzY3AgYXJjaGl0ZWN0dXJlLCB0
aGUgZnJlcXVlbmN5IGlzIG9ubHkgNDA2TUhaLCBhbmQgY2Fubm90DQo+ID4gcmVhY2gNCj4gPiBt
b3JlIHRoYW4gNzAwTUhaLiBJdCB1c2VzIHR3byBjbG9ja3MgbmFtZWQgc29jLXZkZWMgYW5kIHZk
ZWMuIEF0DQo+ID4gdGhlDQo+ID4gc2FtZSB0aW1lLCB0aGUgZGVjb2RlciBzdXBwb3J0cyB0aGUg
dnA5IGRlY29kaW5nIHByb3RvY29sIGZvciB0aGUNCj4gPiBmaXJzdA0KPiA+IHRpbWUgaW4gc2lu
Z2xlIElDLg0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IEt5cmllIFd1IDxreXJpZS53dUBtZWRp
YXRlay5jb20+DQo+ID4gUmV2aWV3ZWQtYnk6IEFuZ2Vsb0dpb2FjY2hpbm8gRGVsIFJlZ25vDQo+
ID4gPGFuZ2Vsb2dpb2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4gPiBSZXZpZXdl
ZC1ieTogTmljb2xhcyBEdWZyZXNuZSA8bmljb2xhcy5kdWZyZXNuZUBjb2xsYWJvcmEuY29tPg0K
PiA+IC0tLQ0KPiA+IMKgLi4uL21lZGlhL21lZGlhdGVrLHZjb2RlYy1zdWJkZXYtZGVjb2Rlci55
YW1sIHwgMzgNCj4gPiArKysrKysrKysrKysrKysrKystDQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwg
MzcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiA+IA0KPiA+IGRpZmYgLS1naXQNCj4g
PiBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9tZWRpYXRlayx2Y29k
ZWMtc3ViZGV2LQ0KPiA+IGRlY29kZXIueWFtbA0KPiA+IGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL21lZGlhL21lZGlhdGVrLHZjb2RlYy1zdWJkZXYtDQo+ID4gZGVjb2Rlci55
YW1sDQo+ID4gaW5kZXggOTA3MjI1NTJkLi41ZThhOWUxMWQgMTAwNjQ0DQo+ID4gLS0tIGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21lZGlhL21lZGlhdGVrLHZjb2RlYy0NCj4g
PiBzdWJkZXYtZGVjb2Rlci55YW1sDQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL21lZGlhL21lZGlhdGVrLHZjb2RlYy0NCj4gPiBzdWJkZXYtZGVjb2Rlci55YW1s
DQo+ID4gQEAgLTc2LDYgKzc2LDcgQEAgcHJvcGVydGllczoNCj4gPiDCoMKgwqDCoMKgwqAgLSBt
ZWRpYXRlayxtdDgxOTItdmNvZGVjLWRlYw0KPiA+IMKgwqDCoMKgwqDCoCAtIG1lZGlhdGVrLG10
ODE4Ni12Y29kZWMtZGVjDQo+ID4gwqDCoMKgwqDCoMKgIC0gbWVkaWF0ZWssbXQ4MTg4LXZjb2Rl
Yy1kZWMNCj4gPiArwqDCoMKgwqDCoCAtIG1lZGlhdGVrLG10ODE4OS12Y29kZWMtZGVjDQo+ID4g
wqDCoMKgwqDCoMKgIC0gbWVkaWF0ZWssbXQ4MTk1LXZjb2RlYy1kZWMNCj4gPiDCoMKgwqDCoMKg
wqAgLSBtZWRpYXRlayxtdDgxOTYtdmNvZGVjLWRlYw0KPiA+IMKgDQo+ID4gQEAgLTEzOCw3ICsx
MzksNyBAQCBwYXR0ZXJuUHJvcGVydGllczoNCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoCBSZWZl
ciB0byBiaW5kaW5ncy9pb21tdS9tZWRpYXRlayxpb21tdS55YW1sLg0KPiA+IMKgDQo+ID4gwqDC
oMKgwqDCoMKgIGNsb2NrczoNCj4gPiAtwqDCoMKgwqDCoMKgwqAgbWluSXRlbXM6IDQNCj4gPiAr
wqDCoMKgwqDCoMKgwqAgbWluSXRlbXM6IDINCj4gPiDCoMKgwqDCoMKgwqDCoMKgIG1heEl0ZW1z
OiA1DQo+ID4gwqANCj4gPiDCoMKgwqDCoMKgwqAgY2xvY2stbmFtZXM6DQo+ID4gQEAgLTE2Myw2
ICsxNjQsMTEgQEAgcGF0dGVyblByb3BlcnRpZXM6DQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCAtIGNvbnN0OiBsYXQNCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC0g
Y29uc3Q6IHRvcA0KPiA+IMKgDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoCAtIGRlc2NyaXB0aW9u
OiBNVDgxODkgY2xvY2tzDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaXRlbXM6DQo+ID4g
K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC0gY29uc3Q6IHNvYy12ZGVjDQo+ID4gK8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIC0gY29uc3Q6IHZkZWMNCj4gPiArDQo+ID4gwqDCoMKgwqDC
oMKgIGFzc2lnbmVkLWNsb2NrczoNCj4gPiDCoMKgwqDCoMKgwqDCoMKgIG1heEl0ZW1zOiAxDQo+
ID4gwqANCj4gPiBAQCAtMjAyLDYgKzIwOCwzNSBAQCByZXF1aXJlZDoNCj4gPiDCoMKgIC0gcmFu
Z2VzDQo+ID4gwqANCj4gPiDCoGFsbE9mOg0KPiANCj4gSWYgdGhpcyB3YXMgYmFzZWQgb24gbXkg
Zml4LCB0aGVyZSBpcyBubyBhbGxPZi4uLg0KPiANCj4gPiArwqAgLSBpZjoNCj4gPiArwqDCoMKg
wqDCoCBwcm9wZXJ0aWVzOg0KPiA+ICvCoMKgwqDCoMKgwqDCoCBjb21wYXRpYmxlOg0KPiA+ICvC
oMKgwqDCoMKgwqDCoMKgwqAgY29udGFpbnM6DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
Y29uc3Q6IG1lZGlhdGVrLG10ODE4OS12Y29kZWMtZGVjDQo+ID4gKw0KPiA+ICvCoMKgwqAgdGhl
bjoNCj4gPiArwqDCoMKgwqDCoCBwYXR0ZXJuUHJvcGVydGllczoNCj4gPiArwqDCoMKgwqDCoMKg
wqAgJ152aWRlby1jb2RlY0BbMC05YS1mXSskJzoNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgIHBy
b3BlcnRpZXM6DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY2xvY2tzOg0KPiA+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtaW5JdGVtczogMg0KPiA+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBtYXhJdGVtczogMg0KPiA+ICsNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCBjbG9jay1uYW1lczoNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaXRlbXM6DQo+
ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAtIGNvbnN0OiBzb2MtdmRlYw0KPiA+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLSBjb25zdDogdmRlYw0KPiANCj4gV2h5
IGRlZmluZSB0aGUgbmFtZXMgdHdpY2U/DQo+IA0KPiA+ICsNCj4gPiArwqDCoMKgIGVsc2U6DQo+
ID4gK8KgwqDCoMKgwqAgcGF0dGVyblByb3BlcnRpZXM6DQo+ID4gK8KgwqDCoMKgwqDCoMKgICde
dmlkZW8tY29kZWNAWzAtOWEtZl0rJCc6DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoCBwcm9wZXJ0
aWVzOg0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGNsb2NrczoNCj4gPiArwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgbWluSXRlbXM6IDQNCj4gPiArDQo+ID4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgY2xvY2stbmFtZXM6DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIG1p
bkl0ZW1zOiA0DQo+IA0KPiBJbiBteSBmaXgsIEkgZGlkbid0IHRyeSB0byBtYWludGFpbiB0aGlz
IGNvbXBsZXggaWYvdGhlbiBzY2hlbWEsIHNvDQo+IHdoeSANCj4gYXJlIHlvdSBhZGRpbmcgaXQg
YmFjaz8gDQo+IA0KPiBSb2INCkhpIFJvYiwNCg0KWW91IGFyZSByaWdodCwgYW5kIHRoYW5rcyBm
b3IgY2F0Y2hpbmcgdGhpcy4gSSBtaXN1bmRlcnN0b29kIHRoZSBpbnRlbnQNCm9mIHlvdXIgY2hp
bGQtbm9kZSBzY2hlbWEgZml4Lg0KDQpUaGUgYnJhbmNoIGlzIHJlYmFzZWQgb24gdG9wIG9mIHRo
ZSB0cmVlIHRoYXQgYWxyZWFkeSBjb250YWlucyB5b3VyDQoiRml4IGNoaWxkIG5vZGUgaWYvdGhl
biBzY2hlbWFzIiByZXdvcmssIHNvIHRoZSBjbG9jay1uYW1lIHZhcmlhbnRzIGRvDQpsaXZlIGlu
IHRoZSBjaGlsZC1sZXZlbCBjbG9jay1uYW1lcyBvbmVPZi4gQnV0IGR1cmluZyB0aGUgcmViYXNl
IG9mDQp0aGlzIHBhdGNoIEkgYWxzbyByZS1pbnRyb2R1Y2VkIGEgcGFyZW50LWxldmVsIGlmL3Ro
ZW4vZWxzZSBibG9jayB0aGF0DQp5b3VyIGZpeCBoYWQgcmVtb3ZlZDogb25lIGJlY2F1c2UgSSB0
aG91Z2h0IHRoZSBvcmlnaW5hbCBNVDgxODkNCnR3by1jbG9jayBpbnRlbnQgaGFkIHRvIGJlIGV4
cHJlc3NlZCBhdCB0aGUgcGFyZW50IGxldmVsLCBhbmQgb25lIHRvDQprZWVwIHRoZSBleGlzdGlu
ZyBTb0NzIGF0IGEgbWluaW11bSBvZiBmb3VyIGNsb2Nrcy4gSSBkaWQgbm90IG5vdGljZQ0KdGhl
IGNvbnRyYWRpY3Rpb24gd2hpbGUgcmV2aWV3aW5nIHRoZSByZWJhc2UgcmVzdWx0Lg0KDQpUaGF0
IGJsb2NrIGRlZmluZXMgdGhlIE1UODE4OSBjbG9jayBuYW1lcyB0d2ljZSAob25jZSBpbiB0aGUg
Y2hpbGQNCmNsb2NrLW5hbWVzIG9uZU9mLCBvbmNlIGluIHRoZSBwYXJlbnQgYWxsT2YpLCBhbmQg
aXQgcmVzdG9yZXMgZXhhY3RseQ0KdGhlIGNvbXBsZXggcGVyLWNvbXBhdGlibGUgcGFyZW50LWxl
dmVsIHNjaGVtYSB0aGF0IHlvdXIgZml4IHdhcw0KcmVtb3ZpbmcuIEJvdGggb2YgeW91ciBwb2lu
dHMgYXJlIGNvcnJlY3QuDQoNCkkgd2lsbCBmaXggdGhpcyBpbiB2MTQuIFRoZSBNVDgxODkgYmlu
ZGluZyB3aWxsIG9ubHkgYWRkIGEgbmV3IGJyYW5jaA0KdG8gdGhlIGV4aXN0aW5nIGNoaWxkLWxl
dmVsIG9uZU9mLCBhbmQgSSB3aWxsIG5vdCB0b3VjaCB0aGUgcGFyZW50DQpzY2hlbWE6DQoNCiAg
Y29tcGF0aWJsZToNCiAgICBlbnVtOg0KICAgICAgLi4uDQogICAgICAtIG1lZGlhdGVrLG10ODE4
OS12Y29kZWMtZGVjDQogICAgICAuLi4NCg0KICBwYXR0ZXJuUHJvcGVydGllczoNCiAgICAnXnZp
ZGVvLWNvZGVjQFswLTlhLWZdKyQnOg0KICAgICAgcHJvcGVydGllczoNCiAgICAgICAgY2xvY2tz
Og0KICAgICAgICAgIG1pbkl0ZW1zOiAyDQogICAgICAgICAgbWF4SXRlbXM6IDUNCg0KICAgICAg
ICBjbG9jay1uYW1lczoNCiAgICAgICAgICBvbmVPZjoNCiAgICAgICAgICAgIC0gZGVzY3JpcHRp
b246IE1UODE4NiBjbG9ja3MNCiAgICAgICAgICAgICAgaXRlbXM6IC4uLg0KICAgICAgICAgICAg
LSBkZXNjcmlwdGlvbjogTVQ4MTkyIGNsb2Nrcw0KICAgICAgICAgICAgICBpdGVtczogLi4uDQog
ICAgICAgICAgICAtIGRlc2NyaXB0aW9uOiBNVDgxOTUgY2xvY2tzDQogICAgICAgICAgICAgIGl0
ZW1zOiAuLi4NCiAgICAgICAgICAgIC0gZGVzY3JpcHRpb246IE1UODE4OSBjbG9ja3MNCiAgICAg
ICAgICAgICAgaXRlbXM6DQogICAgICAgICAgICAgICAgLSBjb25zdDogc29jLXZkZWMNCiAgICAg
ICAgICAgICAgICAtIGNvbnN0OiB2ZGVjDQoNClRoZSBjb21tb24gY2xvY2tzIG1pbkl0ZW1zIG1v
dmVzIGZyb20gNCB0byAyIHNvIHRoYXQgdGhlIHR3by1jbG9jaw0KTVQ4MTg5IGJyYW5jaCBpcyBy
ZXByZXNlbnRhYmxlLCBhbmQgdGhlIHBhcmVudC1sZXZlbCBpZi90aGVuL2Vsc2UgYmxvY2sNCmlz
IGRyb3BwZWQgY29tcGxldGVseS4NCg0KU2luY2UgdGhpcyBjaGFuZ2VzIHRoZSBzdHJ1Y3R1cmUg
b2YgdGhlIGJpbmRpbmcsIEkgYW0gZHJvcHBpbmcgdGhlDQpyZXZpZXdlZCB0YWdzIGZyb20gQW5n
ZWxvIGFuZCBOaWNvbGFzIG9uIHRoaXMgcGF0Y2g7IEFuZ2Vsb0dpb2FjY2hpbm8NCmFuZCBOaWNv
bGFzLCBzb3JyeSBmb3IgdGhlIHJlLXJldmlldywgYW5kIHRoYW5rcyBhZ2FpbiBmb3IgdGhlIHF1
aWNrDQp0dXJuYXJvdW5kIHNvIGZhci4NCg0KS3lyaWUNCg0K
