Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796611828;
	b=0n4FPG5iJpbYlNPTxbYg+TtSaWWkzvxxeeLxelTjerQFYgbnNi/CT4MvZUdrYF32WgWj
	 FB10XtiOoMlDRxeiso//kCwqGsQnLuxGbMuQNW2+hldaURxoPsW6o+0sMUrfONdSN2K68
	 KfoKlR2pTWboZNSH7XacH/oF50FgpABR35Bf1lWAmfy6TvdZQRFD84nHe7IG10QU7lHGz
	 LV/OO9ELO5Vd6orfI0oPtw/YkKjN3Ent4pVUUEVRl1uFpPMZRp39h/r0yYY356jC57jfE
	 THAfJ2hGr55Fd4zdfJ6FU+uoTBaIxj54WfwB08rt/KWBuk57Oi/aRDTHI5rh2Viha5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611828;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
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
	bh=zy4zTC3yas/lD+IzZX3ynTrdmkPnCfh4QRUVg09xZm0=;
	b=UqXW6+oyR9sUN8hbY2wb8OToOvQZP9N8dT9bQaGh9ouAyzupynmaBE7VqW46W70N4S8j
	 V311+nVnNWDD3jPKlLzSJyVU/1RBs62lFsmDRPP1uIl9zZvwVbemXhV5aPSJNbzDTLH9r
	 YWKgtmVXMKtMbnQTuZGgehZEd3Ci0gdnlGZdSrenKhmFHOFaahc0pxH2FXJ3cw1pi6ouz
	 go8a89gcGuh05AL69dA0bgVYBOz/XHjFpUN82C4vWFiiBHeDgH0vluLzeVKfN63WShwig
	 fGpUvQV7KDGvEexNeiZEfcoaULHVN+qIBv8dIFJvmH8FwS5oXFZj6YVRQCGE0KMFnyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=c+uW1muL;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="K/D9SOii";
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241FD606A31F;
	Mon,  7 Dec 2026 02:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=c+uW1muL;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=K/D9SOii
X-UUID: f233d3cef1e811f1a7aecdb2598be72c-20261207
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=zy4zTC3yas/lD+IzZX3ynTrdmkPnCfh4QRUVg09xZm0=;
	b=c+uW1muLnC6WjZ6J6O3sUTVct7ihQPYvZih8MMPb4X6+JPGZA8UjGYNy9iS8ZDFXy5GoUYtJty7arJRU/NwY6hU+ccbIenk98Zcoj45ioWKWICUmwZfzr0UHHNYrcBKTRdda/f1nKX86rucG2LP93yvkoz9w516fI86jeErc9Jo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:fc74b957-67e1-4ace-805f-8471ab67c4f0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9fefd431-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f233d3cef1e811f1a7aecdb2598be72c-20261207
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1216237636; Mon, 07 Dec 2026 10:50:22 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:50:21 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 10:50:21 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N0kIVqSU2tD9a+os30YreWMBBTqDW5LyeDnvUoe0ZK5I/TrWL4/QYi0cQPgN5/5yqYvVX1LIWF1Qe/PTajvWvUJzQ9LvW+qtrnm1tOB3qw4ecbuXUYXESBDYViu6gIVFEg7dnzNfJQwpjsEYcxo5gGDyLiX54piN5JSMFyIce7Gnx8QkASTt/F8towsfkMj8CN9aq1OjgKu2Xp1CwDhZh1XLOJsD0zfroXeWIzqWulwY77YuPecbI5IS6p+EmIFW7WJ8+hdj/PZ0EC6gfJ9LylH5XYI8UDhijTjJ9M+YC7bHt8R0Fx8SMTxAeEnsOGmkVmsD7oEutfEhqwG1RS+OzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zy4zTC3yas/lD+IzZX3ynTrdmkPnCfh4QRUVg09xZm0=;
 b=EYlaPr42b40o2GOmC4ItcQyoDaBvTo/4LTo66t/5PZfNdW1bXVUdMawTpMx1vH4ZLv6NYih/rRgbJz9yYozJ0mhHwRg5PJgYaEurykmTbWti+GCaRmabdYu+y5X8e12feUsDSgVFHbB852UaLEAuFE8R3istvyD/vWDht8UATFp9GUpphM67Deebxb/4gq4njBNUfxSAA80x8XIpaKTkLuOVtTP9Z85RUZZTLU5Wof25T8eamd9dYjzWrdHdHJt0yYsU+OegtAabdpV0hX3AmHg1xQmA4GNDvLF922ehhk5PkNYma4WFPn/YJX9N5uJnJBmZ8WBxsH4L/doVrfUAjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zy4zTC3yas/lD+IzZX3ynTrdmkPnCfh4QRUVg09xZm0=;
 b=K/D9SOiicBjzLcmS/JzFcSQztKjbupmBIF++6UjQiwFF+6AijVRbtqKO3myGkekOehcFOYPKfLuCuZI3exBmaYR0dmngoYQWG4EzeWGBErusB4oN8DwYcF/NI0JqM05y6NdI6M6tv4/rW1z7PT8FmS3kzV6rAqpE5j1RIktdizw=
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com (2603:1096:301:a3::12)
 by OSNPR03MB10081.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 02:50:18 +0000
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1]) by PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 02:50:18 +0000
From: =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?= <Kyrie.Wu@mediatek.com>
To: "robh@kernel.org" <robh@kernel.org>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"media-ci@linuxtv.org" <media-ci@linuxtv.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?=
	<Kyrie.Wu@mediatek.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v20 11/15] dt-bindings: media: mediatek,jpeg: Add MT8196
 decoder SMMU configuration
Thread-Topic: [PATCH v20 11/15] dt-bindings: media: mediatek,jpeg: Add MT8196
 decoder SMMU configuration
Thread-Index: AQHdfKSLxx7fNOPfIkeM49L+w1WUjbc+Uh+AgAwVAoCABor2AA==
Date: Mon, 7 Dec 2026 02:50:17 +0000
Message-ID: <6702560b959b310191eadac8942080ada2995b26.camel@mediatek.com>
References: <20261125061618.2544386-1-kyrie.wu@mediatek.com>
	 <20261125061618.2544386-12-kyrie.wu@mediatek.com>
	 <sashiko-outbox-232686@kernel.org>
	 <20261202225521.GA2031773-robh@kernel.org>
In-Reply-To: <20261202225521.GA2031773-robh@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: PSAPR03MB6396:EE_|OSNPR03MB10081:EE_
x-ms-publictraffictype: Email
client-request-id: 095a6592-15e2-4288-b1c3-bf434433a1c0
request-id: aaf70f16-34f3-4e98-e99e-08df540cd3da
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: GKb97keWRCmbb+1JwCFqPnWfhdwA37Hk6QKzdFNBgiY09M5p1wil3F+Sj4h+XLyUYrK7BEBqY7wqFy/CSrvyXjgGFvILuCIqR5x0MrwMim0wS900lksWB/FRIdikkN2HcqYVoGidY9VkzKbYP1yBeAAJ0AXw8tcGVIKgxpp3Ss53PJNHZSNZS+8JvBYUz1GaSFDNoQgJJXyF/ekyHRUNAyv0oblXf/rZ/MV+a4Ae+V27k8HOQr86llXtBfVUlE8Hx6XQUOYnoaJmgVcqqeSMvSSY4duC8ztdSy9JgRpavLqzz/2WeP4CihZ9hycRQAX2F865c85JkkzTR/2PfJreEcu51kxnI0ROx8nTABHUD2u09rCTQjwVyVLTdfDYvaSe5t1o7t/Xy7T/2nLb3Gw6O9bEzEnJayEiwrjnGGfpTWvFXti6oJp8fzgPahf/VF6dn0pzR+CvCMegKJ821M3nJUxKDWlCUV5QSAzp150tIeFYtwkMzm+jVxDz+9ZNJ3OuvdJ/sQFM91Cg0PIxT8kl6sQApWkrIEcDGPWzwtPd4uc7RahLPLn8kekZ53qSAigZqhcOhKrTG0MY2RhxDgRk5jjfz4DGdmLajkOgOHoqJ6OiJW9Wew9G2oasGMMWVk01D1wCF8SIRCfjqLlH6KWaShDRbmv9AVc7c9eDuiLpAzg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Yy9nVnJxa0FaNkRKcCtrL3NuNjdIc0QxVkJUTW1ZZEd2RlFlaGNsaUtFbWt4?=
 =?utf-8?B?NkZxdjNNNzhDVzNvRXFzbXpLMFdqYUxURlJybFMrSUtBYkk2R0J5czVTWkta?=
 =?utf-8?B?UE9qMWdsdkZHdVJ0d0tDTFd5M3hyc1B3UFM3MG5uOCtpMmR0QnhDZXhDT2FQ?=
 =?utf-8?B?K2NsQUEzdzV0eU9jTUllV1ZwY1VrY01BYzVBTTVsb3hSY2UwNlBEbE8xK2Ni?=
 =?utf-8?B?alVrTzNNZWtUQTUveFdNa2dMR3EzZ3lSSHA0QUU0M1B6SC9neW1EdzR6Q0tY?=
 =?utf-8?B?VVUyNjV6U3Urb1JwUm9iUk9CRE5OYzYxZjVyTXBoY0MrQmhSS2czdzBPSXZL?=
 =?utf-8?B?amVpRVU5MW9raXJxUjNITDJlcjc3dEsxaWc2S05Sb3EyTUNQZnlaYU9oZ2pZ?=
 =?utf-8?B?UDBDYkJvdmZuWjNDUEhKUndSNDZUaDBnS24yUFJNczQ3YXJUaDZ5dTJ3U3hT?=
 =?utf-8?B?Ny9BZVBCN3hiSGQxWDhoWkV6VHRDeFZHeWh3U3JuTTV5NnZhMG9JNEVwTW1m?=
 =?utf-8?B?OURtNGpKYTFFcjdDUFNXVWlaMGV4dE5uR1RLUFZLeTVjYmhPbmpWZFlRSjY3?=
 =?utf-8?B?UDl5RUhKVkJZQ1dRZmZUNDBJZHBlM2VCOUNMQnNxWm0wUGNDeE10bVRFNFJB?=
 =?utf-8?B?cWhHVm1OeW1zWWMrTjlCYmMrcFlhaFpoaXExNWJkR1cyNlNwazZhdmU5eHBH?=
 =?utf-8?B?U1haYWJVZXNOeFNPQVlOQXNiNWxVclFLbFlibWw3YUs0bGNRbzZJNXh4YVdx?=
 =?utf-8?B?L04zSlZJdk0wbUtTYnZuVWpldU1qaUlnaWZtN1pCcjljZHlHQ0J2RGw2Yzdk?=
 =?utf-8?B?V3czUGN5QWtTc1d2TUp5WXpNZ3lLdGR3dUNUeTRvKzBqL3E1cnM4bEpaT1Q5?=
 =?utf-8?B?aWdMTzJLeVJycDlhcldEQlFQWCtiRkFvTzZ5SzdzaHVRSmtVSitPSG12Wkt2?=
 =?utf-8?B?NTBBa2NoU0MyRWd5QzN0RzZzNlFmNkw2cHlCVDNRTlIyKzZheVl1WGlkODZj?=
 =?utf-8?B?eHpKM3RnNy9vL0VGVThNVWhQS2ZtbHZlY2loU2FUSTU5c1E4aTRyUUUxYUdt?=
 =?utf-8?B?MVUrSEhXWHVIYXpBZ1NvQmcvL002ZHdkdk9ZYitTeUlXV2lSckwyc2UvbXY3?=
 =?utf-8?B?anIrWGNjeVlMand5Q1JGMUJ2MTUvZjJMcTRGK3dpbTFpTGx1dytCSGdxUlpt?=
 =?utf-8?B?YVpDQU5WQjJ5TWdDWGN4c1IySHJmTHNNU1NNQlExVCtCUUo1bjFYR25ydG56?=
 =?utf-8?B?NWlXeHFWQ3VKZ2FlRDA1N01FQUlaRzFLcnRMdk9YU3Iwakpzb2MrS3d0dTY5?=
 =?utf-8?B?ODc5TjdHTUtaYWxOVi8xQ2RqMm1WSnVINHErZG0yNlNFYzJZeHJETGZld0w4?=
 =?utf-8?B?Q1pOaG0yMTRaZ1NORDZ1K1h2eENyMStRVGIxTk9tTXF1MDI0R1FJYWVFNlRo?=
 =?utf-8?B?ZnU1MEhPSUJ4SC9Nd21aQlZaRTkxTFBheGJiM1NQMmltdEtUMU9saUZ3V1A3?=
 =?utf-8?B?SUMwQ0hUejZuT2VYY3Uzc2M2bEZhaG9BQmlpK0FUVnZMUW9lMUlTL3BiT2hU?=
 =?utf-8?B?U2luUU9WRWRlZTVBNjZ4SXZTMFpwRUFZUGRtUWkrYjdURjZ2b2xnTFJEZmY0?=
 =?utf-8?B?aEFjaU5CTkJweVpFR1NQWmtuUkpCLzNDdzJmRThRdnZRMjdYc0VXd0UxNUdV?=
 =?utf-8?B?cFZyY2swNDZUVkhKM1VaUHBJdnJBaDlmR3RwMUtSOGxNTG9oeGhwbXhrUnpX?=
 =?utf-8?B?Y0tnTGlrcENHZ2JobkorcWNjY1lsMEJhK0FnV0ZySkk0bncrT2JUdmNYdXU5?=
 =?utf-8?B?NWREVENKK2FSUTNzbExlYUJSTUc2ZERFVnpzRjg0ck1nT01aTmZKZGNVb2F3?=
 =?utf-8?B?SGVMd25nKzZMTzRKakRad2c2VkVaUy93bTA0alRmeFVkNVFtQUdud3YyQnhw?=
 =?utf-8?B?Z1dScVBwaWpVUHZidHozUzJkdGI0WlJIT0lIMkxwWUpxc3NDbUhkMFh4U3J5?=
 =?utf-8?B?R3NMSmw0YjloVmdLdDVsdWZtMmVxM1VHamtDVjdRUjZkYU1YelhJVi9tOExk?=
 =?utf-8?B?YzJTbGdXVmpzSW9wVHM0WXZ2VjgyUms0OEdwbHdZYXQvcXhZOU9DYWYxZU9l?=
 =?utf-8?B?SkxNYXNxcTZlSjM2WUV1SlQ5OEtFbVBRU3pGeU55NVdUb3dKTXN5em5GYnRs?=
 =?utf-8?B?VXplZjVjTnUrbGlUYU56eHJvR3doR0xmZmVobWRoVlFyMkVqYzhFZjBOSzRD?=
 =?utf-8?B?OWMrYm15TkliNThUZENkVUMzOWd2TXBXQWZaTmlHK3I1bjNLeFg0cSt3TGcx?=
 =?utf-8?B?a1VKSlBBWUhwbVNNMWpWMHh3ZXd5OTFJUU9vbVdqcmpXMnVIWWsvUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FE592EAE28065F4ABF59BEDD8CBD34DE@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: JNar4F+tVO/R+OYpjkBqZLW4oI9MsDTnNMwcXMKbvFygvILTQaT/QrTFmKH3B30CAUtqEB4hKXJQAL/rH6h9ULSSRKx+iFLURiyMTnl87YLxX6qltQM2wIM4K2aCJjJNtddnXSfgbpH1q3Kac7U1Vu1jOsOhT5eXwY3q8lJljccei3Gw5bvdwL0jZjGM8JZ06CENdOtdpNPavQt4toi0eo9KgFT5Ok7CF7aFuRFZ/m2O+F7HgotrVA0puNWQzYGj5w0xiJJEo21kp2iD4100Yz00fMUFzhuBfRkOluF32DMJJHdgunA/G1taYbsK45MqQb6LauSsgcLNwIgqtvyZ+Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB6396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aaf70f16-34f3-4e98-e99e-08df540cd3da
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 02:50:17.9582
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t74sYaS7xV2XizzBTCAs/m0vjKaHUJaiUzO+zockrq3kYZ7HSUCpEAjalWMoqLTC9O6m7qEYyjhytlA8fepVTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB10081
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTAyIGF0IDE2OjU1IC0wNjAwLCBSb2IgSGVycmluZyB3cm90ZToNCj4g
T24gV2VkLCBOb3YgMjUsIDIwMjYgYXQgMDY6MjU6MDNBTSArMDAwMCwNCj4gc2FzaGlrby1ib3RA
a2VybmVsLm9yZ8Kgd3JvdGU6DQo+ID4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEg
U2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMQ0KPiA+IHBvdGVudGlhbA0KPiA+IGlzc3VlIHRvIGNv
bnNpZGVyOg0KPiA+IC0gW0xvd10gZHQtYmluZGluZ3M6IG1lZGlhOiBzcGxpdCBNVDgxOTYgZGVj
b2RlciBiaW5kaW5nIGFkZHMNCj4gPiByZXF1aXJlZA0KPiA+IMKgIHByb3BlcnR5IGxhdGUNCj4g
PiAtLQ0KPiA+IA0KPiA+IGNvbW1pdCA4ZmM3MDBiNTUwOTJmNWY5MGU3N2NlZTgxMmIzYzQ3MDJh
OWVhYjJiDQo+ID4gQXV0aG9yOiBLeXJpZSBXdSA8a3lyaWUud3VAbWVkaWF0ZWsuY29tPg0KPiA+
IA0KPiA+IGR0LWJpbmRpbmdzOiBtZWRpYTogbWVkaWF0ZWssanBlZzogQWRkIE1UODE5NiBkZWNv
ZGVyIFNNTVUNCj4gPiBjb25maWd1cmF0aW9uDQo+ID4gDQo+ID4gVGhpcyBjb21taXQgZG9jdW1l
bnRzIHRoZSBtZWRpYXRlayxzbW11LWNvbmZpZyBwaGFuZGxlIHByb3BlcnR5IGFuZA0KPiA+IHJl
cXVpcmVzIGl0IGZvciBtZWRpYXRlayxtdDgxOTYtanBnZGVjLWh3IGRlY29kZXIgY2hpbGQgbm9k
ZXMuDQo+ID4gDQo+ID4gPiBkaWZmIC0tZ2l0DQo+ID4gPiBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9tZWRpYS9tZWRpYXRlayxtdDgxOTUtDQo+ID4gPiBqcGVnZGVjLnlhbWwN
Cj4gPiA+IGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21lZGlhL21lZGlhdGVr
LG10ODE5NS0NCj4gPiA+IGpwZWdkZWMueWFtbA0KPiA+ID4gaW5kZXggMjhhOWE5YmZkYmY4OC4u
YjFkY2NjM2M4OTljNSAxMDA2NDQNCj4gPiA+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9tZWRpYS9tZWRpYXRlayxtdDgxOTUtDQo+ID4gPiBqcGVnZGVjLnlhbWwNCj4g
PiA+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9tZWRpYXRl
ayxtdDgxOTUtDQo+ID4gPiBqcGVnZGVjLnlhbWwNCj4gPiA+IEBAIC03Myw2ICs3MywyMiBAQCBw
YXR0ZXJuUHJvcGVydGllczoNCj4gPiA+IMKgwqDCoMKgwqDCoCBwb3dlci1kb21haW5zOg0KPiA+
ID4gwqDCoMKgwqDCoMKgwqDCoCBtYXhJdGVtczogMQ0KPiA+ID4gwqANCj4gPiA+ICvCoMKgwqDC
oMKgIG1lZGlhdGVrLHNtbXUtY29uZmlnOg0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgICRyZWY6IC9z
Y2hlbWFzL3R5cGVzLnlhbWwjL2RlZmluaXRpb25zL3BoYW5kbGUNCj4gPiA+ICvCoMKgwqDCoMKg
wqDCoCBkZXNjcmlwdGlvbjoNCj4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqAgUGhhbmRsZSB0byB0
aGUgTVQ4MTk2IEpQRUcgU01NVSBjb25maWd1cmF0aW9uIHN5c2Nvbg0KPiA+ID4gdXNlZCB0bw0K
PiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoCBwcm9ncmFtIHRoaXMgZGVjb2RlcidzIEdVU0VSX0lE
IGZpZWxkcy4NCj4gPiA+ICsNCj4gPiA+ICvCoMKgwqAgYWxsT2Y6DQo+ID4gPiArwqDCoMKgwqDC
oCAtIGlmOg0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoCBwcm9wZXJ0aWVzOg0KPiA+ID4gK8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgY29tcGF0aWJsZToNCj4gPiA+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBjb250YWluczoNCj4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgY29uc3Q6IG1lZGlhdGVrLG10ODE5Ni1qcGdkZWMtaHcNCj4gPiA+ICvCoMKgwqDCoMKgwqDC
oCB0aGVuOg0KPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoCByZXF1aXJlZDoNCj4gPiA+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIC0gbWVkaWF0ZWssc21tdS1jb25maWcNCj4gPiANCj4gPiBbU2V2
ZXJpdHk6IExvd10NCj4gPiBBcyByZXBvcnRlZCBieSBLcnp5c3p0b2YgS296bG93c2tpIG9uIHYx
OCBbMV0sIHNob3VsZA0KPiA+IG1lZGlhdGVrLHNtbXUtY29uZmlnDQo+ID4gYW5kIGl0cyByZXF1
aXJlZCBjb25zdHJhaW50IGJlIGZvbGRlZCBpbnRvIHRoZSBlYXJsaWVyIGNvbW1pdA0KPiA+ICJt
ZWRpYToNCj4gPiBkdC1iaW5kaW5nczogbWVkaWF0ZWssanBlZzogQWRkIG1lZGlhdGVrLCBtdDgx
OTYtanBnZGVjIGNvbXBhdGlibGUiDQo+ID4gcmF0aGVyDQo+ID4gdGhhbiBpbnRyb2R1Y2luZyBh
biBpbmNvbXBsZXRlIG1lZGlhdGVrLG10ODE5Ni1qcGdkZWMtaHcgYmluZGluZw0KPiA+IGFuZA0K
PiA+IGltbWVkaWF0ZWx5IGFkZGluZyBhIHJlcXVpcmVkIHByb3BlcnR5IHRvIGl0IGluIGEgZm9s
bG93LXVwIHBhdGNoPw0KPiANCj4gUGxlYXNlIGFkZHJlc3MgdGhpcyBjb21tZW50LiBJdCBpcyBj
b3JyZWN0Lg0KPiANCj4gUm9iDQpIaSBSb2IsDQoNCllvdSBhcmUgcmlnaHQuIEFkZGluZyBtZWRp
YXRlayxtdDgxOTYtanBnZGVjLWh3IGluIG9uZSBjb21taXQgYW5kIHRoZW4NCnJlcXVpcmluZyBt
ZWRpYXRlayxzbW11LWNvbmZpZyBmb3IgdGhhdCBzYW1lIGNoaWxkIGluIHRoZSBuZXh0IGNvbW1p
dA0KbGVhdmVzIGFuIGludGVybWVkaWF0ZSBjb21taXQgd2hlcmUgdGhlIGNoaWxkIGlzIG1hdGNo
YWJsZSBidXQgaXRzDQptYW5kYXRvcnkgcHJvcGVydHkgaXMgbm90IHlldCBjb25zdHJhaW5lZC4g
VGhlIGJpbmRpbmcgZm9yIHRoZSBNVDgxOTYNCmRlY29kZXIgc2hvdWxkIGJlIGNvbXBsZXRlIGlu
IHRoZSBzaW5nbGUgY29tbWl0IHRoYXQgaW50cm9kdWNlcyBpdC4NCg0KSW4gdGhlIG5leHQgdmVy
c2lvbiBJIHdpbGwgZm9sZCB0aGUgbWVkaWF0ZWssc21tdS1jb25maWcgcHJvcGVydHkgYW5kDQpp
dHMNCmlmL3RoZW4gcmVxdWlyZWQgY29uc3RyYWludCBpbnRvIHRoZSBkZWNvZGVyIGNvbXBhdGli
bGUgY29tbWl0LCBzbyB0aGF0DQpvbmUgY29tbWl0IGNvbnRhaW5zIHRoZSBwYXJlbnQvY2hpbGQg
Y29tcGF0aWJsZSBhZGRpdGlvbnMsIHRoZSBwcm9wZXJ0eQ0KZGVmaW5pdGlvbiBhbmQgdGhlIE1U
ODE5NiByZXF1aXJlbWVudC4gSSB3aWxsIGRvIHRoZSBzYW1lIGZvciB0aGUNCmVuY29kZXINCmJp
bmRpbmcsIGZvbGRpbmcgbWVkaWF0ZWssc21tdS1jb25maWcgKGFuZCB0aGUgcmVsYXRlZCBpb21t
dXMgc3RyZWFtLUlEDQpkZXNjcmlwdGlvbikgaW50byB0aGUgZW5jb2RlciBjb21wYXRpYmxlIGNv
bW1pdC4NCg0KVGhlIE1UODE5NiBKUEVHIFNNTVUgc3lzY29uIGNvbXBhdGlibGUgaW4gbWZkL3N5
c2Nvbi55YW1sIHN0YXlzIGFzIGl0cw0Kb3duDQpwYXRjaCBzaW5jZSBpdCBpcyBhIGRpZmZlcmVu
dCBiaW5kaW5nIGZpbGUuDQoNCkJlY2F1c2UgdGhlIGRlY29kZXIgYW5kIGVuY29kZXIgYmluZGlu
ZyBjb21taXRzIG5vdyBjYXJyeSB0aGUgbmV3IFNNTVUNCnByb3BlcnR5LCB0aGVpciBzY29wZSBp
cyBubyBsb25nZXIgdGhlIGNvbXBhdGlibGUtb25seSBjaGFuZ2UgdGhhdCB3YXMNCnJldmlld2Vk
IGluIHYxOCwgc28gSSB3aWxsIG5vdCBjYXJyeSB0aGUgb2xkIFJldmlld2VkLWJ5IHRhZ3Mgb250
byB0aGVtDQphbmQgdGhleSB3aWxsIG5lZWQgZnJlc2ggRFQgcmV2aWV3LiBJIHdpbGwgbm90ZSB0
aGlzIHNjb3BlIGFuZCB0YWcNCmNoYW5nZQ0KaW4gZWFjaCBwYXRjaCBjaGFuZ2Vsb2cgYW5kIGlu
IHRoZSBjb3ZlciBsZXR0ZXIuDQoNClRoYW5rcyBmb3IgdGhlIHJldmlldy4NCg0KS3lyaWUNCg==
