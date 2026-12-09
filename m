Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804634;
	b=03hSqdNLod2lSr/RhuXIrE4u6OjTPgokCZ30YCX6j5PM+0sXgy5GjPtJhUP1Xd0MLNtB
	 ADA3Uw8FjW89LozL4CRxbIn56xWrV9EITmutFpxuKFvscNFdLP7nnXEEUq58bMkv4v8ft
	 QQ8s7gUAxIiAcepF/88b8Vy4bnE13HYvLjwCiN2OhMyZ5+DVWO7ohso+tF9HChskZjSZU
	 Zmi5glosQzWAJW49eIvDEFwI2dHJLJluXD90zYuA0SNVgAtDN740aEyZA6/lMAAwMoa9a
	 xfp8UZzqXpDVZxVajSAEJn+TM/G8CIA4dJo/jSKrZImabpgAqrMI//q74W+9htAG0Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804634;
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
	bh=j/S6CyoV5MvKkDjh6D/YTBG0eusVP+eD8/F6ldBqE78=;
	b=1jGiEFg7mTMGQL32ATfkeYSA6fnJRv8234KrzX3e2n21yPWy6irnR0SBXelR9kd4c5KV
	 AHLrGiDvaAReyhtmb7SKEDy+/W7rzEyjKlDi0fvcIfMWTvTuvWJjiGS7jttvQggp9lS7T
	 BcJpY3hcZ8owSnGAKPkbOGVi59a9MR7+uhmuIPyY2IsTXKnVwZGpIR9oTg+cSnpdRpj05
	 oPkX16NmVwMZoRfQkhlFxJ/l9u8GVl38Bu06OWOiKpAOKx00G2OOwZjODNwK65wxJAYvg
	 U0AQJ5AMUydjtg6KHL+pqI50Tvv0sw5Ivi3/AmmMuKHbot9r5oyTNM9LPHRwtdq8SPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=doany.io;
	spf=pass smtp.mailfrom=doany.io;
	dkim=pass header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=p4tMBhB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.99
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021099.outbound.protection.outlook.com [52.101.125.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E83606A33B
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E83606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=doany.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=doany.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=p4tMBhB+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJUkPI628hjRMRNdVR6qHnexHU1IIQowdK+U61/FMX9tGcf3DEiN06GOo05QAOdJ826RLequpMJ5oJaIaPv+B6a7BDswTPkHk/PeitqxlpU6HjqPkU81COcUHpP0Rf2QJTJi2M4Ns8a6DQiiFF27OWFoDK1iqvlIGXCkoz+0m7CWyHDHZd9cR5Ju+J5Ge+S3P6z9JEhnJn/K8mxNTEbvMpzvGbcD/D5P5XjFrLXxSqNSI0wODcxioD7V+ybiMj3XS94R8EN7A0LVfjibl54WSogXZ46jig8Lcey+fw0WHm6NmW3t9QyIBF2Da0406HcfqMcFMHS6O2bF3nDC3Mf+HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j/S6CyoV5MvKkDjh6D/YTBG0eusVP+eD8/F6ldBqE78=;
 b=nhLK4UicRcq8i++JpIwOa7Xlwxipyl70EDCY6lMpDw89vY2+MaBN07QxghwQX7bdeaa7myeDXTbv1FKJYiD5TVogKT1/SBQgUBh0hX53ax6RHo1kTK7D8j65cQq+My6YZC4JGb9tL6hsWORTINJp5tudsC3FoAePhb1FPDeXfHdbvEUd0OE37QPgNqnehYA/EO/uaRjMrE0eeTiv0J8BfQk5TEn5rSmhchtnq69WtYM9bOyoXxb6RV28uu59+xJuZLNtFRkv8UXhgbDNbXcloRLjjJDJ6pns1AtD2CpF2ENxqZEGGl4CX3wuGWQUbQg46ZZrLPNw44vyfFv14SuO1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=doany.io; dmarc=pass action=none header.from=doany.io;
 dkim=pass header.d=doany.io; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=doany.io; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j/S6CyoV5MvKkDjh6D/YTBG0eusVP+eD8/F6ldBqE78=;
 b=p4tMBhB+wPK2pahPLgxbllZhJuJanpkUtrt9qemv8cAydHKRwk7a8Ga0PRa5K5aBRlK1+hilf+21Yj/zBlhfVWYHIlm4lgzPF96TvBLRLKfpiIEkcfoFsDAmOnpbn2zIr2G2z0TIWQ1wWKmCh6tpWxK8uJk+wleOTk8Mh8XI80RWi8wjCmhhhrTNiBf2XK/Y7lQtGP7O2f0gouUIDuXjOQT02PCe0xRA7yOc1ILVqGHGZcY/cMtZ3Z8A/SukIm6owhLNuo6thn/lTDmPpz7Re11fGuBfsIuAbA7e1wjsW5OGYVnELMzx4wFv1V16zzW/7XstMQGsrLNfgZMZVuWvjg==
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com (2603:1096:400:18d::13)
 by TY6PR01MB17299.jpnprd01.prod.outlook.com (2603:1096:405:35a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:23:52 +0000
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362]) by TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:23:51 +0000
From: Ryuki Maruyama <info@doany.io>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
	"tskd08@gmail.com" <tskd08@gmail.com>, Luis Alves <ljalvs@gmail.com>,
	"otya281@gmail.com" <otya281@gmail.com>, "davin@tbsdtv.com"
	<davin@tbsdtv.com>
Subject: [RFC PATCH 2/6] media: dvb: add ROLLOFF_3
Thread-Topic: [RFC PATCH 2/6] media: dvb: add ROLLOFF_3
Thread-Index: AQHdh7afEEyQnWgemkSkzxHf160UPw==
Date: Wed, 9 Dec 2026 08:23:51 +0000
Message-ID:
 <eacebb4b2a1e40eba7c5c4ac73700fd746f13603.1796804557.git.info@doany.io>
References: <cover.1796804557.git.info@doany.io>
In-Reply-To: <cover.1796804557.git.info@doany.io>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=doany.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB8850:EE_|TY6PR01MB17299:EE_
x-ms-office365-filtering-correlation-id: 8b224047-0a8a-43cd-8ace-08df55cdc19f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|3023799007|10067099003|7055299009|56012099006|261021121427099003|261102123227099003|261026121527099003|261009223027099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info:
 tTASrZJR2CJlMyUPIuPiGI8fUGtx4q26suJ7KIiLR1hnfM2AqlHhxdfYJi+gGzEFSRM5mHTnlS6C7hdemddf6Um8wjuBR8oBxWAYGrLhUF2+hXoXD0lmOkHaPlDvZ60OA20JSQs2/uQbunOZywIRqDw/MdDPFJW36/yWZ43/C2AkOLhXG7y0ahS9PQBTbdemnPb5dvmQBhTVonZzpwywaL1+SJN1HOXVJgplOpY2gfbmK0+/HzwPD7VZTKLIRHbXITnCykpZlBwPK68u0hvhWyxmvG2ab0f1PJn1dgWL5axE0ZsolM+sqUqBrkDCvNFpKr+WH7hF4kfBt6oD5Ij1V3mcAkOn7FLgJfOuRw21qrLilmOtunzu5DxkAPjw0NnRL+w2gHReMHFs25mfxUzivyJon/G68tZ68td3A6pNI6xb0oevOEwcqZDh0/m/1tx9aXVGcxKLsLKyX33/FmABSJugkna0ZKkXjrKBZ1oQma5ayUNQftmP3I+pgdoT8cKDL/ZOj+5BecyAChBTRV0uvqiUt/B68YNr4otNh5x1oerNlvQfWMR/G8cHoGLSw3vAqUqbchFMoifMF57H/fq09hCANd3zj8prTEltchn+cJOoXROZci9CKapO9lifkDg2Wf9BKmxH0EsznXRH8Ih0/jq4RhItBDE6C59OvGcBjC2C13cth6qjgFb+CkY3f+uZNkFEWVDzcOUMaTI2m7x3wldLGjKgHTwQmqrwz+Q0XmEMV9NqmZUTvpldlP2gMVHK
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCPR01MB8850.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(3023799007)(10067099003)(7055299009)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aml0bGYvK3JjY0VmSEFYOHMvVVFpeEVhNnVjSU95czRFdC9LT0pybEVpYkpB?=
 =?utf-8?B?anhDS011VHVka1V4U01vMzB6UzBpcXNMZkQ1M3hxNVI3cG5ZSW1iU3FKeGdP?=
 =?utf-8?B?b0dNMFVvMkd4TE9JKzlDRFh5QkxTSFc1WVU1eGYxK2tGRlJHQzZNN2tsLzhm?=
 =?utf-8?B?OXYvYlQ3NUM1bTRiZHYzZzZ2RzNtbmRISkpSVGZqbmJEOWttZjVFcVhvOVNK?=
 =?utf-8?B?bVlsMW1ZZ1Z1Si9Zc3ZrbjRDRnlkOUp5TjQwTWsxRWVKdTV0M3h4SFlxVmpW?=
 =?utf-8?B?RGZ0SG5XNnQ0RHlOcm5BOUtBRGthczlnQ2o4Z1Q3OG5QQnJUQk1mRTJzWGFF?=
 =?utf-8?B?Zm1HU0VNaEVEam9nUnRPL2pxYjZFcExwaXdOakYrU2preDBLNVFwMGZnMGlR?=
 =?utf-8?B?eGRYTEUzKzEzMkFuMXc1ajlTa0dZYlZkbVBMT2s0RjNsRDZpTkdTdGpsa2xY?=
 =?utf-8?B?S0Y5SnY5US8vUEFuKzVDOVVZUXdvSjVqNEFSRTd1YWQ2TzR0Y2pDeDczU0pI?=
 =?utf-8?B?dEU5UXAvLzd2dU9HcTNpdjZ2V0ppbU1LSmpwNHJGK1VsWG5KeGRScnpNM0JY?=
 =?utf-8?B?Q1E5VnVkdUtRZE1jbTYyQW1pQmVlT1ZIMDFKUVA0THNFYm9aMW4zNGEzZlFs?=
 =?utf-8?B?MmVOb2w1c3NWWkZZNC9nYXZDMk90SjRybGhHeHBGR1dpRStjUmkyb0JXdFc1?=
 =?utf-8?B?U2ZWWFR3SzRUTWlhZXFoQ1ZKRkw2QllUTG1DQ0s3OWJRbDhsS0FEZVMxQmxV?=
 =?utf-8?B?SVRTOVRzbHRndnZkMmRoR29jVk1abnlDREtXNWNQRVM1bEFwbHFBY0JtYklX?=
 =?utf-8?B?QW1HbnhxcFBnVDdTWUJkQm5hYTFaMW15ZDAxb0dORy9UUUEwdHJydmdtZVl1?=
 =?utf-8?B?ZDVCaEpIdS9sOEZtdlRjQUl6Vm5QMjFoQkxuckt6TE13ZnFhbDh2aVFGNlV5?=
 =?utf-8?B?MDhCdVVIYllyMHVsNHJ5Z242TFhBNExWV0J4SjZvQXhuV25LWVhLQzlQRUxa?=
 =?utf-8?B?bnlEWjNubldjQ29CWjlFYU5Kb1krQUVHdzlJWFNWZHpjMjRyb0lCd21JMzZm?=
 =?utf-8?B?b1E1ZTM5SXhmY1hjQ05Ua3ZwODAybEVaSnJKN2F1Nlp5MzZyM09QSE5BZHJ4?=
 =?utf-8?B?ejJmUjl6ZWl1d2pCMk1TcTUxQUh0L1d6YldEeW1rbFlnZnpUU1ZWdWtZVkhO?=
 =?utf-8?B?QUxtdmZrclpEZ2Q3YUs2cVMzQjhpNEdVb0lyNzB3OHBYVW9qWDd0eHVYN09n?=
 =?utf-8?B?Z0wwZ1VxZFFtTzB2dUZtS01QdGxZUEttMlFxVFE3TG81dnpSeCt4dUUxNVNG?=
 =?utf-8?B?S21wVVAzQi93Ri9sOUhDRlEzWWQxaExDT3FLRXRNNFBhcWZodnVvQ29UcFd4?=
 =?utf-8?B?Um9YRlYzcWJmeUlINXE0Rk83SEY1MVlvcUZ3aHMwbGttWWE1UFY3dW5vQXlz?=
 =?utf-8?B?MGFhTU8rM3ptZHlwNGNWVlU4M3VJUlBFOWM0WHpwWllnMy9kM05LeVdZaytX?=
 =?utf-8?B?WDFhOWlhNjB5L2VjR0ZJbG5MRUoxcWhsSzlrR2N6SmNYOUZ3UmkvVkpTKzNs?=
 =?utf-8?B?d1pMYUkvNzZ4MVZlaFZnZmxUUDE0SlluQS9YZFVyV2tCV2FrMlV2K1p3cklJ?=
 =?utf-8?B?WGNGWklDdHU5QlpLZzhrZkdlaE42R3Y1QTRCTGRlNHNVMXlSTXBUTWdGT2NR?=
 =?utf-8?B?clNaOXZTM1hjaTM3Z3hMOWVuS2pKbm10MjRaYWQrOGNPSjk1TWFOcVNCMUlr?=
 =?utf-8?B?Qkd1NlBSNG5CWmZEb2ZwbnYwcFdDVmxDTVVRcytsekZCSStzSHA0MytFdDls?=
 =?utf-8?B?UDAxNGU2TUkzWUVnT21yajFPWWxqd1JPWFZWSTRISk9Yb2RMa3I2b3Q3MzRv?=
 =?utf-8?B?S0ljNXM3cXh3MkZRUlZSdUZVR2hSRUpvOVdDTmZSeitLZ2RYN05PMlVPaDVo?=
 =?utf-8?B?SUhFMXBaMTU3QnZYR0M4Yzl4TGM5WEpJL0E3ZjJzdWtJTzRINUQ2dm5Qak0v?=
 =?utf-8?B?Qlk1cjdHVmt3RDU2Z1VkWUQ1WnEzQUhRWHAxVFlMdGJmd2luSmxranJFS205?=
 =?utf-8?B?d0xqeGlxaHQ0R1cwdkRDcWRzZ0EySjU0QmNhaFRGZlNnUm5VaWhRblFiMTZk?=
 =?utf-8?B?T1EwelB1eUZER2dTUndQSDl3OFBLNnVPUDIwZU1jbkk1Y2kwOGsyWmx5K2dh?=
 =?utf-8?B?MERsK1F0akUvSWRoMmFJYUdmNDJ6TXVFOXFpQ1lsY1BEY0FrSnlLU1ZUMDdF?=
 =?utf-8?B?bURWYTdnYjl2dXhvY041a2I5MVlUNTFvSEVpVlJ3YWEyNHBTWHV2cEkxeElK?=
 =?utf-8?Q?iUPUQeuQtCYyZz81GM?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <AF1EFB6F44546F4CBF9DDEA1D8187782@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b224047-0a8a-43cd-8ace-08df55cdc19f
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:23:51.4605
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 22ac977d-b140-4dc8-8150-90d645d3475b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Pc9XF8AtDj/6JLe+p1NFvHYYfrlb3NsCJoOx5RcQDqvKPg24woudakxTM6wvRkqr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6PR01MB17299

SVNEQi1TMyAoQVJJQiBTVEQtQjQ0KSBhbHdheXMgdXNlcyBhIHJvbGwtb2ZmIGZhY3RvciBvZiAw
LjAzLCBhbmQKZW51bSBmZV9yb2xsb2ZmIGhhcyBubyB2YWx1ZSBmb3IgaXQuIEFkZCBST0xMT0ZG
XzMsIHNvIHRoYXQgaXQgY2FuIGJlCnJlcG9ydGVkIHRocm91Z2ggRFRWX1JPTExPRkYuCgpTaWdu
ZWQtb2ZmLWJ5OiBSeXVraSBNYXJ1eWFtYSA8aW5mb0Bkb2FueS5pbz4KLS0tCiAuLi4vdXNlcnNw
YWNlLWFwaS9tZWRpYS9kdmIvZmVfcHJvcGVydHlfcGFyYW1ldGVycy5yc3QgICAgICAgIHwgNCAr
KystCiAuLi4vdXNlcnNwYWNlLWFwaS9tZWRpYS9kdmIvZnJvbnRlbmQuaC5yc3QuZXhjZXB0aW9u
cyAgICAgICAgIHwgMSArCiBpbmNsdWRlL3VhcGkvbGludXgvZHZiL2Zyb250ZW5kLmggICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHwgMiArKwogMyBmaWxlcyBjaGFuZ2VkLCA2IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL3VzZXJzcGFj
ZS1hcGkvbWVkaWEvZHZiL2ZlX3Byb3BlcnR5X3BhcmFtZXRlcnMucnN0IGIvRG9jdW1lbnRhdGlv
bi91c2Vyc3BhY2UtYXBpL21lZGlhL2R2Yi9mZV9wcm9wZXJ0eV9wYXJhbWV0ZXJzLnJzdAppbmRl
eCBjZTk2MmQ0YTAuLjc2N2Q1YjcxNiAxMDA2NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi91c2Vyc3Bh
Y2UtYXBpL21lZGlhL2R2Yi9mZV9wcm9wZXJ0eV9wYXJhbWV0ZXJzLnJzdAorKysgYi9Eb2N1bWVu
dGF0aW9uL3VzZXJzcGFjZS1hcGkvbWVkaWEvZHZiL2ZlX3Byb3BlcnR5X3BhcmFtZXRlcnMucnN0
CkBAIC0yMzEsMTAgKzIzMSwxMiBAQCBUaGUgYWNjZXB0YWJsZSB2YWx1ZXMgYXJlIGRlZmluZWQg
YnkgOmM6dHlwZTpgZmVfcGlsb3RgLgogRFRWX1JPTExPRkYKID09PT09PT09PT09CiAKLVVzZWQg
b24gRFZCLVMyLgorVXNlZCBvbiBEVkItUzIgYW5kIElTREItUzMuCiAKIFNldHMgRFZCLVMyIHJv
bGxvZmYuCiAKK09uIElTREItUzMsIHRoZSByb2xsb2ZmIGlzIGFsd2F5cyAzJSAoUk9MTE9GRl8z
KSwgYW5kIGl0IGlzIG9ubHkgcmVwb3J0ZWQuCisKIFRoZSBhY2NlcHRhYmxlIHZhbHVlcyBhcmUg
ZGVmaW5lZCBieSA6Yzp0eXBlOmBmZV9yb2xsb2ZmYC4KIAogCmRpZmYgLS1naXQgYS9Eb2N1bWVu
dGF0aW9uL3VzZXJzcGFjZS1hcGkvbWVkaWEvZHZiL2Zyb250ZW5kLmgucnN0LmV4Y2VwdGlvbnMg
Yi9Eb2N1bWVudGF0aW9uL3VzZXJzcGFjZS1hcGkvbWVkaWEvZHZiL2Zyb250ZW5kLmgucnN0LmV4
Y2VwdGlvbnMKaW5kZXggY2VjZDQwODdkLi5jNDBhOWNhYjIgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50
YXRpb24vdXNlcnNwYWNlLWFwaS9tZWRpYS9kdmIvZnJvbnRlbmQuaC5yc3QuZXhjZXB0aW9ucwor
KysgYi9Eb2N1bWVudGF0aW9uL3VzZXJzcGFjZS1hcGkvbWVkaWEvZHZiL2Zyb250ZW5kLmgucnN0
LmV4Y2VwdGlvbnMKQEAgLTE5NSw2ICsxOTUsNyBAQCBpZ25vcmUgc3ltYm9sIFJPTExPRkZfQVVU
TwogaWdub3JlIHN5bWJvbCBST0xMT0ZGXzE1CiBpZ25vcmUgc3ltYm9sIFJPTExPRkZfMTAKIGln
bm9yZSBzeW1ib2wgUk9MTE9GRl81CitpZ25vcmUgc3ltYm9sIFJPTExPRkZfMwogCiBpZ25vcmUg
c3ltYm9sIElOVkVSU0lPTl9PTgogaWdub3JlIHN5bWJvbCBJTlZFUlNJT05fT0ZGCmRpZmYgLS1n
aXQgYS9pbmNsdWRlL3VhcGkvbGludXgvZHZiL2Zyb250ZW5kLmggYi9pbmNsdWRlL3VhcGkvbGlu
dXgvZHZiL2Zyb250ZW5kLmgKaW5kZXggOGQzOGM2YmVmLi44MTYyMzhkYzkgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvdWFwaS9saW51eC9kdmIvZnJvbnRlbmQuaAorKysgYi9pbmNsdWRlL3VhcGkvbGlu
dXgvZHZiL2Zyb250ZW5kLmgKQEAgLTYxNCw2ICs2MTQsNyBAQCBlbnVtIGZlX3BpbG90IHsKICAq
IEBST0xMT0ZGXzE1OgkJUm9sbG9mZiBmYWN0b3I6IM6xPTE1JQogICogQFJPTExPRkZfMTA6CQlS
b2xsb2ZmIGZhY3RvcjogzrE9MTAlCiAgKiBAUk9MTE9GRl81OgkJUm9sbG9mZiBmYWN0b3I6IM6x
PTUlCisgKiBAUk9MTE9GRl8zOgkJUm9sbG9mZiBmYWN0b3I6IM6xPTMlCiAgKgogICogLi4gbm90
ZToKICAqCkBAIC02MjcsNiArNjI4LDcgQEAgZW51bSBmZV9yb2xsb2ZmIHsKIAlST0xMT0ZGXzE1
LAogCVJPTExPRkZfMTAsCiAJUk9MTE9GRl81LAorCVJPTExPRkZfMywKIH07CiAKIC8qKgotLSAK
Mi40Ny4zCgo=
