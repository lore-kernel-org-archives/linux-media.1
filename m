Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035814;
	b=rqXc8EYQMcp5bJuQXS0Ryuua/3FyX+RGFvg2eQqxilKqsJUo5g9DOGIe4+INO2hwfdXu
	 /mMKhQmQxhNsMZCcMOR/+cYWEvQdLV2cm89YE4FQEQTJuSilzYEKe8EMpUWuLnMvR24ZN
	 Sasd2jTGy1PkdGgTeBCksnoZsNdFh26wXc4IVNqXf78/Zvw3lqyJL1eORkw8a31/OC0w5
	 LqhVZ/5JNXb+FrSme23GNJzWgdHACzD1tBLlJC8oSJv6jXIYQbqjASa7UhGdWC0Hd0S2y
	 eIjOAvNJ1QHMx0vzRVOZsVuNu+OqGZG4a96j106MsIA8KLoUx9Q++YuFa05Ws8D5Zvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+gqNP5LvI2yu1dnNpqZHKM/aO+4SWdC1Hy5dxkq+Co=;
	b=QTQLkTBW0Rd9sKEuVpvWCxQjROqbMX9UipOQjuGgtHg8Jw4eS/QzRJ+78hYomeOxnz/U
	 udOFkBLg38vtuotV563ylSOfpH0rW9jZ2MHVjSC8zlvlElC4k24lsPNV+E1DRLtYXdfE6
	 HV2Arv0wNxQltE/vOedVybV+jFX87tUo1petVWK2JcKN1ItSWUrI7iVsLW7LFqKg+jUX6
	 jBVyLCG3F8zd1AYWNrpfEx6H8LvolQx2gMgHxTZyq5kGUrm2mXfBaonoSWFu97T0zAw5I
	 VGF1B78DtqWovUpS/4xH3+HLnwWvaf7G0UJoUF0audgRLMnzARhdFWORZJg0oqIrpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=elK38cwE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9tH47iu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97665606A32D
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97665606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=elK38cwE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9tH47iu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrOS2612602
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=w+gqNP5LvI2
	yu1dnNpqZHKM/aO+4SWdC1Hy5dxkq+Co=; b=elK38cwEGAOnZajlLDJBFyGUwLH
	pjZ7K3pebAmJwAAP89LZCSIzwdMfday8d45QyX/sQhRfbjMxDcJOKlFo176XqFPG
	EDESy3WYsTY9+PdxVw061iBZZ5c1w+PlhhErA/nicC4T0uT6F0DvA/ac+g5BaPWr
	I6a/bGKfQlvMcKFrz3q1AoAyJ7SyebmKdvtzQxwfjHOoAT+lOcrdvSyXqgu2/7dh
	ERyJDJAFp34BChJemiKkyTAbyWWRiFBCw7+yF1pmtvFOtSdQm56K+6vuKRUmxsXQ
	dSCsQj7DTEDKeQq34+WzbtPBExKxaJKBcAbjoYDsIO2YyNS2CRl+pBqODYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus9na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so1505271085a.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035812; x=1796640612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+gqNP5LvI2yu1dnNpqZHKM/aO+4SWdC1Hy5dxkq+Co=;
        b=G9tH47iuvTqnPSB5LQjbE1GMSoMOuMpNUARFLEGDAoabAo279n8J5IXZwZLO9eQtef
         3lyO/PNmx4pEPADB+XQVQ2gho4aCm2i1IWsYNGzqCctm8d7wgMv72NgEz0/4XzpPTI7i
         SGKx3y5+JHZJGTJb72P2ETdf9GvJJDZa/rxiy+dLbg0LXX77/wFU4won5PoYDBQ9RbMc
         IWV5JQiI/qdskSRPJ5ycnGGUhA4Nm0kMWlNBgW8+xxfdZWHOSVz5r6xUxRSeY82lOFng
         2GVUJ9OrWD0cZl+vEhBFo7QOBdvWHGdqScQFo5m5SsUUxRLt3BpFahhd8igrbDMKxLeX
         C0mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035812; x=1796640612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+gqNP5LvI2yu1dnNpqZHKM/aO+4SWdC1Hy5dxkq+Co=;
        b=yioTL8jV+hOc9/qLRQ7pIz4JfsxeGrLel7fAUvx4DeGTHH606yNN9n1vgeyWlQ7prB
         ugSBCRKb4gik+0Ml3mCLx4m8k99wF94ur6kwdMHqKJvlIFe/1cGDOBI1OpdMGMbxRAaf
         hEMEzEv+9uYOfbahqRWz9Gru40g7sJU9qH4yFfxwtXNBrkwJ6GTViq7jqoT7hnvB91pB
         FLa1fFDGNxiuvsSeoMhd++xG7eFrousks2eM3jPXZsb9SH28BGasGXY2nzfdA1HJW5SW
         5zPL/88od4f/CYFvO1p8OzHcVlX/cke465WU3CtxW5Ol7faq3hMQsgszdN++LhILcj7M
         EcDQ==
X-Forwarded-Encrypted: i=1; AL+hErE/pFGea1lPTTl+kmdTjuGojv4M8ya7UW8wVApBZSgOMN3wDnsH8vQBEGOOfYneMj2wYM3AHVIVlRcg4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z87tXZOlljrate69otHo/9HZ3VG8QvwlEVojkvPdhdP4g2WSM9Z
	Wm+1IKwBhcs20fPJ5xLkCFALcaOC8y3Afep79s/9TPcB4nVy7mKLbhZn3h1kJGacnRkEsh4+d1Z
	cStGpT0toeNsusBbgxkccLTW1TCHF5kCtf2a6SxMXv2QDoWKEqpBDmLvCV59k//P81cj19SiQrs
	Ke
X-Gm-Gg: AZFdTZdHldSlFaiDINEFZT+AoAg42ECUoDKhFt+/N4He1qW17KD88mSNKNel3eDJXWO
	uGYe8Vp73GF80TDUVrEpB1RJ5rh80PRGfFe6oiQeS7D8pcW1B7yGgAJzxXYtrVswZMC0O31fNwl
	MILTFm73MfT2m1lbWM3f9MXoHkE2n2MoRkDQMDjB3UDhUF8rI0c0i0qEgnzNj3DVqJaOdDsXRqC
	ooxo6t7DAwhUEBEXbJUWmwyDJl6qJxU8S6Cf+YaPrAxg21TJXSbNZL8LIH7tXDDwuKzPQhFLaUK
	FyquHvhPyD/kND/lsDp6VIcnspEp0Bh2FKrZCHpWdLqbkdjTNtnCvXmObkl+xjvH29ZIJIyA2r8
	AuNpw/S6/xK6fCGpcdLpfMk9yLvuunF1YvCvV3SzJN4uarU3gquUBiY+vgQN4dunJigHK6L1Sgg
	==
X-Received: by 2002:a05:620a:17a2:b0:949:6170:b78c with SMTP id af79cd13be357-949ba9addbbmr5843620085a.39.1796035811862;
        Mon, 30 Nov 2026 02:50:11 -0800 (PST)
X-Received: by 2002:a05:620a:17a2:b0:949:6170:b78c with SMTP id af79cd13be357-949ba9addbbmr5843616585a.39.1796035811362;
        Mon, 30 Nov 2026 02:50:11 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:10 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 06/10] media: qcom: cam-icc: add the SC7280 data
Date: Mon, 30 Nov 2026 12:49:51 +0200
Message-Id: <20261130104955.1288089-7-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: xDJt1L8rgrfbkmOEuC6MTtRhVguQZMix
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d54e5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=F2k2ELxcYhUpq-jkHtEA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX9xuwnzHH3T5J
 vz72Aobd5P1GQodyghyaFqv5cNzUTtzrwSZllx4xqNPzRHA/2muwmJ9TuFwId6zu4y+24xbdfsi
 8Lx/4yWtUE+mbktd6+xEMPqTuh53OxtVzLVLxUgUGkqYN0eOIT2F6gDMjWo8g1uAlR+CZAwuTSQ
 dFf7iV4FQipOudtHpK0Gbxu28NXMVCrZ+rSb+N+KcNo1kon6NSUzzALOGFSklM7gChRa+1bYKnD
 gRADZsYIr8PH6DehdyWtdgxoTrDaO2XFbzLiHNwqPA7Mhfe278ZivACBHfR4+Jx/Q+UCp0ssnJA
 LZDR0N1vn02naCxz55KAAqozbmvKLPTrrcNQmbTq6+FoSMR4wIjYshig+WeLwXMx2CF9cmL4B2z
 ee7iNIOOMOZKIemy38gZmUOB0QAfu/ixT8q6kDcv15MTzMkYqykm4bdemn7F8pOmg+/+pb/K9QY
 msWXP21wRAJAaHq+KEQ==
X-Proofpoint-ORIG-GUID: xDJt1L8rgrfbkmOEuC6MTtRhVguQZMix
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXxLuo16GDtKci
 CcbvNdOfwlR3qt/kEVsfBnNrwccfph7W6MhghsoMjDnDAkvwnBRWtPugZY0HJbN8lQ2Ki38lQD9
 Xx5j+DCiQfPl4bl3Sf2ax/EBsOn7/l0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the SC7280 camera NoC nodes, AHB levels, CX rail, static QoS
settings and error interrupt sources. The port list, the AHB levels,
the rail levels and the QoS values are taken from the downstream camera
driver of this SoC (Titan 165 camera NoC).

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   2 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   1 +
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 143 ++++++++++++++++++
 4 files changed, 146 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index aa2acbe56285..346abef8c51c 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sm8250.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sc7280.o qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index 0f49e8644de8..c57ad7c4427e 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -493,6 +493,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sc7280-cam-icc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index 0ab90d22a6fd..9cb665d31d95 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -139,6 +139,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
 #endif
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
new file mode 100644
index 000000000000..4bee299bd15c
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SC7280_NRT_NIU_2		0x2600
+#define SC7280_NRT_NIU_1		0x2a00
+#define SC7280_NRT_NIU_0		0x2e00
+#define SC7280_IFE_NIU_2		0x3600
+#define SC7280_IFE_NIU_0		0x3a00
+#define SC7280_CDM_NIU			0x4200
+#define SC7280_IFE_NIU_0_QOSGEN		0x4700
+#define SC7280_IFE_NIU_2_QOSGEN		0x4800
+#define SC7280_ERL			0x4f00
+#define SC7280_IFE_NIU_1_QOSGEN		0x5180
+#define SC7280_IFE_NIU_1		0x5400
+
+enum {
+	SC7280_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SC7280_CAMNOC_RT1_WR,
+	SC7280_CAMNOC_NRT0_WR,
+	SC7280_CAMNOC_NRT0_RD,
+	SC7280_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sc7280_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SC7280_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_PIXEL_WR, "camnoc_ife_pixel_wr", SC7280_CAMNOC_RT1_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE2_PIXEL_WR, "camnoc_ife2_pixel_wr", SC7280_CAMNOC_RT1_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SC7280_CAMNOC_NRT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SC7280_CAMNOC_NRT0_RD),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.num_links = 1,
+		.links = { SLAVE_CAMNOC_AHB },
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_RT1_WR, "camnoc_rt1_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM),
+};
+
+static const struct qcom_cam_icc_ahb_level sc7280_ahb_levels[] = {
+	{ .cfg_kbps = 76800,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 150000,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 300000,	.slow_ahb_rate = 80000000 },
+};
+
+static const char * const sc7280_rail_pd_names[] = { "cx" };
+
+static const struct dev_pm_domain_attach_data sc7280_rail_pd_data = {
+	.pd_names = sc7280_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sc7280_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sc7280_qos[] = {
+	CAMNOC_QOS(SC7280_CDM_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SC7280_IFE_NIU_2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SC7280_IFE_NIU_2_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(SC7280_IFE_NIU_2_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_2_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SC7280_IFE_NIU_0, ENCCTL_LOW, 0x1),
+	CAMNOC_QOS(SC7280_IFE_NIU_0_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(SC7280_IFE_NIU_0_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_0_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SC7280_IFE_NIU_1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SC7280_IFE_NIU_1_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(SC7280_IFE_NIU_1_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(SC7280_IFE_NIU_1_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(SC7280_NRT_NIU_0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SC7280_NRT_NIU_1, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SC7280_NRT_NIU_1, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SC7280_NRT_NIU_1, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(SC7280_NRT_NIU_2, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(SC7280_NRT_NIU_2, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(SC7280_NRT_NIU_2, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sc7280_sbm = {
+	.enable_reg = 0x2240,
+	.status_reg = 0x2248,
+	.clear_reg = 0x2280,
+	.clear_val = 0x2,
+};
+
+static const struct qcom_cam_icc_irq_err sc7280_irq_errs[] = {
+	CAMNOC_IRQ_ERR("ife_niu_0 encode", BIT(1), SC7280_IFE_NIU_0, ENC, 1),
+	CAMNOC_IRQ_ERR("ife_niu_1 encode", BIT(2), SC7280_IFE_NIU_1, ENC, 1),
+	CAMNOC_IRQ_ERR("nrt_niu_0 decode", BIT(3), SC7280_NRT_NIU_0, DEC, 1),
+	CAMNOC_IRQ_ERR("nrt_niu_1 encode", BIT(4), SC7280_NRT_NIU_1, ENC, 1),
+};
+
+static const struct qcom_cam_icc_erl sc7280_erl = {
+	.base = SC7280_ERL,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data = {
+	.rate_clk	= "camnoc_axi_src",
+	.nodes		= sc7280_nodes,
+	.num_nodes	= ARRAY_SIZE(sc7280_nodes),
+	.num_ids	= SC7280_CAMNOC_NUM_NODES,
+	.ahb_levels	= sc7280_ahb_levels,
+	.num_ahb_levels	= ARRAY_SIZE(sc7280_ahb_levels),
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sc7280_rail_pd_data,
+	.qos		= sc7280_qos,
+	.num_qos	= ARRAY_SIZE(sc7280_qos),
+	.sbm		= &sc7280_sbm,
+	.irq_errs	= sc7280_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sc7280_irq_errs),
+	.erl		= &sc7280_erl,
+};
-- 
2.25.1

