Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382722;
	b=IkY8kqEHLPTMinuv7/cg1ZbOXrDx0fbZ4nTT/+rKgOGgc+TRKz1XGnp3vVwry+WvaUro
	 wF+3+0cgwl/8BbD40pixA9Y7L6pB3SgWinYqyAM+O1rwGZ9LkiFtony1XrBpAh9FH3vZ9
	 b6pX3IBZoY2iUOfLDcvhUra9B3bdUAc/NmBC/BJreuVo+ZauSKV01keGw96mdWSF5ODBz
	 cAYsJRydmrRFWioWHchH/6bA+pw0GmdmB4jmAtP4m7GcpuBIQ+zlxldiI/HjGc4AEROtR
	 OvOYMkEFOk8cX45HntiQfHMhxgyFQ0muN39SnILSlixZcNMqy/og6Sf2CAQuDQutaDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382722;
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
	bh=0OLeL8wMrBu19P009svxIbNgP0InRoof7C4zA6n5qtM=;
	b=oka60nViLSwGsCVDWYbzEe+nXChdlrmQUNgWM96JfZRnsJPBK6kPiMFxfdkYi3oZs0Vv
	 wPbZhl75CKKMlLZdoq/+ByFY/NFGUNmo/FjlngKMuPfCo6zHCEe8QPUjuERh3u3dkmLHa
	 FmYOIsJtr8vAVKr7zGKXPyvr5foC3U97f0I67HZAyC0Iyh45rxnsZZu3T0LCnf+xGNIN/
	 gJnf28VlEGcoHh8NxpWVpNbr07SQ6Dnis7MHbcNCayrDR8h0bAQiOmDvzOkOcUF6PyUso
	 S21xrDLNV1ejBxS80fLMwC1AnwZgv98uRv8U7dnqQoULPwYOep8I8afs9MLIDDAgnag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fPuvVwa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011007.outbound.protection.outlook.com [52.101.65.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595AC606A684;
	Fri,  4 Dec 2026 11:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fPuvVwa1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r1HJx4MFr0HxB0GROrZD+DbqH9RKTgwTR9znGBsJRckEFYJYxqX2TX7gvaQBDWAzINJoFcq+qqmJpw0IKyWGOBA+dkjWRoapiv1dgQO+Lyo3jznUv62cUMLpewTQaY2y8Vz1Qw2Ni5VEHo/jYunf+r0Put18EKpozNH2ZHTnlhJfVAnufukjF7jiwxu5af88jdDCDEvrbPlWAh5bUUlVwMWTf/QfJV4mkRFYH8ZaolpakD3QEYfX97rYxoCden0JMSXKMlHQtdIeTjoxijTh5Zckjc6SX9ZJSA1GSMQoxPkXRIQuYmR+o1Hc1qdytzoLOjiZ4rGMQ75dqwTSSfjjcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0OLeL8wMrBu19P009svxIbNgP0InRoof7C4zA6n5qtM=;
 b=JPQBzGLshD1pUbUVh/g+USKO5VMyE30Ovskgk37OAx7RzXQIBHfiWUTY6SeXZyhPIipdaKADHUf+q7qS6eOJRzW6zaoASvzvOwcRyCo0dgfltZeY5H7796ieplfu5izqktqqTGsnqXk1wn1yPgB/BJv9cuaKKfxv0mR4HHvYGhubaJrrnqQXvsX9Ity7KwFnoI7NLh2Ct7fY6HrgHCC1r2YpUyLW+UdDXTAB+tTchDC8rjOeS5rRtpBBLsm1DSyKCfQ6bw67HBZFjbk4dlCVJXZual6FJGm1XPLftO9ZGq42JdmA5BvzU6B3i0xJeEYGeCkA5/DUOlHk1nYp0RVH8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0OLeL8wMrBu19P009svxIbNgP0InRoof7C4zA6n5qtM=;
 b=fPuvVwa1IivLakpaR8Ou77U1z6DamUtZhgZCtDzdlkdY/F3uoJOmpK+aGb7HJVilRVtwr4FNekkNSg3+xDNduFSoYT4LIE0Np6C6Stj3tm5cLKu7mX1Tjge2hGokGcVxYIu2xhqLrR/2ajo8/oMD0CKo0eak1bpY1Tpzm0Eun9QEMWqHlJSfKTvTXPbDgPnNcCh5aj7QebnJ4IRH/SbnynVZ35zEqsc/Fy6oky5v1GGfg+pH2OY8KlvoIfgVgZkq5SoDyFG53/lOcN3loxSnnyWCuelBpPPpxXXYqu3ZMe4497frno3Vr3hMzsmj0/gKvEkh7QBP8j/lcmtwAiXHEg==
Received: from DU2P251CA0030.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::30)
 by GV1PR10MB8636.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1ca::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Fri, 4 Dec 2026
 11:11:56 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::12) by DU2P251CA0030.outlook.office365.com
 (2603:10a6:10:230::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:11:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:11:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:13:02 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:54 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 12:11:37 +0100
Subject: [PATCH 06/11] media: uapi: add STM32 DCMIPP ISP META formats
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-6-e809f8c193e6@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|GV1PR10MB8636:EE_
X-MS-Office365-Filtering-Correlation-Id: 915c11de-69ff-4b93-5cab-08df51f768af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|56012099006|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	J5rWBCxssGr6YDVEW4hSSU8+f2C1oGAReaGil94dh+tuZERG1Q0VYLe0p/kgdYM/lFwOyDru6l2LUMhyHJcgMvU5NRNe0okR3aUu3CBjprPLBjC3tzlM4ekym15/kyQ7/ywEyd7c0bOsYsNGu4WIXcMJeGLMRM02lBMqwZBPc94ol7iO43TO7aLxFf/H7AAhwTJ0hu+zwxBsCYeQnc99kGmNOWCopKDYKfhJBmIgJvzNfxGkA4fD0MNVUQdbs9fbQiHX2AfxW1BU3VPQAjPhFev47kQmSTLjBT06eTRZ3pa4fNlJSHvzAxuiM+ppVzhMiQuAKZRNIKj6qglj9D1xTDGdWdL/wmN/IahHf0T4d/1mclUrj7faNq54uUTFJBCV2Tm0iOpIowrQ4/py5g+4oQsNxL+RNqQivinVaSKSTjz7SN0/uEpW/HGaTocewlBgsMskjWWjtYYRQDx8GUeIaCgd26q5Plvb0S66/VRYUyUq+b9Y3WW/DtEb4yKK3dGQekPwyMhfjmBjD2jIZ2LuljuvOPrsBmUfAGGlq7CS/dYI1SF+n1IG1LdjTglMqeJpKHRw502UxpFnk9Mf7SpYl7pOXlr1S3VKeiUwdB0uJYUsx3gsEdUPItnLhN9G18+5C9g6bpfAtvWK1siuOb2vwAgPIKHKLidsDVFnxsov2QYUgKOuDRRaU3keUq0/QdQ8WTIhhCaScYIR5ETOetEPKw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(56012099006)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1jt0tc+I2YFktOXrUu/9KW5waB4ZK0SmdO0zLF8Vc0GF4xVLpgK+kUK9Nd/EzILK06qSkjIiODGFzS3sWaxfN8qfGvopeIofj13uShjmhZ/3MXCOJinm6x2wsTPrXsqEH2gQpG/Rh1Naydf3pLDfJ+qXEy8IH/8AFese3qOHEbjPiQKckkhNWfBLc6veH+8xU5k4HYMNgxq3uag7gogk6Ovnwmzbl7NNdkDwpPlfM0kS5GWw9MEJteVvPElytzrzfmO5AkqX9kwgtlvuTwL05HhhQufMrqO26ASFkjJ0cOsGXrljE2THneBXICWHRIJqdZof4Cr9QEkCseyYRxtKV5+TNLczdxjRxw9nfKzh63QygnPf8LcLMXVdRNsDTlEBTgAQ/6YcteTuoce1gRTbvKjp7MI8MypY7d66vnTVCd75VWicWPVTgWi+NpVL/aqn
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:11:56.3796
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 915c11de-69ff-4b93-5cab-08df51f768af
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8636

Add uAPI for STM32 DCMIPP ISP META formats (parameters / statistics)
  V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS
  V4L2_META_FMT_ST_DCMIPP_ISP_STAT

Change-Id: I1baa9f2660e69c4fe7f27ef0828c4d756ba635ef
Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../userspace-api/media/v4l/meta-formats.rst       |  1 +
 .../userspace-api/media/v4l/metafmt-st-dcmipp.rst  | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 drivers/media/v4l2-core/v4l2-ioctl.c               |  2 +
 include/uapi/linux/videodev2.h                     |  4 ++
 5 files changed, 82 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/meta-formats.rst b/Documentation/userspace-api/media/v4l/meta-formats.rst
index b5455229837e..19f9016076b4 100644
--- a/Documentation/userspace-api/media/v4l/meta-formats.rst
+++ b/Documentation/userspace-api/media/v4l/meta-formats.rst
@@ -22,6 +22,7 @@ These formats are used for the :ref:`metadata` interface only.
     metafmt-pisp-fe
     metafmt-rkisp1
     metafmt-rppx1
+    metafmt-st-dcmipp
     metafmt-uvc
     metafmt-uvc-msxu-1-5
     metafmt-vivid
diff --git a/Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst b/Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst
new file mode 100644
index 000000000000..5e4157cacf76
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst
@@ -0,0 +1,74 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _v4l2-meta-fmt-st-dcmipp-isp-params:
+.. _v4l2-meta-fmt-st-dcmipp-isp-stat:
+
+*****************************************************************************************
+V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS ('STIP'), V4L2_META_FMT_ST_DCMIPP_ISP_STAT ('STIS')
+*****************************************************************************************
+
+Configuration Parameters
+========================
+
+The configuration parameters of the STM32 DCMIPP ISP are passed to the
+``dcmipp_main_isp_params_output`` metadata output video device, using the
+:c:type:`v4l2_meta_format` interface. Userspace must populate the type member
+with a value from :c:type:`stm32_dcmipp_params_block_type`.
+
+Parameters are applied once per frame and take effect on the frame following
+the one for which the buffer is returned (see the buffer sequence number).
+
+.. code-block:: c
+
+	struct v4l2_isp_buffer *params = (struct v4l2_isp_buffer *)buffer;
+	struct stm32_dcmipp_params_blc *blc;
+
+	params->version = V4L2_ISP_VERSION_V1;
+	params->data_size = 0;
+
+	blc = (struct stm32_dcmipp_params_blc *)params->data;
+	blc->header.type = STM32_DCMIPP_PARAMS_BLOCK_TYPE_BLC;
+	blc->header.flags = V4L2_ISP_PARAMS_FL_BLOCK_ENABLE;
+	blc->header.size = sizeof(*blc);
+	blc->blc_r = 16;
+	blc->blc_g = 16;
+	blc->blc_b = 16;
+
+	params->data_size += sizeof(*blc);
+
+Statistics
+==========
+
+The statistics are captured from the ``dcmipp_main_isp_stat_capture`` metadata
+capture video node using the :c:type:`v4l2_meta_format` interface.
+Blocks present within the metadata can be identified via the value
+:c:type:`stm32_dcmipp_stats_block_type`.  Which blocks are present depends on the
+statistics profile selected through the ``STM32_DCMIPP_PARAMS_BLOCK_TYPE_STAT``
+parameters block.
+
+.. code-block:: c
+
+	const struct v4l2_isp_buffer *stats = (struct v4l2_isp_buffer *)buf;
+	size_t offset = 0;
+
+	while (offset < stats->data_size) {
+		const union stm32_dcmipp_stats_block *block =
+			(const void *)(stats->data + offset);
+
+		offset += block->header.size;
+
+		switch (block->header.type) {
+		case STM32_DCMIPP_STATS_BLOCK_TYPE_PRE:
+		case STM32_DCMIPP_STATS_BLOCK_TYPE_POST:
+			/* block->avr_bins */
+			break;
+		case STM32_DCMIPP_STATS_BLOCK_TYPE_BPR:
+			/* block->bpr */
+			break;
+		}
+	}
+
+STM32 DCMIPP uAPI data types
+============================
+
+.. kernel-doc:: include/uapi/linux/media/st/dcmipp_config.h
diff --git a/MAINTAINERS b/MAINTAINERS
index cbf3d071801e..f98287fb0843 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16951,6 +16951,7 @@ S:	Supported
 T:	git git://linuxtv.org/media.git
 F:	Documentation/devicetree/bindings/media/st,stm32-dcmi.yaml
 F:	Documentation/devicetree/bindings/media/st,stm32-dcmipp.yaml
+F:	Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst
 F:	drivers/media/platform/st/stm32/stm32-dcmi.c
 F:	drivers/media/platform/st/stm32/stm32-dcmipp/*
 F:	include/uapi/linux/media/st/dcmipp_config.h
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 17ba1ae70735..479c58906a22 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1473,6 +1473,8 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_META_FMT_MALI_C55_STATS:	descr = "ARM Mali-C55 ISP 3A Statistics"; break;
 	case V4L2_META_FMT_RPPX1_PARAMS:	descr = "Dreamchip RPP-X1 ISP Parameters"; break;
 	case V4L2_META_FMT_RPPX1_STATS:	descr = "Dreamchip RPP-X1 ISP Statistics"; break;
+	case V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS: descr = "STM32 DCMIPP ISP Parameters"; break;
+	case V4L2_META_FMT_ST_DCMIPP_ISP_STAT:	descr = "STM32 DCMIPP ISP Statistics"; break;
 	case V4L2_PIX_FMT_NV12_8L128:	descr = "NV12 (8x128 Linear)"; break;
 	case V4L2_PIX_FMT_NV12M_8L128:	descr = "NV12M (8x128 Linear)"; break;
 	case V4L2_PIX_FMT_NV12_10BE_8L128:	descr = "10-bit NV12 (8x128 Linear, BE)"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..61af3fe86f8b 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -893,6 +893,10 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_RPPX1_PARAMS	v4l2_fourcc('D', 'R', '1', 'P') /* Dreamchip RPP-X1 Parameters */
 #define V4L2_META_FMT_RPPX1_STATS	v4l2_fourcc('D', 'R', '1', 'S') /* Dreamchip RPP-X1 Statistics */
 
+/* Vendor specific - used for STM32_DCMIPP camera sub-system */
+#define V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS	v4l2_fourcc('S', 'T', 'I', 'P') /* STM32 DCMIPP ISP Parameters */
+#define V4L2_META_FMT_ST_DCMIPP_ISP_STAT	v4l2_fourcc('S', 'T', 'I', 'S') /* STM32 DCMIPP ISP Statistics */
+
 #ifdef __KERNEL__
 /*
  * Line-based metadata formats. Remember to update v4l_fill_fmtdesc() when

-- 
2.34.1

