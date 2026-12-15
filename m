Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329246;
	b=jGKoVk0S5QWUGC6eUxw0UGD4O6v3A6vwWCtVZXHcYZKeA1nVYezL+Q7IhEnv3Dzm7/A8
	 rN+jBisHFSe9axIzQkBhJTwqIQeJBQWhLzLi5MMiTTL3E2k54Hg+943P3W1aJ3uyllmQr
	 NIKEPKreqtDJcp/BXFMuOc7e1a6nd1SOIP7x7HDlKrkHb6lCHLxvMT/d5kNZeWMUepycd
	 oyyrMWLs7TmsZpl/OyvuupxFkqjMquWlOl/6CQzUuQmPnfqitnaPUylNvtjNpVkRNa7Iz
	 UVvMDm/XfBbeArPicMDxmYMkwtuKypA6sOVpi/6qwoP6KYKW34ixQwBbuwgBXDcwATQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
	b=0mjO+f9h4phWReViBNMVe+7e21JmQZkDxj8v3B3vqeQcd9E5iFXb2LFo7zwDDREan4bo
	 JTC9SzvtYr3uOZ1iq4LisW3uqRpIN69PkFx7LjBhmfeqlG6dOEo/a2bssO40tmZgyXUqI
	 TQtGYL9ifUcqiVlvGgLwTJj215t3fjXhbr2rKaSXLZJaWiUkvZYLTDe3yD94wfzNNEfB4
	 cEGcprx18zNvDL/5vrF0/L3wcmZx7KG5o2S9W9hF2cYaGb44Kt79Ag7iB/ay5EJMtoA8S
	 Awky8zr/IF4tcV7KNNN3RPY3W3yrd7XfX61t4RuFjh+AosWmtLZSQvL+69KyAWbq5xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3itSn70;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8VgpVz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CD7606A32E
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CD7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3itSn70;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8VgpVz9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vtSg2170139
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=; b=e3itSn70gpyznAmM
	d4u7EJ+aJtn1hKRLgum7sCo4oeI4DKkSSCFL4yhQ41j3LKhU9d7ARjAR5HRu1z50
	a/XyLmsoXu4UZZPnOTrXKVkf40iBAJ/KAy5hncQFWXVgd0ESz0KaCX53HBdE7biY
	TwcETeTow3UXp5zJFPgyR+UgQdv7x3Tu3QKCTZMABhaxqoFrFKz6fpByOupGTTXj
	zzsTSvfRqG04UgbWgjK0eCyJs7a+h9ULbsVCqhD+JNHYuD9zmijgXTXjsmm1aANJ
	vlngUG7YeTZWA2MtC4l1f7XvwCiIQGZDLlEVuNUdtf0iS4I7pl5jQPF4NR39c/Rj
	tXO5hQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9qs6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:25 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921df40991cso5763536d6.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329244; x=1797934044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
        b=g8VgpVz9lptRU0mi4qYsZ+aTisKZYPScosKNUZCQQKQVXvMdeBv7sqQkhev1d4t+R8
         sEqb7UFsaw+lgk+lWI5OX93hCaIstMuPltskmkukWkL2IfOuMvFjKLVMKs1KBz5DRgnl
         crJfFkHwrPlWRmbdJQJlaJPseY3gLCpUa9NZ2gGE5wSl2vOI2McJWc8dV/iFjGDs09YB
         kXCXAiZsGscIuzsBqgqngt43Lcu2yHh75Oa5+bRKxHdu1LtlwckfNng0DbXZTSH9nprO
         1YJ52EVmSYbTPPmhXRXp0i5h0ejRl+Ltu4TaOMLbiUfeXf0qKGjEC+B2qGQwau+SJmxW
         jdPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329244; x=1797934044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
        b=o76BHAntTpKqjCyPKP5Cul1oKXrP2zE3N4tabwp/8xe8DGg0phRXgSi5G1Q83SHG94
         URM5sm4n+qzCXNrgY9cBpqqg1R2SgHREeKsSAD37ak2CqZV56QQaKWHd/UEQsZhbcJah
         6vFGV1NSB2AMChA9q04Zj8hJ0+x5TVBnXtCQhvI4/j29HRjsG3jiyiCLALgWFg5hDoHE
         Yjn1rZbIk75g2YsclUKtO7eR+Qxv+0YMot+fSz7La8AX194WJCHURcYz1+O2GnV1Bnrh
         xAsQkI7ApdP+cZoeZ0HxOnXi3Gp44rOnv5sItcRbDMVF7fTjUHiT0XWHSW1cTH/mgX8d
         U7Pw==
X-Gm-Message-State: AB4q+uEKVzaQSHirGYaq1wKYRcaYYpVQ2I3DOoRpO9ppRGmHMvPS512p
	C1gEn8p9ZEE2DtJ7N3LFypLbecwArDjtXQbzYaRy6fZHjQrGzJgshyMQROixOUjDsaoeKjNYS68
	IPFkHumsDFsF4egAWz7p4M0184HZ40OZs5Cv0qegcxz4ShKlpFeIhqwz9hk/KG8R+Ww==
X-Gm-Gg: AZFdTZc/AvSy1phLk3BpzE/Sg8dQJjn+rNsdyZAVvcTb5xIpwNpFQCEy2jwkGDTlwHQ
	yAHqjGYQ9sl6anPsHV5HtFh7LBOM0rPqhnskXRqwDpQe0TM7ZML4pu+oYX1m3YsIbNVtBrIfZSx
	EyK8vGNn7KknFa7iOm71T7JkLavPCU/ql7dQqYMf1Iixu1yclY2hvHHioAFQeHHuhtXPV55eA7+
	ydtfCUHOT4z6D3zyXH1zkq2U/nvdgPzwzcxfG3VjuLsSDWqCJjO9xZZnKuYLSpiZ9EnnUW7wtTW
	U3m6UxcOPX0H0yp6nlksVJMJSJygL3tvVMWYMaxxuNeiM9jmkfvKnUytgUpXM3mxDfrXhKhKWh1
	K0lKZ5hisjWYHM6p8lJjoBTy9uYMcK/AcBQztXkw5y87Yriq71/w580kdsdtQTqdFaycS/sLaeD
	Sv9JzsrZxXsZ3Qwn5DEpnuBaYGxiRAUo8v1JH7BfimhEQ4i0MdwdhMOdc=
X-Received: by 2002:ad4:4ee4:0:b0:923:e754:d7e6 with SMTP id 6a1803df08f44-923fc160391mr174124256d6.54.1797329243835;
        Tue, 15 Dec 2026 02:07:23 -0800 (PST)
X-Received: by 2002:ad4:4ee4:0:b0:923:e754:d7e6 with SMTP id 6a1803df08f44-923fc160391mr174123776d6.54.1797329243206;
        Tue, 15 Dec 2026 02:07:23 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:51 +0800
Subject: [PATCH v2 3/5] media: qcom: camss: vfe: Add support for VFE 900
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
Message-Id: <20261215-nord-v2-3-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
In-Reply-To: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=8462;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UwVcIOqA2pp2ue6SexVdL874deTkPNsXabvtcfCCiFc=;
 b=A5zOBhhn3OYbmZjCcuJQ4ToTWZAQ33UneqQoiVyrUOJxHlbQc4nOCI3tp2Wm4uP5GkTGDlCXG
 8lLYsCA5tWtAYZoq9GnQJjtcAzf9+oabRu3Obeu8Kr1RI/zKjiRyFA/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXwTk2/eNF1jSp
 BEz9bcs5fi5sS169Wd0hx7nHul0vM7Ie9ItI/zx6MQDs+HsANzl64kDrPXhXTvbKcmxklOWOmsO
 9aZdKFW9d5hJer39VYonzpbXQBteTxY=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21115d cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dxflWE1pKZC5DUHSKu0A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: tA7EJt3fqEeG-3P9BrFjmctrPyO2hxdY
X-Proofpoint-GUID: tA7EJt3fqEeG-3P9BrFjmctrPyO2hxdY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX3f399OLELXbp
 dR+MImb7SaNJaUVLwlnxL3lY76GVinHIDAF11FL9wwKcBK60dZ6Ztj06kKzB9sLxza59vEBYTS+
 Phyr2VepO5lNGSx7afbTu8VbebgdbfvGrT4ds68+0q955w2CvDJoK53LgfdvFK0MrsOEzMcNpzf
 zqqPWVxEQeKQtJBE5/pSbcdQRQmrKZ9mPprU9fK4/mc2/bWE5jWpDXMy89JNELrP3q+mERWlUwm
 k7+sW7/9fvQCF0hpqVCWDth9D0DGNvaHyZcLEJMngg9Yn3+KhSPZ2RC1PlxUFkI+tbPpcIHwMX2
 zNk48eOjs9NHt48A8L+tdw6cKOQ+WVvk1lLz4gVIz/j26juZwrBCEXJsaIvhErXSNkBC1nrkZsB
 MGn/Gcr8QsG2j1P4xoq9uwgzVWygJ2bVO44KtjBtLdR5vwQKR8tCyFA1P/HDlJVnWHVOKeX7iIu
 c4yUDQXwx4QZiknRqhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

Add support for the VFE 900 found on the Nord SoC. It is programmed
like VFE 1080, but the bus write registers are at different offsets,
the CGC override of the full IFE is split over two registers, and the
address registers take byte addresses instead of 256 byte units.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile        |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-900.c | 210 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-vfe.h     |   1 +
 3 files changed, 212 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index f8b455f285e022675750d022b57b2f0a2beb8e44..837aa877cc7757a51e47c2ee8dd0d8684c06572f 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -27,6 +27,7 @@ qcom-camss-objs += \
 		camss-vfe-340.o \
 		camss-vfe-480.o \
 		camss-vfe-680.o \
+		camss-vfe-900.o \
 		camss-vfe-1080.o \
 		camss-vfe-gen1.o \
 		camss-vfe-gen3.o \
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-900.c b/drivers/media/platform/qcom/camss/camss-vfe-900.c
new file mode 100644
index 0000000000000000000000000000000000000000..de1dc90699aa8b3ac585c4135cb477cec025b9a7
--- /dev/null
+++ b/drivers/media/platform/qcom/camss/camss-vfe-900.c
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * camss-vfe-900.c
+ *
+ * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 900
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+
+#include "camss.h"
+#include "camss-vfe.h"
+
+/* VFE-900 Bus Register Base Addresses */
+#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x400 : 0x700)
+
+#define VFE_BUS_WM_CGC_OVERRIDE			(BUS_REG_BASE + 0x08)
+#define		WM_CGC_OVERRIDE_ALL			(0xFFFFFFFF)
+#define		WM_CGC_OVERRIDE_LITE_ALL		(0xFF)
+
+#define VFE_BUS_WM_TEST_BUS_CTRL		(BUS_REG_BASE + 0x144)
+
+/* Clients 32-39, VFE lite has no such register */
+#define VFE_BUS_WM_CGC_OVERRIDE_1		(BUS_REG_BASE + 0x148)
+#define		WM_CGC_OVERRIDE_1_ALL			(0xFF)
+
+#define VFE_BUS_WM_CFG(n)			(BUS_REG_BASE + 0x800 + (n) * 0x100)
+#define		WM_CFG_EN				BIT(0)
+#define		WM_VIR_FRM_EN				BIT(1)
+#define		WM_CFG_MODE				BIT(16)
+#define VFE_BUS_WM_IMAGE_ADDR(n)		(BUS_REG_BASE + 0x804 + (n) * 0x100)
+#define VFE_BUS_WM_FRAME_INCR(n)		(BUS_REG_BASE + 0x808 + (n) * 0x100)
+#define VFE_BUS_WM_IMAGE_CFG_0(n)		(BUS_REG_BASE + 0x80C + (n) * 0x100)
+#define		WM_IMAGE_CFG_0_DEFAULT_WIDTH		(0xFFFF)
+#define VFE_BUS_WM_IMAGE_CFG_2(n)		(BUS_REG_BASE + 0x814 + (n) * 0x100)
+#define		WM_IMAGE_CFG_2_DEFAULT_STRIDE		(0xFFFF)
+#define VFE_BUS_WM_PACKER_CFG(n)		(BUS_REG_BASE + 0x818 + (n) * 0x100)
+
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(n)	(BUS_REG_BASE + 0x830 + (n) * 0x100)
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(n)	(BUS_REG_BASE + 0x834 + (n) * 0x100)
+
+/* VFE lite has no such registers */
+#define VFE_BUS_WM_FRAMEDROP_PERIOD(n)		(BUS_REG_BASE + 0x838 + (n) * 0x100)
+#define VFE_BUS_WM_FRAMEDROP_PATTERN(n)		(BUS_REG_BASE + 0x83C + (n) * 0x100)
+
+#define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x860 + (n) * 0x100)
+#define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x864 + (n) * 0x100)
+
+/*
+ * IFE write master client IDs
+ *
+ * MAIN C0/C1/C2/UV		0-3
+ * PIXEL_RAW			4
+ * W_IR				5
+ * AI_1 C0/C1/C2/UV		6-9
+ * AI_2 C0/C1/C2/UV		10-13
+ * HV_DS16 / HV_DS4		14-15
+ * STATS BG_IR..BLTM		16-27
+ * RDI0				28
+ * RDI1				29
+ * RDI2				30
+ * ...
+ * RDI11			39
+ *
+ * IFE Lite write master client IDs
+ *
+ * RDI0			0
+ * RDI1			1
+ * RDI2			2
+ * RDI3			3
+ * GAMMA		4
+ * STATES_BE		5
+ */
+#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x1C) + (n))
+
+static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
+{
+	struct v4l2_pix_format_mplane *pix =
+		&line->video_out.active_fmt.fmt.pix_mp;
+
+	wm = RDI_WM(wm);
+
+	/* no clock gating at bus input */
+	if (vfe_is_lite(vfe)) {
+		writel(WM_CGC_OVERRIDE_LITE_ALL,
+		       vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
+	} else {
+		writel(WM_CGC_OVERRIDE_ALL, vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
+		writel(WM_CGC_OVERRIDE_1_ALL,
+		       vfe->base + VFE_BUS_WM_CGC_OVERRIDE_1);
+	}
+
+	writel(0x0, vfe->base + VFE_BUS_WM_TEST_BUS_CTRL);
+
+	/* The address registers take a byte address on VFE 900 */
+	writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height,
+	       vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
+	writel((WM_IMAGE_CFG_0_DEFAULT_WIDTH & 0xFFFF),
+	       vfe->base + VFE_BUS_WM_IMAGE_CFG_0(wm));
+	writel(WM_IMAGE_CFG_2_DEFAULT_STRIDE,
+	       vfe->base + VFE_BUS_WM_IMAGE_CFG_2(wm));
+	writel(0, vfe->base + VFE_BUS_WM_PACKER_CFG(wm));
+
+	/* no dropped frames, one irq per frame */
+	if (!vfe_is_lite(vfe)) {
+		writel(0, vfe->base + VFE_BUS_WM_FRAMEDROP_PERIOD(wm));
+		writel(1, vfe->base + VFE_BUS_WM_FRAMEDROP_PATTERN(wm));
+	}
+
+	writel(0, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(wm));
+	writel(1, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(wm));
+
+	writel(1, vfe->base + VFE_BUS_WM_MMU_PREFETCH_CFG(wm));
+	writel(0xFFFFFFFF, vfe->base + VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(wm));
+
+	writel(WM_CFG_EN | WM_CFG_MODE, vfe->base + VFE_BUS_WM_CFG(wm));
+}
+
+static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
+{
+	wm = RDI_WM(wm);
+	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
+}
+
+static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
+			  struct vfe_line *line)
+{
+	wm = RDI_WM(wm);
+	writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+
+	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n", wm, addr);
+}
+
+static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_reg_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_reg_update_clear(struct vfe_device *vfe,
+				 enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_reg_update(vfe->camss, vfe->id, port_id, true);
+}
+
+static void vfe_addr_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_addr_update_clear(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, true);
+}
+
+static const struct camss_video_ops vfe_video_ops_900 = {
+	.queue_buffer = vfe_queue_buffer_v2,
+	.flush_buffers = vfe_flush_buffers,
+};
+
+static void vfe_subdev_init(struct device *dev, struct vfe_device *vfe)
+{
+	vfe->video_ops = vfe_video_ops_900;
+}
+
+static void vfe_global_reset(struct vfe_device *vfe)
+{
+	vfe_isr_reset_ack(vfe);
+}
+
+static irqreturn_t vfe_isr(int irq, void *dev)
+{
+	/* nop */
+	return IRQ_HANDLED;
+}
+
+static int vfe_halt(struct vfe_device *vfe)
+{
+	/* rely on vfe_disable_output() to stop the VFE */
+	return 0;
+}
+
+const struct vfe_hw_ops vfe_ops_900 = {
+	.addr_update = vfe_addr_update,
+	.addr_update_clear = vfe_addr_update_clear,
+	.global_reset = vfe_global_reset,
+	.hw_version = vfe_hw_version,
+	.isr = vfe_isr,
+	.pm_domain_off = vfe_pm_domain_off,
+	.pm_domain_on = vfe_pm_domain_on,
+	.reg_update = vfe_reg_update,
+	.reg_update_clear = vfe_reg_update_clear,
+	.subdev_init = vfe_subdev_init,
+	.vfe_disable = vfe_disable,
+	.vfe_enable = vfe_enable_v2,
+	.vfe_halt = vfe_halt,
+	.vfe_wm_start = vfe_wm_start,
+	.vfe_wm_stop = vfe_wm_stop,
+	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_update = vfe_wm_update,
+};
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6fc052c3f4ab4215e635167f6da95..a9dbbd2434cadc0d39644de6e607f9e5631f4632 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -252,6 +252,7 @@ extern const struct vfe_hw_ops vfe_ops_170;
 extern const struct vfe_hw_ops vfe_ops_340;
 extern const struct vfe_hw_ops vfe_ops_480;
 extern const struct vfe_hw_ops vfe_ops_680;
+extern const struct vfe_hw_ops vfe_ops_900;
 extern const struct vfe_hw_ops vfe_ops_1080;
 extern const struct vfe_hw_ops vfe_ops_gen3;
 

-- 
2.34.1

