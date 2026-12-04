Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391843;
	b=4Ks9tRZ77llI7oOFXcHtVBWWS6LROlGQDRsRoLg72NXHYQ1O0XfHg097fAxNHHWWvuq2
	 7DVhAVzJS/oa8/C+eAJdS2OBtAsqGdMhghQh6Ko+tuoiGW0zwBFHbj5SOJVh9t1TxUXbP
	 IPRSUetdmMYW007vcMOLqcGoU8UcsjuWMf0XEJPqC6txMNxtcToPC9UhvbTqo71ApoAp+
	 LKUXwA6NmnTe60h2P2BBH2m/g1Q/RMqXezpOllaq5qaToOMeWFvQA0wN2KQxgMGmTClVP
	 IuUkqGp0i/2UY1bGYkmmKbPUApO9aCXtEPsRwSnHM8pMGtp+cSEfbcgGgV1cM5kRmCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391843;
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
	bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
	b=O6noXUr5arItnlWzmBo934fvDYIUqbvImMNpdSgUAufgYNx+z9f1ojq5CjHmgTAOgL6x
	 9eycsperfUzV0s25npm3rfIzCbNpnwSGibULcDbkvs2NSgZg6mNIrUwl2VacYVFFo3tRB
	 yORMFCK7HzvIvX6qXefsqptZWK5C9EsnBgDNzXKIyBIa/TbRQI6UN/jF9qcAtifgC6pN/
	 4COFZNrXdMNwmxTARtq5AdoMegU5JON83XlY87Ettx9HFuHHD3NZR+jR6G/FEXCBHDvgp
	 PxY9L32gKpfq6HuQKDi1TpInW92aGmTpitZ3eyQ8i4604FrgjSGor+kB/ROJcXXyqnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VHeIqFBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.39
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013039.outbound.protection.outlook.com [52.101.83.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDC1606A32D;
	Fri,  4 Dec 2026 13:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDC1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VHeIqFBw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tf1zymWf5yy0ixoA9vPIyjqdcQRw9XI746GkpgV4OWAq0o7cmnKP/gA3gmJV5lpmXz8+Fojco4rCJ3LpKrgUyHx5CcwUmIn9m8MdWvYAObqDIkS/vbcpNAc2W1eNQMRbHLqYhQ/5th8++H9ogIK/JsCt9Oce3KEqn1ZXULrjEgC2l0I0mQyb/zXbP9XkuqXdjxzLGSLyPeDyilDjSn3BoaHlHirmm2vd2V67XyN9lnGhHBtdsqnNokYBc9IqlTOtHjd4IQHynwBoGkm3JFSqbOj9OWobglPP3R8B6z3ealZuECmk1BpWqURQO8yszb8e9nwJbMg8ekBxNf4nJU6F1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
 b=GGbjGsc0+X1nDSKO8tqR9zGS2uosAaapj2m06OkV20UCrxpnYwGmPq3eJj3qlstpt1/+4DwDeg90HDsgzjFsjFv51WbyEpiQjXYo2DSaEC8KnrjB/6Ig0oJVdIc/yT3jPsnV5BYBzZHqIx2/3/wneMzdqDxtnT6hW/Ye5e6Pf0ozwYlhWTeu3dlbduPqufYtJOrXrgJLD9I2YnMfFUDAB/TZGqi02H2ASyu0tS1EcoErshHgFyw9RcUOeZuMWjul5f2vlB6JhqMcbKH+ynb9y8++Ojm7v/6STPvYBr8HMxFhy0S6b9PTqTKJsaKa8HFknezFbzcD6Oyn1yVFVLOFCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
 b=VHeIqFBwta4gSj28sM/DzfxeNNa2OZyQEaDQkA3ZHfCrQB93BhZiUkA5RBGVlCenXSxk722XmUs+Rkj/J9zfptrDmHOnDY86EpRmRaJaFIi4nARAIix635KZQkC3XPQ5WO3xTYy7Z0mdYGyv83gS62P61A01LW2guU0tNViLgLh2yiuXukcfvebHOqea+fSiZTDnY7roOkfKwBBvk29b6+SOae4SE/CbJ5AQKvtncthmaIcCdBA57x2saKJIpkyy7Db25cu+VNpI+QBBJZnTRIUsnyrZXONMfTtNYnD+GswFhJDm8lMeKY3mpgxvJ3kwSK9eUsGQR7YUaRH/3jn+qw==
Received: from PR1P264CA0144.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::8)
 by AMBPR10MB050352.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6b3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:43:57 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:346:cafe::aa) by PR1P264CA0144.outlook.office365.com
 (2603:10a6:102:346::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:43:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:43:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:00 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:52 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:46 +0100
Subject: [PATCH v2 04/11] media: stm32: dcmipp: capture: use ISP frame
 sequence for main & aux pipes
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-4-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|AMBPR10MB050352:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de20812-7c41-4c75-0c65-08df520ca54c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|22082099003|18002099003|56012099006|11063799006|3023799007|261009221227099003|261009223027099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KlgYOUBRESrnNuXHHC5c/MFLldV8ymf0err/79jYOLmDLCjtD30rCzdpoHRWhiN0b7zY+VgV0+Riqn3J8PfDpu9KlgDvmkx58p5xga8m44JlrQlBbTsSgPY6R9xifiaoO04EAzYAkFZfMi94cdsIkUK3HUce62yPT85nGMvH31MazWmeHuwaS4t98344EzeqQnEVR+NpeEvRGUHN4IAMGyvCBmZWxcW2KAwoOTIw0jr/C5i/xvXYU2rKA8jx7Gy+uvhjB+9NQg088uycXQTor8Ohg/CxauCrBJMPBwplFADvKDoiN6z6UFK6LE2AcvvQHMbXHAOIbxh/zaD+hCpNh0NAv8hPp2hEJIHvnnGGpgOqmnbNdauDIQxGTm5LV37D8gS8fwhEKOOi7tyAihqTFyudA11oFC8rgpAKBuCEv0bmlDSD3/TuLejBWCY91fEfepVIXkbH6XC7SQRcz2cYjeD2xPnC4Hv8vubXALrNzK1wRFen1c3neXj+ogaZANsO2iHq5n58P+ne5VEIMwZZvfn0pW8cKQSt74SVAucltyrtiA5COq9+3SBiIqgvPNbGdSL4b/hjk2+P3Kfs6h7K3NSTDUcjMPA27DyFOCnaKSLut9Mn8kSrQoDWv9k5APOSe8hAXgSrgbb5gqZhkTmwY0GWyjJSSzIH83zyDobsRIxu2Z3vhBpxjPA6MlaQfeArmGItO3UwLkrtNm6npz015A==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(22082099003)(18002099003)(56012099006)(11063799006)(3023799007)(261009221227099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	X2g4+uw44UiX/s/7ZqmT2D2E9t8kxEH/Nz/whRe7h73X2xXCeWIbiYck8OKAeAdCUVBtYCEKX21jDBOO8z0i3QyyZjKCUb3X+5CcwHE626XkTSojRpLdU5gw6nVZdZ1d7xjMXSgI1q3Fvc5Lf7urRqa2xMaIiYKr9ViL7VLxR/FqDeZtSSQtHxr84N2p4LoKMLjifeTgucNwK+RExv7Tij6/arOqiYUQPLSCyOF2cCd39w2qFUYeBEBMR/Kg+146cW9C/KtPZOI92HJTux4VnvJ+Hh7i7nRXVVQZ0e3gpwZALVweqKraFYxAiuXLV6CBTghz/WiSbb+W7BHHUiXCmjfWmkXVLYFWBCMSUY0rx7RI3tTOxdKe4eD5t7Ux0iKLP6kYPTh4XdROSIpxm9vvGCTRAAYokujc8beFjM2TChzV8GB7mjZdBhu1n+gDelhk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:43:57.5863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de20812-7c41-4c75-0c65-08df520ca54c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB050352

When the pipe is fed by the ISP (always for the MAIN and depending on
the media graph for the AUX), the sequence number is based on the
frame counter coming from the ISP subdev. This will allow to have
frame sequence number matching with sequence number used also in the
ISP statistics / control buffers.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c   | 13 ++++++++++++-
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h    |  2 ++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
index 4d35372c292b..2eb0e1997f78 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
@@ -558,6 +558,11 @@ static int dcmipp_capture_start_streaming(struct vb2_queue *vq,
 		goto err_pm_put;
 	}
 
+	/* MAIN pipe is always fed by the ISP, AUX pipe only if linked to it */
+	vcap->isp_fed = vcap->pipe_id == 1 ||
+			(vcap->pipe_id == 2 && vcap->ved.dcmipp->isp &&
+			 dcmipp_isp_is_aux_output_enabled(vcap->ved.dcmipp->isp));
+
 	ret = v4l2_subdev_enable_streams(vcap->s_subdev,
 					 vcap->s_subdev_pad_nb, BIT_ULL(0));
 	if (ret)
@@ -854,7 +859,10 @@ static void dcmipp_buffer_done(struct dcmipp_capture_device *vcap,
 
 	vbuf = &buf->vb;
 
-	vbuf->sequence = vcap->sequence++;
+	if (vcap->isp_fed)
+		vbuf->sequence = vcap->active_sequence;
+	else
+		vbuf->sequence = vcap->sequence++;
 	vbuf->field = V4L2_FIELD_NONE;
 	vbuf->vb2_buf.timestamp = ktime_get_ns();
 	vb2_set_plane_payload(&vbuf->vb2_buf, 0, bytesused);
@@ -969,6 +977,9 @@ static irqreturn_t dcmipp_capture_irq_thread(int irq, void *arg)
 
 	if (vcap->cmsr2 & cmsr2_pxvsyncf) {
 		vcap->count.vsync++;
+
+		if (vcap->isp_fed)
+			vcap->active_sequence = vcap->ved.dcmipp->isp->frame_sequence;
 		if (vcap->state == DCMIPP_WAIT_FOR_BUFFER) {
 			vcap->count.underrun++;
 			goto out;
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index 442d4c90e591..b40ed25dcf73 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -223,6 +223,8 @@ struct dcmipp_capture_device {
 	/* mutex used as vdev and queue lock */
 	struct mutex lock;
 	u32 sequence;
+	bool isp_fed;
+	u32 active_sequence;
 	struct v4l2_subdev *s_subdev;
 	u32 s_subdev_pad_nb;
 

-- 
2.34.1

