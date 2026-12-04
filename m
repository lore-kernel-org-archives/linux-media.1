Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.51.140
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390951;
	b=cLhF3/FKwTmzPlRcFkG7cK6zUpTsVhHsnnB265RfUVkYMZYQpHWKy9sS0e9/23IXX/rJ
	 1TfUholha+vPlCcA63K0FC3n33lvXnuRJY/53FHpVKHWSh61a6Rl9eBp/VPkhglR6Sen8
	 Ar07L29WSvQ2TZGfK5RT5fsbt59rLHvSEc6YH+luq7K6CPS9oHKzBXMP5AjDXLhihvUGo
	 MMRZMKW9xHIsgyLwVamhxsNOuaP3Jzv5TeRaYrfaMvusfHpB9jQNfXE1lbdYgqCXGeC9r
	 ATyWAVG7uIFyy7HGvgQUpXpAU2GyjZ6VyD3hAspQQTgpHy8c9svS8P6h8pnah+EQ/iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390951;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=GXQHxkfWqLdAAW0y6S8i8a9oOHt9PDctRUNyGjja4PI=;
	b=VWHpsxXSr4yCKwQkk7WMKJfzK9Y+jZ7rtb8LvO8UgQ7wVH8o216ly0rcMl32hfFMm/zT
	 SzO3GAUlo8ZsQa4CT2NATxm1CS4uaRYSEPd+5x/xeJWGEhb00Yreim2xQf32YIJW7nXrM
	 rQYdJc3wywsWHOmGbB0hVbMf3daVUB5wT8jpg6IDJNz9joxBuRQ2esNchJMd3V3BXOVn4
	 Cqk4N5HykTh9Y10GUSCk2VlKpE8oTamzhNTx5yqHBXJwloVNnaPEjkcHgJ/AQYqdQfJfs
	 +4RULtGM1PEuHUcE84iEJkSudXeEYk4mdf3QWUkiJK4BJcbaGELqm2zcqBTm8KIGlhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.51.140
Received: from PNZPR01CU001.outbound.protection.outlook.com (mail-centralindiaazon11021140.outbound.protection.outlook.com [40.107.51.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC18606A33E;
	Fri,  4 Dec 2026 13:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC18606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FY8QMbrQIZdourr4ae+TWXiaHlJC4xdJ/MqJP6/zolT1LJGrj4Ejz6K9MqvMIBligIsVdcwjDw+EJv/WU9bMYn9Cvsm8fOWsSJW93FuLOH0HBdGCmE1LpUphPoqItoHOncskuh6bKqMMhqP7w1o6F+pv9OW7NezlQWBj63VJkpYfsCvGkb8+k4lwgz2KW3JSMcxtPu1MYiL79vXVnMyA4sLVQJjRgHzs5tZzO7nCfHVxfiQBy2VNkH5v7A9zYLiKy1KrXfMjh+GvfCuso6gPXgHkK5YGU3C8UauI50hYq7WYMgctO5rHL6XlLBQDJCGXQ5JVf027ptxGBL4UF5k0AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GXQHxkfWqLdAAW0y6S8i8a9oOHt9PDctRUNyGjja4PI=;
 b=HbHOnZ+IMZi4rbrN00T9TvUtbRF6zCGMIsmyR7tQmcGmsFoNt+cgMiSJ9bXe9NuchlYLurnpE+51WD8RAUe5H/dyt4N2kBHyLVB+1YOoGEC0bCcev2AdTV8afuzgEbpbOoMQ96Lz751bp1dEeyYyIsUrlBnqh9TCcNaxaL+Bg3Ia7dLviQQLXsf1PD6Xgx/ASLyXlQJmXls2dacb0iuJEhlcwvbRPkreo1phqXnMjMMJAoASY/e0J+Q3mfjtLL3QGGRxcZMNMyxx5UFN0ljm0/iUcVecrYVnxXD42fD3MLUsvMDyulipZYeOtoQxiToaD47cqKu/3c1M8aCDer93aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:320::14)
 by PN1P287MB3645.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:253::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:29:08 +0000
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3]) by PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:29:07 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: sakari.ailus@linux.intel.com
Cc: tarang.raval@siliconsignals.io,
	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Bhavin Sharma <bhavin.sharma@siliconsignals.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Cosmin Tanislav <demonsingur@gmail.com>,
	Xiaolei Wang <xiaolei.wang@windriver.com>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>,
	Kate Hsuan <hpa@redhat.com>,
	Hermes Wu <Hermes.wu@ite.com.tw>,
	Walter Werner Schneider <contact@schnwalter.eu>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Matthias Fend <matthias.fend@emfend.at>,
	Hao Yao <hao.yao@intel.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: media: i2c: Add os05e10 sensor
Date: Fri,  4 Dec 2026 18:58:24 +0530
Message-Id: <20261204132832.130979-2-bhavin.sharma@siliconsignals.io>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204132832.130979-1-bhavin.sharma@siliconsignals.io>
References: <20261204132832.130979-1-bhavin.sharma@siliconsignals.io>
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
X-MS-Office365-Filtering-Correlation-Id: dca94043-c71c-4204-fc67-08df520a928b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|52116014|376014|23010399003|366016|1800799024|5023799004|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261022115727099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	NPBfKBrAsKuPYZTtgGLBpqgJBTs1+dGuPeTdQaIDdLlS/P6MehZQhV/h7TEBp0tEEKNE4o9Y2DrevKVGB57IIuqxKtASt1aSeH5KVsxBQsMvz4cCMrxegXFLFyY43rQUUMUsw+zrVJsvH4m7xh61+WPaly5bwX045WC+y/L+vG5TOperkJ3uc6yDodCb+rSGLh1lMJZdzpkP8lJjgexuAJmtP2b/5EsZs1sD42FPDTD9cJqDjg+oyToPT6MKYV5q/q5cp27Un400ymXQg561qna2g8T8Y+swz4rWGtR3xTnjjvDK/mCQsvQrCzyHlwrFUMSAlTj8fMEEHKv7FcqimPM2NiO8/z9KL/G66uOOh2+WN8Wmh+6TS58l/FPBFtmOGYHMV/DZs9Dph26sZ4gQdGkFK6CRF/wqmwiA0zox3dKHXh/Qdz3olDxNi5r5P2Js/QPRepyvRtbcuTqTellsRNSIHoM0Xfk9LGm5iRJ8u5PbcQBgJOI5FeT9UjKDBdbUyaI6m2gscHE38FNXsx+bUuEz7hK7csIXNCfGp/PAsekPOyMUuNauEi+JJmTETzr2av7D6XSizYVXl8tJOvcjfgRESz1yAVz1/nOCxTJhdEeljO3v2NG8olj3xxasm0hoLjAq3P34E9dKRM1xxuXssMqIEHxL3w5/e82vgrvLOmk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PNWP287MB5428.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(52116014)(376014)(23010399003)(366016)(1800799024)(5023799004)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022115727099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O7lUAIczvizyMpH/K816yliaHQpPspnEYVlwNWiMLKkjMpKJS9c2zFsY0Rfo?=
 =?us-ascii?Q?ih/9fAJt/+rzMGsE6TJvk36rOi2g8ZaRPOjnzJvzECnJV1zcO81OjQ+BrUw6?=
 =?us-ascii?Q?LVntUc/x1c1X+nOFno5UrPyw3r8y58xqDjwF+9ToFePrc8a0ph1+68M24c0D?=
 =?us-ascii?Q?V3fM8ssyZmRhbMxW4Wz6UHjUy9A9eWSRNLQrgTY+w4HCuE8PfIUz1tQkEkdR?=
 =?us-ascii?Q?M+3goIVAhEDcyL3GWuiUuUrJ3pxC9hq9kL27NRq3/Ry5TUOttuKarXzjTROZ?=
 =?us-ascii?Q?S294ciHneEAaQwwFkhy8Kdk0KR7ZHfVDfYpiap6QPsFmdYKP3B79Of41/70Y?=
 =?us-ascii?Q?VmIKBGMJJtzJx9Aw3xfoIs1ElCgi501R0jTVKf0leVoSnjHDRELlaphyZXVG?=
 =?us-ascii?Q?jQGGUbvBCa3CrncPESSbxSK5d0z8VSHItm6xeus9m82Pc63uMnlt33i3KxI5?=
 =?us-ascii?Q?N2ULP+HgpQS2wDIMmQ9FZt7U4BrjIhTDRac0PM+jxDrJVniGZtEXz/2mfDwd?=
 =?us-ascii?Q?HRgEaxkAO5X77zpnlDU5e4btEUUcyF3nPpLH9oMvs7P6hC+63U/3EcJQdMve?=
 =?us-ascii?Q?C9msm6fIPMbb4+0id1r2xGtn4TnW1dKjWxH6CrkYrD+l72iOjcSkQ/1qj+n4?=
 =?us-ascii?Q?Dv55/IaoocbvA48tLg0wR4nzvVGEi/HDzS1DFtKI9OEhhMfPHTaPZeIe53G+?=
 =?us-ascii?Q?lz83sVCU0RD/mKQB7kyG6N+sqV8janTG1HFhMcZ9osjWILyxNIKjtfl4vjYP?=
 =?us-ascii?Q?ykrich2SZYr1sAsPMFbDNV2+IesaUtLs1RIHVu4NUWAedsK7tXdbVJHkSarD?=
 =?us-ascii?Q?K73S9ta6u6mJHE8ZawQfZqEPPqQyxQ39P5kkqF0xImhHEa5EBVCNxDUpU4Ld?=
 =?us-ascii?Q?Rl+MLxioNUXEq0mMspfHeKDe8P8I5Jx3TdC6S5x4eUP7vMvpMjPC4wPezgwX?=
 =?us-ascii?Q?cUQJicJjjjpls2/uu2gh0SljZjoJ96f0X1X7nbGooycCFUo95wVMVHvCQSmV?=
 =?us-ascii?Q?iAvY5+KaPsNwTabs6YnTheL96P/XgJVOA1lIaaNZ1lt0JZmz0xl2pRzuz9iq?=
 =?us-ascii?Q?+7LCiuz+vp2yOvxnaV9nrPPDieLZsJnvtmjlVIJ1elk1bavZCT84uAwOaTfz?=
 =?us-ascii?Q?fVJLbW3TSrquUah0d3LFyuK8lxeFy6VI8wD3dR+low19fWlxp5nntw3FcwKk?=
 =?us-ascii?Q?aETXastqovdrpKTnVV3KmQ5HKNQPoViFkem66rArEnMvZTt/Nlk1dp1O7Avw?=
 =?us-ascii?Q?pRiri3XPbG8BBwA23ee/Ib/W2A42PnIBPd3BmdQ3P6c5qB7GpAmIPUC1Raun?=
 =?us-ascii?Q?5M6Ca79jzbWy1tVura8wl/+rxpSwT/mLipwI7Bl3J6+v9DlcdssL9hbgiCVV?=
 =?us-ascii?Q?6GGJU6aygrY/uN07p6vNv8p/dW0f3/Lze9UbO6736Fvh2PhXzVx34QyEit+J?=
 =?us-ascii?Q?nV/3RdjGSruwuOB1dpLdvn0FtatFqzt3MJD50A8mKWpZiUsNYzQxOOjO0jc2?=
 =?us-ascii?Q?K9IZLnkql7NkDQ/j1mOLO/QetI/1LHq07zOYp9hX6iTSYCYsSCgselfMJGgq?=
 =?us-ascii?Q?1asB5aJMWULibt69s9vN01OYxGGSLjcZs/lBG1SrGG6faZP/e9Qa78GIfx9Y?=
 =?us-ascii?Q?smqM79TVXT91bkL4zqcP5VUKVxwVS1jcxvq/hMbm/rdI9JCwJARThMOzpCxQ?=
 =?us-ascii?Q?G0SvKyjA7eV6gVEfYwHm7Kbg5N6ClNdn5VVQJhXQ8qwDb9M1Fe8fJIsZhatL?=
 =?us-ascii?Q?pBdVp+E8Q0hwlnG6D9KMBaOw/S6xE6Q=3D?=
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-Network-Message-Id: dca94043-c71c-4204-fc67-08df520a928b
X-MS-Exchange-CrossTenant-AuthSource: PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:29:07.2976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P/Q+WaD6ip1eOXexsXX8icuLDD3X2NcX/dA1D94xOZhuvUXo5wookcuWukX8P1x5ap4IydDY9hA07By9Ivoqi04QytQ+XTE/AbxZhAMvqO4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN1P287MB3645

From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>

Add bindings for Omnivision OS05E10 sensor.

Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
---
 .../bindings/media/i2c/ovti,os05e10.yaml      | 103 ++++++++++++++++++
 MAINTAINERS                                   |   7 ++
 2 files changed, 110 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml
new file mode 100644
index 000000000000..d5b361940f05
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml
@@ -0,0 +1,103 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,os05e10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OS05E10 Image Sensor
+
+maintainers:
+  - Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
+
+description:
+  The OmniVision OS05E10 is a 5MP (2592x1944) color CMOS image sensor controlled
+  through an I2C-compatible SCCB bus. it outputs RAW10/RAW12 format and uses a
+  1/2.78" optical format.
+
+properties:
+  compatible:
+    const: ovti,os05e10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: XCLK clock
+
+  avdd-supply:
+    description: Analog Domain Power Supply (2.8v)
+
+  dovdd-supply:
+    description: I/O Domain Power Supply (1.8v)
+
+  dvdd-supply:
+    description: Digital Domain Power Supply (1.2v)
+
+  reset-gpios:
+    maxItems: 1
+    description: Reset Pin GPIO Control (active low)
+
+  port:
+    description: MIPI CSI-2 transmitter port
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            oneOf:
+              - items:
+                  - const: 1
+                  - const: 2
+                  - const: 3
+                  - const: 4
+              - items:
+                  - const: 1
+                  - const: 2
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dovdd-supply
+  - dvdd-supply
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@3d {
+            compatible = "ovti,os05e10";
+            reg = <0x3d>;
+            clocks = <&os05e10_clk>;
+            reset-gpios = <&gpio1 7 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&os05e10_avdd_2v8>;
+            dvdd-supply = <&os05e10_dvdd_1v2>;
+            dovdd-supply = <&os05e10_dovdd_1v8>;
+
+            port {
+                cam_out: endpoint {
+                    remote-endpoint = <&mipi_in_cam>;
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <720000000>;
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index c25ec2ba4027..638cd82d0fd4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20480,6 +20480,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
 F:	drivers/media/i2c/os05b10.c

+OMNIVISION OS05E10 SENSOR DRIVER
+M:	Bhavin Sharma <bhavin.sharma@siliconsignals.io>
+M:	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/ovti,os05e10.yaml
+
 OMNIVISION OV01A10 SENSOR DRIVER
 M:	Bingbu Cao <bingbu.cao@amd.com>
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
--
2.34.1

