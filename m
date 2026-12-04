Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391845;
	b=zVIoWGT0UCHcPrg/EDpEsZUmerYYNw9RGAd8ktO1FK7HXYAyWGf1PVx5Ce03U/03Eglu
	 L6VsxLm1qijJiovJF7/C1UHb6zSrzCY212KyLP5IiRToVFofv/gQKE5uP/FZN1WR5IVeI
	 c1yX7riiHkEm76jAE2+UwcQFW2sV4ImMIxuYdcikLrL7QGZZqFLt4Q2F1fQUtr1yqiUV4
	 Gt0PVeRKxYOdoFAVwdmf7rThC2E4FT6+EzE3e46buUqC3/ixl/J5T5Oyj4nucIV+F5oSy
	 H5lvDUM/arvNU/xwcmCzYuT9awBKypnzKGKQokX6FC/kfpC3YRoZIG6TVKrit4x1tNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391845;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GGkGpjhIrZHv5Nt/XENG6+w2JPUtMMnllgDWxg8gFbI=;
	b=Vbjkf3TAvMNPne1qNakIEE6OC5b8GOvPgNDOzB2OgsrwGsJC89SUL3k+nIo914PphHKr
	 ahl4fzcD1uTwVt+606nFysjL+2a6cD4mbNp+wHPZPVwVU2OnMH9GAs5UMgIVYTBXPr/mk
	 HdVaoRppp4T41SVjiOGFFmWyaV2qs5z9VVOsYQFqcAc7WASIhMTOGUIm6wDdZqpph7vNs
	 xvr+RmPevbW6ft/EQGJXc6ec9b4yfKw0qYIuCf0FS86oLys2VC+/sI5ie+Kl/iXGEZkpN
	 S8ok8l3KR/p0QxdjwUqZcqsAwIznpZToI5R33v0TLoJyWUlW2XUb/r9KzdtZJBD4S9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fMQ4Rymz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.50
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013050.outbound.protection.outlook.com [52.101.72.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A9D606A691;
	Fri,  4 Dec 2026 13:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A9D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fMQ4Rymz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UprNUw0Yq1nXLrjPSnt07tVT4qjaCwoFXCDg2xG5E3NTXivkmEvbWATqlQHaK4bhMFbeKphTPkKpc5OHv7tKnemySLx5SLlZjKEfyPYYs/Nt2cGStxlKdU1L6qDsYbfCxf55/6SZsXRbMWIuM/eujgmIGTwSpBIWJVR48vculs4cjwNW/Z7scK2+RW+zn2GlQ1QoWpzexfnd/eYTv3UU+TDGt5ahjz+urk6mc0wp7ZqHAzw5Uu0wcsIWbio3NUz+8QUhR4Qdki7WQ5yCoQtk9JQezrhXxOZmc61Kmj5d1ttpHSXo0z4k+b6B4kMf2c9BY2RuVMjH6kFW1jT4oIhjqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GGkGpjhIrZHv5Nt/XENG6+w2JPUtMMnllgDWxg8gFbI=;
 b=s81/fu9oPRa/13QiOUMBPfl9TCW64668O++aysmRiiaSmcGApRPZOkeT/7SJxSKqFVyk12LpNdbBgb0Km9CtcisINEvatSXVw8tNOf8zTYEjvaowm+6LNu0iChppIa0rnVoNCDItS83J80OYnVZ1a4f6QFTpeidIHUDRhKqgfbQrrEEX4S5QRl2/zfShL3dZN8/4pTiY6/NM/z+Dhw8DrKskitmXlVO2molOLhM0fpezzON0wZmQVD8wHfjrt1fm/wEWzj2x5fJ8Z060TFcZaf3yQ8MSvh4NublP3gRSPqEMZDwcQ3I3dP7kW3PgwHskUan0TRegLilY5uDXIVR7bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GGkGpjhIrZHv5Nt/XENG6+w2JPUtMMnllgDWxg8gFbI=;
 b=fMQ4RymzaCk0naMkKvUE8CGSbPH/jjCL1a7uQR8LJm5jYIihhw7nQh9BNbuQKknjaz04b83pHyleBYxaudnzpQpmPMvLMqCH0/bZBNFIXw+V1HL3VgwtVG+wSzSw6qmhekg9shfJDDIPy6SNbY7rRtmdgTr0fBFtVqVdsffCO8sthN5SjBXwEpWWVTy74GG8J0/1ZvY/fhTGih40clN/fnOAnVW1kRhOEBGU8py00RKizFCw/JmVxXZW4a0UE7HAaX+AqcsZkQcNKgIGx01rwgoC06UNhjWkbr9Zeeg6NeJhCJ+CQOp2zveHlg17GaeP7yl7ZvXBNozNc8Cr7pJavQ==
Received: from PR1P264CA0142.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::14)
 by GV1PR10MB9157.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1d7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:44:00 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:346:cafe::89) by PR1P264CA0142.outlook.office365.com
 (2603:10a6:102:346::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:00 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:04 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:56 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:52 +0100
Subject: [PATCH v2 10/11] media: stm32: dcmipp: isp: add 2 pads to be
 connected to isp-params & stats
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-10-73b25e8961d7@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|GV1PR10MB9157:EE_
X-MS-Office365-Filtering-Correlation-Id: ae8ddb21-e474-4eb5-cf04-08df520ca6e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|11063799006|22082099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|18002099003|261009221727099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	204rnJVb8ui33XA4srwNrhyyfpMh6cyVaHVynU2boa7PCfDortFEFwfTqPFjh0LhbAc5sq69w/ydWR1FmVkPwTHZrC9ub2JcSr1mLipO7KX7LUpmYKl2nqOxlXhUARSliyVBXFlRWMNZPuvtGCGXgH2BYoH2oh5k12/FuRuX3ej+fIDihGT8tDXzydkNk2lxqPe9OUHOyswwx+2FgnIG6uq3hCJBzjwgdYRp0anQbGWFqLS2vfW+Vv8Lq13IquL6SMnuKwqWF2hw+50NxdsCXIeRFeXAnBGIC0cFErpdxN8VWAee1QgjWCn/h2Ot5AD2sIGEct/dtr85a73TsMR2u/4EnyMT9aMlpiJQx+RDpHfSzVI1RpUDgbQG9yr9B9T1UQvxln1lvsIV9YQ6JvQZlbX2CWllvWSME4oL3lp7yM2HRLr4Yg1ADo75BujrozAKV6KUtv/qEtTS3ckQ3f7XSnkpBQBhL9Vk+VYgi6HTVtKuzKVO8/zzb/5/gWgJ9+VpLXs73hlZYGLRRS0MxVlxa0AkG2K5gpfPWRYyCBnapE1Nxo3mGH+76fSE8mpjYlV3cN02nhtGbH0CaxrDDVp3VglXKtBcsW1G20RhZMkCS+NKKy6uumfUERRBzMEuPsaW5EO+IauqJJPsdtkMQmf2jiz3G1CbyUmdZcl/2vfpVfweDie/YlIdTGEA/g3nUJo3HLhmbP9cteHplKuFyTIEdg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(22082099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(18002099003)(261009221727099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IAwqCvhV8d+YBI4Mi6Ug5id9o+KJPBcMj8xazdXMpdqyfjxUEjc1NtIBRBgVyGtpHkn5Rx0YfMXz3MOHzTxK1aGT8dHDzBSlsuLKkNU/xk409krp2jWG4KABwad663DNknPherTBS8o/k4k2G50HdKMJKUrplbicHqDi58neeU6vJy/ihehXDR9gzOl7H/xb1P43gtd4klyTPa2u7h+fbR8lAFEeckK4KqWqqG13/T7+vKUdRJW5YFuYtkDyQdDlNe90JsKqPB42P0k/bSCtVS0QcSIu4RjSKGliSVZ3MCYgcQPiaBbPXhOm1/Rehm2ow7kX7xr25FrtgEHzKm5LVaIx8mad9/PZLueE0DZ5NbvQveyvgJKwUxby95YmIKYoa8uYoT28AVN8hob824ssIrk53YJcMTwjglUFZukubU3IfQyVOatLME5kxJJkBgGj
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:00.2643
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae8ddb21-e474-4eb5-cf04-08df520ca6e5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB9157

Addition of pad 3 and pad 4 into the dcmipp-isp subdevice in order to
connect the isp parameter output device and isp stats capture device.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 52 ++++++++++++++++++++--
 1 file changed, 48 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index 2d941f1e867c..381a80f7c383 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -39,6 +39,7 @@
 
 #define DCMIPP_CMSR2_P1VSYNCF	BIT(18)
 #define DCMIPP_CMSR2_P2VSYNCF	BIT(26)
+#define IS_META_PAD(pad) ((pad) >= DCMIPP_ISP_PAD_SINK_PARAMS)
 
 #define ISP_MEDIA_BUS_SINK_FMT_DEFAULT MEDIA_BUS_FMT_RGB565_1X16
 #define ISP_MEDIA_BUS_SRC_FMT_DEFAULT MEDIA_BUS_FMT_RGB888_1X24
@@ -48,6 +49,8 @@ enum dcmipp_isp_pad {
 	DCMIPP_ISP_PAD_SINK_VIDEO,
 	DCMIPP_ISP_PAD_SOURCE_VIDEO_MAIN,
 	DCMIPP_ISP_PAD_SOURCE_VIDEO_AUX,
+	DCMIPP_ISP_PAD_SINK_PARAMS,
+	DCMIPP_ISP_PAD_SOURCE_STATS,
 	DCMIPP_ISP_PAD_MAX
 };
 
@@ -97,9 +100,11 @@ static void dcmipp_isp_adjust_fmt(struct v4l2_mbus_framefmt *fmt, u32 pad)
 static int dcmipp_isp_init_state(struct v4l2_subdev *sd,
 				 struct v4l2_subdev_state *state)
 {
-	for (unsigned int i = 0; i < sd->entity.num_pads; i++) {
-		struct v4l2_mbus_framefmt *mf;
+	struct v4l2_mbus_framefmt *mf;
+	unsigned int i;
 
+	/* Initialize the sink & source pads of data */
+	for (i = 0; i < DCMIPP_ISP_PAD_SINK_PARAMS; i++) {
 		mf = v4l2_subdev_state_get_format(state, i);
 		*mf = fmt_default;
 		mf->code = IS_SRC(i) ? ISP_MEDIA_BUS_SRC_FMT_DEFAULT :
@@ -118,6 +123,15 @@ static int dcmipp_isp_init_state(struct v4l2_subdev *sd,
 		}
 	}
 
+	/* Initialize isp params & isp stats pads */
+	mf = v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SINK_PARAMS);
+	mf->width = 0;
+	mf->height = 0;
+	mf->field = V4L2_FIELD_NONE;
+	mf->code = MEDIA_BUS_FMT_METADATA_FIXED;
+
+	*v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SOURCE_STATS) = *mf;
+
 	return 0;
 }
 
@@ -125,6 +139,14 @@ static int dcmipp_isp_enum_mbus_code(struct v4l2_subdev *sd,
 				     struct v4l2_subdev_state *state,
 				     struct v4l2_subdev_mbus_code_enum *code)
 {
+	if (IS_META_PAD(code->pad)) {
+		if (code->index)
+			return -EINVAL;
+
+		code->code = MEDIA_BUS_FMT_METADATA_FIXED;
+		return 0;
+	}
+
 	return dcmipp_pixelpipe_enum_mbus_code(DCMIPP_ISP, code);
 }
 
@@ -132,6 +154,9 @@ static int dcmipp_isp_enum_frame_size(struct v4l2_subdev *sd,
 				      struct v4l2_subdev_state *state,
 				      struct v4l2_subdev_frame_size_enum *fse)
 {
+	if (IS_META_PAD(fse->pad))
+		return -EINVAL;
+
 	return dcmipp_pixelpipe_enum_frame_size(DCMIPP_ISP, fse);
 }
 
@@ -144,6 +169,12 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 	    v4l2_subdev_is_streaming(sd))
 		return -EBUSY;
 
+	/* Metadata pads have a fixed format */
+	if (IS_META_PAD(fmt->pad)) {
+		fmt->format = *v4l2_subdev_state_get_format(state, fmt->pad);
+		return 0;
+	}
+
 	dcmipp_isp_adjust_fmt(&fmt->format, fmt->pad);
 
 	if (IS_SINK(fmt->pad)) {
@@ -260,7 +291,8 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 	}
 
 	/* Update the source pad size */
-	for (pad = 1; pad < sd->entity.num_pads; pad++) {
+	for (pad = DCMIPP_ISP_PAD_SOURCE_VIDEO_MAIN;
+	     pad <= DCMIPP_ISP_PAD_SOURCE_VIDEO_AUX; pad++) {
 		src_fmt = v4l2_subdev_state_get_format(state, pad);
 		src_fmt->width = s->r.width;
 		src_fmt->height = s->r.height;
@@ -431,12 +463,23 @@ static int dcmipp_isp_disable_streams(struct v4l2_subdev *sd,
 	return 0;
 }
 
+static int dcmipp_isp_get_selection(struct v4l2_subdev *sd,
+				    const struct v4l2_subdev_client_info *ci,
+				    struct v4l2_subdev_state *state,
+				    struct v4l2_subdev_selection *s)
+{
+	if (IS_META_PAD(s->pad))
+		return -EINVAL;
+
+	return dcmipp_pixelpipe_get_selection(sd, ci, state, s);
+}
+
 static const struct v4l2_subdev_pad_ops dcmipp_isp_pad_ops = {
 	.enum_mbus_code		= dcmipp_isp_enum_mbus_code,
 	.enum_frame_size	= dcmipp_isp_enum_frame_size,
 	.get_fmt		= v4l2_subdev_get_fmt,
 	.set_fmt		= dcmipp_isp_set_fmt,
-	.get_selection		= dcmipp_pixelpipe_get_selection,
+	.get_selection		= dcmipp_isp_get_selection,
 	.set_selection		= dcmipp_isp_set_selection,
 	.enable_streams		= dcmipp_isp_enable_streams,
 	.disable_streams	= dcmipp_isp_disable_streams,
@@ -493,6 +536,7 @@ struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
 	const unsigned long pads_flag[] = {
 		MEDIA_PAD_FL_SINK, MEDIA_PAD_FL_SOURCE,
 		MEDIA_PAD_FL_SOURCE,
+		MEDIA_PAD_FL_SINK, MEDIA_PAD_FL_SOURCE,
 	};
 	int ret;
 

-- 
2.34.1

