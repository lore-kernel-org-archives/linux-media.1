Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796306345;
	b=MaO6AlMlDJanvzAQMPV0EHBpmvoPcWbq1qEImHl+hHAY8IXNINbwo9eqaGB5XsHp0E1u
	 AuZ/P0OkEK7uehkr9vVltBAJGhe+QhPyiFrfsEDEg4IFbBj+JRv+KyHiCYBImXyScUncq
	 pTBCG+m3OrQ8S2xv/uE6NI30KebAEFnHLIsPhcjTJDY+QRNQLgW8GOHvtD7tIfetgz9mc
	 zjVypfFzLo8nx9VbYCwsyUFVqbu1ddtiy8OIOZeliiOImqM5dhsN+QagaVDBJkGr3dnil
	 qK9R25P0UqOFXwYSLOk3tE3XnBClraj8VSmpBE7M4jcWtvihKlz62P0FYb+K2hnmFoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306345;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Kdk/YuCWsHBjUVWnm82XMjOaaHZdvydF/hhnKV5G28M=;
	b=bAxi8F7Lf26SbjjBoQaVFisNYOhMLj3wQuaPa74Coy8X/TZQecEXRnTwEWVsE4csO3mz
	 Z25Tf/umuizKkSrDxcMF3I6y8QsGXyZmoYNPtISuM+FGWf4nRDzACWLxnmk4VVWDUtLCz
	 20nDP9/a+rHroI+VH5xuBtnz6DVFcaHxj7qO4NAeGh3n2S4s3Fr370uro6mlSgYB0Ym0I
	 tNcxOacVK6zQOYA8vYbJjQdndVex3Avdvj3RJCP7+LyBq/hUSeuJ7BQPHvjZo5wtHE2aw
	 5NSs6pcriXxC0Cx9ptNNgukfkFkqg9cRbIIBccFFKk2DAy4IptCKL7cGi8Yf2c7wQqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfvision.net;
	spf=pass smtp.mailfrom=wolfvision.net;
	dkim=pass header.d=wolfvision.net header.i=@wolfvision.net header.a=rsa-sha256 header.s=selector2 header.b=MkEVhpoO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.115
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023115.outbound.protection.outlook.com [52.101.83.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209BB606A336
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 13:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209BB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wolfvision.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfvision.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=wolfvision.net header.i=@wolfvision.net header.a=rsa-sha256 header.s=selector2 header.b=MkEVhpoO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g1L7yG2fEINNnKlLXidvvmUulXICidOXQU9aVGr/Yf93FCSHBsz7QVqqUtimTbYfpFcKpMLjRRS1vhXEGPinCLZnYduinpwqkXO7BlT/rQSPhjCZfMQJWeZ1dvhvj3IGS9gXlwmM8moUWzCHb5tTJZqxPxQjnJFDkSFlu0XZn36PBXRSW+ba9Umbyapq/w64vJvoXa/rRHXaHW+ejfxX/Lab+N0mUC3zPCYLBkyzdEOjpf8OcQnPnFYkFyN51DMdHOL5eTffyaOhpISm7MjbKL5qTi9IUdsMMvNyKuoYWSW4x85INfxBd/Ro7p/5rq6VTeBofymSuGuGWOVkoyFucA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kdk/YuCWsHBjUVWnm82XMjOaaHZdvydF/hhnKV5G28M=;
 b=ORFlKjLju07Rk2m/N6wgH8s1F9nNT6Rh7SnrnNvbhGdgZHs3kOydPaHP/ASTW1kx9Tjxe4kz95WQI8oCVvCjYYm6z5T3Ajevx64v9vZl9q39d+ey6S+FH3a74EbQvYxYVez0fg6yXJ18ztzaAWH2YTomKA+m7Ad/UP4MKuIOeVFmsjntHlEf1cuT3gFnEtScytuzbwJ7WT4XELkiCXmGfOSWguuQF/OItfcikhkN1MOM8G4wn2FNAS8Zrl7bgsrneH/Cm72Dd8EmDd4I53ch6t7Lnh53Zo0Fmcxs4pckxmch0/kfSRmFC9MTHoQhuQPnalxfXsFSR2YAIbUxeay6bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wolfvision.net; dmarc=pass action=none
 header.from=wolfvision.net; dkim=pass header.d=wolfvision.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wolfvision.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kdk/YuCWsHBjUVWnm82XMjOaaHZdvydF/hhnKV5G28M=;
 b=MkEVhpoO4hVQCGaTK825hXYvacR01Ri7LfNLvxttLVhy6oix1ZOxsp5c4t7qwx2wG9PYp+4HLACEdAnH+3dIyuvqMS6sb2S1Ey8Aoe4LxdNBOhLVKfPAiIfTnjLcqJhEH9FowWEB+jKw8dYZ3ikpjv56OUFxL1teDTHBcRUsyY8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wolfvision.net;
Received: from GVXPR08MB11763.eurprd08.prod.outlook.com
 (2603:10a6:150:313::16) by VI1PR08MB10273.eurprd08.prod.outlook.com
 (2603:10a6:800:1be::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 13:58:57 +0000
Received: from GVXPR08MB11763.eurprd08.prod.outlook.com
 ([fe80::8790:5e3:beb2:5bc6]) by GVXPR08MB11763.eurprd08.prod.outlook.com
 ([fe80::8790:5e3:beb2:5bc6%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:58:57 +0000
Message-ID: <7988b74d-5cd1-4af4-bb82-62407a1536e5@wolfvision.net>
Date: Thu, 3 Dec 2026 14:58:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] media: i2c: imx415: Add V4L2_CID_DIGITAL_GAIN
To: Kieran Bingham <kieran.bingham@ideasonboard.com>,
 Michael Riesch <michael.riesch@collabora.com>,
 Petr Kracik <petrkr@petrkr.net>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 libcamera devel <libcamera-devel@lists.libcamera.org>
References: <20261202-imx415-dgain-v1-1-f9602627cbc8@petrkr.net>
 <dab2d7c0-7f8c-4ef2-bbcb-6af7e961208c@collabora.com>
 <CAC+H8Q7S6D9zwUpNbOo+2H+PpxmcVe7gXTCnEHhdesBEARgKLQ@mail.gmail.com>
 <179622421102.265547.1211070921473397333@ping.linuxembedded.co.uk>
From: Gerald Loacker <gerald.loacker@wolfvision.net>
Organization: WolfVision GmbH
In-Reply-To: <179622421102.265547.1211070921473397333@ping.linuxembedded.co.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR09CA0178.eurprd09.prod.outlook.com
 (2603:10a6:800:120::32) To GVXPR08MB11763.eurprd08.prod.outlook.com
 (2603:10a6:150:313::16)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVXPR08MB11763:EE_|VI1PR08MB10273:EE_
X-MS-Office365-Filtering-Correlation-Id: f6ee91be-8187-46ac-a477-08df514592ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|5023799004|6133799003|10067099003|56012099006|261102123227099003|261022115727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261021135927099003|261028144727099003|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	mVqdNwyQzBroVwtZcJG3tS33P6sGZ4Xu6Qyx/c7GgzCJZs1YYVlA0+wP+NnN5WJRHks09skFBYvQ9jBJGrmtLgakkesjJLPkNefPsni98BPU0it3b7cA6GTtxa+FmxEljmsax7d0Hdtlz8Fi4PNGoe7t0BLxMFVy9txzqFGmg38o2v+F8x0wH1H8obgFaZltLfvLDQUWm/YxdLMovHU10pkizB46IuvC9JoP7OrXLIm9MsmVh8vOAoCO+ViirONkANShxFoNqwG7hTn1qmZPN832mmkJmAD4smDOV/Eytz6bJsYSodROP4//X4opSNqe/O048Pds5sS+w1Tc1s7EB6ASWCw4m8sNGcXLb8WK2z+6vp2CfGRywt++ZIqdwwy/mMje98R7tsqLVdCSaaMxpO4Ca9gF40qJvEtc2eO+CWSaNj5mSD29HjcB1IjBp/4/2jeZC76RWY41ItfuhzL2xux8proST8fLhvIKSU6WTw3wdDjmnKtrUGmjs+/qKllGeRZUSUOfeR4Ft0ZKtolOLtQTrt73/KbrJL4I6zzqAX1kD9D3gy4KtiV/tQ8oFFab3VgUeWVLeOCfUPoU2YRsNh4LDZCg6hlYQfaO1ZchngqtBXHsbu4bKSV4mq0DVcBTdcghfc8WyNrxy+ITi1O4RDpV1okgNUs/RENSdAMFc54=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR08MB11763.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021135927099003)(261028144727099003)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NTNFSStvYWVtK1huMW1pdmJaeXdDM2d6QWNlR2wzQUg5WkZrTUNYaEl0TlA4?=
 =?utf-8?B?YmFzcUNIZEVYU1UxV3VNODhuU1ZWTXdBMlNkSUtqZGxMaG9ybkhDNkNiZjJF?=
 =?utf-8?B?bTFka0tEYmZiOWltcHRtd1FZQWdaNlVQZEg0R3hHZ1Q5cVBwdDlsYmhpVEpM?=
 =?utf-8?B?SDB6c2tXSlJoWm5nUlR1akV0UTFTaTF5SGpmeVRCMHFqV3oweXQrOTlKOU1F?=
 =?utf-8?B?TWpjVURxM2djNUZvU3pXSGlEUlNjN1UzY0ROZnlqOWFPaEViMW5JZjU0MCtO?=
 =?utf-8?B?R1ozZ1R4R0srb2JLZG9Qd0dQNGZtYURMN1JUTkFXLzJsaktLY1pFejlxQlNC?=
 =?utf-8?B?SVFvUHVhN0t6cVp3U2trYzNtMHJyNWYybHhuNlZVaFZCcWRTaC80bzFtSWpJ?=
 =?utf-8?B?RFRtSzc1NzFqdUFaUkw4QWdvOTRadU9HZnkzMmE0b0M0bER3bmRYblRLK0l6?=
 =?utf-8?B?YkprK09ibVNzRGR1eUlHK0o5cjRCc1RZSDZWclZSdWExakxDclRWVjd4OTFW?=
 =?utf-8?B?WmJPSHBiVCtldytVS2o1SUtjSFE5azl0VHpPYUY2Vys2cWw4K3I4Q2tGQ0x5?=
 =?utf-8?B?NXQyQzdUT3lhSGx4QmNlZzlhQVQ1ei9RT3diR0NhN1BoazVVa0k4Q09xeW5I?=
 =?utf-8?B?MGNsKzB3MnlqZGd2bTNDU2pQejBYOFFJRWxkNVRKQW9jTTdJZk9TbDV2bWkz?=
 =?utf-8?B?S1lPQk54amVmajUvK1ZNTUEyazRqT3NacWp5VmE5OVkxRE5zc0l5OHJjZVVl?=
 =?utf-8?B?MVd6alNsNXB3S0oveUVETjN1KzB0bTlGOUs1NWxnaTJjOEl3VWtSUFNFK1dW?=
 =?utf-8?B?T1NOeTEyMUdaS0JCcnRVNWgxRUUwTUNPTW41Y0RjbUo0LzV5cDBna1phY0Yy?=
 =?utf-8?B?RDk0QzFCRzVQN3U0WEx0eG5wcFhVWHVJZ2NXNDRoUFVBS3NVRmcwUWZYeHE3?=
 =?utf-8?B?blIwV1VQS1RabWJWNGZVbVdES2F5YldYMC9yTUM0b0kzNWlnck9SNDFQYkYy?=
 =?utf-8?B?TStPTjBGWVpRaDliK2VzZHlLbnM4bEh5THU3V1VtZVErQm4zRFUzdCtacHFm?=
 =?utf-8?B?QWxsOGozWkZpRDhlOXkyU20zbjZ4ZEVQMGJkNTlqNkRUb1ZGMzloQ284WVo2?=
 =?utf-8?B?T1ZFeGgwZm0zbnVkRHNLTnlnUUFKajJHbzNiSTRQVFpPR0xpRWx6Ti9iY2lM?=
 =?utf-8?B?OXNOM2NLeUZFMGFhMFVYTXhjYjFJOU11cmlZSlFOQ0lIZ0NqeTJWWVlHeEd5?=
 =?utf-8?B?eGtVbnZ6NGcrOHIvNVdxanRZQzU4MFFjdGVoR3IvVk04VDlwMDhlSnpOc3RF?=
 =?utf-8?B?YmdFRmh6NW9nNDk0eXBSRVVadVlTaFhJa0lNaDR4REhJQmo3SExKRnlEa1dW?=
 =?utf-8?B?WmJleWNNdlJjTVY2RlltUHQ3TXJ6YkZmZmFsQlJGR1NpWGdXcHlxVlFtUWdy?=
 =?utf-8?B?NVhMdGhDU0ZuK0VoL1hWT1BISytRSFJBY2QyUGh4bE4wOVlidDlXMTk5ejlw?=
 =?utf-8?B?ajQyeG9uRTBsMVNHZitrMHVtSFRWVkpLREp4R2dVaHF5TXBtMER3bE1pakRH?=
 =?utf-8?B?Y0xtZWxkOVQyc2RtSTBFWnA5RklUbzUrUkpaOS9Uc0tqcXZSWVE3aURaVGZa?=
 =?utf-8?B?Wk82VjVsTU5IcFk3SGllc2hCYWludnJlUER0bzdJSlI5QWF4Qlh3K1dVdURM?=
 =?utf-8?B?S2xPQy9qK0IzcTZkRldVUGZBOGJwbmJWTlVDQm1JbjBpYmVNVnNFV3UrVHdk?=
 =?utf-8?B?N3YzdW90VnNTclZRT0NTYVBEMXNrajZITDQ1b1lSWUVXdzdvU2VVZm9jcGlO?=
 =?utf-8?B?dE9oV0pCb0d1cG1TZG1tMmJrRHFOVlNuaUxxSldaNERSOEdkcnlXc0JuYVZ4?=
 =?utf-8?B?eUdMa0RoUWFHTkYyMTBnUFN6UnBUa0IzZjUzOFNIM3J2T1hvcitjRm5xZHNx?=
 =?utf-8?B?Y1d0Qk1IUmpwWkd4eVpPZzJyQ0NJSGRPVGdTeEwzR3RGVXJ6T0MyakNQSHFB?=
 =?utf-8?B?Q01ST3hzWWFuY1B1NzZROUMxYW9pN3BoZVY2THpUMUVzN0FmWis2cE13RXdJ?=
 =?utf-8?B?QUxITFdXRk5qK09HODRmN2R5NXFRM0x6MlZZRmdMYmgvVHg4dnVvK2hKN0NC?=
 =?utf-8?B?K05QbGNvaElIdXdNRFNXQWFVcytRbzdaOG9VVkNRRm9nOTZGRXJDQzlMRUFj?=
 =?utf-8?B?RVVqUGg5Vk9obFlRTlJVRjE3RmlaczBwM1NjLzZCcmU4YXdMdnRZampaNzY4?=
 =?utf-8?B?czFPVndUVkpIbDJ3eTcwU1Q0eEN6UjBlamhObUEvY21jcE1zem4wZ3NPV09Q?=
 =?utf-8?B?ZnpqRW8wS1ZrK0lhbWRDN0dabGRjS3hJUXM0TE9yOWZxaWl2akZEaUJYWkoy?=
 =?utf-8?Q?gN47YVdPwHZ/AtPg=3D?=
X-OriginatorOrg: wolfvision.net
X-MS-Exchange-CrossTenant-Network-Message-Id: f6ee91be-8187-46ac-a477-08df514592ca
X-MS-Exchange-CrossTenant-AuthSource: GVXPR08MB11763.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:58:56.9001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e94ec9da-9183-471e-83b3-51baa8eb804f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ETu9KdYhSy040RXOXL9h7a42rsDb5R8oIIZBubsYCaNliJNAueKWL317sCjJm94/gQygoVyG2LBsi5sPbgWJne2uKgGoEPWil5+0NHOXhZ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB10273

Hi Petr,

Am 02.12.2026 um 16:10 schrieb Kieran Bingham:
> Quoting Petr Kracik (2026-12-02 13:36:02)
>> Hi Michael.
>>
>> sorry,, google on "reply" defaults only you not "reply all"...
>>
>> st 2. 12. 2026 v 13:48 odes=C3=ADlatel Michael Riesch
>> <michael.riesch@collabora.com> napsal:
>>>
>>> Hi Petr,
>>>
>>> Thanks for your patch.
>>>
>>> On 12/2/26 02:43, Petr Krac=C3=ADk via B4 Relay wrote:
>>>> From: Petr Krac=C3=ADk <petrkr@petrkr.net>
>>>>
>>>> The sensor has a single gain register, GAIN_PCG_0 (0x3090), 0 to 240 in
>>>> 0.3 dB steps. According to the datasheet, 0 to 30 dB is analogue gain
>>>> and 30.3 to 72 dB is 30 dB analogue plus digital gain; there is no
>>>> separate digital gain register. The driver only exposes
>>>> V4L2_CID_ANALOGUE_GAIN (0..100, 0-30 dB), so the range above 30 dB
>>>> cannot be used.
>>>
>>> May I ask what you are using in user space that controls the sensor?
>>>
>>> IIRC we restricted ourselves to the analogue gain because the ISP offers
>>> some digital gain too.
>>>
>>> Cc: Gerald who may recall the details with more confidence.
>>
>>
>> SigmaStar SSC338Q cam board with its own vendor driver, which I am
>> trying to replace by mainline drivers, and it uses this digital part
>> of gain in order to control AE and AWB (currently on dark scene it
>> sets up gain around 42dB by setting gain register)
>>
>> Whether an ISP can apply digital gain or not, the sensor has it. So it
>> more reflects actual HW. I think there it is on user-space whenever
>> they will use the digital gain part or own path. But now drivers are
>> forced to use the ISP part only (if it exists).
>>
>>>> Add V4L2_CID_DIGITAL_GAIN (0..140, 0-42 dB in 0.3 dB steps). As in the
>>>> hardware, it applies only on top of the full analogue gain: it is
>>>> inactive while ANALOGUE_GAIN is below its maximum, and the register is
>>>> programmed with 100 + digital gain only at full analogue gain. Both
>>>> controls form a cluster, so the register is written once. The default
>>>> of 0 keeps the behaviour for existing users.
>>>>
>>>> Assisted-by: Claude:claude-opus-5-5
>>>> Signed-off-by: Petr Krac=C3=ADk <petrkr@petrkr.net>
>>>> ---
>>>> RFC: which way of exposing the digital range is preferred?
>>>>
>>>> Motivation: 30 dB of analogue gain is not enough in low light; at the
>>>> maximum exposure the image stays dark. The full 72 dB range fixes that.
>>>>
>>>> Same register layout elsewhere: imx290, imx335 and imx678 limit gain
>>>> to the analogue range (79d6b42e139b), imx334 exposes 0..240 as
>>>> ANALOGUE_GAIN.
>>>>
>>>> Options:
>>>> 1) DIGITAL_GAIN applies only at full analogue gain, inactive below
>>>>    (this patch).
>>>
>>> Makes sense to me, especially because this provides some backwards
>>> compatibility.
>>
>> Yes, for actual user-space nothing changes...  Who wants to use only
>> analog gain, still have only 0..30dB available and rest can do other
>> way.. Who wants to use digital gain, this adds the ability to do so.
> 
> This sounds the best to me. It's clear what digital gain will be
> available and applied, and that it can only be applied after the
> analogue gain is at max.
> 
> That's something we can manage in libcamera at least.
> 

I agree that this is the best option for adding digital gain. For the
first version of this driver, we didn't add digital gain because there
was absolutely no requirement for it in our application.

Gerald

> 
>>>> 2) DIGITAL_GAIN > 0 forces full analogue gain.
> 
> I don't think I'd make setting digital gain change analogue gain. You'd
> get unexpected jumps beyond what you asked for.
> 
>>>> 3) Values are added: again 5 + dgain 5 =3D 10, still analogue only.
>>>> 4) 0..240 as ANALOGUE_GAIN, as imx334 does.
> 
> That sounds like there's a bug in imx334 which should be corrected...
> 
> I don't think analogue gain and digital gain should be mixed into a
> single control.
> 
> They have different properties, and at least some userspace should be
> able to know what they are setting and getting.
> 
>>> If this was a new driver, and if we absolutely need the digital gain,
>>> then I guess this would be my preferred way. This is because it's a
>>> single register in terms of HW and a single value that some algorithm
>>> calculates in terms of user space SW.
>>
>> This option 4 is actually now littlebit,, how to write in english...
>> imx334 has the same approach as imx415.. but the driver already
>> "fakes" digital gain as part of analogue one. Would be nice to have
>> both the same, but I do not want to break user-spaces, which already
>> use the imx334 driver as-is.
> 
> I'm afraid I think imx334 has a bug in it in that case.
> 
> I would expect any userspace to read the analogue gain limits at
> runtime, so correcting this shouldn't break things. Only 'correct'
> things.
> 
>>
>>>
>>> But let's ask the libcamera folks, shall we?
>>
>> Sure, let's have some more opinions.
>>
> 
> --
> Kieran

