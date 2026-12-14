Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245468;
	b=KmiUKFRy/zZ8KG0nwSaFFcGNAzH5cdPOGiuPalYJhcH68Wc9XgBjCqkcuyy5XI01r7Ir
	 5C7+kW/yCVetiJ0EKhNwqCqTiv2DJcgfxB7KC+wWWkzsNRBZM5yo1SC8X02QT+bK/H46j
	 TqXnwWSkNC9FozBupnFiL/Xfc8YA6/KUBBvL0rCVs3BCNEZM7G2JxPd5xrzgCWvz+Kyi4
	 Pnqc1q4f8JjoFq7cjukYFwoC8fGkwV3Xd7Zy0LiT/UBjceZorax5j8LRhUkgu8ZTo8dK3
	 1KkitCHsGP8VcGGL+yWQYFoVxB/I8iejpqkUb6+ud3bd/o/2qIfeRIwc7WFT8IMTtXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245468;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=OQ/K2TI4w6hDMaLDLrBxxCiHcjHr8ElZEhlW5QwRXHc=;
	b=OWBI3QRLZD8fABOR0pBbn8ywdPu4uhWAmsmWcueuPcwUSswz92gRfalRvijufdIeCPO3
	 1ifx7uWt9zcL2mNbmyd+T1N43tGEZcC3vaaa8W68dzAlvSSSXIG9l+CnQXyItJcZst/r1
	 Z1a2t+PBap/MzH70RZXqlxKpmGMsMVgiIFZaULq/r0ecF2kZ9BprHSidD9YlpJwWg6UzA
	 Y7USzT9zNcwlkiMkQc7xdg34sbFX6uVfkihRTjTmEmZ27X9OW2kJw/0ifqlppgfno5v0g
	 Cn79G1a8FITrZbUVT3XuXmyCpU0ZbO2JIkAR5TjI5YqNt4QgJrDDpDOcWiR/191oPVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.227.133
Received: from MA0PR01CU009.outbound.protection.outlook.com (mail-southindiaazon11020133.outbound.protection.outlook.com [52.101.227.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BCF606A33B;
	Mon, 14 Dec 2026 10:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BCF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJTlTrdRFCMZ+domYXYI4QNXa47nG6memO4iiVmXHgN2b+ROArB1szU9h6SxxGsmWOqjf1k28JKTgzF8/psMPBHnhNnXV87eT4RBYAx13GqM1Dr+twJdmDj4EHXYJMijmlgpY5mlX3bA9rEETHcwPKX3T18TICCbIo6dmONpr9VdPOofzfEE6JVV8Uid1xlKDIGkKsu234/fbxxpWGpMcmOixe8OlqpS3H2ZinzsA4xNgiPniBHe0LDUYxcOjrJDBTIYblXxbSUbMNoZd+NphFNKY28rLBmVNCuoSPwRYVx7a8R2iTTwKsAw+lNwpTYgh+K6YS7jLGtaL/BX1eCiXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OQ/K2TI4w6hDMaLDLrBxxCiHcjHr8ElZEhlW5QwRXHc=;
 b=qa+e4a+0lE+peJt7MRY/WftNOXvhBZ3F9XHiljruwCKU2dm/uwiAfpB1ClWCNO4FTFarZyYDy0Mzm1wzW7BlsYXt1X7j606YG7tMuRtFNlz3Yu/DqUOsxS75d3H0fTObHuRRHyR1I6cUeSKlD9lPKtTpmacw+oMZe0sIdSbN/QOy1oSHLKr+fpn53fylNWABUvd9p5iupALq7ajxiuEgTZpURing4bsOuZkVuh596g9w+9nb3A0fXdvs9+w8w3sLlD3hF4KsVsp7TzOQQjF0pjySSAaXRzlCrf7UfQEnMLGSg3/YvKNXjQZqVDjGIgp5WUl7T3UXEvYkkRaTaoxD4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:320::14)
 by PN2PPF30462386E.INDP287.PROD.OUTLOOK.COM (2603:1096:c04:1::10e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 10:50:56 +0000
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3]) by PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:50:55 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: sakari.ailus@linux.intel.com
Cc: tarang.raval@siliconsignals.io,
	krzk+dt@kernel.org,
	Bhavin Sharma <bhavin.sharma@siliconsignals.io>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>,
	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Cosmin Tanislav <demonsingur@gmail.com>,
	Kate Hsuan <hpa@redhat.com>,
	Xiaolei Wang <xiaolei.wang@windriver.com>,
	Hermes Wu <Hermes.wu@ite.com.tw>,
	Walter Werner Schneider <contact@schnwalter.eu>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] media: i2c: Add os05e10 camera sensor driver
Date: Mon, 14 Dec 2026 16:20:07 +0530
Message-Id: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0149.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:c8::22) To PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:320::14)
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
X-MS-TrafficTypeDiagnostic: PNWP287MB5428:EE_|PN2PPF30462386E:EE_
X-MS-Office365-Filtering-Correlation-Id: 97c7825d-a8b0-4666-ee9a-08df59d0215a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|52116014|18002099003|38350700014|10067099003|261022115727099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261022113327099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|6133799003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	OxjEn1YkrvgSfXPK89VlPMJP56e+O4OWUYUfEE+79vP5yDJkbqdDw392QkOXLK4bULLj70ka5F46xIM7DRc38a1P77vCckW9St9/w8EN+TLsfmTex4U+CwHIM6f3/6OH2LycLxY9f3JFopihymLl/qOaNROJqR4rs3VGHlT8eX2vB5GS0iWKkiMF2mxRMx7dkWiY2PK40puCElR9oR6BR0rPhZA/fTUIK71euLWS3/7dxboXmJGWq2GzEc/Ob/RY409qfWVkZPyVaLjBjUkvX4aKqB6S9Eva7B8mqvnxgaUbXmBNIsTllgbJ0jhh97pBWgdGBAxbVUcy5Y3BBYR2+dYHu2/KCYKPtWQaPHOUH2ct1TvN2vc+BaPoXT7YLbGGGYiRzpoBLNEfAWadPJHicnoMabodK1zrvz/Gq9Wg4sdEKq3boXfjrLdenaQWjmh/rPBYG9R6rfY0U5zbppsw+1sMGxrzorrSUHeMj8sByJBt8cKzEagPWDHkCJBMF/zjuyECHHXLIoS7LMPMXCO6fQ4A/djVX0oFCsAagorT1YgT5p998zHh1mgI369qCNVceifozwDfkp9EewyShg+UFlJloXFPixce+PBrDnd5K1KvJ9flwblmAVwWkRusXzkgpTFtMa+mgXG2/++Ze9DJGEJ4xKWx4M5IDa/J905KrByQc5iiRQkPKEJ61DvXZtnpXMx2WiYhgoDZgJ+yCoB93cOuQG2VLMyGOWZvrbpCdw4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PNWP287MB5428.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(52116014)(18002099003)(38350700014)(10067099003)(261022115727099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022113327099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?G84FQbGbd7/yYGDcbBa5/vPjGP0tErJmFDH5dVhAopflxeQvrZvzwRRe0vmB?=
 =?us-ascii?Q?WypNUeh27ey+lj8zql+EbpKmUmM4BG8oyY3OeXXQPPZNcekqQbtdMXqeOQU+?=
 =?us-ascii?Q?CUoQ78Q+EtUPMtjrZqElnNklMcBh9m1AbOQjYxdXJS4z8tfgJUpSIU1BRt6/?=
 =?us-ascii?Q?IA0KMtWp6HMGpCUX8dX8LJ6OVt2+tDVInbp2HfwpSYa0Aixl7o36hklCeGmD?=
 =?us-ascii?Q?mx+3CPT6D3PY6Ys965F/hEBUezQ7v+8F0vwqey7HYO+hajuzAKOfzc2TQoPT?=
 =?us-ascii?Q?+4A1YisuBnTeoiWOzz/D0bZisuqoNKXGT9DQ0HEuY4SRsuMNIIq0w2IBw81K?=
 =?us-ascii?Q?r3xZbDo16KOEMxJia0AMILauOJEEPNqk9peQ1DaluRzUQCkUpSRLdsha2UGT?=
 =?us-ascii?Q?XLdHwkmq+XDimf31+ob09ndISeXSIjwazfVFzCTZRZhCS6QvfbysJ/QR+BIu?=
 =?us-ascii?Q?apLOSLAv8H21c+nDEWbDZQ4/lhO2MMy9AYaVa/IjiHZB0GWEr/kg5Ve6gKBp?=
 =?us-ascii?Q?G4R4H8eIj1Eq45joFqbAGdbFRw4gZX/ymk70uUZXR9e0P1pT8MDRDX+vw17N?=
 =?us-ascii?Q?dEsoswFK9u1+Ey1pnTLx7cMn8XkR9hcHwFCReTeUWvCcPtgKHsoHHAKJ1/WN?=
 =?us-ascii?Q?6Hdf2mbqDqqiu6FGkRrRpPAi8N1dud8r0ppr1B4fV9v6HWtoKY/1SZT9UT5Y?=
 =?us-ascii?Q?N/q7Ku3Sn53lQb2SZxBbB64FsL1Wu9qHVFsQx8uQJqt29oyCATJbUw9cIbsF?=
 =?us-ascii?Q?3ESvdxH/iIv4MLsmR+lBHEeayOvcp9uFjzUE64NCXs3dYg1POTrRRHQPcgAw?=
 =?us-ascii?Q?s1sbd+hqkMK+eXuTAaHFS4ODbqcWE1+psdPq/D/+cYiQqvGCBWcT6RZnt4B+?=
 =?us-ascii?Q?drrbUrxTLEnOR52EE+JxzTXGQpdZ5duu1PxBozX+PGnuI6W/U57K6aw2ir5d?=
 =?us-ascii?Q?yvEN2yHazdj5Zmbn+bObvuFJNEyjQIj3/Vm2JCWRfhfN8RoVD7Maf6DtCEJp?=
 =?us-ascii?Q?knQr/ykGUc2ghWDX00oaJLeBY/BVC3lMba8XEBCtqrLsEj12eXUPCqMgaTF3?=
 =?us-ascii?Q?YmFs5fWmnIY3aORQGowa+XI146lIBR1wvlk+LM/JYEoXsiqY+tVXHKZGZWzM?=
 =?us-ascii?Q?mzYonQSZqyGcjfHbo8rEh6/bOxRnD4AWkIa2rsNPEbvxXHg9vgclZHkOyino?=
 =?us-ascii?Q?XkX/G1Gu1YmyzjNW7w9qfAcluFi2JIKyqCJcV7dfqTXbUugN7SI/lsNPad38?=
 =?us-ascii?Q?X15uXp9NeUyYcsGF7XGJPoVJlpcJyF4wjp4dTODPyicWSs7MTztOzAIaiZaz?=
 =?us-ascii?Q?6mFJ+aOMobG1TadZoTUnpiZ1R0dsVqncQfzj/U/QvVUZ0LNl+SDSTExPzSxZ?=
 =?us-ascii?Q?18FIjcpS6VbPkJ4rwyHtTo2w4th1EOMDK+hj9ZO9fDIcdbd/3lem9tswT0vJ?=
 =?us-ascii?Q?DIjcIhggHVwPPQ1c2YX5fNt3kSFxJlKwaTtxOWVM5Ad6FRk91Dtz+NYN88WY?=
 =?us-ascii?Q?nX1u46rvgyPzqzjGAAvkvTTACGjAnERl0+u7Xn1/mo3+mmMrzdjsUrRdIHSb?=
 =?us-ascii?Q?iWFKVLXXB3Vsyv2cpVRhyqsEHKBwvvlFe0/U7ylMtbMkyOe6un7yx4Q669C2?=
 =?us-ascii?Q?bxnSVf9aoCC+ePsx6ILzoNji2MB7qQTV2CsWqxt4SJvYPMeb5anUaU85MSry?=
 =?us-ascii?Q?DYbJe+nGK5TxvRdRTmr0QfNQ467YDkrhBUprG9WiwTKGGmKg8+ezk1WmuKOO?=
 =?us-ascii?Q?Xh98PILBUmOpwpFlLwiLIMfR9aZfpIY=3D?=
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c7825d-a8b0-4666-ee9a-08df59d0215a
X-MS-Exchange-CrossTenant-AuthSource: PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:50:55.8567
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /nK2McYw92JmMeFsugtPdhcooelPqiSPs/LaDoVUaIk2ZCYPTtMgtbdSOxQEG13Oftas28HMCO4dVIKpgRWd1AMJmJAJvDNyujd3Em6SYmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2PPF30462386E

The following features are supported:
- Manual exposure an gain control support.
- vblank control support.
- mode support 2592 x 1944 @ 60 fps, SBGGR10

The driver is tested on mainline branch v7.3.0-rc6 on IMX8MP Verdin Toradex.

root@verdin-imx8mp-15445880:~# v4l2-compliance -d /dev/v4l-subdev3
v4l2-compliance 1.26.1-5142, 64 bits, 64-bit time_t
v4l2-compliance SHA: 4aee01a02792 2023-12-12 21:40:38

Compliance test for device /dev/v4l-subdev3:

Driver Info:
	Driver version   : 7.3.0
	Capabilities     : 0x00000000

Required ioctls:
	test VIDIOC_SUDBEV_QUERYCAP: OK
	test invalid ioctls: OK

Allow for multiple opens:
	test second /dev/v4l-subdev3 open: OK
	test VIDIOC_SUBDEV_QUERYCAP: OK
	test for unlimited opens: OK

Debug ioctls:
	test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
	test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
	test VIDIOC_ENUMAUDIO: OK (Not Supported)
	test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDIO: OK (Not Supported)
	Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
	test VIDIOC_G/S_MODULATOR: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_ENUMAUDOUT: OK (Not Supported)
	test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDOUT: OK (Not Supported)
	Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
	test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
	test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
	test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
	test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
	test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
	test VIDIOC_QUERYCTRL: OK
	test VIDIOC_G/S_CTRL: OK
	test VIDIOC_G/S/TRY_EXT_CTRLS: OK
	test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
	test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
	Standard Controls: 9 Private Controls: 0

Format ioctls:
	test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK (Not Supported)
	test VIDIOC_G/S_PARM: OK (Not Supported)
	test VIDIOC_G_FBUF: OK (Not Supported)
	test VIDIOC_G_FMT: OK (Not Supported)
	test VIDIOC_TRY_FMT: OK (Not Supported)
	test VIDIOC_S_FMT: OK (Not Supported)
	test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
	test Cropping: OK (Not Supported)
	test Composing: OK (Not Supported)
	test Scaling: OK (Not Supported)

Codec ioctls:
	test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
	test VIDIOC_G_ENC_INDEX: OK (Not Supported)
	test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
	test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK (Not Supported)
	test CREATE_BUFS maximum buffers: OK
	test VIDIOC_EXPBUF: OK (Not Supported)
	test Requests: OK (Not Supported)

Total for device /dev/v4l-subdev3: 44, Succeeded: 44, Failed: 0, Warnings: 0


v2 -> v3

- Dropped the separate OS05E10 binding patch.
- Added a patch to merge OS05E10 into os05b10.yaml.

v1 -> v2

In Patch 2/2:
- Fixed the v4l2_ctrl_handler_free handling in init_controls.
- removed the repeated registers
- Fixed an typo in commit message
- Added lane checking validation.


Bhavin Sharma (1):
  media: i2c: add os05e10 image sensor driver

Elgin Perumbilly (1):
  dt-bindings: media: i2c: Merge os05e10 into os05b10 bindings

 .../bindings/media/i2c/ovti,os05b10.yaml      |  13 +-
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/os05e10.c                   | 967 ++++++++++++++++++
 5 files changed, 993 insertions(+), 5 deletions(-)
 create mode 100644 drivers/media/i2c/os05e10.c

--
2.34.1

