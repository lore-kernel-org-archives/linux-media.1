Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533251;
	b=og0d9JUq9sz1mpymmgn/z9zgq/wKNq62h0dSzeHP9A81H7fhzyXxZkhN9ZTyWA/tXlSi
	 FAq1zwW7le8wtWphebTmuF2e/ngSQKkZbkJl8HtTM7x//7+wweYIEP1FKWBUApohwjVxV
	 dI3VKk7djJvxUjHngft2MG3z2udYopBXsBBxpO1Ar1PBHbLyM7bYxHLp9VNF2onRbzsc2
	 mXv5sPiC+A5/9LLkM1Npae+NtTKjpOsRIHSOrPQdz6Vb9JMb8Oh9zBGitFSmMddhMHblz
	 2wvWNXgTEcNz/yH+9H7rQW1oXXu7y1Vuomf5Y7hYKIeQ2K39gokQAQzU41LXBwA31UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fjljKMQHNHU1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=;
	b=wPJ+NfxqQPn2GU/0UOpLU66frRp9Pguat9dAK13Q99ZE38i/WQ1pfDXDCT9CTfO3l9SK
	 E/+5fhbCbi195x6uetDn3MClxTyQiOZXf2JM0dXyQflGHsNcQp3jxxQ4DDrmS8lvpIeuD
	 L3wO5tVadGbsQVS4X4y1esy+UE5p29HEdczdPceeH2NlJ//WTLqWbKCk1O5rM/c26afX1
	 VuIb3KI5y8Jwz2WcN/UcFLXC0xbQduoy6ekS3l1UX6VieLgWQDcwnnVh6QwJGlC8z1EZy
	 sK3n+HbwowJu5EFD8vzrrmXjTp7o4Ahp5bvGDB54fMrSII/7wnDKw9Mk8kHONI/bkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m/4sQnJz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNuDJc5q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E34D606A32C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E34D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m/4sQnJz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNuDJc5q
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Zhb891259
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fjljKMQHNHU
	1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=; b=m/4sQnJzpMQThxQ3XKjz4oWbwNl
	kwIVuTKcGXduKpCK3qOYhbCTErTT77u+cn8LgggtBtHjTrA5cTTycXVrIi1EUkMP
	vs5nsNYYjV2BIEM7pEIpLh8k/OHrA0dX6PVMMRuBQwgEtbDro0fy7udTZYrwUnY0
	6AW1tpyfXjgdSLf0aUXZlYIb4AiPtH40ipU7+vm4s8E05e0ZuBu4luWoWbjg9SAX
	h7+jqHI/29Omf9vPKNGtU3XFEhzN+GF8ZZNfoJd7SEVFoNNRYyyTwTaiM7AJfWdD
	tJhiwjs0dOrv6bM7kXJuXlVD9L1dTmgVxaIGdP7obDpPPv6qZuid6LDPFvA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s20dt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f533b196e9so12867765ad.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533249; x=1798138049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjljKMQHNHU1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=;
        b=SNuDJc5qv1CSQW7YzCvz9P+2cUbBtKczSqdKGkVK8H3mVz/GZofwGgs5n+Dqv/dkyz
         Y/O+eKbq9idWJK+xfGSuKGodi348/Hgi+KRZmJoglJr3L4cN9uKXfdbp1iezqAZfPAcp
         FUN+0LvtdVttKiO5n3L6hiQfZJtKk83DElemcEawPyPpnSU4M55e/H0IEnPlQKIgz+P1
         3NM6fAvU+dmF/LB1ku8SHkyDWYS2wq2kZZVZQ9/crv1g1uVzzHvVhl4lpABL7jAcilHL
         BWXuY3aTz/z8Rv1GdzlPB5XxhMo7ODQCzUC7rCc5n/xYS5F2uidtHPlGi91th6KQj56f
         kS2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533249; x=1798138049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjljKMQHNHU1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=;
        b=GgJ4jgjSwE9O8IJtmrrYWe6yzgg11zPBXTpNZ8I9FOBeTbtotFUcrEeB5dORNt8OKk
         vsOS8ZQvdioLwpAKpVMe7O0cjA48STkOhkj1rCKmUNFEZPIvgyvRwZ6ISYFMoYCPs4LC
         gVUSpQqh+51eqQiH+LsEaGIyH8bL0xkfQCDOhIMzfsjoWJJz7blzHPid1KjRqgxHjzA1
         izftjRtDvJxlqfZsx+7zvwK0HYXw9HYtdkw35hwOlqYpif1Wxw2rwIoADu27uHl63FNd
         7iBBHcBvd2k1MhF3MtAA4NpcbuPCNt6lFfHkJWLhw+y3NJBLc2Wh+CSYdFHXrMIsWmXf
         2+Kw==
X-Forwarded-Encrypted: i=1; AL+hErFHVb77qF+ebyBXwV6kDwZecHvcDO1eQJDiu5fLzHfMoRAcMe2Wcou9aah0aw5imfFM1VV51ezsuQ5VuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRxYztWsXnY8xz6A9oZcVHr5IkEj3q4/ym66IcdrkO/4o5MdAJ
	b99bat3lNbOoS2/DO8JYtkiEciwSMbYQ8B/BTtk9q6SqZqR6BKpGK8DQZZi81ZI+VGMfS65ai32
	b7XddFLYFpffZfQ9aWZuLoaABuno3VednTPshXW11kfHnAOviw8kovTLKv0jHqkzSUw==
X-Gm-Gg: AZFdTZcwP4ItQNyr7ANTZsho6WvB9476MqM1qKX0hMbKTHdvqFLJvI3MmK/R8NxLaaR
	cEFNqj4FwJTAFRwKvGng7jGCATTt67Mp61iQL9Jxv1wvwZdpedm54lNw/Aq6i7hq9QzvCakJz/i
	yj2mIJRoefqNqKXl8dP0Pz0K8Ec9rI0RHMrUq3++Yy/qPGGETLaUM10aRcQdYN77TkRrSBlWGMG
	wkiDpcUBG1ijlIj0H7Y09iToFBC594iOQz9Z7lAFqon5xRZVnw5/fzSf+d0OzatEnGm/7x32n2i
	6O5MX4ATNyvBvXuTFIMN6pO3hcnd9uSK3+r+RD8PMXK1HLJevDt3pObOIgO5l3gf5RgEdKuEjxM
	K1IxBKvmytTuXQbeIN6+e+uHJcPq41VvMgXq13NppEAv5Ks1MeYwPR2tt7mbCuJJo2bzQ+rQA/v
	u9xZjKPDag47df
X-Received: by 2002:a17:903:26cd:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f548b6205amr24121845ad.19.1797533249144;
        Thu, 17 Dec 2026 10:47:29 -0800 (PST)
X-Received: by 2002:a17:903:26cd:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f548b6205amr24121655ad.19.1797533248622;
        Thu, 17 Dec 2026 10:47:28 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:28 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 04/36] media: qcom: av1e: Get the power domains and the OPP table
Date: Fri, 18 Dec 2026 00:15:52 +0530
Message-ID: <20261217184700.2460913-5-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: HxYQL69AgI2y1aog_U1r_uNftEnzxnQm
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242e42 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=I6dgH6htqeRECEjJU4kA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: HxYQL69AgI2y1aog_U1r_uNftEnzxnQm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1CkjnbJerH6K
 CsrmXG4zYYwaaWmu/FnMZwek4Hh4Gl8Fjg4vkbQJ7ugovrlFXDDugKbp85acJgvBgpYAvF81Ng6
 RfqF9kf5kLlH1u/Tuyef5OQuFLizHcSAton5WLiDuMDMWP+8pRrl1DXSfHDKiXRbAdwcG+0nK1C
 6L7bUWG0xRRe+RLLHMa7ROi/31D7aUg9li0NghrdIlKUdw4WGV/brQINPv4bZpnhTEmux50k5F8
 1yarWxc1AOZASqasD41z7/OM61Nb5FXiDeJUcwAn+pMswZZvbe0m4k1m8SmOpsxRsxU3Kac9hk7
 CNsnp8Og3pJ4CQ5VR4Qcysulk+1AtNrxFa3JXFCwEwhtB0rN2jhPTVbxCWn31l2W8AKYltTzWLG
 uzANVFmxzUzVPJYG4N9T4bNqbovcFNqNQqiSw2ONLyr3+CYpVTCBdR2Q8Uxw+ljRui58ZKjHusa
 iSlkvBA5acxrx0NueBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXywrph8/hx5j6
 W6xcj1JB/PJev7d2LtUdCGS9STLmiQ9VoI3sgfhLHa6yOQ8XE6xjBwXE38XNbhTaXrfgwXdC5nt
 Zf3WB/AOrjPlDjRP4Y11h20LSbWXmBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

AV1E has two kinds of power domains. The AV1ECC core GDSC is switched
by the driver at power on and off, so it is attached without a device
link. The MMCX and MXC rails follow the device and get their
performance state from the OPP table, together with the core, core-axi
and core-apb clocks.

Attach both at probe and add the OPP table. As for the clocks, nothing
switches the GDSC or sets an OPP yet.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Kconfig      |  2 +
 drivers/media/platform/qcom/av1e/av1e_core.h  |  4 ++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 63 +++++++++++++++++++
 3 files changed, 69 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
index 2ae23ba452bc..8eb2a4aca172 100644
--- a/drivers/media/platform/qcom/av1e/Kconfig
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -3,6 +3,8 @@ config VIDEO_QCOM_AV1E
 	tristate "Qualcomm AV1E V4L2 encoder driver"
 	depends on VIDEO_DEV
 	depends on ARCH_QCOM || COMPILE_TEST
+	depends on PM
+	select PM_OPP
 	help
 	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
 	  AV1E hardware AV1 video encoder found on Glymur SoCs. The driver
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 9c8d44b2b6a9..598b8d25be2d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -8,6 +8,7 @@
 
 #include <linux/reset.h>
 
+struct dev_pm_domain_list;
 struct device;
 
 /* Clocks, named in av1e_clk_names[] */
@@ -25,6 +26,7 @@ struct device;
  *	offsets are all relative to the wrapper.
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
+ * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
  */
 struct av1e_core {
 	struct device *dev;
@@ -34,6 +36,8 @@ struct av1e_core {
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
 	struct reset_control_bulk_data *resets;
+	struct dev_pm_domain_list *pmdomain_tbl;
+	struct device *pd_dev;
 };
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 6f6803dd2e1b..7c8277f6ec6d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -7,6 +7,8 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/reset.h>
 
 #include "av1e_core.h"
@@ -65,6 +67,63 @@ static int av1e_init_resets(struct av1e_core *core)
 						     core->resets);
 }
 
+/* AV1ECC core GDSC, switched by hand */
+static const char * const av1e_pd_names[] = { "core" };
+
+/* Rails scaled through the OPP table */
+static const char * const av1e_opp_pd_names[] = { "mmcx", "mxc" };
+
+/* Clocks set from the OPP table */
+static const char * const av1e_opp_clk_names[] = {
+	"core",
+	"core-axi",
+	"core-apb",
+	NULL,
+};
+
+static int av1e_init_power_domains(struct av1e_core *core)
+{
+	struct dev_pm_domain_list *opp_pmdomain_tbl;
+	int ret;
+
+	struct dev_pm_domain_attach_data pd_data = {
+		.pd_names = av1e_pd_names,
+		.num_pd_names = ARRAY_SIZE(av1e_pd_names),
+		.pd_flags = PD_FLAG_NO_DEV_LINK,
+	};
+
+	struct dev_pm_domain_attach_data opp_pd_data = {
+		.pd_names = av1e_opp_pd_names,
+		.num_pd_names = ARRAY_SIZE(av1e_opp_pd_names),
+		.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+	};
+
+	struct dev_pm_opp_config opp_clk_data = {
+		.clk_names = av1e_opp_clk_names,
+		.config_clks = dev_pm_opp_config_clks_simple,
+	};
+
+	ret = devm_pm_domain_attach_list(core->dev, &pd_data, &core->pmdomain_tbl);
+	if (ret != ARRAY_SIZE(av1e_pd_names))
+		return ret < 0 ? ret : -ENODEV;
+
+	ret = devm_pm_domain_attach_list(core->dev, &opp_pd_data, &opp_pmdomain_tbl);
+	if (ret != ARRAY_SIZE(av1e_opp_pd_names))
+		return ret < 0 ? ret : -ENODEV;
+
+	ret = devm_pm_opp_set_config(core->dev, &opp_clk_data);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_opp_of_add_table(core->dev);
+	if (ret)
+		return ret;
+
+	core->pd_dev = core->pmdomain_tbl->pd_devs[0];
+
+	return 0;
+}
+
 /*
  * Glymur DT splits the wrapper around the AV1ECC block at 0x20000:
  * "top-noc", "ubwc-rd" and "ps".
@@ -99,6 +158,10 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_power_domains(core);
+	if (ret)
+		return ret;
+
 	ret = av1e_init_clocks(core);
 	if (ret)
 		return ret;
-- 
2.43.0

