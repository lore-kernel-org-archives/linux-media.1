Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796548348;
	b=KKReDJlCGsJ0bt6PCblbRzgyM43YLYUdQo3XrpPkWx2XW8DoItEsUM/3SySsIEoM+zHk
	 k3zBfoBBX8yZSmHHxLTO3Y2GCkWaSNP/EqZCE2470DcgSBK5bQrC4j915aNfXX47zKyON
	 2KZu9WUR7WnnB81knYaoB6WeVi9B3+SWAYqpG2uMJkXeHUVTiHUgEmIIj5HidHZZJkVUz
	 ByFrhadRXUhkXDOxB5DEt0CFRAUURZejuHBTENk2MbAU+hYqKpZbpvwXI3EnO8eZ61/wO
	 QQx1gcXrIYkkqBLf/eLs0z4f8PY4rLDfzOCiy8VKqRYoyNWgHgFuoM1mGACEfEvDFug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548348;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YmyVrRkWa26fhFgGXC2wn/ng8grbICnb8CRMfEEHZbI=;
	b=zt1VO24P36A2o8nNpbSyDd86MHEadoZ2WB5MfFN/c4zQGEDuKlHmJ5R30eKFEBUT5AVP
	 9e2UkE0O2Q6WjB/LqkapjIJvLz7kt0XyfNEBSln9pFl+J53w3dBvT8yqM/g5yVFV5YR9T
	 IusgckImpt/ZJPCGH1vHmcT7zksQ6yKlgg+MyXCv+AiwSTcAxw6y0cGwmlNm42jLGqSxV
	 12klhMZOWIMSfPL9D3rIG0JyknMk7dwFizmYVoaygEv0iKFoJznfJ1XujKiWygmLD7dKY
	 RzXQ3we0UzZSLRayMqxZHydhZH8yvePHiGih2hCMOhk3X/WX2rRdldISszDWdS+20Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=doany.io;
	spf=pass smtp.mailfrom=doany.io;
	dkim=pass header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b="Uc/yELho";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.75
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020075.outbound.protection.outlook.com [52.101.228.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962BA606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 09:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=doany.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=doany.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=Uc/yELho
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BM0Lijm6mGrXir+oT6GrNmiLLkcXYYUP5XSMs6LyUhm4eoMv4rQfKDjxrSfP4Ucx/UoXlvvSQ1A5bd4cI9NEDBXiuDtz10vTvn2Zn6IWq8e0pqJ2VIR4LpEhcogIWI95PM/dI0UxcnP04qltAP2c6wB2uSIDiw3MmKrwX2CY0T1V/qC2cF3hDY9ATuM7TDbU5zo7eVAl32CKNK3BL/Xrmrq2P6tUKcWceSzpiq3FrKHAuQuUV3qlUBmSpd3yip+Yk1tXnoX6vYkKBBa+dZx4RGfIJyujHq1iLrVpveNA8nUVVJWmAMLThqDlo6Q0LK6/gJWiR180Zvd47bKbSuzQnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YmyVrRkWa26fhFgGXC2wn/ng8grbICnb8CRMfEEHZbI=;
 b=yZR8+y4WGkJnzfHc5EJXdeU9X+o7yHKZ3f9NTlglwxZhYepxrpa3w31jmlx76SvZ8E/gqIsNaNoHdkkSKWOK3JUeokKUMgaZ7Q5rQpAQdTbmpT58gXQd77VjmAmXitNVCRjxn4/gNdUXMuUR03wJqfEzaXecihvESo67Iycu3BTmZB3z+cIbEyZLok1Ehx6C2OaVxGgyXJXk8t69ern6EHJUoXTh/mnOrOoUeGCdiMBB0Mk2/7iaVvwvGb8yyCWq59jtOKugDqBVLgSLghW5S1ZVgBoxJk7jFLUZMSeTMgvE1m/+rGr9ByyByCbL8GMxOBy+97PzLOADWSA+KF7Ryg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=doany.io; dmarc=pass action=none header.from=doany.io;
 dkim=pass header.d=doany.io; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=doany.io; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YmyVrRkWa26fhFgGXC2wn/ng8grbICnb8CRMfEEHZbI=;
 b=Uc/yELhoZ8IEG9aUW+N69/FYtRJDkuDT4ed2I2cw3nFnrofsj8thSYZawD5hL7J5w8xAeVZxUQ/2VeBNmvFDA/FS7tyqs7skBlsQTVkxTV4pcNaw+YLzv+vJb2EAUXeaMQKS5EGxwRbxyoWapZGbWaYKNZDlA1RgEXYrdZEsY6lbnts22GbKtZ0Iz52vlgD14QjBbnltmwfMwzCyOfELv9lIibw9/IMW1jn9hi6h/JtQfjODyxqLjE+ySQM3/TYViHnjiu5KeZi6+BCwGlGqFaLkKCnfcdUZ1RaMK6uLEpDXTawEBmjRpsFlPIXS6P6JASWCuIaFGhBge0JlhEtFNg==
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com (2603:1096:400:18d::13)
 by TYKPR01MB354873.jpnprd01.prod.outlook.com (2603:1096:405:3fa::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 09:12:24 +0000
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362]) by TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 09:12:23 +0000
From: Ryuki Maruyama <info@doany.io>
To: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>
CC: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil
	<hverkuil@kernel.org>, "tskd08@gmail.com" <tskd08@gmail.com>
Subject: Re: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Thread-Topic: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Thread-Index: AQHdcehRPQh8YU+E9kiZkPyWjytllbdP3/UA
Date: Sun, 6 Dec 2026 09:12:23 +0000
Message-ID: <20261206-isdbs3-rfc-ping-3e9a1c5f7b20@doany.io>
References:
 <TYCPR01MB88506BC7FF73705F292AAE80A1712@TYCPR01MB8850.jpnprd01.prod.outlook.com>
In-Reply-To:
 <TYCPR01MB88506BC7FF73705F292AAE80A1712@TYCPR01MB8850.jpnprd01.prod.outlook.com>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=doany.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB8850:EE_|TYKPR01MB354873:EE_
x-ms-office365-filtering-correlation-id: 9ea6efbe-f2c7-4178-e7d2-08df53790a13
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|10067099003|56012099006|7055299009|261028144727099003|261026140227099003|261022105027099003;
x-microsoft-antispam-message-info:
 S8I4koDqCsAjBBlu6Zi5A7UYYcXNKdkq0F8qiJnKo9NR93+KOU0Mxu92U3y5M2GHyJhK4LimnqTIBcfuw13DH1wgZL+ZA8RDCjooXMaU7b0xZs4mJJ3SDXu/iOYLEB7AE5mMDAif9oMpuWbuYBsbiUe18AkIK2unanoP13qifBK/U/cElKAdIiEd6xBOoCA4KbF/GTJoT8PuNWFTZ+dgCOp9FdsTS6ahMoAb5i5zsHtCn6oiwLG4iBlCkTYumHuC6Dw7muiH7VUMVO/Adx4L+sa8qLdWenyjuCHSR2lv4NhktajJYItQYuj2lFE0azhmqagXcaHhQedE52va1mLrStXJD/6S5uvk3iEzcmOGGbY16E4kB3p7O4VJJnRMLy1NCUgLKn+pdMiXhxWsXtZsx7ST/y066Oi52L8QtgYOJZwzyIZ4QQA3mAL9AFIEUVVekfaPOQaRBMyAfV7mN2qS/DGOh3U1zN5cp0kM5h2vX+vELMwm24/vtu0evywx7bj9v5msnPysx/8OJMAguBUsEoYPozrqmQ/REOV0M+g2WtBQri4/vZK6LWg2kSd1VNqDHnbL1Lpxe/a+R2GYavaaMH3JukKzvV4yMkdvKC8u8Dsi06O57YKitk2JihHt458v6bT2jnJtY2s1m766PD1a6K1Qbhq2/VNNqg+LXPY0zOzUHxQe77OUexvPY0ug1d4S9S/LWEaQKUPNwaay+54KF7x4eWWLIrLVFu395XrsqOFb34zWzdPxSQ7cyuK+jJ5C
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCPR01MB8850.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(7055299009)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QXNWSzlNeWVzU2VQSm1xeFk5dlFhOGRjdXdLZ1VMZDZGL1pzK1RFOURvbENp?=
 =?utf-8?B?Wm9ibHl6NEZYV1lFY1h3TmhEaFNMY0lPSnRzQXZwdW93TjkzY09UVXhkYnhY?=
 =?utf-8?B?R05HY09aR0Vhd1RLaXhWMjFYc21DbFgvazFBQXZPM1p2OUNvc1VnNkNHaDRh?=
 =?utf-8?B?dy9jWmVZY0tKQTVXdWpzTlc2eWRuaVR2YzlNTzc4NmlWaXJNdGRRaTNRODZC?=
 =?utf-8?B?eGVtcEs3MjVsbDZ3WkpCL1BDYzgzckE2ekFGYVVhSXRiMHpJSkpvaHJyWTZp?=
 =?utf-8?B?eHlBcnJsSnd0RFBubE90Y3NmRTVYM0Q3aVVBOEhhWENuenBSUDc0NTdKZWVT?=
 =?utf-8?B?aUMvQ2VzYU90QSsvWlZNdjBtNXZRNmlyWTVQNGNYcXQ2SlFlQ2tFR0RYOG05?=
 =?utf-8?B?Y0RHVXFQOHpCY09Jd3dtMlBudG56Q2pyMXdFS1dGQkt5bmNGQVRHanNNTVEy?=
 =?utf-8?B?Q3hna3pIUmJKbk5YVTJ4REt4STl0WFJlLytkc283Z2pvUmpNaGZTUGpsbkdP?=
 =?utf-8?B?ZHNUblJLeUxzL1QrWlhGMTdvNlNZYVg0NDhoWGgrclV3Y3dpdTFuWlRTUGg0?=
 =?utf-8?B?NjBFT1NYY1ZtSzhIWmdqdUFwM2tJeU9DM2Y5aEtvYXk1dnl0MlVEd2k1dnY1?=
 =?utf-8?B?WkFmb1NjMGwrOHdIMFI2UUpNTkdqU29IZGxXdUlldTlLMEQ5U0FXYVkzUHF2?=
 =?utf-8?B?dHZJck5HTkdmMXlQcHRKZlRzVithYVprS2FHVXZ3N3paUUFpU2VrYlpFQ21D?=
 =?utf-8?B?bXdvSzBmVVByK1Z3eHZLcy9aNFJXb0U4RnpxT3BxcC91M1FvalgyaEhPN1dl?=
 =?utf-8?B?N1NEeXdkbmZYOFQ4bjdteTNOQktVdUZQUlZ4WER5N1g0U1NuTVI1NHpzT3lz?=
 =?utf-8?B?VmVMd0lpOWhkL1lqOTVrdUpFMHV2SkNKYzB4aUllMytqajBZSnBPbnB1NzVF?=
 =?utf-8?B?VThock5jbitGWkhMQ1Yrck1mOWlVU25FbVpHUEV4WFpIR1BZa2tGbDREQW5B?=
 =?utf-8?B?WGRDck9CWDIvRkNOd1FBR3NCOEdORFZpdFVhZmhteVplREY4TTZJK1AzQkJZ?=
 =?utf-8?B?SXV2a0Vaak9lTjRjUGM4THBkZXl3OERUUU9nR3QrTFJhdGZIdlREaFMyZ2NY?=
 =?utf-8?B?ZWJROTVrcUtvUmdwdmpsSWZsRjkzU1hKMSs5WlhZSEtxS3puL2NWOGdNeHo4?=
 =?utf-8?B?SmVtT2xhd1NtaFVFRHp4Rld3ck5zQVZOQzJBZWw2UXJydzdNQnZTVk5OaC9W?=
 =?utf-8?B?LzZ2ckFQUDlVREx2LzJsT3lwZDREb1hFTERYL0pxRVdpYTRaTzVQNXdlc3cr?=
 =?utf-8?B?VUp0a1BER0tvaG5ORDV0K2lJT3VPdTBrNUZzNWt3OU90R1ZaaHZVQ3FYSGJz?=
 =?utf-8?B?TVhVZFZ5WlJ6SnBxRExyRlN6YVduTHV0L3FoOGtXamFQNHE3L1ZsSENQSCti?=
 =?utf-8?B?emJQWTZGR2RrbXkzUzV2RitOdnhLd0tGNU53Ujh6TGpWWEpWU2pQU1RCZGVk?=
 =?utf-8?B?T1FmZWtSeXpnVkdPS0dsM1p3VTVWQTBkVWFIcDNTYjlNVmkycjNoZG4wdU9m?=
 =?utf-8?B?S2I1MFd1V1gvUGdRcStMWE9oWHJaalAwYys4YTVpOGQ1eHkyYXFyalloTGU3?=
 =?utf-8?B?azVoekpPR0I0R2J0dHgwT1JpVWVTK01zS3Y2WDZtRW1XblRzSnIzWU4yWmFr?=
 =?utf-8?B?RTlyWXYwZzB0akFkTHA3TDdvTFFnY25lKzlIdEYxRVlVRm1TcXd5djVSL1I4?=
 =?utf-8?B?SEtzTlhxSWtFSzNMZWhRdld2YXpBNHlhN29hZzNCdW8rUVhsSzBuSTRNV1ly?=
 =?utf-8?B?SnpBMjdZS3lWTnNtNUFlaHdtSS9HMFpqYkdZcnhVTC9kWUR5VzhidGNLSUIv?=
 =?utf-8?B?UHk2dzNKWk5nT214Z3FKWHJnQlk3VmlrUm9idSsrK3RWUUpMN2Fzb01HaUwz?=
 =?utf-8?B?eEo0N1htd1BQQXpUQ3Juazc5M1RWQmx4ZHZRYXREdzM5U01sdjVBVDFJa3cv?=
 =?utf-8?B?M3ZJKzl1VEZadWdwbTJ5dUtvRTg2VXBDVjR1YUhmbmxNV0R1eXpTNm0wQ2Jm?=
 =?utf-8?B?MjZHODFxeEJzWWNVSlNOQUhQTUdrcVpRMThGOC9GUGxKL05hMVZSeUtNYlBz?=
 =?utf-8?B?NjIxaE80aTEwcnJHM1Q2OVd6V1JYSkdDNElkbSs4aXk3OHpBZkNjejhwRk1m?=
 =?utf-8?B?bFcwajN0eTVyckdPdXowcWk4TUg4V1VpSkVzWU5nbENjSHpxcENDZEc5UDBC?=
 =?utf-8?B?YUpLem9XaHBjaG5ZcFc3Z2Q5WVRkTVV6ZE9yL1BoMXJOdk56Sk5KSzR4VFlI?=
 =?utf-8?Q?DcH2AT2kL8QdhcTxCs?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <01E0327D040F5849B7619BBA83C39E03@jpnprd01.prod.outlook.com>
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
X-OriginatorOrg: doany.io
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB8850.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ea6efbe-f2c7-4178-e7d2-08df53790a13
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 09:12:23.4830
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 22ac977d-b140-4dc8-8150-90d645d3475b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H0DeEoqDGW0ZjpbIbfXnIO3S4TpeSTldej3DIk+rlq/fACJvVqJhIzWY+Lt/HLRP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYKPR01MB354873

SGkgTWF1cm8sIEhhbnMsCgpHZW50bGUgcGluZyBvbiB0aGlzIFJGQyBmcm9tIE5vdiAxMSwgd2hp
Y2ggaGFzIG5vdCBoYWQgYSByZXBseSB5ZXQuCkFkZGluZyBIYW5zIHRvIENjLgoKVGhlIHF1ZXN0
aW9uIHRoYXQgZGVjaWRlcyB0aGUgbmV4dCBzdGVwIGlzIHdoZXRoZXIgeW91IHdvdWxkIHRha2Ug
YQpTWVNfSVNEQlMzIHVBUEkgY2hhbmdlIHdpdGhvdXQgYW4gaW4tdHJlZSBkcml2ZXIuIElmIHlv
dSB3b3VsZCByYXRoZXIKcmV2aWV3IGNvZGUgdGhhbiBhIHByb3Bvc2FsLCBJIGNhbiBzZW5kIHRo
ZSBjaGFuZ2VzIGRlc2NyaWJlZCBpbiB0aGUKUkZDIGFzIHBhdGNoZXMgaW5zdGVhZC4gQSBzaG9y
dCB5ZXMgb3Igbm8gb24gdGhlIHVBUEkgcXVlc3Rpb24gd291bGQKYWxyZWFkeSBoZWxwLgoKVGhh
bmtzLApSdWsK
