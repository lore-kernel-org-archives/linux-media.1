Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798444482;
	b=GFMW8PT+l9cmwfw8lIyn056L4LKCfWRhLAsvkOilR+U7FHQO3K0OCsAQIVYuDueAEDGw
	 cCmM9oucdi09q7ze8shNGpSTVlkH0wobJqWovugElbgjsWbtyTpWUtYa+IR4VSOGxHgLE
	 dyIEYNRdwZczk2T1pyU469K8bEh5xbhkGBY/o6cQCv46KuZBCLkfLcFAefoSrY9GZLq5I
	 tvdcH/1npnyJe6UxHDhZVk6Jm4vZfswwzpeqnlA7nSqQsJLCkXvfk0apRWRZkOyJ8b7jN
	 6IDbcAffbjYsQwoGFlZL6p1i6vPZwFNCNbwQ/ORw6Hb5b+e9xHk5dLuTJ/6iGck3L9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444482;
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
	bh=6Kus8JWmaflVx4hXe7E3wjbrRMnEwJP6gHmsD9pkAiU=;
	b=Q3RL6ZnYApg5tEjt2A0wp1738ARaBJFm9bm4a/VhBjY9DfgVsJLujylCH58PX41KWfbH
	 HrylQvRq+ZJTtyFq+GRf7FYydWSx8pzQCVfzJq42LY65YeXtdhUG2NB+NQUOroO4+EmUE
	 R4FcyIxi9SbANcA5WWzDdbj72d65Vtk1qNkHwP83/RN50XBKniOF1NIUNOLoMn0WNsZIX
	 GSZUy3H7YfMxj8Rfl/4K3hs0yjjQ2aDWBGPmN5O2RN9MkrtieMA9RCTeRiMBIJ25SddOG
	 vs+h4ZoxoB+cRIOwbAjrDNRHgCVLYwrxBIZqBJnzr3OWnKiU4gS72jBTCh796DeBtPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.106
Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazon11021106.outbound.protection.outlook.com [40.107.57.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0C6606A31F;
	Mon, 28 Dec 2026 07:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rqR/5SwFMXt6trR7kN/dpuGytJmpftieoRAofg4ko3S0xs2zg+G4f7A+GC4jTn3Xo7TuaZkCDFQ7hqZlilA4LLD7UcmxD9Wz7ZwryWWFt2SDDGxWQ44peJ37VYDT5M2aqXivEb5wOi7pQqt14rdvnd5FzyBLnXnlIWR6W0PlPwuoBTbDDzDqqQXA8Jw1HNQ3B+UiB8aDNV1I7Bpxf9EtxGOVqypvNOE0/gOj0rNLHtBuVseu6sAmtOZFlh8yCAKBbguU2uuzopY8xdhgYktutHivKpeFXBdS9Jr/rXATcg6eVPMULJMIsYu19AT3H+Nn8CmVQUZc4EK/16bjbuVIsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Kus8JWmaflVx4hXe7E3wjbrRMnEwJP6gHmsD9pkAiU=;
 b=vy2IoDDm5D49EpkDuQYuU/rvLUNYs4HRdUE3DLpJICYozhEMojH3YdVK5HID7mzODEdRR0BZTXQI9yqBpofmbfrjzrkfVJzuFuOhlAwWWmLsBf+XF0omzC6ls53xwrifhchDwcXSg23hO+P+0bosWmnnx5zxDdBEQs1/zILbLV98OdPFmt87raVWt9UVY/d46DhL3fAGxFenx889OfJbgG4ojFLThzbayIDA818rMlisBVRbqPskGpdb+tJ+xeKMn9Xm0TWECMyJEp61m+Kz4KhXXQbx66e5c6SdvuMXC780DPHl5dgekpJA5Ibswe+zyeQCbXvWPMgM/XT+cjv/JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
Received: from MAUP287MB4874.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:17f::5)
 by PN6P287MB4932.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:300::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:54:38 +0000
Received: from MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
 ([fe80::3851:7fee:ea1:3341]) by MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
 ([fe80::3851:7fee:ea1:3341%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:54:38 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: sakari.ailus@linux.intel.com,
	krzk+dt@kernel.org,
	tarang.raval@siliconsignals.io
Cc: Bhavin Sharma <bhavin.sharma@siliconsignals.io>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>,
	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Cosmin Tanislav <demonsingur@gmail.com>,
	Xiaolei Wang <xiaolei.wang@windriver.com>,
	Kate Hsuan <hpa@redhat.com>,
	Hermes Wu <Hermes.wu@ite.com.tw>,
	Walter Werner Schneider <contact@schnwalter.eu>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Hao Yao <hao.yao@intel.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] media: i2c: Add os05e10 camera sensor driver
Date: Mon, 28 Dec 2026 13:21:45 +0530
Message-Id: <20261228075155.26506-1-bhavin.sharma@siliconsignals.io>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0059.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:22::34) To MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17f::5)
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
X-MS-TrafficTypeDiagnostic: MAUP287MB4874:EE_|PN6P287MB4932:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d1a765f-5c63-49f1-99d0-08df64b7d25a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|7416014|52116014|376014|18002099003|38350700014|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022115727099003|261028144727099003|261022113327099003|6133799003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	fWGtLW6/BU2IPQWMVW0pKNCphcAC2LpqNrRUO2WvXjPqSbFl55tpGVRvkksnIzKB840tYXyQ5QMmH/89cp0i4JpmSuZGTQcbBtxb9Z6hV4KrZ9h+i0rqPhyIskhZNqbl7R9uJWM4fFTakFH3l0pokWypOet6eW1xGrI/mmEDHvtLEwxVu6LjHJrjjOn/2s7chpMhg8cYs3d6n87F2sjUgkUJDQQXjJrzITEYoNQZou24GlbARhYV19Eu9TQiMowFK4sZQ7YlUri4v5oCMZRmOJCYcKZ17DEISbJdrsMKEYjb9eO8+wxe58Rpz+Narqdc1FmuCSTDNVkrerXl0xXc+V0wks29RQHFMI4wxLrV/8SdnZBEvBo91PhXM8J0Gy4Bsb9FM3EISqNkwPvUONLUByHeRvGiOWDLXMTd7HYTk/B60dSyjm154o6iF9ptW26hVxgWG+ioLXDWXTDQJVIDQ8/zVmNh384K1LFQA9zmfvXvMh+7hNMc1a6i3KiXJaMruSYuuxVWLNw48uLWsQBROZ/APltnYSMY1zFR/IfzZh4BzVxQPilm0px5dQe3L2F2WNZZPkXNMJ0ksDNIA1ztgOfvMOw7B7OoVhMlGsy0vGqAzVgFcgJl7Y3qCuyQacY3KYA3a2tFMVjzDJeUfPGPN6lL552UKuKD7Ngvg8Tp2DCJvoIVZw8s2CqPPTl52p/NPuJVW9XwAV7GyP3eYCp52GtYxa0euXwc0rR5VIbb6Gg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAUP287MB4874.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(7416014)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022113327099003)(6133799003)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Qwj5bZ8mC2BlDte/8xNNg1YvYBq4ut/pUKyIOgyNxpuhuQjvC4DC4Gxwd4iK?=
 =?us-ascii?Q?vJ9Aa9oppY/iEuS7aGs4ZTbEJBMUGLs4s651Feojr+emqyGnWKQcnkjPI9Y8?=
 =?us-ascii?Q?+PojfqOhEL0vWxtv6W1LMYXnLZv+jv1tBApFwXvcv8HeWfmz8G3vqmbotOJ2?=
 =?us-ascii?Q?RBdRBbOlNNLDim7HLWi7t0JYNIJYUSqX2d2kWcHGvhRUmGitjqa2jv5E8KxN?=
 =?us-ascii?Q?yBMgk8TpX0DCMMZf5Dk0mX4aNGBqSlVvEzfUz6QxfchnCvHcrqYKQ0pta4ZV?=
 =?us-ascii?Q?YZ5DliwXkO5tVoz2BFVnDto/pskDkoAQQ/Kpp5txbS7rM0OHV6wGoqxiE3g+?=
 =?us-ascii?Q?aEsSfhsuyRI4UlZGyj5puZz1bNnqmVnmerQ3MWHzSvHMJ7CA3MxVO04VR6aO?=
 =?us-ascii?Q?7O2GEGbx5H8whlNr0kRD7ZF2KHvY0Z1pPc88ZNfSLF9FjpHFaZWTyISWaPDL?=
 =?us-ascii?Q?gE3oyMWTWip4qoATXgowu3OUsmLh4NyNSAaHxh2LAh55epv9z3OmQUMMlwJg?=
 =?us-ascii?Q?/lccQfnQtYYTp5r55xlA+08VMdWamJIRMaCginTujCYwKOp8E0wu17alk+Ll?=
 =?us-ascii?Q?J/O4/2Rqr1x3mQatObeimO918QR3fNsV/haJZFL8DMF5NVle8BlfBQ4z0mst?=
 =?us-ascii?Q?MegFsqkAgb3H4t+/gDCrNsedG9MzQWRpbW/KXmG3PQE0Z1CAd1TLo73c5YVA?=
 =?us-ascii?Q?feKei2VGied10Ea8aTYeoCimb/QKueJH8A+bGVeZ3P3KcittIwvgeCr4cZKL?=
 =?us-ascii?Q?XxF8bJffSSUSYxlj1Zpjl1bX0tU2Vj2LPuyFh7k6BKYig4jSp2K1prhvBv3v?=
 =?us-ascii?Q?Xr2wPwHd29qjpmf6YyPv+cvckRAiP4carzdaRc7aZwr3JofJ826nGlp3uGWh?=
 =?us-ascii?Q?oGnD89Rs4QypdalfVUzoCJEfcT2QoRRw+R9Xh8IuC3KXpzyRtaDODWdCEGZP?=
 =?us-ascii?Q?JSDcYuoVbSt/bXl44jsBIVH/61xCXvZMZxHSF7ybgJDdPOxlAT1hoPK2U4og?=
 =?us-ascii?Q?FMF7SovL412osHIQ7jpaliMbfjWQITo/dYBl7T+zkDYzVNQZeR0GyrV50zmr?=
 =?us-ascii?Q?CVZr00FPgm1swhyewkHt4G5WSp0GzG6Oqash6Q3rG3Ir1+QeXYRqb6jIhCZa?=
 =?us-ascii?Q?CNP1XPswTcWrC5iyVFkzLuWCWI+fALiSNzP4lON1WPMDOhCLa0Jvac9uB0XX?=
 =?us-ascii?Q?jESRfq5/zZmeSI3RBhF6fmja1eNzCQKq6/+jhWvdWriVbpMaVIN+JLftqlH3?=
 =?us-ascii?Q?UE0ykaLEKDwFpuH2GSQt+uSExsN4O9MWlD98lxY4fvrVQJBiyGr05W5gOrRz?=
 =?us-ascii?Q?8JimVxbE8iF7iIpqYzSWY80ywCxe+ClCKqIEQHZ9opU/0QXdxM7MbrC6j3Ew?=
 =?us-ascii?Q?xJMZ39CwQCTk6SodjoKadz0G2YcY1LaCtDM3xaCOEgiG0fEoKm3KgfQIl5j7?=
 =?us-ascii?Q?qrm80jbRHhJGmduGqm8xmzJ/ul70S3KFFfk36t37sEtZ6cnMRr1aw2g9sz6W?=
 =?us-ascii?Q?0+fAUtWNFNvxuJvr1pHPrqe7nlDSHvwO4qiatuw/kP5mUapsGyus02KyvI6O?=
 =?us-ascii?Q?5RUaTm/0xkJJ3GT0WWNJqMI+/AwcZVU4Ou5LffEYxLtB2+Libl2q3VbIJY39?=
 =?us-ascii?Q?Z2u41p5mdiED5fACQQJw6ug9vVVLZM3l5i4MYeLDz4cZUybtsiBVhlJRMe8k?=
 =?us-ascii?Q?dQ848UltgsYfa6lXz6jeUYA86CgK3qLXekKTKVE2zajdjdLxGhWl/RK1dObg?=
 =?us-ascii?Q?cX9oLakKpASD0ZTwjpLLI0pu4p7bPSQ=3D?=
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d1a765f-5c63-49f1-99d0-08df64b7d25a
X-MS-Exchange-CrossTenant-AuthSource: MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:54:38.2130
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1JhKTIdwZQCsudcN1T5YpACBPCMZux99H7/C5cPdmOadU5u3lOYaUJqb1Zu8pGfpSvn1bjnwwa5SqRG+Rs6/1CHvikhqDgQBmQ7PTDdBuHQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN6P287MB4932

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

v3 -> v4

In Patch 1/2:
- removed redundant "bindings" from commit
- Added in description that why both sensors are incompatible.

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
  dt-bindings: media: i2c: Merge os05e10 into os05b10

 .../bindings/media/i2c/ovti,os05b10.yaml      |  17 +-
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/os05e10.c                   | 967 ++++++++++++++++++
 5 files changed, 997 insertions(+), 5 deletions(-)
 create mode 100644 drivers/media/i2c/os05e10.c

--
2.34.1

