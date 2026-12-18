Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603443;
	b=fKrmQeYjI48cEG8mppN/RulkY2ln5z38f0Sw8GnanfkhgwL630jTgaqq5vhGanqWRkxr
	 yJrFVpC1paOL+oH0zZLaGV6tPX7Ewc+reR2oTSRhY/nIKZrtUVfWE+CmbgzmV17nB4g3U
	 Z0MmoEeKWDSyAzgVeN11nzZrn7cOGSFyz3RQicHoIirqpj5O+kbX/zxXKQRcybS+63RT4
	 iEBVoi84ejF4mAFSD6Twqy9F9XZS2D63rukR1Mc9aLHjHzLVh5zZf6QgIcH8CE+rd10g9
	 OZK8u3tz9l3g9XWExJbGw3tb86kw/Dvnj2GDB5v0qlUqkLRPw4MdalED4HpsPC+8LGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fifvUEZ8F1lSD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=;
	b=CPRjRu+Di3I50htQsrL9zlX75KFRvaH+413D+sYUCoz5vTIbZx4Y5PstIxxwYT+KhoDO
	 S1vBTD0AIqRLNIhmeJAX2C+rXdsraiUe4aQQCWDsbxYgzpKe0CvpFPA6/AWCD+WWUMcS/
	 lCk3DQh5ADLNRobPhzJmItQc7sSMr82cpvW5L+0PXD7n8uUkxbuTzMmPnem0bXWO+tw7N
	 raHggB6ds42YrvvIxehEw6JXEjD0EMBxljzvCFXx6tXwDs9KH6fLn68zmNQ4eZp1bJ6PU
	 5yvQ4PKLZwJT5MRQ65hVjLtVYD3+bvn/b9dbQE68Pp2gP8inWbjvL4m1msjREd9n86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fz/Tm2Rg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bf4QwyE7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEEF60A2615
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEEF60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fz/Tm2Rg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bf4QwyE7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfm1U3460811
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fifvUEZ8F1l
	SD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=; b=fz/Tm2Rg7zXS3SHW/aE9ZO87kUu
	Pm7xUa7oGb1qiaDPtDw0NtRowcBP4cDpC2pHUlveSF2jJaonpH1YOeJAkJ0WOD0F
	kzt+PLBS7h78slDOhqk+ZMasbenqJ1qXaWvT95Qu2frqt/kC18/pf788IJjqX8D8
	0ifxiepIguexRUEVIUBMw09BaJp6X/9keJrekEYV0u5iTWSREYEn/t8FCiO7JnPL
	FWZgJThxjEVtcvY+ANGhaAPz7CzljozVqRC64MPk3uiIG8y/rXOk1Ddbqg2tnf32
	nFiWUOv84sAAEKB7m5GHeK/kOEWyVuPHuu1qmlE4pBYEVJyifD4VYGouMaQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9vxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:21 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd87d8a5bbso31063137.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603441; x=1798208241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fifvUEZ8F1lSD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=;
        b=bf4QwyE7fz3kIkR9SaFLVmWiAsl6vSNaWkxWcwJXoJHB7a1TaaR7Xmguh8AfOqyg7O
         CZ6CYx+yiomv+rvItdTmXRXmvvVkhd11lNkd1H/chcK8V3TyM7ERpvL6Sw/So3/1g2Cy
         FYKF7cZWrR4+XvD8NRgM9JMUQnAQV42mPxMFeIgXmF0Qe5QR4FMRudNqJ7cwpeM28Raq
         fGWr5yPmIP4akVMkhV/1GhRgneZ8Br5jL+UzVsqp7fQOhlVzcEc21KWJ3mz2HXhTgWFv
         ZIu3hrf2uI/yRcjRLaoNTwqQxg6j86Y3e7968P0mptOM34ZY8Cem0V0nKds0U7HjOsNJ
         p+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603441; x=1798208241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fifvUEZ8F1lSD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=;
        b=DEIvkqlXnZP5mqwScIOSspUaG8RJta+2S5YPcB0nEw8T52nSXoJK/7KrziVtaFjDe6
         sxPJftpx45Zp+wsC/D7uGd+EwbPLv8SujiB/AABgp2msRPt+7pVSYsiFtDT/AhOkpt4Y
         lODa6RX2KZwpatCHuGJGIpBsVCJUN8HoLkV2vUNIUZgtY+jWNP39cL28oyuxnLXHBS2f
         PAFGjeh+cQm/PIxrEC3GXTNrnX/LJM2Ug/xhF7Mior6Nf1wHzbRXtEkz15jTrhgZPlts
         Ixh64EEb4w6NxDH8DLtEHaY33moWREmwBoaeBI3QiJoOyStszCRsvxjWT3dXgP9Hn5lG
         EqCA==
X-Forwarded-Encrypted: i=1; AL+hErHJEKwDjpYztG5k5+QLR13b/puZJNg9VzbIKGkjjeYMi64I0DDsre+3qfUqsXqDnTHsoIZVcGK3N88U2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhVvGLzplFiNOODv6Q21g3xHEaT61c5y8xqZg9JcScJwwnsln4
	N7DaKvp3xxQAFxpDYtFGcEUJJToCwDCL4jJIdhbZ2xN1S7sHK5XSLEfpMTNpXwa0lUchyMYmH0b
	9e89RZlLEiiO6wxA0N0Tmu3L4tsvG1sip/ZxjvAha4ge6nE+TzVioSfix39wTzEj+hA==
X-Gm-Gg: AZFdTZdW3ZnHQSa+8ZAfC+KVcYV4XBR964x/mmSmV41LxH47BlQUYpbIWN9avFr3rmT
	xs/ft0vZB5rXd3i3fsDbIatjzLQQa4p6olxvUHBFs4kGeloFBuC2iWFnD6HiXDbqUTkZx10vs37
	GgofkkddcvNv8bOYFAtXkZNevXKypi7tsgxffG5tHl0XK9VOdZ1+8bMZDNiGhXDBJWI9m3js22P
	sdJY6m+65PZkvpDRWw531bbHvWE2Bmmpe8TbDb3mNwc5XsSuuzxNyV6gT8fd0eHySv44xmtwHAz
	CLdlGIFL0Yfe+29XC+g7pUjetdmY0g7O0VbTXGykYUFxo11UtdU00v2t6aTLw+Z3mNFK/tmWd80
	WAYKz3zEXir8+BNFSvztYqnKZiJawSvJ2wE7uzO6R8W3OZfZR7K/mgAMYihVlYmoceVae08aFol
	2+CdAbr7Zm
X-Received: by 2002:a05:6102:3ec3:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7dd6c3448ffmr2429135137.34.1797603441220;
        Fri, 18 Dec 2026 06:17:21 -0800 (PST)
X-Received: by 2002:a05:6102:3ec3:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7dd6c3448ffmr2429093137.34.1797603440696;
        Fri, 18 Dec 2026 06:17:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:19 -0800 (PST)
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
Subject: [PATCH v3 06/10] interconnect: qcom: cam-icc: add the SC7280 data
Date: Fri, 18 Dec 2026 16:17:00 +0200
Message-Id: <20261218141704.3506896-7-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: mdtvrcxihitJd9GVjBu3gf5nYkGJFn8p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX60qhB5HIg0Io
 561JywpTBg2/HOKYIjS4P00q+9Z6cLbDw5C1bRSt+TN+/DqYU70ZA/DQGwwbbZL4ODx1HAeazex
 Y23mrk+Cskf7rNnBqotkcOAMfqCWo3o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXyPLVB1oxIHee
 AuN06XFvBX3RZujNUU2LTxu/Y0Okzr58/BPHA0baIrY6lwmY2EanUDmxITdTyXpd/eeIJA/kvV5
 HkDpmkeMfjsdcSmGSdMWfkJTXNxtAEtYUB+ZTJkXVK51RgrL9tq7qma071Lajzj/VWqhW3whhY8
 F+vIyLKaLAtkRQaHAQfJW3gcz3SkuarHmzY8nqNkIHHOCUzBAdc0zHWwbmqQFxSv8x22hSGtRck
 ioBoWQn/JaNsViB+Q8EpUnwyhJjBQnopmsBlt17yU/BdD+IPJKLO0DZUZem+K4rERYQrjoBWgbK
 KRroYTW6neL+DcD3L5NZ4u6S++9/jkMv98qvnUF7Vj6ZjBKkEByZcmyHKOUumMOwGm4BFKiUvHg
 FPYLfUeTV48Cozl9cG5rghzo6zI8a+WNGcCAweW5DzB/BulUiyKkwVQKjaTGhlblfpRvl+MSukt
 //OzV7OuBfWP2j/UdUQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b254071 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=DHg_8S4HXRWOrcByvV4A:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: mdtvrcxihitJd9GVjBu3gf5nYkGJFn8p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
error interrupt sources. The port list, the rail levels and the QoS
values are taken from the downstream camera driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/Makefile         |   2 +-
 drivers/interconnect/qcom/cam-icc-sc7280.c | 131 +++++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.c        |   1 +
 drivers/interconnect/qcom/cam-icc.h        |   1 +
 4 files changed, 134 insertions(+), 1 deletion(-)
 create mode 100644 drivers/interconnect/qcom/cam-icc-sc7280.c

diff --git a/drivers/interconnect/qcom/Makefile b/drivers/interconnect/qcom/Makefile
index c2cecc63273d..d91b10a94cda 100644
--- a/drivers/interconnect/qcom/Makefile
+++ b/drivers/interconnect/qcom/Makefile
@@ -4,7 +4,7 @@ obj-$(CONFIG_INTERCONNECT_QCOM) += interconnect_qcom.o
 
 interconnect_qcom-y			:= icc-common.o
 icc-bcm-voter-objs			:= bcm-voter.o
-qcom-cam-icc-objs			:= cam-icc.o cam-icc-sm8250.o
+qcom-cam-icc-objs			:= cam-icc.o cam-icc-sc7280.o cam-icc-sm8250.o
 qnoc-eliza-objs				:= eliza.o
 qnoc-glymur-objs			:= glymur.o
 qnoc-halliday-objs			:= halliday.o
diff --git a/drivers/interconnect/qcom/cam-icc-sc7280.c b/drivers/interconnect/qcom/cam-icc-sc7280.c
new file mode 100644
index 000000000000..af25fb63e791
--- /dev/null
+++ b/drivers/interconnect/qcom/cam-icc-sc7280.c
@@ -0,0 +1,131 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sc7280-camicc.h>
+
+#include "cam-icc.h"
+
+#define REG_SBM_FAULTINEN0_LOW		0x2240
+#define REG_SBM_FAULTINSTATUS0_LOW	0x2248
+#define REG_SBM_FLAGOUTCLR0_LOW		0x2280
+#define REG_NRT_NIU_2			0x2600
+#define REG_NRT_NIU_1			0x2a00
+#define REG_NRT_NIU_0			0x2e00
+#define REG_IFE_NIU_2			0x3600
+#define REG_IFE_NIU_0			0x3a00
+#define REG_CDM_NIU			0x4200
+#define REG_IFE_NIU_0_QOSGEN		0x4700
+#define REG_IFE_NIU_2_QOSGEN		0x4800
+#define REG_ERL				0x4f00
+#define REG_IFE_NIU_1_QOSGEN		0x5180
+#define REG_IFE_NIU_1			0x5400
+
+enum {
+	SC7280_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SC7280_CAMNOC_NRT0_WR,
+	SC7280_CAMNOC_NRT0_RD,
+	SC7280_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sc7280_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SC7280_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_PIXEL_WR, "camnoc_ife_pixel_wr", SC7280_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE2_PIXEL_WR, "camnoc_ife2_pixel_wr", SC7280_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SC7280_CAMNOC_NRT0_WR, 16),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SC7280_CAMNOC_NRT0_RD, 16),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF, 64),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF, 32),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF, 32),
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
+	CAMNOC_QOS(REG_CDM_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_IFE_NIU_2, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(REG_IFE_NIU_2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_NIU_2, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_NIU_2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_NIU_2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_NIU_2_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(REG_IFE_NIU_2_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_2_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_0, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(REG_IFE_NIU_0, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_NIU_0, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_NIU_0, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_NIU_0, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_NIU_0, ENCCTL_LOW, 0x1),
+	CAMNOC_QOS(REG_IFE_NIU_0_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(REG_IFE_NIU_0_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_0_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_1, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(REG_IFE_NIU_1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_NIU_1, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_NIU_1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_NIU_1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_NIU_1_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(REG_IFE_NIU_1_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_1_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(REG_NRT_NIU_0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_NRT_NIU_1, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(REG_NRT_NIU_1, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(REG_NRT_NIU_1, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(REG_NRT_NIU_2, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(REG_NRT_NIU_2, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(REG_NRT_NIU_2, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sc7280_sbm = {
+	.enable_reg = REG_SBM_FAULTINEN0_LOW,
+	.status_reg = REG_SBM_FAULTINSTATUS0_LOW,
+	.clear_reg = REG_SBM_FLAGOUTCLR0_LOW,
+	.clear_val = BIT(1),
+};
+
+static const struct qcom_cam_icc_irq_err sc7280_irq_errs[] = {
+	CAMNOC_IRQ_ENC_ERR("ife_niu_0 encode", BIT(1), REG_IFE_NIU_0, 1),
+	CAMNOC_IRQ_ENC_ERR("ife_niu_1 encode", BIT(2), REG_IFE_NIU_1, 1),
+	CAMNOC_IRQ_DEC_ERR("nrt_niu_0 decode", BIT(3), REG_NRT_NIU_0, 1),
+	CAMNOC_IRQ_ENC_ERR("nrt_niu_1 encode", BIT(4), REG_NRT_NIU_1, 1),
+};
+
+static const struct qcom_cam_icc_erl sc7280_err_log = {
+	.base = REG_ERL,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data = {
+	.rate_clk	= "axi",
+	.nodes		= sc7280_nodes,
+	.num_nodes	= ARRAY_SIZE(sc7280_nodes),
+	.num_ids	= SC7280_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sc7280_rail_pd_data,
+	.qos		= sc7280_qos,
+	.num_qos	= ARRAY_SIZE(sc7280_qos),
+	.sbm		= &sc7280_sbm,
+	.irq_errs	= sc7280_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sc7280_irq_errs),
+	.err_logger	= &sc7280_err_log,
+};
diff --git a/drivers/interconnect/qcom/cam-icc.c b/drivers/interconnect/qcom/cam-icc.c
index a63094235f9d..b0d132c75b56 100644
--- a/drivers/interconnect/qcom/cam-icc.c
+++ b/drivers/interconnect/qcom/cam-icc.c
@@ -512,6 +512,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sc7280-camicc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-camicc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
diff --git a/drivers/interconnect/qcom/cam-icc.h b/drivers/interconnect/qcom/cam-icc.h
index dfec4a4a5dda..4d144423442a 100644
--- a/drivers/interconnect/qcom/cam-icc.h
+++ b/drivers/interconnect/qcom/cam-icc.h
@@ -122,6 +122,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_ENCERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
 #endif
-- 
2.34.1

