Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533256;
	b=snGbbOx5yyWkzcyxy9sUPmw+mV7yrUBzP+si3W5QWCg+tNGR+Mg7Y34Cf/CzTYlLkPO8
	 Fylc565po2aczuxxjyBMpzbOvefvhUSk65U1MCzm5iOdZcX6nHMPZcwBbws/cjTXLFqev
	 vypdUNjDMh8l5lv2UXJUjVyxGsIaEh/1zaop8I2HMr4S86lH2g5QC9mwpppS251f6QGZ5
	 W+Qehqe8JPzzOuSL4JrZa7fXk/L+L3ptpsd/MZyqsFcHhAK27qGCUopRqCa+EVndyOMv1
	 FU0rFWTSGZYbbOOCgtgqdpsBOrcnvhAfQFc2QsYC+ATpyOw5IAw2ltuNQT5tC+XPoJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
	b=eZlwzVaKjtA0GWs1mHlUj6KJ19iv8RwzBQPg/TUblQ6veL6Oj0lXYfd8ffOZRSKDb2l/
	 RGuLpabH/i+0KGK5YHv3AMEyzEZNWUAqwj4Cxt0igOQPZYAL0vkW4SdsVkzRhO7C7QWGV
	 9j61yE7qU6IBUPuXe/S1esq6ryy1NUCJwePnYKNxPXBezdKDfGMdkN24M62kSscWBlAwI
	 tQ7KP7LkTdhoPdIyhI7epjMGB1ZpBDd1CxdtdauZixGL5buYqgvRWH+ePl2H7bTEj8Wvy
	 yo4i5fjjIBjoUejyu9qGgrJV+w6cr0kret3QWNOSq1rfwBdfu1qxSmsND26UQ9Oz94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtXtB6i7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sgy9XD5s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5438E606A337
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5438E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtXtB6i7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sgy9XD5s
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMFJe1264293
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0+7wVrBGj4R
	imAiQh09q9elJf6rH639eITLRawd7bpA=; b=ZtXtB6i7J5HZlswurrVhFIv5nca
	Bw9YY5BkXzw04X4CQrtej7KTF3NCYmvfcCY1XV7DnstBfzR9f/3Ib+E0ICqGqK8e
	7vgaxkmGjSatx8U4DDLDDlTy4JB4iHW/HuUH1NejOG5DXeKRXNbbDy+/ee7S+vnM
	1hWsGt0ScKeGU1MkKCkHTqyKDHGl8kyEwWyPoG7TRZKQ1ZtIsTW/ELGmic6bBv3Z
	zxFUZF19s/tF/pgWpBMUNpaw053axkhTqpYo9xM0EJpUwGjqoc3avOnxtboY6Je/
	P8gLUHyGPyblKOwgiIfcSUAsV7DSmTxN+2JtIzC062rQs/ZiS5aJ+psNzmA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310cb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so18193865ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533254; x=1798138054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
        b=Sgy9XD5spqgGq+aVs0lvzNfwFYmEWNXOQzdGzWMJSPR+JHQU4IHxHvKYEEOkvOBrFw
         tZ27N1JM3DNJohlbVc/RtCyxDDliL0uBzD+lS7FejAfsyEkl7G8HA8oVVqhN9CigFWwO
         r22YitPEC1Aqwb9f0GC79KEglcvNy4KOkIvw4Df+CaacupGKhy5hFqEi3t0CdQQoGH/k
         rgGhzncWNw4dPenHxAGgW/tqlkh+aSf7X9NtEWofNfauJjio31A0Ob1WdsFm21WDlIqP
         CNWbb8S9bLfgW+o1kq+mlgUgm/zo1DDQ6qBjaRv3m1ABNEKb6XUbyS7YXmYJWTdcTlbq
         JGGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533254; x=1798138054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
        b=ByRUxkBfRb+myVpd2evM/NeKs+8WYyDB/e5KftOBU1RdW32rbdOa2HdYK9dRQuMS3T
         zme6eqGgH4tjonC9q4DPo2Vq8sRlSGxrjKBfCuLFqiCJ/CBZRD74fCd8jlQUTZln4SQy
         zTnvnmtqop/Eyc0kHByPwjF+sm3uzCmhlWkbf+juGrZid6ulEcSDmCPQ+xevBdN1nB0R
         BWeqUME1HP6AxI6pcmJ/2LVHYo+5zZBVI/SMjt2WBKv6ifttDRNqys9NNjlqv9iJhX7h
         HbeD8EG4Ktnm2o6hSBvDBGaKzqbpg0zzrdW5psrdSwWACwfuIleO6g/JF7CXAC/XiI7C
         YBLw==
X-Forwarded-Encrypted: i=1; AL+hErGB3HOg8c3UiUfDIn/WaPUM8xL91fnOxijL6yzxCKOe207OFz6FGonlvRsMmiVTBAJUSHCEteMEfJYb4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyLXE8Toag/NhxIFKhhzU0CKx2jsuRV95oOxYYA0y7dug0wcOK
	a/c5hfxyzndt1tG8lG5jwf0s+vNuBzvikmfFa5utMwh2WnX0a/aA1zTeE9/e7FIOKIu3FUxvIR6
	MNhn1qKL0zB87vagKHe/7DGaO97Z7luSovIb18hirs9FoN3dDFMLQoCiTICzCVYrL7Q==
X-Gm-Gg: AZFdTZe84ijK2nkwbx+OIewbURGvZfZvvx4L/jZPEvGcBURg7m+qJ1MJw/r3daq/csR
	A/q1syzd8xP5wkM/Sf9VS6DueMaVfeAysTw2Nj0WE2Uityh1cCIaDm+rvNKDrlzZep1s5fFGnNb
	Wc74db2qibBKQkpNL5euUon8APonfKMyKmHM1Zy2DSk8t+41Nr119V2DLBLtgfGKZQLCo9/sLl2
	UEhd+yd3V7FGA2V6K5VHknY83EswCV0q4Tvrf1PwGeQEsOg9tVEhEKkpCCMdTjy4W3jf8K7+cg3
	bfAAO7hpfD8MgVoazWwwj+SmJQdMmeY35Uv/rTHrxpvuLvfYX93UWEAAmWECno+wITdYzk+fLpI
	rQtgstYdWAo7QQD6TuiulrjH6ojfMaP0iuBiq/oL6nCZEq64S0N1/twU10MMNhvJL2P7+LUKJoq
	6mBFidHNTQGfvw
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr14357225ad.6.1797533254275;
        Thu, 17 Dec 2026 10:47:34 -0800 (PST)
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr14356975ad.6.1797533253805;
        Thu, 17 Dec 2026 10:47:33 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:33 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 05/36] media: qcom: av1e: Get the interconnect paths
Date: Fri, 18 Dec 2026 00:15:53 +0530
Message-ID: <20261217184700.2460913-6-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1UbAFP6BVIh6
 XBKK7htFZNnGQ8j4HMu8ThEykG55IjjQe0LkR2jpsefvz6h/1JLtGhW/xRCZyZNIiA4pEgv1Wmq
 aTOtj01xXCyNloT779MZ0+lBBPYXz8U=
X-Proofpoint-GUID: FI-ZpspGno1e9gLZNlZDX3T7j3rc8ZPT
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242e47 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=uK6bkYECGZ2e_7I4Au4A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2q57ylS+MLGU
 bvxmnXMG4LJW/uKRW6dZ+uwohHBs4HCHJP8k8FquV1BkTxkXMx+z1NlZlrJ9cqOeimbFIjBd+Zc
 5MhR3Cn+TV0DoqScXSSzaVsIAJ+CiZF73thz9C2yue8jRfYATmlZJHobCb2vndYGAf0oGDXT3nG
 uAvozkNFfNqRMhGlBOG9xBHOMgAdpw8PUJGExUQQmRIYQBKYN8RfvBTCXIRPJcRYhCxetuQIhdz
 80ub1eVpHW1Dz8W207+XaElCkDK6ShUsUWX8Lz+OEQFI6kdVeLOu5FnsJMKU9zeSYQC4UzMdktB
 61HzzYMlnWHyqut0zTuD1zVOujzzM3hnmTA291LNkTE9aKzi8as6HTZStV790VJLSUHMq0m06zI
 EQQx42Dfm5dOdy/1JB4QJQMTk2ga830s5IVBgXdureVWmO2XzMZtnw35pzEoHi3MXU5upSTHh9t
 KNdD50/7QyYO7L6OAyw==
X-Proofpoint-ORIG-GUID: FI-ZpspGno1e9gLZNlZDX3T7j3rc8ZPT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

AV1E has two interconnect paths: cpu-cfg for the register accesses and
video-mem for the DMA traffic of the encoder. Get both by name at
probe.

With this the clocks, resets, power domains and interconnects of the
binding are all taken at probe. No bandwidth is voted yet, that comes
with the power on.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  | 10 ++++++++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 18 ++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 598b8d25be2d..3b26cdbeb9a5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -10,6 +10,7 @@
 
 struct dev_pm_domain_list;
 struct device;
+struct icc_bulk_data;
 
 /* Clocks, named in av1e_clk_names[] */
 #define AV1E_NUM_CLKS				10
@@ -17,6 +18,13 @@ struct device;
 /* Block resets, named in av1e_reset_names[] */
 #define AV1E_NUM_RESETS				5
 
+/* core->icc_tbl[] index */
+enum av1e_icc_path {
+	AV1E_ICC_CPU_CFG,
+	AV1E_ICC_VIDEO_MEM,
+	AV1E_NUM_ICC,
+};
+
 /*
  * struct av1e_core - AV1E core
  *
@@ -24,6 +32,7 @@ struct device;
  * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
  * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
  *	offsets are all relative to the wrapper.
+ * @icc_tbl: interconnect paths, indexed by enum av1e_icc_path
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
  * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
@@ -33,6 +42,7 @@ struct av1e_core {
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	struct icc_bulk_data *icc_tbl;
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
 	struct reset_control_bulk_data *resets;
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 7c8277f6ec6d..5e414890ad72 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/interconnect.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -13,6 +14,19 @@
 
 #include "av1e_core.h"
 
+static int av1e_init_icc(struct av1e_core *core)
+{
+	core->icc_tbl = devm_kcalloc(core->dev, AV1E_NUM_ICC, sizeof(*core->icc_tbl),
+				     GFP_KERNEL);
+	if (!core->icc_tbl)
+		return -ENOMEM;
+
+	core->icc_tbl[AV1E_ICC_CPU_CFG].name = "cpu-cfg";
+	core->icc_tbl[AV1E_ICC_VIDEO_MEM].name = "video-mem";
+
+	return devm_of_icc_bulk_get(core->dev, AV1E_NUM_ICC, core->icc_tbl);
+}
+
 /* Names from qcom,glymur-av1e.yaml, enabled in this order */
 static const char * const av1e_clk_names[AV1E_NUM_CLKS] = {
 	"axi",
@@ -158,6 +172,10 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_icc(core);
+	if (ret)
+		return ret;
+
 	ret = av1e_init_power_domains(core);
 	if (ret)
 		return ret;
-- 
2.43.0

