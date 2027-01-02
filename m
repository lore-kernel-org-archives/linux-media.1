Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798902413;
	b=dqgUuIuJEGk5oVOD5fRtKWfgX5eWbUf1yO7qG0Jgfy18VcktJg4nnXD+yucLMyJJafn+
	 1+wFLVQBsBWJPSoaBSidDAssgL5eWFyDeYGDbTCk9Ac/bUiBk1wk26jQXgi+n+AfTJujK
	 niH140VI7Q3RmVa+KFUgeDf2Ze4rB39X8aWBovVQoRpmJisQt3XB+FrO/TOhDZdYocxgO
	 yCDgbnog1DJOAmt5q102McrxGZrJzcKwofZ9T0uojCSwky2evy5si81zLtE6x/S6lbQKQ
	 cOy1G5rUHIyTU47rf5K+eLj+QqYcQxR9OzqjfdmiLOF8axVwD6nWQo1LPjWHl+SVFdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902413;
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
	bh=8P8+atDzmhnEd9W+jg3ldcXks/P9qG2/w+x0Ct0jy20=;
	b=DIkVVRIhucCODT8gaX3bV2YI0eOHnxI+tnLYD3qvHaIegq2Nhl5IlkLT5mYTJojxdGrc
	 A7m+Zo3h1BRMRcRHTebcOlEyjHeknqjsjDXfCxw6zU0F5zqSyaSs7wYjC7K/2tretwVcz
	 +GBoROUpMIkidrQd5XsxGRIm9dfhDKfLxCM7zOXwKAXH7V1APVFA8ndfjUIUVfcoF+cRC
	 u3/949okCfHSmCrjSIykrWGCpWNJgh2Oj2V3VD49x0KqXlFfd5BaJzOOvCnrpaoR7l4do
	 sQhi9B+4o2m0K59XgO9Is74WcPvH8p+OrfiD6KajZJV9cRikm474UYqyK0h5+Ig0PQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=crsjwiaK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.1
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010001.outbound.protection.outlook.com [52.103.32.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2E5606A683;
	Sat,  2 Jan 2027 15:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=crsjwiaK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XGqX05tpf3hei/BIA5EtZgMUmKJz9cDaQMWfnMFm71AYlqxJ85lr3feRJ5WZm9QDuJkQyjad1BbbYPAFKqrLVWcmL5rTvLa8kNHAFJp/t4f2dbNtqPsKjJBpgBAy2PxC8Lmk1VI27cGerwR+uh7/8X39VkMcSBFhJbmEQIRE4KxOku11jamz1GGktm/ZF0Eehtfaii9H62cyWBJptTh1JM46KViYmizm3cj+OVaiAbpH/M9Wbj8Oumm0Agb0u4280VXYbUuwMoju4uuFi/cJcFS2+OciGApyg8DGIsywRJ8QqxS6tvfueOTVOWNhPqk2d8X/dhAoh8aBV2L7mXW3EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8P8+atDzmhnEd9W+jg3ldcXks/P9qG2/w+x0Ct0jy20=;
 b=GD5aYvBAQSpsBTU+JiCIKJKYy+/umAudyuFw473gc+wpotyRzWD7fpGjxfpnpEbKPzenHnRbWdTP6edFV8mX4gMUVGtkQ3Ss3F3Z0/M49E3ILSaUYIy/LUulwGU2IM1jXlHaDLAUPHeB9U5i6eaiP7WDP96CEQ21BTYAJeQ642u+BnvgVNPUvMMZRroN1G2RKTJj8PyQxKyfLxN9PSN4YsBTDSJf3ind3L62Npc8ZREzJUFTNJqscjezO3xa6V0YbMnD2A3n+TTjekKuuPC2fIqrfQOHzt5DjzWt13PlzW8YBVUWjC3YZ3Fr7i6s6BvYHfoyGYSydYnBPW9gUcQNkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8P8+atDzmhnEd9W+jg3ldcXks/P9qG2/w+x0Ct0jy20=;
 b=crsjwiaKuE13/B1AneCWFcpgHhhYANkUVlMK2+QHCaDtmPhG+v87/TOvyuQeySEw5CaGiJyrNCZfgBUiwIhomIV9+F05R5VyUwG4+u2/Ke0iCKL7nVETMWPD/Vf7OGwkhTEjxOS4cRcfWhZJLCglIp03Gydx+kiy5kXAlDsHtuA+J66IWsJrAzm2/fKn54tU7B/HDXNNysb64cPBft56f+vGtKwsbJW9abzkeYkiVVC/BougDn72PH8nzrtknrwKYsoKnT+6wEknjgbysEgSWrAfdgmfJJctEjueWaEEaJsUdX5NWu7vwsdXfx5U04KMceWQrqZYkULJwnoAV/4kVg==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by DB8P192MB0567.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 15:06:48 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 15:06:48 +0000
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
Subject: [PATCH v4 2/3] media: v4l2-cci: Add CCI_REG_NO_AUTO_ADDR_INC and CCI_REG2X8()
Date: Sat,  2 Jan 2027 18:06:28 +0300
Message-ID:
 <PA1P192MB3260267AAF652ACE14BC3EECB72DA@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102150629.58343-1-kkituyi@hotmail.com>
References: <4c44ef5f-28da-4659-af61-fdbf8ac64386@oss.qualcomm.com>
 <20270102150629.58343-1-kkituyi@hotmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0054.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:cc::17)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20270102150629.58343-2-kkituyi@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|DB8P192MB0567:EE_
X-MS-PublicTrafficType: Email
client-request-id: 39bc8636-4e76-4ba3-9e01-b25d6aa7dd0d
request-id: 385f8b26-2042-4e75-2ab8-08df68e2060b
X-MS-Office365-Filtering-Correlation-Id: 385f8b26-2042-4e75-2ab8-08df68e2060b
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|260925184616899003|51005399006|24021099003|25010399006|25031999004|15080799012|23021999003|5072599009|41001999006|261223233016899003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?4VaNqS2vFwz4cdNvh/2bZbrgScISWHmuwAk6dcqJByDFXXowgqChyBbKa4Ry?=
 =?us-ascii?Q?5+XEUO/5eG04aIP+8IKGwyFdXgE8x9gGgA9jRj5rN05AukeY5rWMMFXufQU2?=
 =?us-ascii?Q?W7ITkN7tKHAeQguSzKSnRtFqheno0+nhg7JiHugANxvzgJa/99Pp59CiIqAO?=
 =?us-ascii?Q?DDTIm/1uMsSM4eqcpiu31W2jG6X8EFhd/u+56se7/wDa5jnYvR0NgZFeYoSn?=
 =?us-ascii?Q?uW9xaTojfDjUchYSwqX8l/fngKxBMRm3DadkY+MDHXl1nZ2rotWRCjLy+OK7?=
 =?us-ascii?Q?XFEufJ6agoApL/D0IYHvrM63BnGLgblJSmbtte8rxjozCtPawsI2AS3+c7dJ?=
 =?us-ascii?Q?ramTZG9tOG7Wq3Xvd79nb2y30Icg1JnwzeoeyY/0L0yhpC7hGQ+tXTh71QEc?=
 =?us-ascii?Q?v70GiPViu2EcM+pcZKiutCdkWo7kC6HgcxLRQLbrI423G5rUcm3hFXEStSHh?=
 =?us-ascii?Q?3sD3dG3HYqKonT5lOpPwi9+qc+i/PmkvbVE3851X2kxDWywlVL2hjCUSl/1E?=
 =?us-ascii?Q?zZm7wGklA5VHmziMo9v3h1BO7yHQ7Xx75kUZtwha7LDQJ69a8KKbqVNrU+r0?=
 =?us-ascii?Q?p+PLlXEEOdxBwU9SUOFXT4Y2ydgPEsi8t5o1jeu5E3z3MihjtHj47uvuQZOr?=
 =?us-ascii?Q?vh/cpwfMdGL6h2JxCASLpkp5utJFD5qbzli9Jfc04NAb/iE9P+aetmsLcfgp?=
 =?us-ascii?Q?cewLZiRziHyEc8qcQgOPz4RyTd386wID5tftpPCEwoIhl2eO0hyOP8ead04X?=
 =?us-ascii?Q?FXnnlysiF7hi6Tj3sEj9nIXv8dcNP+KPEujkFh/jd8DqHx2AUBeXLw2fDsRT?=
 =?us-ascii?Q?q1HGpG79VTA2ACQ5xk1KPcMfTSj07DNUcrwfUIJAA1t9wJML1Z73RhDr9O9g?=
 =?us-ascii?Q?/K5IUDIL6lP2iD+OB7+vqkY13aTq6oB2+bh7KYZahgA8N4sv28uhdp8Bf7mr?=
 =?us-ascii?Q?TcZz9Hav49Ef+ov0P2IKS8B2yzW2qvPcu7zx6LHB8gpRNNSERM6sUoxLETQ5?=
 =?us-ascii?Q?3kRBmkJqpyaaYd68e1pblBpgVg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nA1JQfIGKqNL0SOIeeLJ4dVyydK8GIhY+qDbGaurPYY07XJ3C8zmvoMANAT5?=
 =?us-ascii?Q?HDNUnnCXnr6Bo28qhDVZv5ZJpN7hjuxJSpkwRaMaHfpM1kjs9il0y1KW9Pzx?=
 =?us-ascii?Q?wOEpntDZ/BKZUb3S/jx3WiIt7uhBU1LGmORRnrZ2NdUXrck2wNArzzRRmmCa?=
 =?us-ascii?Q?KdRr+ch6SQ3VPas1LHL85oH9vFtAz+5u1WaEYpyzD2PU59iGpjE1nh0Pdcdo?=
 =?us-ascii?Q?1f3yhcBT5Tpa7J2SDYmlX+Ie206P5tJySyE8EN/HH+foj21Vy1kjtUDpHhAo?=
 =?us-ascii?Q?EpCdTHFefcRAicRl4rJ5nIrl8ZiuiFFwMJF4P7peGX00tihGZW5ndXea791o?=
 =?us-ascii?Q?natmC6w3ZoJ+Q7B1J8pCAwywrWBimnwmD4CDIaogGLZMmQRwq1kz+u6/0vs/?=
 =?us-ascii?Q?nzwolI/8YJcBqo1jBifTNWi84u1QAORYy/FIb//X2IKK3qUGPfd0HJ15E6uU?=
 =?us-ascii?Q?1zw9tzGZyEMxRIPAXXdJUmZKHw7JB44jJyxnBWrIoJ6p0UzBcW56zU8Yo0yf?=
 =?us-ascii?Q?lSpDTwttTxESUVuQeXs7gjrXRMcKpNv09bDen45B8ZQm8ARvdDrjGLWZFyKR?=
 =?us-ascii?Q?fXLD6VpXJRrR/gQEX1qLomYxBoY2lUNokC6q15qY1C0UwdgwmMMb6puMznsv?=
 =?us-ascii?Q?Pkmay/ca06+sWoeeGtHVHkfsmZzC40vyozZnncp79pLCV/4ehnbv0y2OaAeT?=
 =?us-ascii?Q?Ft/vJkhUl4o3GvSbElR5s/+3Q2WRyQqliF4N+oaXfkwNaAkyX8NjUN5c4DoK?=
 =?us-ascii?Q?myErM2OdEctgjmMaU3UeD6CxLYBpPemf4+2ajgq+Yd1SDruZByxz4Dw8vQG7?=
 =?us-ascii?Q?mUUIq9FYGOIJBCNjYXREzKF0KyeQWaFv8d05Fvl07KYopOpLRKJoXj3D+IQg?=
 =?us-ascii?Q?cexfRYIb4dt/kGLIXgAo5knUXPMFj2sI9lZo2MAQCEMIamz7DF/HE1PsLiwK?=
 =?us-ascii?Q?MQhYo8VZ1zA1VEd5VFJE1F4iYTMz8b7QjWl/GWP2WE2/cnAKmVMa6D4ZEDnD?=
 =?us-ascii?Q?ySIg7+qryvec/i19kB/lJJraKyRyWNd38WVoWzZWOiUo9C1Hhr7wdFyz9C6q?=
 =?us-ascii?Q?tNhihDORlSvy6mZanQvEgZd3fgL72Lr1LD5mNbLEtJKO3OFDqiZJcU/2JfBJ?=
 =?us-ascii?Q?MHdEfvG3QxHRobzXL79zISGE7nBQsGuwTVmXH3Ozlc51e05J4v91aNja6z+i?=
 =?us-ascii?Q?pPOMyZWbq8byQgCjdvPYPLO1djezei3uNjXT2Y4stjwBYGPMSKDK6pJzCIQn?=
 =?us-ascii?Q?urOm2dJpmrZtbHV6AcTBHyzam+3WZ+J33M1srWtuldvjmSGjOexdSEdKnUUq?=
 =?us-ascii?Q?L8EVJevS1v4nNjbcGozZvpoNyC5c9qdp4NVENc3QzRrYFRQH8pg4roWiCRBY?=
 =?us-ascii?Q?uwPS/mHkZLJKFVifvMQN2hwjaZhV?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 385f8b26-2042-4e75-2ab8-08df68e2060b
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 15:06:48.6117
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P192MB0567

Add CCI_REG_NO_AUTO_ADDR_INC and CCI_REG2X8(x) for sensors whose
multi-byte registers do not support I2C auto-incrementing reads/writes
and must be accessed as separate 8-bit register operations.

Suggested-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/media/v4l2-core/v4l2-cci.c | 24 ++++++++++++++++++++----
 include/media/v4l2-cci.h           |  4 ++++
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-cci.c b/drivers/media/v4l2-core/v4l2-cci.c
index 1111111..2222222 100644
--- a/drivers/media/v4l2-core/v4l2-cci.c
+++ b/drivers/media/v4l2-core/v4l2-cci.c
@@ -18,8 +18,8 @@
 
 int cci_read(struct regmap *map, u32 reg, u64 *val, int *err)
 {
-	bool little_endian;
-	unsigned int len;
+	bool little_endian, no_auto_inc;
+	unsigned int i, len;
 	u8 buf[8];
 	int ret;
 
@@ -36,10 +36,19 @@
 		return *err;
 
 	little_endian = reg & CCI_REG_LE;
+	no_auto_inc = reg & CCI_REG_NO_AUTO_ADDR_INC;
 	len = CCI_REG_WIDTH_BYTES(reg);
 	reg = CCI_REG_ADDR(reg);
 
-	ret = regmap_bulk_read(map, reg, buf, len);
+	if (no_auto_inc) {
+		for (i = 0; i < len; i++) {
+			ret = regmap_bulk_read(map, reg + i, &buf[i], 1);
+			if (ret)
+				break;
+		}
+	} else {
+		ret = regmap_bulk_read(map, reg, buf, len);
+	}
 	if (ret) {
 		dev_err(regmap_get_device(map), "Error reading reg 0x%04x: %d\n",
 			reg, ret);
@@ -91,8 +100,8 @@
 
 int cci_write(struct regmap *map, u32 reg, u64 val, int *err)
 {
-	bool little_endian;
-	unsigned int len;
+	bool little_endian, no_auto_inc;
+	unsigned int i, len;
 	u8 buf[8];
 	int ret;
 
@@ -100,6 +109,7 @@
 		return *err;
 
 	little_endian = reg & CCI_REG_LE;
+	no_auto_inc = reg & CCI_REG_NO_AUTO_ADDR_INC;
 	len = CCI_REG_WIDTH_BYTES(reg);
 	reg = CCI_REG_ADDR(reg);
 
@@ -138,7 +148,15 @@
 		goto out;
 	}
 
-	ret = regmap_bulk_write(map, reg, buf, len);
+	if (no_auto_inc) {
+		for (i = 0; i < len; i++) {
+			ret = regmap_bulk_write(map, reg + i, &buf[i], 1);
+			if (ret)
+				break;
+		}
+	} else {
+		ret = regmap_bulk_write(map, reg, buf, len);
+	}
 	if (ret)
 		dev_err(regmap_get_device(map), "Error writing reg 0x%04x: %d\n",
 			reg, ret);
diff --git a/include/media/v4l2-cci.h b/include/media/v4l2-cci.h
index 1111111..2222222 100644
--- a/include/media/v4l2-cci.h
+++ b/include/media/v4l2-cci.h
@@ -47,6 +47,7 @@
 
 /* Flag to indicate a delay rather than a reg-write in a cci_reg_sequence */
 #define CCI_REG_DELAY			BIT(21)
+#define CCI_REG_NO_AUTO_ADDR_INC	BIT(22)
 
 /* Indicates a delay rather than a reg-write in a cci_reg_sequence */
 #define CCI_DELAY_US(us)		(CCI_REG_DELAY | (us))
@@ -61,6 +62,9 @@
 #define CCI_REG32_LE(x)			(CCI_REG_LE | (4U << CCI_REG_WIDTH_SHIFT) | (x))
 #define CCI_REG64_LE(x)			(CCI_REG_LE | (8U << CCI_REG_WIDTH_SHIFT) | (x))
 
+/* 16-bit value in 2 separate 8-bit register accesses */
+#define CCI_REG2X8(x)			(CCI_REG_NO_AUTO_ADDR_INC | (2U << CCI_REG_WIDTH_SHIFT) | (x))
+
 /**
  * cci_read() - Read a value from a single CCI register
  *
-- 
2.56.1
