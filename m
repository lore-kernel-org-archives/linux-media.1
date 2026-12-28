Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798444492;
	b=0LbvpP7WYRFYqWGeQn+JjIuZTI0y0txucMXrbv1sLWR5HVhwH5ytK8c97z8wsCZKKDxP
	 Ck/f2E7FciZ58EKIzK2pPiQiE9gpoHjw4g8NuiM+KkJyf0Bio5W4KLD+HiI62849TbRw3
	 dE3C+ZX8lVdZV1Ypr7LXZHoOw9X/wWP/6xc5yCkqnF7KQgl2BO7N+jhEDwYJSdTJROuef
	 M8MAbeKSA4qG5dmf5ZtV6v//Ttm0QNy3R/XiWRvcP7RRggxwJMn37dWrLgW6dgzuVrVBS
	 xrR9ocRaQBuzvKgbJCVHxDhJxLJTjj1aoichsyIZk+Hjz6XnXVdOA0kGVzEihT1mqXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444492;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=suLJ93j62JWtc07uE2/6S01JrsmYv427/asKqfaCd1o=;
	b=WEl893k6Kb3x9aWtJpJHA/RR4sdyzxeH8ZpH4JAIX1/VAgST39lZSXxgY3FuiMYPBop6
	 RpPMUX2vGskGhdpgPyNJTUT08i9iR/sZOXZw+Z4qo3fml5ehIaFeDl3bYcA/JjGyNqxlQ
	 dSKq+R+ETK/+TnQS0Aw3RzB0XY146kfRYPTv3PIfm+/mDb9x84RLLswBPbKedLqaDUxRt
	 oMI1O34dz/icrKhWe6+9GZnpkHYqipNIO6AqpgSmusgPrHBnu7kC3Xkb9J6IZXvWGqJjU
	 5MFoZeJ0oUqekqU+I4mfI5uowaZ8kVzEEmEDZ/p230Vmuf77JUNjrElCxhDjC6I8JnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.87
Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazon11021087.outbound.protection.outlook.com [40.107.57.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35DF606A683;
	Mon, 28 Dec 2026 07:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35DF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WrdqK1tq1DXm/TNcKU9jQzIOL7BSjSNl+HaWoPvryikknNFaLMxWoNGUSW7SOYHguBQI91+0VyEXPdNO3/eG+Ey8c/TWuMT37X1rdYaWXwwzVJTm/Q6NlJvJqSO9OC9/6ctbEBPS/ooVCKLDUrtbMAkgaKZStW4ICl7d3yU9Mj/wCRRV8aymBxUeK4JngY4Dz7eSOkQAf09WWPaVXQRaBeHGHRFu3mbeJ2x+enzennvps+uYcrSpvvaa6PlbR+cmAdmVI0bHYCv8dDBJEorXxwSWAtbTESZAjOXH1tToekukcoOKr/GbIJZgvg4nmfIYA58Ps8LLn9sRQzmbpwtIjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=suLJ93j62JWtc07uE2/6S01JrsmYv427/asKqfaCd1o=;
 b=L+B3vnk98Qh8kblT+hG0EzanSEMlr45Zk0Nsym6ffv6+aLg1WO78JNCYTYmKm1RUfxMN1nw2EhW6lr+nicd3iyt7uZO6m3v2ZFQqD35jMZClaWWSuf4E5/5zkG+VPwAJsfMcD9YocReKMLG05uNy9bF9Fxff7pdLcShiTfF7WxY0c2gM+HHkzlujsbD+8ENsIkxdYhVBwh4C0BddO+fNBqoQSe6FyTVK3rvDI5tbIcuWpRIaEpottacdnYBgb3YYkBT3U3g7Mm55gtSLSBfqakGPPiceTGUexx6bWqnIiO3SD32iF8RbcO1GBvIug8AW5wYOO6XU/r5pqj4wEQMOqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
Received: from MAUP287MB4874.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:17f::5)
 by PN6P287MB4932.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:300::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:54:48 +0000
Received: from MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
 ([fe80::3851:7fee:ea1:3341]) by MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
 ([fe80::3851:7fee:ea1:3341%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:54:48 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: sakari.ailus@linux.intel.com,
	krzk+dt@kernel.org,
	tarang.raval@siliconsignals.io
Cc: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Bhavin Sharma <bhavin.sharma@siliconsignals.io>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>,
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
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] dt-bindings: media: i2c: Merge os05e10 into os05b10
Date: Mon, 28 Dec 2026 13:21:46 +0530
Message-Id: <20261228075155.26506-2-bhavin.sharma@siliconsignals.io>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228075155.26506-1-bhavin.sharma@siliconsignals.io>
References: <20261228075155.26506-1-bhavin.sharma@siliconsignals.io>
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
X-MS-Office365-Filtering-Correlation-Id: 3e7a9451-b3df-4d38-733a-08df64b7d893
X-LD-Processed: 7ec5089e-a433-4bd1-a638-82ee62e21d37,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|7416014|52116014|376014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022115727099003|261028144727099003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
 3QagTXno2v0/8FNiijDjrZsSYe2UFQ/JjyTWzu1rIBARWNlhvbdi3HSLqo9ZtNwar1tLGNTHNP1k/PtEixIOA8bi6qGNhAuHGkVxbN9vseICmAxbUEePPuPaOLF2PzTP06uj+nEw+rBBv0Y0Py7M37fW94VZDBSjIg0ByBBYLh4JDb3uZE80PXPBN3kd6Aq748bR18m7jk93+a9GfvdfMXapKbvRocPi+gKEeEX77F2VI0dhRba0lG0mCzilDnq3QAwlECJ1SKnKeSrtYXjbLXWDGyf/nTYrRvZSRfNgGvE15rkhK5/cYABfD37G2Bh2oLzJ0DmUrNeE9tD5BhsoOzZTR1Hl4qRU1CGXVL3pOjqq3hXQhCbtzWXPjOZwtEj6Ix0EYwlf4tpw9aAuQ9kJAlPllY34s6CfZImIDQwUFTQoxX59OeFKPPgeFWvQlo7k49o76dGrj2qJOUsqFDAFXggsh2wsYKmxYpC0gAQbc/8il8+pMmlu+FupJ8Vi/GkMSkeQ2ksXaj4sYO+M8BqJHDhzqCgiYIUbPLWPhByVxH0tg8VX6JkbxyUttZQnSh8UzfMsFkhNNAHyyg5o4IJD9mce8NW0fDe5DlYSiqS9X8GJbVCaWmqbz5Gtye2iQ/ev+dF2DXY3fpxkQfSKKEZBRyapzflzOwEdFTb3BJE8s18=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAUP287MB4874.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(7416014)(52116014)(376014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022115727099003)(261028144727099003)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?MijZcZp3sUL6w/zoSH9wpyIn4IghvrpyQmh0oS4Z8MYEgx/WvdqBY06ThclG?=
 =?us-ascii?Q?pcE5zAUpIdC1G+Ch+gPxhvVXAGH18nFLHzReH+vHl/cu6gyeA3TpzgiktBGK?=
 =?us-ascii?Q?1PGWU6HwhHTeuvJSOCd9wpFKhqt7MNcdwYm4a1x4oYwoOXfe9//ViASMzrWs?=
 =?us-ascii?Q?7/oTHbIi01oG8mZXFr6OsUoszshlh1fVQbPfzwgj3APJLVjI7qcpQf/c96dL?=
 =?us-ascii?Q?SZRUKBddEpRhoZvaw4YlXZB1UApl24vBWL/KF2Q4JpH1kS30zOBIlVymf9nY?=
 =?us-ascii?Q?9s4x332pvw6IUmvATDLU4SN8kyBd9fsVCmXuEaau34QJYHcBfWR6bIWRLCy2?=
 =?us-ascii?Q?E8ImmWKFeKAIfquye8oHy1PDY09qajqHbF0NM7SgBVbIItXedgkuChy0eYbu?=
 =?us-ascii?Q?N3c76Bk8/n1aQnBAH2L9GRRWD6y2/B5gZs3UD/x1pqeAspKTgqAwKLWLsqPA?=
 =?us-ascii?Q?foBp90VFkpS0Zzn/3xlTtKT3bg6jmrMOg3jLcnleR537pSYwB4gasgp3gvb1?=
 =?us-ascii?Q?NbBbbTTIID9oQ2fKsMrH9G+ncmYWZCLXECgdVR3wGg+o122ZVfBb+acnjSay?=
 =?us-ascii?Q?N/2qP++4hfABuAWfYKzcC1NitQhS7qdCzJmP0ZPO9bHTRlFGLlQoFtFKQX3o?=
 =?us-ascii?Q?zwXGooO5ILTasJ5pHwVDG6J4Hp358mvMwB5KnRt6J6sWGtirz3aTi6kn1CLd?=
 =?us-ascii?Q?uXwB2/DqcavFslF6LJD6bqZfpVPAJniW2LFrrdeZNjOPsc8Syc1J+9vuM+33?=
 =?us-ascii?Q?pEuqaMotJD6QkuhaAMu43omiMq6BLDS4bq5sMVBR0Hodus8I7SwsWAWNi7I6?=
 =?us-ascii?Q?ykb5YHtalkM+0y9m07MWc8rZz1LWGUfd3mMP2f2R8PBT784LMp8gX4ozNeAO?=
 =?us-ascii?Q?UvqgWM+2J7uK/hLkZuJmyPLwPHj0nisjWb6/7XaZUduNYvdDcWp7DfLot0Z5?=
 =?us-ascii?Q?W4PV935e+faoG/H3T2OpBLJPLkFX9riVe1Vgch15uP1DkbVztLcI6L4nAZtK?=
 =?us-ascii?Q?ziNgZ0xVNccMN1xvHG5gfrIXM69cwzOCUQ3JRTI9NEAEiNE7tOfCRFiracRE?=
 =?us-ascii?Q?5xtYBCYOnASyFJsFcToBcgPz8y9ZrlcqDWXwB2xANMhmnXG0UtgF0rbGVIn/?=
 =?us-ascii?Q?Itnf1u2v86GOH6kz+DGdvamofFY6Tr1rBuyB3UsEZaOshR9tSQdVz/G3N+w2?=
 =?us-ascii?Q?F2fHoj64hE8zxqjAZj92OpIzF8AQYC9p4jHb5cbxNgpYrQtL1swtpndCL3fP?=
 =?us-ascii?Q?eZKaSS6WOcNhCHE1EvNto4Opb8TUe/Mk4GES5aSoGlMxeUgQmio3Xfu9782Z?=
 =?us-ascii?Q?lUhe4rCZPp2SpMXHbI5GeZcRze3D/MXIVoFus5Wjzf8xEdrr/bCn284SWpNO?=
 =?us-ascii?Q?KiRB1LHBp7QA3JdcXZz8LaQYeN/tnnLV+kEd8hwn2HsiX5e95afZ410yU+gk?=
 =?us-ascii?Q?B9t9p4m1tjFJ9yZEby9vuGe8fEDnZ5cKFAbyPYB41+A3Z61kdD+4ZEbSvP46?=
 =?us-ascii?Q?Ed7O04euQp9FGh2RQxJwz1O1HCv/1VRTcsD5fhgDYXowS93VKuQvQdTeEztM?=
 =?us-ascii?Q?0FDRffXjQmg6QCIxYS/TfBxW1i13Db+mlRMezT7jEs6LVs6gYApwkEkKx9R8?=
 =?us-ascii?Q?K0ds8lwleVVyOo/FGMUHGjjUu8oEq44rG9wsMJfbYea5xjGDU7RlNn503j4o?=
 =?us-ascii?Q?BOmjC2mhsLixSFxu94ljDUX9v8JkIzZvw5u0SeN5CAoelk28NWxU++y5IvKY?=
 =?us-ascii?Q?/BrKzNjxzUiwCLcpWJOVsMH3340zE/g=3D?=
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e7a9451-b3df-4d38-733a-08df64b7d893
X-MS-Exchange-CrossTenant-AuthSource: MAUP287MB4874.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:54:48.5892
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7E/gmYoqrY/EzBFg5YMh4IEJVgUB92XzT5GV9tJwnoC5rbfo+g8FZqJyXCDQjpqMX5UBqvXsvefKOCYbumRYIuGzKE28FDWTiaQ1eb9xXUY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN6P287MB4932

From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>

The OS05E10 and OS05B10 need the same DT properties, so describe both
in the os05b10 schema instead of adding a new file.

The two sensors are not compatible with each other. They have different
register maps, so each keeps its own compatible string and neither is
listed as a fallback of the other.

Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
---
 .../bindings/media/i2c/ovti,os05b10.yaml        | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
index b76771d81851..482c88aa78f4 100644
--- a/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
@@ -4,19 +4,26 @@
 $id: http://devicetree.org/schemas/media/i2c/ovti,os05b10.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#

-title: OmniVision OS05B10 Image Sensor
+title: OmniVision OS05B10 and OS05E10 Image Sensors

 maintainers:
   - Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>

 description:
-  The OmniVision OS05B10 is a 5MP (2592x1944) color CMOS image sensor controlled
-  through an I2C-compatible SCCB bus. it outputs RAW10/RAW12 format and uses a
-  1/2.78" optical format.
+  The OmniVision OS05B10 and OS05E10 are 5MP (2592x1944) color CMOS image
+  sensors controlled through an I2C-compatible SCCB bus. They output
+  RAW10/RAW12 format and use a 1/2.78" optical format.The OS05E10 uses
+  I2C address 0x3C or 0x3D, depending on the SID pin state.
+
+  The two sensors have different register settings, but have the same DT
+  properties, so they are not compatible with each other and each has its
+  own compatible string.

 properties:
   compatible:
-    const: ovti,os05b10
+    enum:
+      - ovti,os05b10
+      - ovti,os05e10

   reg:
     maxItems: 1
--
2.34.1

