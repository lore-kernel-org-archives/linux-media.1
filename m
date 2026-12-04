Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390937;
	b=r3hjsUQ3wBl8lF4Jiv3Kl/JLgv3ypX2mWbLSpbPCsrIJhN+ipPodkL1bN987AUol9TDN
	 WduEskrt3hg4SneCDo76xNLYFj8MY/Og4CvHyfxkHNtHxL5NAMT161MXq1vGFkQd9fRCe
	 qp8PwmroMy5Ax14KIMi7Q5kbsXdihFGdBOIP7NhuBm23QHYzLlU4p8p9TMnCs4cAEdhbB
	 krGZrdnVHaIf7lOcXZ6CFJyv/ouCEGMe4XITPemXlnjFgK3/KfA7zKNMLC08Cmbjd5EUW
	 LXSlYK5c82bMmTtjzxBhtvRkidzM9EzfNYKgnKuRLuIFwSa5l4emOOTk2N7JuGOSbWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390937;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/fj2Ff8sWbFSWqK5v6lVaE/kxLTZls/G1gUJNwagjP0=;
	b=P2pSXKCqvsN59x6YnQMwjPhB837WcT+ZxupIu/KwFdJ2CVznmd4/2s3kNMOcAcbN1xno
	 eCht3bVkxB8jhH12XNXKH1V5bjo3oIQ1NtPC6/XFn9qkbfsNsPO6q6RHXvrGW+radGXY6
	 nAFr+C4/UuoGnrOgJdUaLwlV5U8yfPxnQfOyG9l8Ry5X6O+2dbTE7r4ZCzQ/2ZTu7CK89
	 xzsCuB5Ilg/uphH4bICHUVDqWWFdI4QJxjlnEcpOXRJnRy9/wZwJCtWJJAqreiG6XJfJO
	 3pp6VtftN+cgWHw6rxG5sXQQyPhf7PZx+l0o8igF6019Xj1wcSYK9ou7ZRn7srN787g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.73
Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazon11021073.outbound.protection.outlook.com [40.107.57.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BB4606A322;
	Fri,  4 Dec 2026 13:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pYTlPf7tezLmsfmWlE8TeKsTEuBYtLjVmdX6qnEyMnWwIPydQCZlqZMPtxZrjEkobwSR3SMJ8HbjpRoserDtnmfqWOfvXATZ8O8LOyeGGIH8YveELgFxLeJUw/AxH5QhWA1Et+Dre1TPIzl65NqnUrDQ6efebpUWLn5vurHasnky+0IhziZ+mbIYSqyaeHutGoQAiuWbUXxfy1MmLpSpmYNajgCEfm4nFjBo5WV89aWuagsQebRcw7v0RJlk8cDxKXmgD7lsOzxYoP4g3vglHjWeHyt8/DERU97raWTFQJdvYi5AlUCPKmoh27ncJQUAkWKKR10e/qY+63+TbsfafA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/fj2Ff8sWbFSWqK5v6lVaE/kxLTZls/G1gUJNwagjP0=;
 b=ESZFx0zTBsMI6MPxaPglBG4sCD1rxlPxwC7Ow4tmboCvr6RzgAB3MfQ5dJR9HyIOLkGekPUGaaD6fiyY+L3gIJpvN+2rNS/8Y8AaH3vDhRRxNGL3vyVGy0LtBSBDkAOF3G+SDRKyBM5ctX6zMfhdj4sJqsImZdcGYjWCB1roS8igP9ZYoE13rg1CeEkYGDZKew4SWfqmjvok+vAOmdpdrdKoaxocDmR5wUwIKMpg1zSOWf04akmzVCNYqYShwWqE1nQjfM7EWje66NC/FYwSdUAcHGNzEaPNdQIOQvYVT9iRsT3Lle42qU/od9tKBXbFsMVxoXOzN1z2ZfnBYwI1iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:320::14)
 by PN1P287MB3645.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:253::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:28:53 +0000
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3]) by PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:28:52 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: sakari.ailus@linux.intel.com
Cc: tarang.raval@siliconsignals.io,
	Bhavin Sharma <bhavin.sharma@siliconsignals.io>,
	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Cosmin Tanislav <demonsingur@gmail.com>,
	Kate Hsuan <hpa@redhat.com>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>,
	Xiaolei Wang <xiaolei.wang@windriver.com>,
	Hermes Wu <Hermes.wu@ite.com.tw>,
	Walter Werner Schneider <contact@schnwalter.eu>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] media: i2c: Add os05e10 camera sensor driver
Date: Fri,  4 Dec 2026 18:58:23 +0530
Message-Id: <20261204132832.130979-1-bhavin.sharma@siliconsignals.io>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN2PR01CA0217.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:ea::15) To PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PNWP287MB5428:EE_|PN1P287MB3645:EE_
X-MS-Office365-Filtering-Correlation-Id: c1bc5f59-f5a3-4248-57bd-08df520a89d0
X-LD-Processed: 7ec5089e-a433-4bd1-a638-82ee62e21d37,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|52116014|376014|23010399003|366016|1800799024|5023799004|6133799003|261009223027099003|3023799007|18002099003|261102123227099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261028144727099003|261022115727099003|38350700014;
X-Microsoft-Antispam-Message-Info:
 zuxeeVsPnfHRygGuADo6xkBbZo+xTxQjIFUvYNoVsvhHRSeU7+YT1e4K51bUCDm2hzWDFhw4+kzDwoC7Gk3D16OemtPlYdPvg5SXCpykFrOWF97v/DYj9sv4iLOlyFFBlbg/aq6EnNRBbJPwnIHiGHzOAVxe8y/tz8Og81m/gujl9SPsgNBAMP/oFxmM5ktKGeyZDWxW28JJ6oNUozsE57BPap+c9QDJaHvhg8/nDGar6ZhK9xyPkmB7FmfZUaXTmJsXLsLXu4FeFTZoJ8Cd+zZMtebFgtqu4nB+MqTZbrt4NBAPa3K0aFWh2q1hFrkpmeEIs/hGpvG9LjIJbs82fVUkdyg20tWpaIEd+9vqZMUZHh+HI2YbOE03/1z6sJfyo2eNbykrjooJpb2lCQFMT7B7jUu5ijmX82oL2qo81rq0GOkGgoN+5fJUxceJtlrXUjphexi/d52LzpJooMzEWkI4NdvJDo9vagB8V0tJO6POTey0Slq7TkGpcFELl6Hiwo0vTIwgdQomCRlqHYC5FScGabCc8pl/pJzEhPiJvqbruPEUz1WyY034MdzHhr/zyHSlBzy45b/0G+vXCAbDwh3fDv2L4C0G7pRqXtOfBwwMqV2yzPNaU+QJdJE8lYAShYoBq7LdTfS+svufj/TDa87qMWx7BvbOqG8QFdVqbKzl2V81cvRjBab4Of6KZbN8n2Ooo/A+HUwOeoS+DhBYqezHJo+mwAvDfp8bpLAnV8s=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PNWP287MB5428.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(52116014)(376014)(23010399003)(366016)(1800799024)(5023799004)(6133799003)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022115727099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?HSGxCqpZ46sFIB1PPYuEAksV7oDqw/kvElZELA/UXLRk7qshWp6YwfrbfMk1?=
 =?us-ascii?Q?U1S0iwSFByZJrBAnSW5x4Ew2t5W1NYrrEzs7dRVU+AuQRkNia7MhO0Uj4lvL?=
 =?us-ascii?Q?bkPYMwuihw3n1bnLeuL+GiFBTl2zIOO/Jc+Lon89dj/2Sp5SyoERz3iVg5Nb?=
 =?us-ascii?Q?7nEzXQmFfdhlC6+Jln+nKlUyEUSZWuV3QMTascoUd2O9Uit/aObrHphmcZ34?=
 =?us-ascii?Q?W8DRD3NxuKtcCjsKufejzgChUPCV71GyGtLoDYoQO327jwT3jPz/YqEbtEVt?=
 =?us-ascii?Q?+/BzxK6qO6LRhUodTQsgGt/itAJZ8YG1ugzszwdqK2KRQhhB4W2JPEyZWouG?=
 =?us-ascii?Q?8/Y/osZRtldo2o6rbPB3C54xonHtj38T9jflvHUBBv1T7K4zEu6mYyAeT/R3?=
 =?us-ascii?Q?s/36/l13BPocyx4ujPIIeQ4At9mOLqdDvjYOQEdLlNnC/o1xdruXltxcQ7dD?=
 =?us-ascii?Q?NU+vgKf8Cf1raPc6/gN87r6P9ipYdHsgfOJkH0owwm+DBZ5M+9kgPjhbX9Lr?=
 =?us-ascii?Q?SNy6/X2Zc1ttdWANlBmrsyt9tL8uyPQL06nyF5qnm2/Vp7TOP76fngvulvJT?=
 =?us-ascii?Q?1TDmJfTaZtoQZl9hbw6HGBL9tF4joTsikmQQ3zmYDJg3z+kwZFGhzW7l8XVD?=
 =?us-ascii?Q?hINSNhNe76SEZPYUANlEIOCzBl+Awuzhp9ofnzzLteGdZNouilH978xETHc4?=
 =?us-ascii?Q?lUNnLBosq1XK7p8xxlVVREif2P4y51JUdz8Gpda0Z5ts+2ALpsIIULRYyRA5?=
 =?us-ascii?Q?f4eqmZkW/DErz0PPD/0TXX/w+VrPgigs7W31XcJEZuapa6pUapYQ5SldgNx7?=
 =?us-ascii?Q?VNPkMRbh380GyEyXUDNjwn4ia9OsvMWSPIAPC0sq9FqPUxu+v9VCri16hph+?=
 =?us-ascii?Q?2wkgpsKJO2Z5jII1DF1cc33sHkvVFGASbdXUnZGQgykopS49C/YwF4y0nget?=
 =?us-ascii?Q?XxSlZPgPDnNSO1/n5NXxs2CfWcolkqOhmRa9vaFtqsNVeoBQg77hph/bUuT/?=
 =?us-ascii?Q?qvwE4EiqGH3yV2jkr6adjKQUw+ydWkbNGmSB0nqoK9wgBv2s9NuvMgnb8epX?=
 =?us-ascii?Q?3QReiHN6wKrzJ1nHTOVscsduCJD/IAe9YkqVPqrFFq24OH3fTLnhPet+LIC/?=
 =?us-ascii?Q?8UiwRX+dJEYIaP3NIs2yG01BZn9C2rPs8PkkRHZ/juFw8qqhP4IIeMYsM5wd?=
 =?us-ascii?Q?adSkapSDEDa54zbgnnk/tJ2sH82ZU53ZtDCzf7bK4lanVm/dZKwIeXNB9fcP?=
 =?us-ascii?Q?ZCl3Z/QsruTTC6OT2XWjgRjdO59sfosMKYhx3eqxOJtWYzPFkORTgcOHdeXf?=
 =?us-ascii?Q?kdphlJIGVSipt6aEYngsoRI1W4XBNl3or98umvnr58xfXRMxSJGopjqKnzdX?=
 =?us-ascii?Q?AUyBsfsuNL2IyATEGVJ1TuHJN/i24ELGKJZzXqSF514GagaEoYyk70UDXiil?=
 =?us-ascii?Q?yWI5zS7iXgWquW0qnqzqDJhMo2ujt9werwtRQ49V3RN4IpXfEgNw5Kr6iRIf?=
 =?us-ascii?Q?vHJBCFsTr2ZEatKT8NCl62WZzGZMEnQbJgphy2iFsj6BFfp2ksacqD13PNhF?=
 =?us-ascii?Q?zkMi2rgfhUuZVbNTEvidomXT7W226k0BcNmXWJVtfJRYufa7LkK6Jtk/YEmy?=
 =?us-ascii?Q?JMrytpHsBnhnTvXnZkNf6/4hUo1Sxj0boLlCm8LbLfKPPSt7iuvu5Xm8naeU?=
 =?us-ascii?Q?XK+sTtBWaxUvcmP9v/kVSfK+OOSOcRvwNcOpP5qrDe/Bb+FT9uQsHn/IrBex?=
 =?us-ascii?Q?MhT9//EblpiawGjqXKud7HrsKx0QWFc=3D?=
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-Network-Message-Id: c1bc5f59-f5a3-4248-57bd-08df520a89d0
X-MS-Exchange-CrossTenant-AuthSource: PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:28:52.6246
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3jdI9VBGLi4Wo8szRlPVXHEZBqXEUR4S/uDSKSBD5MgFy1qZvbbKjJ53WSruR82hshUHiryrKiebbenTmKl3E5rukb+ypynFP52AEN2JBdU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN1P287MB3645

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


v1 -> v2

In Patch 2/2:
- Fixed the v4l2_ctrl_handler_free handling in init_controls.
- removed the repeated registers
- Fixed an typo in commit message
- Added lane checking validation.


Bhavin Sharma (1):
  media: i2c: add os05e10 image sensor driver

Elgin Perumbilly (1):
  dt-bindings: media: i2c: Add os05e10 sensor

 .../bindings/media/i2c/ovti,os05e10.yaml      | 103 ++
 MAINTAINERS                                   |   8 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/os05e10.c                   | 967 ++++++++++++++++++
 5 files changed, 1089 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml
 create mode 100644 drivers/media/i2c/os05e10.c

--
2.34.1

