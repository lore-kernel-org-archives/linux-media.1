Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533241;
	b=T1vOeM16VQhThtmu+pgEIYqq3fm1Gfrp6Vwd74w7Tz5/Hk1oQ7M2troAOeOJdqyvfVEy
	 lLVa9fMvVSVmsoDU6gtSOqjdI8B3U6IiTa3g6Y8dh0NZWEOHn8eJtWnQigUYovEXHR6Qc
	 zlNmOR09vbT/RnwwfJ/X3ZuLcMSKGXuFghoLfRLsWQQBqXnrso8YpGm9Ki6lPaCPg+d5q
	 vqXKMCuDq/t6b4A/BZHUzvT7pa5t4ccZNeaCCanMH3nXbxLNNr65jv8zJukCtC22Ave35
	 qJR+BgiqsJpEz41vd+eHBnHiLhZ21EjlSvVBP4XF+fd725f82Pk13v8iu7lSal9pfBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cTdx/tEGISgpTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=;
	b=n3VlJa/u0vArd2l6QZO8Wy2qq1tiI0RRCS28fs7ywVMpFqEpaxhtg3lwN+5MiLNQ04AA
	 DG96iGTxBcqzMRxe+vO7GzM8iXBBmVwbNDhy5aeGSRvuHdW7AMt+2N71+MjoIHBPMm2eA
	 VeN7+wV0YQAurSQ77QJn401i+pF7UBRAyw7R2I2e0YHJxViymfRneqN4mR0/jc+szrpzu
	 6Cb95dTVs6+temZKEZwD8D2ZDrVlnE5gLIpv/6OgHpc2G4J7G1K50CtTzZpf3pVVVKYdV
	 39G0ajvefV64WelaGF+qZgTEfvd3WGwvQubZ7PaBsmnE47BZLD/VPgpEXfH1JSqjT4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHcXs5df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dWeJTeVi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB71606A32D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB71606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHcXs5df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dWeJTeVi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8kMU674027
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cTdx/tEGISg
	pTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=; b=aHcXs5dfLnvPr0RRVLKY9yhsNvU
	PYZ8HdQXguuHeJP/ri/7Bv1e9MfGhFbQyP7BXVASuNk61MubE1d9BwdiZMrm/QoQ
	t6lXGrP4uX3Zu95xt8jiayOk4xAFxRFK8urh8JM2PTnDDvnO5/sjTm+isfcDKFSS
	wpo/sbEcUl6lmQds/e/YuxUqZlpVKx3OjkgKfs64no+z2a2GkHye+qvV/l42heX8
	BVBFjfRnSWziI3teCiATSHY08l7gtcGT/42aeGyIA2SXtJDH9uDitsS0kcNCP7wE
	VUUw1doEMTsvh9lpEcohZ9lBvE0YdGC1rLUPqRGon0wqDmEo6aRRRWU0e/g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdcea6h7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:19 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so782981a12.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533238; x=1798138038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTdx/tEGISgpTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=;
        b=dWeJTeVinCgZw9hrLFp3RnFdVpISvjJdy2eHsbRg8nmdgRaLU9xAEgs8x44vt3IYRR
         b+3aL7GMntoiZPheXapGo591Gb/FglCcwNEIYHEdksjqCtc0ovDB3TdpnTdZN5OhwC4q
         y6r6ZqhEim6MKCytuMYJPYCzA0BmqBRRtOa102Vj6NmG6yJ44mIfVJWIMnVLXgnuPHQl
         q6mwHl+QmIW9q5jy71v2iJ1JVIq/Xes+E1QC3EbA52bI+jASuQdjFDh2EN6ufRvbbCUA
         m7vF41bxTTgEkuKvtfGLQJvkUg86BVaE1VCmMWZTfz42jJygM7ckBwX02FNZpHyODSdX
         V2cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533238; x=1798138038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTdx/tEGISgpTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=;
        b=ktrHnz4nX3m29h5o7AVxXiVtvuPnpJMWKDA9lLdbOIs+7prpDvZgdotGqNrGEDzipc
         Yvcev8w5YIkfoP1iMJ4PyNwSzbXE1rFu3OmG9pvRonSltW7lpzvwJps9uCLRwCFKbiiE
         /BUJ5Qy4t6/1s/tbpeRYqELfQJRmkPyccInfp3aRh9CWgglzG06o1hepQ1RZHIy6gwn8
         dLrED2UTR1L3pU92e3cCRJYyCcBeQEdPFlT8x3+q9983zOpvyGu3b007crcpB0W4b3eo
         ANBYN/hcn/r6Z/q2NByPsr986IbOlrZIgJiZOK6NacPQHIcSHNaI8HV2Nu82GOgbsOhT
         QS7g==
X-Forwarded-Encrypted: i=1; AL+hErEE/FZfAAjX5CUBdPPoEHLtOJc8EK8q8paokBhVs7FmZxVgyWQsjuBZ8ar9DwcvYPLhqmQGwcwd4M9EDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvIMh4Q2jSmqhNeRKgL2GppmyuScVYIEWSwJYy90Zx6e34YaPH
	YmIOY9e7EOzRCdzNTaxB9OqqgaIFxQWEifGdoBlhpbRYtcFTHuedVqFUAzkJNfczSi2tbz01imU
	oF6OfFQ2Wa3B4F/vcrN/jQ22ucgDWtLp7YChBMfZCEImntyGdBP8tlGiY2My87Ydb2A==
X-Gm-Gg: AZFdTZdhcI1bMk0ZM5jnvprDymwXDnrQ+rjKnifRpLvdl4HvfuWi55v1XZkDXTW5YGI
	j/7bN3veYr1QxjR9Oj+mEeRvuUIaNDQ6lXjsV3u+zkgtkEAr07ebhFPxCqo8rHcuv6ya0IIHUKc
	09R0wMT/JCv8PbpkBnSDCHG9FsOz2GE3/UAkxgtIrA/GLEd3R1XA7kseVeRvwBP0g+7sRbKyFKb
	hEVA5EyPE0sn4rF/twOcWaX3B//2jjG0wJcIR5s1DcG9If8pYRK9lQ7HPsdtAvuNiIiWevqWnjU
	dwbiLoaP1HkAIE6Zkp5ag8yJgiJL9rm5GxSDGAM6mmMOaBFSoEDKBopOtXy3YrTyx4N08sX8oi5
	UDVoNL3aA44x8t7PHCzz4Ju2gXgyODNwL6BYavMWxDobrNZ1Vu83zQ4S8IwFIdJikfBwbkUNnGM
	wVUNyvv4AG+/K6
X-Received: by 2002:a17:903:4405:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f55142bc82mr22216085ad.52.1797533238412;
        Thu, 17 Dec 2026 10:47:18 -0800 (PST)
X-Received: by 2002:a17:903:4405:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f55142bc82mr22215975ad.52.1797533237912;
        Thu, 17 Dec 2026 10:47:17 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:17 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 02/36] media: qcom: av1e: Add the AV1E platform driver
Date: Fri, 18 Dec 2026 00:15:50 +0530
Message-ID: <20261217184700.2460913-3-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242e37 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ALZ3QL705983GaaRn2IA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: li5fzppojYhgcdEwdxFHT4G7L5JElRtb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX29MXoVydGJrl
 RcZjH0dMhYAU0cqVTaJwXTRYQfsGM7Yie2PosRVUa4I+arh3H96Q/pw2hzaYw/Jqjlzv8wveDwq
 /60hQKGL1Y0OHivatdTBqaNNWCfiPWI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXx61BoZ4lFNFI
 hZrOl3RKzfJgqtRT/MuJQgDxus/rw1Gd+OXNWNwAJ53x47T5b8EQmch63IdP/Yo2lQiLY4PIwyz
 nTRq5ljAt1+Mjkq6He096trLryTNSpTRFRtfK7OPyPxm+Ww6cCjHMj0npoRumyT1wtihJEdsIsI
 eVbyqNSDSADucxnKn2r6484nV1T2wmCjL8zCfZDOJs2DvjDPjAjDdkqJvgEKvwX1ccOfWoOn5ZM
 blKIU9iUFA2QDcCpKS9pyWqAXE97na8SkqtYlj3/kGq6fiNqesNtsNnTJmif/TAHbjY5ALkEaP6
 SZ5fPoYNi3jW2p7DV/s53v79xH8f6MyIIA0EsvMJL1JV6SMWzUdlFfvvPDT9y/V/dm9/za3DVgR
 J9f9SRCyduG1xL8OeVGx1v9GCrZomTU6Xjd1Y+yiRhFBrGhUhQcx5SYf53NTVnIDKi2v8mxPKiv
 ufzy8lvY/OAAv1jOaiQ==
X-Proofpoint-GUID: li5fzppojYhgcdEwdxFHT4G7L5JElRtb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

AV1E is the AV1 encode accelerator of Qualcomm Glymur: a Chips&Media
Wave6 VPU in a Qualcomm wrapper, with its own clock controller, GDSC and
firmware. The firmware is loaded and authenticated by the secure world
and is driven over a host interface (HFI) of its own.

This is the first patch of the driver. It adds the Kconfig symbol and a
platform driver for qcom,glymur-av1e that maps the three register
regions of the binding: "top-noc" (wrapper, top level and NoC
registers), "ubwc-rd" (UBWC read client) and "ps" (Wave6 core). All
register offsets used later are relative to the wrapper.

The remaining resources, the V4L2 device, the firmware and the encoder
follow in the next patches.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/Kconfig           |  1 +
 drivers/media/platform/qcom/Makefile          |  1 +
 drivers/media/platform/qcom/av1e/Kconfig      | 13 ++++
 drivers/media/platform/qcom/av1e/Makefile     |  4 ++
 drivers/media/platform/qcom/av1e/av1e_core.h  | 26 +++++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 69 +++++++++++++++++++
 6 files changed, 114 insertions(+)
 create mode 100644 drivers/media/platform/qcom/av1e/Kconfig
 create mode 100644 drivers/media/platform/qcom/av1e/Makefile
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_core.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_probe.c

diff --git a/drivers/media/platform/qcom/Kconfig b/drivers/media/platform/qcom/Kconfig
index 4f4d3a68e6e5..c834aa12e226 100644
--- a/drivers/media/platform/qcom/Kconfig
+++ b/drivers/media/platform/qcom/Kconfig
@@ -2,6 +2,7 @@
 
 comment "Qualcomm media platform drivers"
 
+source "drivers/media/platform/qcom/av1e/Kconfig"
 source "drivers/media/platform/qcom/camss/Kconfig"
 source "drivers/media/platform/qcom/iris/Kconfig"
 source "drivers/media/platform/qcom/venus/Kconfig"
diff --git a/drivers/media/platform/qcom/Makefile b/drivers/media/platform/qcom/Makefile
index ea2221a202c0..f5835ae5cf26 100644
--- a/drivers/media/platform/qcom/Makefile
+++ b/drivers/media/platform/qcom/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
+obj-y += av1e/
 obj-y += camss/
 obj-y += iris/
 obj-y += venus/
diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
new file mode 100644
index 000000000000..2ae23ba452bc
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config VIDEO_QCOM_AV1E
+	tristate "Qualcomm AV1E V4L2 encoder driver"
+	depends on VIDEO_DEV
+	depends on ARCH_QCOM || COMPILE_TEST
+	help
+	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
+	  AV1E hardware AV1 video encoder found on Glymur SoCs. The driver
+	  translates V4L2 requests into the HFI protocol of the encoder
+	  firmware.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called qcom-av1e.
diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
new file mode 100644
index 000000000000..bc25d6a705c2
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+qcom-av1e-y += av1e_probe.o
+
+obj-$(CONFIG_VIDEO_QCOM_AV1E) += qcom-av1e.o
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
new file mode 100644
index 000000000000..a19088a09a2f
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_CORE_H__
+#define __AV1E_CORE_H__
+
+struct device;
+
+/*
+ * struct av1e_core - AV1E core
+ *
+ * @reg_base: wrapper TOP + NOC registers (DT "top-noc", wrapper offset 0)
+ * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
+ * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
+ *	offsets are all relative to the wrapper.
+ */
+struct av1e_core {
+	struct device *dev;
+	void __iomem *reg_base;
+	void __iomem *ubwc_base;
+	void __iomem *ps_base;
+};
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
new file mode 100644
index 000000000000..b1cf075431fe
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+
+#include "av1e_core.h"
+
+/*
+ * Glymur DT splits the wrapper around the AV1ECC block at 0x20000:
+ * "top-noc", "ubwc-rd" and "ps".
+ */
+static int av1e_map_registers(struct platform_device *pdev, struct av1e_core *core)
+{
+	core->reg_base = devm_platform_ioremap_resource_byname(pdev, "top-noc");
+	if (IS_ERR(core->reg_base))
+		return PTR_ERR(core->reg_base);
+
+	core->ubwc_base = devm_platform_ioremap_resource_byname(pdev, "ubwc-rd");
+	if (IS_ERR(core->ubwc_base))
+		return PTR_ERR(core->ubwc_base);
+
+	core->ps_base = devm_platform_ioremap_resource_byname(pdev, "ps");
+
+	return PTR_ERR_OR_ZERO(core->ps_base);
+}
+
+static int av1e_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct av1e_core *core;
+	int ret;
+
+	core = devm_kzalloc(dev, sizeof(*core), GFP_KERNEL);
+	if (!core)
+		return -ENOMEM;
+	core->dev = dev;
+
+	ret = av1e_map_registers(pdev, core);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, core);
+
+	return 0;
+}
+
+static const struct of_device_id av1e_dt_match[] = {
+	{
+		.compatible = "qcom,glymur-av1e",
+	},
+	{ },
+};
+MODULE_DEVICE_TABLE(of, av1e_dt_match);
+
+static struct platform_driver qcom_av1e_driver = {
+	.probe = av1e_probe,
+	.driver = {
+		.name = "qcom-av1e",
+		.of_match_table = av1e_dt_match,
+	},
+};
+
+module_platform_driver(qcom_av1e_driver);
+MODULE_DESCRIPTION("Qualcomm AV1 encoder driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

