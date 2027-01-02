Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798902417;
	b=5aFIQ+5EbqL8Lrv8Z/wAqYvueoE8v4z22bvdR48TKKfCFJKVabElik6S5vTidHM44e+W
	 8us/x/I/pP6X33xHpXrUJ9aKJOOWRsCOrUpaMN310NzVBkIdF5cpsVb80a8BIcVjO4Cj/
	 LY63S8ytFwVwnc0nvsm9zgc5w3aWdjjkBUWkNMQDgLoLU/qnW3z9zODXvzNIBKVxzgqZQ
	 TRnWysOPHyPiVdW9gXRdwWuCacWo+q9Ig5ZNWfY63EwfGSpHO6YDMnrzOIR7j0ztjnPvq
	 vqbYMDWkle4rNuMAWGTgWbkhliHCQTlxpKgY5vZlC3aCHmd/PhA4M7W+GWD9mj0EGyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902417;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PwUqsDTurtGPQoD8xcRUTaDD6D9ylBENEUWrlEIWENw=;
	b=DfVaWfbOAw2r3Q7peWup4kF1GtRQ4cbQ3QIlLbAoQCxXlMq0sXE7F8uQspcR4WUlVL04
	 2cjRpYF7QoayRQO7E+HQj//e9HP0FQGXl3rzr7fvMjxbXQRetQCOwXSsj1EnR84zChLI+
	 xSpU/uBZaZNyBiH5D3s4j3JGb0xwoX+CefEi8K6UCBMsG5O8AyUjHRskFjEQwCSwdY4wU
	 yoQkya+hzWDgucC13Om/b/BNA1v0wj+f/Qlp//biEaA1dFL6UTT5jHZrnRg0SS4jywO7Y
	 eT5Ma/1pNUD6mFq8JqzGxyi87xzRL9pTK+kfUpfSkyAApshR/GeGgKz71rfndFuSQeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="S/jQTPNP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.74
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013074.outbound.protection.outlook.com [52.103.35.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9754B606A31F;
	Sat,  2 Jan 2027 15:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9754B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=S/jQTPNP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uYIsLQVRyK4PbLxfe8E7GcsjECenptEb2GmKjel9KCzHDakQuGqQq/mTZO6xNLQXG9KN36E6D07ZgvWbd8DYSX5lG8zcLoSd0H5JWzSNP+awHUtJI/b2KGt5svuk4W8EXsm0c7/812Hn2QYfGtDODMPEoFFjUNYHo7VAtcN6Rc+7qhLNi1WzHs4X22oMpY0jklbag3395xzpe/B13UvSFnVTU0NTfxvT20WLfFM9rB30SjQ6Lhz1x0oZhXI9iKcotapw5h81NVqO5iaDO2eUaPq3FA2rPu3G9GTLr9AUzDGgZs3FzXbSwa+IMP9squNOJmtVvDgVKOJPM+FTP+dPag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PwUqsDTurtGPQoD8xcRUTaDD6D9ylBENEUWrlEIWENw=;
 b=HYRrk5Vs941NciKpzy1YeHXxri5YdZQgWx3UDbiaD+2WBrg6x5fzHj+5peKvO0+8DcjIH5U+oyEE331AKO8KcHABT+Y2uXF6GD0jzDN3XHRYqYvWyWH46046ZZkpEPlPDfrUQlcX1ydcoeWmmZCJo6+gHrulkkPG6FuznqUHNzqevKRyhqvm52lTnkqd4KajlAKK5s85Ij7VrNpLrO/xg4uLVlQkKMMIlPs0Nz4bkULJT/eSx5N7SlgXKiM8x0Ohbo+PhfuRn//ZieebfENJjqwR1USJXXK5J4JQerJBVajDC1NfsIQtqkyoKlZWAzNhpxkhBsB8oKdDphQs7/7bZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PwUqsDTurtGPQoD8xcRUTaDD6D9ylBENEUWrlEIWENw=;
 b=S/jQTPNPvSZa3XF6/gwpIagMNxqnTc7dFIPUBsrQnSqvM7FxBFWF5DiuNzPIBf3fnMHRH5hGznYDB41Wz5dlguda7w3UQg4NcSBgU4Q2gapbSlnhKWcH4KD6E6dbPzch8q3aqawk8XCt729lO+dOXxth9ceX06J7+49IgmtL7qu3ybDC1gKMRcNMeWPlGAZPR417/qIMkXL5bGU2ndZFcBmAAmIH9ea2vE/i9McIIeJU1avrDNgaGJxXQtmN0zTUoRzDEhrXvovt5HRUYrMgz720cQ2QFWAxuOTmceE4CBEVTaJH+CxhGI2BHSHifYvJdeiSfC3eUP5phQw8NybbAg==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by VI6PPF7072418CA.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan
 2027 15:06:53 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 15:06:53 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	linux-media@vger.kernel.org
Cc: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Tarang Raval <tarang.raval@siliconsignals.io>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH v4 3/3] media: i2c: Add Himax HM2051 camera sensor driver
Date: Sat,  2 Jan 2027 18:06:29 +0300
Message-ID:
 <PA1P192MB32601611EDE877D87E416F75B72DA@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102150629.58343-1-kkituyi@hotmail.com>
References: <4c44ef5f-28da-4659-af61-fdbf8ac64386@oss.qualcomm.com>
 <20270102150629.58343-1-kkituyi@hotmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0015.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:70::8)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20270102150629.58343-3-kkituyi@hotmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|VI6PPF7072418CA:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22ace618-746d-419e-a569-f2878c5c80d1
request-id: 271cfc9d-e46e-4f00-43ef-08df68e2092a
X-MS-Office365-Filtering-Correlation-Id: 271cfc9d-e46e-4f00-43ef-08df68e2092a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|5072599009|24021099003|8060799015|51005399006|261223233016899003|41001999006|19110799012|25031999004|260925184616899003|15080799012|23021999003|440099028|3412199025|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?dSqoRozBT0ZhyN5KbKjPGP4iYGAk0u6kNmU1Sw+IgXb1fZSucVeTV6+z0lQw?=
 =?us-ascii?Q?PNN4EbqtFf6U2xvfUpFBhgrxi7h/9yY4K/HPWQNQ6/ZMIrN/X1+GiyAW9r+n?=
 =?us-ascii?Q?15TEEqJRjCESICR/2svGGdV41CKxgllbxtdY+3mDfWqipFSKn5PIUgTVFV8J?=
 =?us-ascii?Q?PE79hSqcpNw7mL2wodND/2x6bdpR/9hd3n3saMH0B4G1gIQ+K0HOq2DGzRxG?=
 =?us-ascii?Q?0gA67trnGQlK138RThz0tTZzAFEMkV0k3xXytjmPH6x7/sursf8SOQDzx/Rf?=
 =?us-ascii?Q?RNxQ8lFXfXz77uu4fUKnH3CcA9LU+IpoTO6e4rIRIsfy94WGA7VsdA+61qQj?=
 =?us-ascii?Q?YAPweAhptgp5eiV+3tqdgExnM2ep7FxiFzBjDvhf/OfmEWMOnvsy/X1U6GR2?=
 =?us-ascii?Q?aFwczsOdEg5UXOKhbOfwzdVZJAlh3vKWSxLb/KNfb991XfjTpU5Fvk+mQ8BJ?=
 =?us-ascii?Q?qYDBN1UddJhqr3mb9P30ADnf6Fc6R28GhMPUEQ2IOP5MldQ1g26l9/BHdOEj?=
 =?us-ascii?Q?k3qZf6s/NIfTl43QLsCnRm2N3YYxVNoM4LamHk0jqynFFt61ky2a8YFm0DYd?=
 =?us-ascii?Q?fPP1yzBy69erzuHivbcFrBqNR/pIDaSlOMIHoXaODIzYJbHuecj7LMnlbUoZ?=
 =?us-ascii?Q?QEtS9+vzQ8nE54KLYhdPuLnQjK7O9sVIPHBACMLhX+vHyAn2e5aRkwGofTb8?=
 =?us-ascii?Q?bvaErqxtVvq1NKr/DawJvOoZtwtayp3hPkJQaxJevKPqRwftzvtFv75UTUeG?=
 =?us-ascii?Q?lqTZHwEIEswuv1ZYpSje30qtrC/ycC04QOgYHvirCevumTA19odk6ONGGpQb?=
 =?us-ascii?Q?VD3bbZM6tJOhg7d3H1khpMX0w0czrri13a/8gAFlfmXsABjHea8Dhhw9u9TX?=
 =?us-ascii?Q?mUk65Onn3E1ReMkAPcl5RDfczqXVCo5w1f+i4rBPW07lvqxd5gpROd/5ruOa?=
 =?us-ascii?Q?wMuXIo4OelJcCVuyHlqpLVLo+/Y8em0ZxJ+0TLL+SH1cNe1f/VTY/xzdTA3V?=
 =?us-ascii?Q?qRarzDCxSHsmnX8fk9E5dwoEFA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gYTs5OqRO6nKjxhEvT5jlQ9x7eFWEaLzOB2x0dzMVq15lc+wPwB6tR0b5EhU?=
 =?us-ascii?Q?xTMwjzZwzYXcGXNWkHoxHQh/zryrz1EUmBSHOpr5gMJaIbffuvSY9qHo325U?=
 =?us-ascii?Q?b4NFw4X2ZIJKec6A0ThLHYDK8Z0HstOmyuvXa+uHjUKE2h5IU2H4zmpCehQc?=
 =?us-ascii?Q?GUijyM4oBGtWYFcBFmw/rIQ0TSasRYUl4db6aWk/NUqToVlrAHE8l9MiVPBs?=
 =?us-ascii?Q?8bE8VPaFbP+UWel199IC5IV0CULb67eyl8a/ZnEUPhWZB6iRLzy14HyhSe8C?=
 =?us-ascii?Q?pyjIgSYtZ/2yL4qWxnbhPxaspDUNpsU4+7l246cS7s/nSLsFmd4xqCiNNYFD?=
 =?us-ascii?Q?B1kjWUVPsDNiqzty5cbV8FXnelH1gYkL1kY5EvxDnG9Dg8+rkkryfwcF31kp?=
 =?us-ascii?Q?80EF7VqgLEvtl4S39uWDXO8Fg1I36lmNya/1IB9rkwbiTTQWLlqi2PpRKqm6?=
 =?us-ascii?Q?/BV9NMxOrRP7bFhlZMzwSX3t7bFoWNogbDSB91Q+GHhdrgStUd2d598GFjqe?=
 =?us-ascii?Q?hYa5MPgu3j4VpeTg60A0jR4RxsN8JmtcY/8vzQJmyQRVD6iTonKYBWSIT0/V?=
 =?us-ascii?Q?NqOFjEc4KFoEI1tueZP0l0mOx1ET+KF4WOETA0tNMAo+Cz0BXz4M6IzeffXT?=
 =?us-ascii?Q?jk5hObGtsSEWR44xHvh4yeHiZMykuSvi6JoWSAGAfaC9zZG8D35AZRfNcnwE?=
 =?us-ascii?Q?E7Ws1+fISJ3yeZQPpCWCAVSqhw0FLPv9a5MNsq3i6fP7FGgFnmpbNmB8QBpI?=
 =?us-ascii?Q?7dQY8yk5rsvPiRdbHf9wodcljWcQDKQyRt2NQ0NXx52+XQKoEthHIehLb7TJ?=
 =?us-ascii?Q?o7T3kB0ZKgRHLsVIhwGZPD86e4C88L6KVwtSfF8E1ZLxNfkMf3Lrl5lAsSx1?=
 =?us-ascii?Q?lY/FX3E1bW6vRsmTVmcm0Ct5i8yrjn6SOTG5RgDDrYgWNRk1z3yuYpQa0n1Y?=
 =?us-ascii?Q?dhxuH4hmxXje7mLEO2h0Zl6atSKABiZ3eob/rOCA5DpDt757xYtYNKCpH5pc?=
 =?us-ascii?Q?fpRhxmJsRzU/HcyNMyxAjHpoak51C9nmwPgOYDzZUfrqi9uO1Iw77EqEMxIc?=
 =?us-ascii?Q?0K5Wfx3C+8fSr/Bonyd+6c9pxn1aTDjSmrUX8kB/WmAJgfrQ3UtXDXrH7KGH?=
 =?us-ascii?Q?HMsXlyu1HQguW8HXiW3398rhgSojVdrqJRRcrUze92XSCf4eyly+8rTe+kFS?=
 =?us-ascii?Q?HXOEQAnOMljOM7OTPFgLAayVw6gB7RkERyCn4Kmmip1suAnAMkLb9aq9ptLG?=
 =?us-ascii?Q?4KnfgKQWrMVPQKdxNJeSnVdE3HKQLx/SzoqPo9zmNhr4Ar/FMjTJXk9jtiep?=
 =?us-ascii?Q?6NFRaal9QMRFu96apAyWEogtwzozsHVumxLjCs5JagmrY0k17by8/ADGv82t?=
 =?us-ascii?Q?GCGR1N6OLFaU9EgD+y1WRPoFlDhY?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 271cfc9d-e46e-4f00-43ef-08df68e2092a
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 15:06:53.7528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF7072418CA

Add V4L2 subdevice driver for the Himax HM2051 2MP CMOS image sensor
(ACPI HID HIMX2051), supporting 1616x1216 and 1296x736 at 30 fps.

Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
Changes in v4:
- Rebase onto Hans de Goede's v4l2-ml-sensor framework
- Use CCI_DELAY_US() in hm2051_init_regs instead of custom reg_block splits
- Use CCI_REG2X8() for chip ID (0x0001) and exposure (0x0015)

Changes in v3:
- Use devm_v4l2_sensor_clk_get() to obtain xvclk on ACPI/ipu-bridge platforms
- Use separate CCI_REG8() accesses for chip ID (0x0001/0x0002) and exposure
  (0x0015/0x0016), as HM2051 does not support 16-bit auto-increment reads/writes

Changes in v2:
- Keep register tables inside drivers/media/i2c/hm2051.c (drop hm2051_tables.h)
- Use container_of_const() in to_hm2051()
- Convert register read/write operations to the V4L2 CCI interface
- Use enable_streams and disable_streams pad ops (with v4l2_subdev_s_stream_helper)

 drivers/media/i2c/hm2051.c | 507 ++++++++++++++++++++++++++++++
 1 file changed, 507 insertions(+)
 create mode 100644 drivers/media/i2c/hm2051.c

diff --git a/drivers/media/i2c/hm2051.c b/drivers/media/i2c/hm2051.c
new file mode 100644
index 0000000..1111111
--- /dev/null
+++ b/drivers/media/i2c/hm2051.c
@@ -0,0 +1,507 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Himax HM2051 CMOS image sensor V4L2 subdevice driver
+ * Register tables and mode parameters extracted from Intel Unicam Windows driver.
+ */
+
+#include <linux/acpi.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+#include <linux/time64.h>
+#include <media/v4l2-cci.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-ml-sensor.h>
+
+#define HM2051_REG_CHIP_ID		CCI_REG2X8(0x0001)
+#define HM2051_CHIP_ID			0x2051
+
+#define HM2051_REG_CMU_UPDATE		CCI_REG8(0x0000)
+#define HM2051_REG_EXPOSURE		CCI_REG2X8(0x0015)
+#define HM2051_REG_GAIN			CCI_REG8(0x0018)
+
+#define HM2051_EXPOSURE_MIN		1
+#define HM2051_EXPOSURE_MARGIN		16
+
+#define HM2051_GAIN_MIN			0
+#define HM2051_GAIN_MAX			0xff
+
+#define HM2051_DATA_LANES		1
+#define HM2051_LINK_FREQ		240000000ULL
+
+#define HM2051_NATIVE_WIDTH		1616
+#define HM2051_NATIVE_HEIGHT		1216
+
+static const struct cci_reg_sequence hm2051_init_regs[] = {
+	{ CCI_REG8(0x0022), 0x00 },
+	{ CCI_REG8(0x0000), 0x00 },
+	{ CCI_REG8(0x0100), 0x00 },
+	{ CCI_REG8(0x0101), 0x00 },
+	{ CCI_REG8(0x0005), 0x02 },
+	{ CCI_DELAY_US(100 * USEC_PER_MSEC) },
+	{ CCI_REG8(0x0026), 0x08 },
+	{ CCI_REG8(0x002a), 0x52 },
+	{ CCI_REG8(0x0006), 0x00 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x13 },
+	{ CCI_REG8(0x002b), 0x00 },
+	{ CCI_REG8(0x002c), 0x06 },
+	{ CCI_REG8(0x0040), 0x00 },
+	{ CCI_REG8(0x0044), 0x03 },
+	{ CCI_REG8(0x0045), 0x63 },
+	{ CCI_REG8(0x0046), 0x5f },
+	{ CCI_REG8(0x0049), 0xc0 },
+	{ CCI_REG8(0x004b), 0x03 },
+	{ CCI_REG8(0x0070), 0x2f },
+	{ CCI_REG8(0x0072), 0xfb },
+	{ CCI_REG8(0x0073), 0x77 },
+	{ CCI_REG8(0x0075), 0x40 },
+	{ CCI_REG8(0x0078), 0x65 },
+	{ CCI_REG8(0x0080), 0x98 },
+	{ CCI_REG8(0x0082), 0x09 },
+	{ CCI_REG8(0x0083), 0x3c },
+	{ CCI_REG8(0x0087), 0x41 },
+	{ CCI_REG8(0x008d), 0x20 },
+	{ CCI_REG8(0x008e), 0x30 },
+	{ CCI_REG8(0x009d), 0x11 },
+	{ CCI_REG8(0x009e), 0x12 },
+	{ CCI_REG8(0x0090), 0x00 },
+	{ CCI_REG8(0x0091), 0x01 },
+	{ CCI_REG8(0x0092), 0x02 },
+	{ CCI_REG8(0x0093), 0x03 },
+	{ CCI_REG8(0x00c0), 0x64 },
+	{ CCI_REG8(0x00c1), 0x15 },
+	{ CCI_REG8(0x00c2), 0x00 },
+	{ CCI_REG8(0x00c3), 0x02 },
+	{ CCI_REG8(0x00c4), 0x0b },
+	{ CCI_REG8(0x00c6), 0x83 },
+	{ CCI_REG8(0x00c7), 0x02 },
+	{ CCI_REG8(0x00cc), 0x00 },
+	{ CCI_REG8(0x4b3b), 0x12 },
+	{ CCI_REG8(0x4b41), 0x10 },
+	{ CCI_REG8(0x0165), 0x03 },
+	{ CCI_REG8(0x018c), 0x00 },
+	{ CCI_REG8(0x0195), 0x06 },
+	{ CCI_REG8(0x0196), 0x4f },
+	{ CCI_REG8(0x0197), 0x04 },
+	{ CCI_REG8(0x0198), 0xbf },
+	{ CCI_REG8(0x0144), 0x12 },
+	{ CCI_REG8(0x0140), 0x20 },
+	{ CCI_REG8(0x015a), 0x80 },
+	{ CCI_REG8(0x015d), 0x20 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x001d), 0x40 },
+	{ CCI_REG8(0x0006), 0x00 },
+	{ CCI_REG8(0x000d), 0x00 },
+	{ CCI_REG8(0x000e), 0x00 },
+	{ CCI_REG8(0x000f), 0x00 },
+	{ CCI_REG8(0x0024), 0x40 },
+	{ CCI_REG8(0x0027), 0x23 },
+	{ CCI_REG8(0x0065), 0x01 },
+	{ CCI_REG8(0x0074), 0x13 },
+	{ CCI_REG8(0x0160), 0x65 },
+	{ CCI_REG8(0x0183), 0x00 },
+	{ CCI_REG8(0x0123), 0xc5 },
+	{ CCI_REG8(0x4b50), 0x08 },
+	{ CCI_REG8(0x4b51), 0xe2 },
+	{ CCI_REG8(0x4b0a), 0x06 },
+	{ CCI_REG8(0x4b0b), 0x50 },
+	{ CCI_REG8(0x4b20), 0x9e },
+	{ CCI_REG8(0x4b07), 0xbd },
+	{ CCI_REG8(0x4b30), 0x0e },
+	{ CCI_REG8(0x4b30), 0x0f },
+};
+
+static const struct reg_sequence hm2051_1616x1216_regs[] = {
+	{ 0x0022, 0x00 },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x02, 150 * USEC_PER_MSEC },
+	{ 0x0026, 0x07 },
+	{ 0x002a, 0x43 },
+	{ 0x0006, 0x00 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x13 },
+	{ 0x002b, 0x00 },
+	{ 0x002c, 0x06 },
+	{ 0x0040, 0x00 },
+	{ 0x0044, 0x03 },
+	{ 0x0045, 0x63 },
+	{ 0x0046, 0x5f },
+	{ 0x0049, 0xc0 },
+	{ 0x004b, 0x03 },
+	{ 0x0070, 0x2f },
+	{ 0x0072, 0xfb },
+	{ 0x0073, 0x77 },
+	{ 0x0075, 0x40 },
+	{ 0x0078, 0x65 },
+	{ 0x0080, 0x98 },
+	{ 0x0082, 0x09 },
+	{ 0x0083, 0x3c },
+	{ 0x0087, 0x41 },
+	{ 0x008d, 0x20 },
+	{ 0x008e, 0x30 },
+	{ 0x009d, 0x11 },
+	{ 0x009e, 0x12 },
+	{ 0x0090, 0x00 },
+	{ 0x0091, 0x01 },
+	{ 0x0092, 0x02 },
+	{ 0x0093, 0x03 },
+	{ 0x00c0, 0x64 },
+	{ 0x00c1, 0x15 },
+	{ 0x00c2, 0x00 },
+	{ 0x00c3, 0x02 },
+	{ 0x00c4, 0x0b },
+	{ 0x00c6, 0x83 },
+	{ 0x00c7, 0x02 },
+	{ 0x00cc, 0x00 },
+	{ 0x4b3b, 0x12 },
+	{ 0x4b41, 0x10 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x12 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x80 },
+	{ 0x015d, 0x20 },
+	{ 0x0160, 0x65 },
+	{ 0x001d, 0x40 },
+	{ 0x0006, 0x00 },
+	{ 0x000d, 0x00 },
+	{ 0x000e, 0x00 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x13 },
+	{ 0x0160, 0x65 },
+	{ 0x0183, 0x00 },
+	{ 0x0123, 0xc5 },
+	{ 0x4b50, 0x08 },
+	{ 0x4b51, 0xe2 },
+	{ 0x4b0a, 0x06 },
+	{ 0x4b0b, 0x50 },
+	{ 0x4b20, 0x9e },
+	{ 0x4b07, 0xbd },
+	{ 0x4b30, 0x0e },
+	{ 0x4b30, 0x0f },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x02 },
+	{ 0x0025, 0x00 },
+	{ 0x0100, 0x01 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x10 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x30 },
+	{ 0x015d, 0xff },
+	{ 0x0160, 0x61 },
+};
+
+static const struct reg_sequence hm2051_1296x736_regs[] = {
+	{ 0x0022, 0x00, 40 * USEC_PER_MSEC },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00, 50 * USEC_PER_MSEC },
+	{ 0x0005, 0x02, 100 * USEC_PER_MSEC },
+	{ 0x0026, 0x07 },
+	{ 0x002a, 0x43 },
+	{ 0x0006, 0x04 },
+	{ 0x000f, 0x00 },
+	{ 0x0024, 0x40 },
+	{ 0x0027, 0x23 },
+	{ 0x0065, 0x01 },
+	{ 0x0074, 0x1b },
+	{ 0x002b, 0x00 },
+	{ 0x002c, 0x06 },
+	{ 0x0040, 0x00 },
+	{ 0x0044, 0x03 },
+	{ 0x0045, 0x63 },
+	{ 0x0046, 0x5f },
+	{ 0x0049, 0xc0 },
+	{ 0x004b, 0x03 },
+	{ 0x0070, 0x2f },
+	{ 0x0072, 0xfb },
+	{ 0x0073, 0x77 },
+	{ 0x0075, 0x40 },
+	{ 0x0078, 0x65 },
+	{ 0x0080, 0x98 },
+	{ 0x0082, 0x09 },
+	{ 0x0083, 0x3c },
+	{ 0x0087, 0x41 },
+	{ 0x008d, 0x20 },
+	{ 0x008e, 0x30 },
+	{ 0x009d, 0x11 },
+	{ 0x009e, 0x12 },
+	{ 0x0090, 0x00 },
+	{ 0x0091, 0x01 },
+	{ 0x0092, 0x02 },
+	{ 0x0093, 0x03 },
+	{ 0x00c0, 0x64 },
+	{ 0x00c1, 0x15 },
+	{ 0x00c2, 0x00 },
+	{ 0x00c3, 0x02 },
+	{ 0x00c4, 0x0b },
+	{ 0x00c6, 0x83 },
+	{ 0x00c7, 0x02 },
+	{ 0x00cc, 0x00 },
+	{ 0x4b3b, 0x12 },
+	{ 0x4b41, 0x10 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x12 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x80 },
+	{ 0x015d, 0x20 },
+	{ 0x0160, 0x65 },
+	{ 0x0123, 0xd5 },
+	{ 0x0660, 0x00 },
+	{ 0x0661, 0xa0 },
+	{ 0x0662, 0x05 },
+	{ 0x0663, 0xaf },
+	{ 0x0664, 0x00 },
+	{ 0x0665, 0x2e },
+	{ 0x0666, 0x03 },
+	{ 0x0667, 0x0d },
+	{ 0x4b50, 0x00 },
+	{ 0x4b51, 0xcd },
+	{ 0x4b0a, 0x05 },
+	{ 0x4b0b, 0x10 },
+	{ 0x4b20, 0xde },
+	{ 0x4b07, 0xbd },
+	{ 0x0000, 0x00 },
+	{ 0x0100, 0x00 },
+	{ 0x0101, 0x00 },
+	{ 0x0005, 0x03 },
+	{ 0x0025, 0x00 },
+	{ 0x0100, 0x01 },
+	{ 0x0165, 0x03 },
+	{ 0x018c, 0x00 },
+	{ 0x0195, 0x06 },
+	{ 0x0196, 0x4f },
+	{ 0x0197, 0x04 },
+	{ 0x0198, 0xbf },
+	{ 0x0144, 0x10 },
+	{ 0x0140, 0x20 },
+	{ 0x015a, 0x30 },
+	{ 0x015d, 0xff },
+	{ 0x0160, 0x61 },
+};
+
+static const struct cci_reg_sequence hm2051_stream_on_regs[] = {
+	{ CCI_REG8(0x0100), 0x01 },
+	{ CCI_REG8(0x0101), 0x01 },
+	{ CCI_REG8(0x0005), 0x01 },
+};
+
+static const struct cci_reg_sequence hm2051_stream_off_regs[] = {
+	{ CCI_REG8(0x0005), 0x00 },
+};
+
+static const int hm2051_mbus_codes[] = {
+	MEDIA_BUS_FMT_SBGGR10_1X10,
+};
+
+static const s64 link_freq_menu_items[] = {
+	HM2051_LINK_FREQ,
+};
+
+static const int link_freq_lanes_mask[] = {
+	BIT(HM2051_DATA_LANES),
+};
+
+static const unsigned long valid_clk_rates[] = {
+	19200000,
+	24000000,
+};
+
+static const struct v4l2_ml_sensor_mode supported_modes[] = {
+	{
+		.width = 1616,
+		.height = 1216,
+		.hts = 1800,
+		.vts_def = 1260,
+		.vts_min = 1260,
+		.vts_max = 1260,
+		.lanes_mask = BIT(HM2051_DATA_LANES),
+		.link_freq_mask = BIT(0),
+		.bpp = 10,
+		.mode_regs = {
+			.regs = hm2051_1616x1216_regs,
+			.len = ARRAY_SIZE(hm2051_1616x1216_regs),
+		},
+	},
+	{
+		.width = 1296,
+		.height = 736,
+		.hts = 1800,
+		.vts_def = 800,
+		.vts_min = 800,
+		.vts_max = 800,
+		.lanes_mask = BIT(HM2051_DATA_LANES),
+		.link_freq_mask = BIT(0),
+		.bpp = 10,
+		.mode_regs = {
+			.regs = hm2051_1296x736_regs,
+			.len = ARRAY_SIZE(hm2051_1296x736_regs),
+		},
+	},
+};
+
+static int hm2051_detect(struct v4l2_ml_sensor_data *mls)
+{
+	struct device *dev = regmap_get_device(mls->regmap);
+	u64 id = 0;
+	int ret;
+
+	ret = cci_read(mls->regmap, HM2051_REG_CHIP_ID, &id, NULL);
+	if (ret)
+		return ret;
+
+	if (id != HM2051_CHIP_ID) {
+		dev_err(dev, "chip id mismatch: 0x%04llx (expected 0x%04x)\n",
+			id, HM2051_CHIP_ID);
+		return -ENODEV;
+	}
+
+	dev_info(dev, "found HM2051 sensor (chip id 0x%04llx)\n", id);
+	return 0;
+}
+
+static int hm2051_set_ctrl(struct v4l2_ml_sensor_data *mls,
+			   struct v4l2_ctrl *ctrl)
+{
+	int ret = 0;
+
+	switch (ctrl->id) {
+	case V4L2_CID_EXPOSURE:
+		cci_write(mls->regmap, HM2051_REG_EXPOSURE, ctrl->val, &ret);
+		cci_write(mls->regmap, HM2051_REG_CMU_UPDATE, 0x01, &ret);
+		break;
+	case V4L2_CID_ANALOGUE_GAIN:
+		cci_write(mls->regmap, HM2051_REG_GAIN, ctrl->val & 0xff, &ret);
+		cci_write(mls->regmap, HM2051_REG_CMU_UPDATE, 0x01, &ret);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return ret;
+}
+
+static int hm2051_enable_streams(struct v4l2_ml_sensor_data *mls,
+				 struct v4l2_subdev_state *state)
+{
+	const struct v4l2_ml_sensor_reg_seq *seq = &mls->cur_mode->mode_regs;
+	int ret;
+
+	ret = cci_multi_reg_write(mls->regmap, hm2051_init_regs,
+				  ARRAY_SIZE(hm2051_init_regs), NULL);
+	if (ret)
+		return ret;
+
+	ret = regmap_multi_reg_write(mls->regmap, seq->regs, seq->len);
+	if (ret)
+		return ret;
+
+	ret = __v4l2_ctrl_handler_setup(&mls->ctrl_handler);
+	if (ret)
+		return ret;
+
+	return cci_multi_reg_write(mls->regmap, hm2051_stream_on_regs,
+				   ARRAY_SIZE(hm2051_stream_on_regs), NULL);
+}
+
+static void hm2051_disable_streams(struct v4l2_ml_sensor_data *mls,
+				   struct v4l2_subdev_state *state)
+{
+	cci_multi_reg_write(mls->regmap, hm2051_stream_off_regs,
+			    ARRAY_SIZE(hm2051_stream_off_regs), NULL);
+}
+
+static const struct v4l2_ml_sensor_desc hm2051_desc = {
+	.native_size = { 0, 0, HM2051_NATIVE_WIDTH, HM2051_NATIVE_HEIGHT },
+	.crop_bounds = { 0, 0, HM2051_NATIVE_WIDTH, HM2051_NATIVE_HEIGHT },
+	.supported_modes = supported_modes,
+	.supported_modes_count = ARRAY_SIZE(supported_modes),
+	.mbus_pixelcodes = hm2051_mbus_codes,
+	.mbus_pixelcodes_count = ARRAY_SIZE(hm2051_mbus_codes),
+	.link_freq_menu_items = link_freq_menu_items,
+	.link_freq_lanes_mask = link_freq_lanes_mask,
+	.link_freq_count = ARRAY_SIZE(link_freq_menu_items),
+	.valid_clk_rates = valid_clk_rates,
+	.valid_clk_rates_count = ARRAY_SIZE(valid_clk_rates),
+	.clk_id = "xvclk",
+	.def_clk_rate = 19200000,
+	.poweron_delay_us = 10000,
+	.cci_lanes_mask = BIT(HM2051_DATA_LANES),
+	.cci_address_bits = 16,
+	.again_min = HM2051_GAIN_MIN,
+	.again_max = HM2051_GAIN_MAX,
+	.exposure_min = HM2051_EXPOSURE_MIN,
+	.exposure_margin = HM2051_EXPOSURE_MARGIN,
+	.detect = hm2051_detect,
+	.enable_streams = hm2051_enable_streams,
+	.disable_streams = hm2051_disable_streams,
+	.set_ctrl = hm2051_set_ctrl,
+};
+
+static int hm2051_probe(struct i2c_client *client)
+{
+	struct v4l2_ml_sensor_data *mls;
+
+	mls = v4l2_ml_sensor_probe_i2c(client, &hm2051_desc, 0);
+	return PTR_ERR_OR_ZERO(mls);
+}
+
+static void hm2051_remove(struct i2c_client *client)
+{
+	v4l2_ml_sensor_remove_i2c(client);
+}
+
+static const struct acpi_device_id hm2051_acpi_ids[] = {
+	{ "HIMX2051" },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, hm2051_acpi_ids);
+
+static const struct i2c_device_id hm2051_id_table[] = {
+	{ "hm2051" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, hm2051_id_table);
+
+static struct i2c_driver hm2051_i2c_driver = {
+	.driver = {
+		.name = "hm2051",
+		.acpi_match_table = hm2051_acpi_ids,
+		.pm = &v4l2_ml_sensor_pm_ops,
+	},
+	.probe = hm2051_probe,
+	.remove = hm2051_remove,
+	.id_table = hm2051_id_table,
+};
+module_i2c_driver(hm2051_i2c_driver);
+
+MODULE_DESCRIPTION("Himax HM2051 CMOS image sensor driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1
