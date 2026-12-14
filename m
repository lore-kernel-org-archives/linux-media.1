Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245473;
	b=2+rYCFuQJHQtLCIkE5XLMPGkG7XEpcUweCpo21rXregsPPKk0X/PIG4Q0CYYiu/LI3We
	 y+iov2e3y3fK4kPjelneWMbwz3nYfZAamDZjuX2rjqwCuSbgJKV5eYOa5KJR2I9HvK5kx
	 x32wqi5lX2doBYD1VJAC3ttjknbp6Ue2tgkYgiotjYh2PKfyfWyZRfPOwYQ07RSKFf/Fb
	 +UptK8YNg6/MZPm3lcv9AxRKLhDkRotugAjrWy0MBqpP8woOrfWHgKuNVjOM52gx/sf88
	 NeH38yl5UkXFoJXSj/z8lI8MpgfXeCzyQZCvpH2CeNYKw4ycNPiLR6ckYLGKc+4Z0EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245473;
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
	bh=NKaK1MnG6U3XOr98XlypafBS4G7HhZvnr6Qj7qbV260=;
	b=nIn2HBBDWReW++rC7y4ua8QCYjjt8dQ/7l/nqiJI7jCgpAJHaN+Ud8PqQ+QxmJ3OAhr+
	 My9fUJwXdjTxONll5mgrnVSWp3ss4LJ80cl7hEX7kPpGPq1W2m1JXSKyMD8bungp/JLx1
	 fZcpTCPewdiIxv/yzYtSS3BY7Bop83Zoz3PLsQR2eJXe4M3VNqZztrLyBREjKqejrRb75
	 qHPRkYneqmhCZK9DQytQNxaANq/He9IuW/csJgNWKZkxye87YA8VKIcH+GSqi8/7tzt1q
	 hjfLnpMegsUhlOCtx+TFj2cBUGfGBf9pZjve8uo05w97xE3XqHSuAg+pH6oNwa8N5Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siliconsignals.io;
	spf=pass smtp.mailfrom=siliconsignals.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.123
Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazon11021123.outbound.protection.outlook.com [40.107.57.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86AE606A33C;
	Mon, 14 Dec 2026 10:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86AE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=siliconsignals.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siliconsignals.io
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JqLLnXQJzIb3/Lkb0X8UILBMRXcBK8Y7lnFqnoi5aNks6XbvDdHZZftIL+GvQxnJkSJu+Q7xofXgZLuO+yC8Ckj3tAMPKTEvZuteAp0+icYCfh3PMZ+Dn/uP10GhlOp1uMqqyZhOs6W5n4auy2G8fM4qryyNRBL1QJeg7dZIXGDSyushxboAulEUzj5UVtASxwKZFoSDHBlOFbeY/xl57l0P6Sk1xxeNJzAfr4ATRaIkwd4igrQicNAXYm6jMYmfrewPx4FSiMSO4OqbLbxbmqIYkuVHa6l3iigvfzRfbuY+jxJhDVRYh1kBwRIDOJbV64ExBplQwDdXN2onV1RoHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NKaK1MnG6U3XOr98XlypafBS4G7HhZvnr6Qj7qbV260=;
 b=UImW7ZBoH7mxJVd6oyz11UyKt5pNBoRhc9rZk+2K+Ymcyd5BITx8XJVYCPL60JyE8PX4umdOURiZMuGE87I6s7qVUJNYlCLIG6SfjekEUdZkXV0E9oDZEAUYTez7udkGDWtMjXbDsRUfZnVl8Ju1rcWYhToPHMtX6lfZpf7EmYCO4ro/56czcEUgvuezz6r2SbmPSHAgKzrAbmujpynP3dWluzedkMcwqm/8PHTT5EeksNyjE4NODS+RfJ9ev4myz17FOFsbgwRJGtzblgdjdAcJDTzj0x9PGWSIB/HwILgeSQNjZaOq8/WkfAFa0TBl6qfVhuS1Qs8L9Ap4RMvYTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siliconsignals.io; dmarc=pass action=none
 header.from=siliconsignals.io; dkim=pass header.d=siliconsignals.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siliconsignals.io;
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:320::14)
 by PN2PPF30462386E.INDP287.PROD.OUTLOOK.COM (2603:1096:c04:1::10e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 10:51:06 +0000
Received: from PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3]) by PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
 ([fe80::13c8:b6b8:e4e6:ddf3%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:51:06 +0000
From: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
To: sakari.ailus@linux.intel.com
Cc: tarang.raval@siliconsignals.io,
	krzk+dt@kernel.org,
	Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Bhavin Sharma <bhavin.sharma@siliconsignals.io>,
	Himanshu Bhavani <himanshu.bhavani@siliconsignals.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Cosmin Tanislav <demonsingur@gmail.com>,
	Kate Hsuan <hpa@redhat.com>,
	Hermes Wu <Hermes.wu@ite.com.tw>,
	Walter Werner Schneider <contact@schnwalter.eu>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Miguel Vadillo <miguel.vadillo@intel.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: media: i2c: Merge os05e10 into os05b10 bindings
Date: Mon, 14 Dec 2026 16:20:08 +0530
Message-Id: <20261214105015.77205-2-bhavin.sharma@siliconsignals.io>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
References: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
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
X-MS-Office365-Filtering-Correlation-Id: d35392c7-e77f-41ec-d7d5-08df59d0278b
X-LD-Processed: 7ec5089e-a433-4bd1-a638-82ee62e21d37,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|52116014|18002099003|22082099003|38350700014|10067099003|261022115727099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
 bGFpLBcM/GfqSOhQpAc8yPqbXtO5bWyoSIGBFzO7xnPhqUgdADHOOcV3/kGXX4J/dxza7sRJ+uHDl9jkMKOG/SlBgJUR01aPb9BrMEx18fGE9+Brp8zriyCEw2RgSYFWcn6wWWaByD94sk6Azy8CuggxjKJqZqRqB4HpeWjq200HtZ4grK/2PLXamKLkeEK+2MXREHIiSnEHYiso4Ke6hyotr9GxujOr2KZMfqgCQ6m8bK3EOaVC3BucbfKzAQLbeny3HcBKo9y3dhiq6PlxxXy1vMkS2UFqijHJ1Dmn2AEwblZljuxR6oubMm4Vid+q9K+NvXzH2uhK8cxt/1Oo4k1Ofln+yDaFKdeErp3SiDmr0kDUnck3IBKZ4ngyWR5FVAN2ME3sz8zslGYc2NW9ffL7EYPBvsBjWuOAaqVrRRQ2xKzLq3rx4ytJgOjxoSOxCvwE/ArMO5ek9DAUF32N1INyivwbpWfOPJZoK6NN4XK+azbUqQhek/hEdk8e5PPGgsj98cZ+73SojVHyZ00QN9VRd4k5lmJ4LpkZbXN8NSyscYY0tPop982UjD1bl5qj8Lz2xWjMqLCz65AWBbGtrh2UZEHRJaTO4hV6W0Wo4IqRdepYiYQnEnu7n6ToL+3SR8sTShtnEc3XfoMDVZYidG5lkoaPh6+ynF8Dt67hvDk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PNWP287MB5428.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261022115727099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?zDQWoTSj0rk0ygvtCFEtiXxtI/1z/WWhsOikGohxHT/5gvIm3pCOTUTErvnd?=
 =?us-ascii?Q?V9W2pBqp7NmP68Ln2/X7dshRdRuETNMPNY+Rfax/lYPM50X9OMctwEUk1DS6?=
 =?us-ascii?Q?e8v1cQQOBnuoOIpLD5ZxzuTo+MDop3Lhw54ExwUTqpZRpKtjXDYtkBRMq4Pu?=
 =?us-ascii?Q?71AWhkpDCakH1ezvu/lXbDAbYvZ39kwK2ATP8jE7evuNvLgBIeM1aT7isvvM?=
 =?us-ascii?Q?d/Sa+9c8J6PNqJgzt1sqy6KGEX6vLrpnYBPY0netnEc4JZmdD4J8V9VBPMnD?=
 =?us-ascii?Q?ufrYCjzaUW2FDAqirMAzOzbHu1jG+3g9cPAe98fsvfxhhZshBPDd1Z6iloI8?=
 =?us-ascii?Q?WUX/f0QvAYhHRMIjC0osYJ+OT2DwVmRJktv8RYOiKNY+DmoYq4TirxbWTI0h?=
 =?us-ascii?Q?nznBN6mEF6tdvzsV6mFuFQCBytslKETIsqftUCfHU4Vh1BDMXlc3BBk7e6vJ?=
 =?us-ascii?Q?cpUra2PayeNjZf8PiG01kvx3OLujzYIRal8hZvBxXsVkacpb/HO/u2sREPZd?=
 =?us-ascii?Q?zdD1O6TkHncUsvTyGMTcE68uzEzlZGxZg6I1ERnLrejXEOMpv8qcsE2M45Ff?=
 =?us-ascii?Q?ZXArpzsO3aTu8WpUPfNzEG6rP1rvKPQBfxgysTyow5zJjVRXSPg5PAzsxJnt?=
 =?us-ascii?Q?oXB6c6pZGD3u6tFcdm2eaoPBz6hd8D6jC6iyNa6eMeMHrpSxZ3DHiop4SDgj?=
 =?us-ascii?Q?M9nsYq8WfHIFqqT36k2VJ53E/Ku1wDd85199gaLbwhN68Tn7ONOHc1KS/mC8?=
 =?us-ascii?Q?Bxx0g03kodczCb7vrFXBJlMGF/rbEUinsMQbpXwROSTwHCWdjLZD0efvD8bA?=
 =?us-ascii?Q?ne1tvpIdtInIb2kVz+qTc+EczOhjFAmLHHHKiIMB5mt6B7ovJ/YVC114alsW?=
 =?us-ascii?Q?S5Nz7007SrVVd2LRxUxGuYf+HnRXjmfJnLw6HxO2B264E920LX1I/fsFdomw?=
 =?us-ascii?Q?5SLiqPKYJQ0LEDzk0+McqLARWokgbbcDx1W8JWi3k7kEok/Cy3dmLSaMmhjE?=
 =?us-ascii?Q?ALGC1GBub6/ew0yfqgnVKhMgHpC0xMrsW8QVLqyBQHfNNVZKNGnfugNMVaJi?=
 =?us-ascii?Q?M/ORzH9WN8greF5O1S3DsW0qUr7EDt4GRGoRWZAOsvo8OqQirlFRhHjhWogZ?=
 =?us-ascii?Q?ZIcIO96BLJFmNNMkdOsBm342OFn5RXa8LRX7fs9d4+S5x+X3dS9mt242xuoy?=
 =?us-ascii?Q?3DYss920MnN4j4JKQYpK5gqHH+xMNW/zrrz7MV+5ZYphl+TLw1o8Asten03Q?=
 =?us-ascii?Q?wfZrEKpf2z+ckd/do+VjiZvTnQi5Fb1K8fhTwo+zRJP3NOGV3zIMLW7rSZ3q?=
 =?us-ascii?Q?8UrMFWnPcyKRlwC8s+X6R/rhqVlTJVAUKX1fkfXiE/Fi51Ae0DXchfZC0ZLg?=
 =?us-ascii?Q?Dj6BWT9iwdX3RIgVLax99GDJZetiW6jDVvSpaTNrsPrSpEWpoSyydGaZMnGn?=
 =?us-ascii?Q?f6pVhvXJDI9yvd2mf8CuCjTM0c10icGjnEcltG5DaHsS3XNnZBZoURDsc55v?=
 =?us-ascii?Q?XBWSb1FPCtEfqHkJsQYPrU02Hi0wJ+wOEFXe19pIDg/h5G5RJf3kOgsEbEwg?=
 =?us-ascii?Q?CvibGPL1nH2WsmWf+QW2M6GlaCi4xzk2xfVW5dhFd9A5ewaFLA07uVJgM2vv?=
 =?us-ascii?Q?w0EL8Iod8antm+eKG/pUtWxVJS7Stt1EYp/KEQn7NhaMa4t7tR6LfXibkK9V?=
 =?us-ascii?Q?3YTbv8iGLMXULYtB7MJwyrELBeFJ77/7n1hDUEkM/DCXAbHSzTPtjQ1rKoiH?=
 =?us-ascii?Q?pUcTFf1+pr9aElC7LMG/454YRuJDRsA=3D?=
X-OriginatorOrg: siliconsignals.io
X-MS-Exchange-CrossTenant-Network-Message-Id: d35392c7-e77f-41ec-d7d5-08df59d0278b
X-MS-Exchange-CrossTenant-AuthSource: PNWP287MB5428.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:51:06.3128
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7ec5089e-a433-4bd1-a638-82ee62e21d37
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PN6gxXo7Yhpa4AG/udlavXDJvyFRq1iKRrPa99k6nTw0+KCOKqYzhULFbBr5vEKOhtlHBZKU+nmaMsJNyggDRmB6zyyIv6z/60vY0a4UcPo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2PPF30462386E

From: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>

OS05E10 and OS05B10 share the same Device Tree binding
requirements and property structure.

Signed-off-by: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>
Signed-off-by: Bhavin Sharma <bhavin.sharma@siliconsignals.io>
---
 .../devicetree/bindings/media/i2c/ovti,os05b10.yaml | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
index b76771d81851..ed3d6f652d0c 100644
--- a/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yaml
@@ -4,19 +4,22 @@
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

