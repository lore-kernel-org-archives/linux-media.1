Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448567;
	b=Z+kxqa1QYJGQPTlVpab3J5qYHb5u15PNczZ6LqCmvQWA6Jeg2D9h6upTrfRLzjjQSrFB
	 +1iRg5kEe/0eaVewZmPzRP7V1TjAswmBUsV154d9GHG5SHj2Q7H0KpzAzNE04KcXIydNm
	 K/etHY01ObUnH/7awmH9kRYpJsdD5PWg4RRXFhVJ1GCfiaQcLqQYHT/p9E2IxH0XTWGXd
	 unexuw3gflKp4Q5zS+aezZG8tKrCAzCcEFLsJxPBY5fQD1vdKs6Un7rIDdWskm50hwk3N
	 F2wUBjji+afUo+QgPrEFcOaQG/D+J4mlFYSaHgxDxAbdmBalbZqE/XeEGplJ1qCZyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
	b=I2QnJZX4UCbG+0FELRORV/hs3UYQ8crzsVjqOrNDxYOnpvvilFGbQp02Aw0BJcP8d91k
	 G2jHZrzcje9CcSz2pqp/kZryFmfiFuoTFxt8KiSLJHcq/fasT2/x2TgjmgRzji0IS3mIC
	 H8f9qUK6gHIpDi4yaP1qjIrZi4EgK1lFBSHuA31bSxCFt0g1cDIzuuLTojz+KzXThzuqS
	 ikN4jr00o9c7Kow775ESyK0a16pzVPXjUp58oS+K/q5iilM34VZNdPaRbuTUplfdVT9eY
	 auhTvKxnvcpQ2nepvOHXq5DiXxKartPZuFWXl4TNALLGa1yU9VoAbpyst9Sh0KpO3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="owH4hi2/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EU+mE+gJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1801606A32C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1801606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=owH4hi2/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EU+mE+gJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPnH831956
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=; b=owH4hi2/nY1Vds3a
	BK3J0OgzTXkA3T9CH5V4NWybSjgMDQKOnTBsuUWicedw/WQ9jHWbsur2vxXVQEb1
	uwdj6Bn9JDgfemzGoSk2hQi2OvliYX9DFMbh7xjBPLRARezq5mqWZdeH6tqRrDLd
	yVL+plJmj3CK7AndPgh5S69HYUJspbJyphH9/l3fan8MFJsT1jsS50YcN7SvlIvk
	FFb46Re34iHETuFSlUpoDoJIMMfgkJEOwGFMTTluqnQK0YXfcQ4IdcKJ+0Mv20rp
	95ASdO8D0k19kvyJCps9BaCuDYKdvK4Ke6hTdTbB7R82V+C4unQbD4P/+N/zR3xC
	wYP7ew==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0jfc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38711d03e80so300563eec.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448565; x=1798053365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
        b=EU+mE+gJ4ymFaiD0WSatldSO0LQstcapxKIsS4zj0gGTMDFsoCdtWWpUuM4skgMPgD
         NMHxOv2d9EunFtOhP/RvsJeX/sQO4dvnT+/5wD7cZI95ewCvD35qc9PmkrUPrSkBxhri
         roAsehJx+yg2R+lCvvzjJFgTNW4MAWINEspel/WsrbqYCtCHvUEFljZejOYupnKPlJ9a
         C9sYpGxBauZ+JVElONDoER5h9wd9TUvCyD7KYfxki5ASblqfFQcv7IgtEknerF80ozef
         wRx4trucQYyscKTIMqUYW697+pxsH0pb6rArxVPNp2QTQeWVg03Tef9eS9fWebTGkHgZ
         SkgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448565; x=1798053365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
        b=tosPcUmvk/AAvK3eu/nMx4ooAtHmP2i5qp/g7bkEQkq3WXvru7IElxUGl/0Fxx5OJG
         oaWAvaFaXqFzoB5FjJbcZHzAi4rO7CqaJOk4psQteatJhHmKQCXSMN4dM7yVdiNN9Y14
         inZWz0gf3X7+bh8g1VSy/dm9cRgRM8ODbZfNMTBEgnx20KB83oLml9QgdUmWJogs6puG
         CF53HXznXwCK45G4mBSVIK9vUuhVPR6CFLnCqpsj0PHqUnkz8KYCS9RjwHuz0tk6NXvi
         zoBQXtJlzUAJIEwrBR/NRUCNWXdUOigocTTviPePJJhOggg0+m4mhBDKnKRVPUGxMywq
         Ngaw==
X-Gm-Message-State: AB4q+uF+2k99LRKq3XUjfvmiLBhbDMUKe9uumukjMYKXIC+sYVyATnFk
	5Z/H2hmbm+T8sACpL5WfJAlWlBWkOF55MyXanwgsfgiME+rFOUDoOFnbZ22SRItHRP1fkrWzlfD
	wM9qJMw1vhlvlcINtv6cHMvhlBSvKXqy5SLTh1+IIPrDPAcSMUaCKXmN5Eo4lzGY13A==
X-Gm-Gg: AZFdTZcZpuPK0kSRxcwvL1aBH+nMiTu3tSljbpH50N43hQrJbMHU6WRTxPf3IJvGJEv
	6R93hr/T441L0Wwd4q9ZBO34iIsiZHXD2jbfXaiwZaXP/DKCK7nbvGgRuj7+erNTfsItGRSfbyg
	iLNqfsGccczodHYO7Qsrjagj1yA6/MYYIO0Vl7oJRtrlrp1+ZEX9UW4SPv/IefHewnEd4AyVTwD
	xnAmGyozNJNOK/Ik+CoZUmSE9dG5XZCMBD0rUvudjLc19lz9Zdfd7AwOZjUjymR/+DPrDSQmA4N
	hY9l9Koj1y2oQS8hmR+FmWJ73YEj5rfO9RuA1mgzn8ThaBU0sSsqLZLMUy69UP31jdNm2q5OKNK
	Hw7BOsDmsCbpgAwluJd34L7vhlCMN3GFKsGSKbZEHEJ01b3uZ2w4BN+xwltTeEBxqjE282w/Ins
	YfSXkvuJbWmeoyBP7MltmsznPfwMdTDn4g0z2mNqbI8rnF
X-Received: by 2002:a05:7301:7105:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a542fdb61mr4939666eec.2.1797448564647;
        Wed, 16 Dec 2026 11:16:04 -0800 (PST)
X-Received: by 2002:a05:7301:7105:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a542fdb61mr4939624eec.2.1797448563974;
        Wed, 16 Dec 2026 11:16:03 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:03 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:57 -0800
Subject: [PATCH v5 2/3] media: iris: add mahua platform data and enable
 qcom,mahua-iris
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
Message-Id: <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=7954;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=m73ySzdA9FnzAjPI5jh0sJ9CpBEKNdD01Z41v/VEBWc=;
 b=Q+3Dqy3AKd7InOtWFdP8drhouAhTnijJ4e270NKq5me26smPA8oMNyi46Q1EZUuQAoJRYBlqj
 p9ainCMUGKAAQlO0jXCJUFH7qeFj11oc5qZPAnfZIbDZ5NBR+NChnUI
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-ORIG-GUID: zdEMgF-6jkRVLgiQ9Ls87Yrs1lsD_pqh
X-Proofpoint-GUID: zdEMgF-6jkRVLgiQ9Ls87Yrs1lsD_pqh
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22e375 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qMmPMGTIe4Jfwz3yK_QA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX24mdjGim0PNA
 0B/SYViT9zURdOf3LpU+hFgyO9w5NhbAjTRW5LkYb4w+PvPe7+E9Mm0sUth6pvwrkPTNZlcyucN
 mqkwf98PjZyd8JkSK5TF6+cE1U4AXbo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX1rQB8IvoYzh+
 xDxuPLQGF62XPrKYkzEm9PMfwM7wrH9oLjiUelv2TgbPYvBSI3QZD7ukfJblvuHBid6UN45XMru
 /UHZVKyPxeZTlCsPuJx7+b9pVwLkpiXxC2oWjV+h7+ZwYQZFk/RbVLo06v4nNsOrPl206iq/RFZ
 clwMizWfQg590jXrePjohTAVwsHxOCI5rvHMfM+bzctT3EquxLKmcZHups0nFhTqYzW0LPOjIX5
 t2QrVRnQ7ftmE5u9sUyqj6qLJc8ZpRXAGhT4vy7Z7Yi60pg0HsbXAD4gcnkISl4s2hoQgaIrJv+
 2LFXBD9yKQwdKQ49ZqacHUDeHLV54YA6cs4R++6jtNbsV3r0wvgY5sS48Iyb6cPqUi8JDIQVa4A
 3OJtJ/l4Wqcohb2oaaSI4r4QsOyYyGSJ0MxkYjk7vxfBlabR65bS7BtfBqAa24OWMc1QiTwaZSm
 fo2goFI5X45HKjOP53w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Add qcom,mahua-iris compatible to initialize the hardware
and necessary Mahua platform data describing the needed clock
resets and powerdomain tables only for one core, vcodec0.
Most of the data is leveraged from Glymur as they are the same
Iris variant. Firmware, vpu ops, buffer sizes are the same as for
Glymur.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/Makefile          |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 .../media/platform/qcom/iris/iris_platform_mahua.c | 44 ++++++++++++++++++++++
 .../media/platform/qcom/iris/iris_platform_mahua.h | 14 +++++++
 .../media/platform/qcom/iris/iris_platform_vpu3x.c | 33 ++++++++++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |  4 ++
 drivers/media/platform/qcom/iris/iris_vpu3x.c      | 10 +++++
 7 files changed, 107 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
index 4a70e124e75f6ea3f46cd33021dcc1f3cd7bee99..e9dbc0c94a1b4797b56917917cb6bc5c43c670ad 100644
--- a/drivers/media/platform/qcom/iris/Makefile
+++ b/drivers/media/platform/qcom/iris/Makefile
@@ -13,6 +13,7 @@ qcom-iris-objs += iris_buffer.o \
              iris_hfi_gen2_response.o \
              iris_hfi_queue.o \
              iris_platform_glymur.o \
+             iris_platform_mahua.o \
              iris_platform_vpu2.o \
              iris_platform_vpu3x.o \
              iris_platform_vpu_ar50lt.o \
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 1eb8f33a7564f9cbcab6d2eaf80afb50af597e2e..a68f49ed59feb802eac6be115991db834f2c81b9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -67,6 +67,7 @@ extern const struct platform_inst_slice_caps iris_vpu2_vpu3x_slice_caps;
 extern const struct platform_inst_slice_caps iris_ar50lt_slice_caps;
 
 extern const struct iris_platform_data glymur_data;
+extern const struct iris_platform_data mahua_data;
 extern const struct iris_platform_data milos_data;
 extern const struct iris_platform_data qcm2290_data;
 extern const struct iris_platform_data qcs8300_data;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.c b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
new file mode 100644
index 0000000000000000000000000000000000000000..14b085426ac29cf69824d1d0da142c026266a0bb
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#include "iris_core.h"
+#include "iris_platform_common.h"
+
+const struct iris_power_domain_data iris_mahua_ctrl_data = {
+	.pd_names = (const char *[]) {
+		"venus",
+	},
+	.pd_cnt = 1,
+	.clk_names = (const char *[]) {
+		"core_iface", "core_freerun", "core",
+	},
+	.clk_cnt = 3,
+};
+
+const struct iris_power_domain_data iris_mahua_vcodec_data[] = {
+	{
+		.pd_names = (const char *[]) {
+			"vcodec0",
+		},
+		.pd_cnt = 1,
+		.clk_names = (const char *[]) {
+			"vcodec0_iface", "vcodec0_core_freerun", "vcodec0_core",
+		},
+		.clk_cnt = 3,
+	},
+};
+
+const char * const iris_mahua_clk_reset_table[] = {
+	"core_bus",
+	"vcodec0_bus",
+	"core",
+	"vcodec0_core",
+};
+
+const char * const iris_mahua_opp_clk_table[] = {
+	"vcodec0_core",
+	"core",
+	NULL,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.h b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
new file mode 100644
index 0000000000000000000000000000000000000000..fa30f33c5b03b515fa57e52a1b7413406cf5823e
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef __IRIS_PLATFORM_MAHUA_H__
+#define __IRIS_PLATFORM_MAHUA_H__
+
+extern const struct iris_power_domain_data iris_mahua_ctrl_data;
+extern const struct iris_power_domain_data iris_mahua_vcodec_data[1];
+extern const char * const iris_mahua_clk_reset_table[4];
+extern const char * const iris_mahua_opp_clk_table[2];
+
+#endif /* __IRIS_PLATFORM_MAHUA_H__ */
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
index 6ed4de2d15ceca24d018628ec55b2cb3c42b3168..1962d27c181404998c4f31fbb7626bc9f0cc74bc 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
@@ -13,6 +13,7 @@
 #include "iris_vpu_common.h"
 
 #include "iris_platform_glymur.h"
+#include "iris_platform_mahua.h"
 #include "iris_platform_qcs8300.h"
 #include "iris_platform_sm8550.h"
 #include "iris_platform_sm8650.h"
@@ -120,6 +121,38 @@ const struct iris_platform_data glymur_data = {
 	.max_core_mbps = ((8192 * 4320) / 256) * 60,
 };
 
+/*
+ * Shares most of Glymur data except, num_cores
+ */
+const struct iris_platform_data mahua_data = {
+	.firmware_desc_gen2 = &iris_vpu36_p4_s7_gen2_desc,
+	.vpu_ops = &iris_vpu36_ops,
+	.icc_tbl = iris_icc_info_vpu3x,
+	.icc_tbl_size = ARRAY_SIZE(iris_icc_info_vpu3x),
+	.clk_rst_tbl = iris_mahua_clk_reset_table,
+	.clk_rst_tbl_size = ARRAY_SIZE(iris_mahua_clk_reset_table),
+	.bw_tbl_dec = iris_bw_table_dec_vpu3x,
+	.bw_tbl_dec_size = ARRAY_SIZE(iris_bw_table_dec_vpu3x),
+	.ctrl_data = &iris_mahua_ctrl_data,
+	.vcodec_data = iris_mahua_vcodec_data,
+	.opp_pd_tbl = iris_opp_pd_table_vpu3x,
+	.opp_pd_tbl_size = ARRAY_SIZE(iris_opp_pd_table_vpu3x),
+	.opp_clk_tbl = iris_mahua_opp_clk_table,
+	/* Upper bound of DMA address range */
+	.dma_mask = 0xffe00000 - 1,
+	.inst_iris_fmts = iris_fmts_vpu3x_dec,
+	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
+	.inst_caps = &platform_inst_cap_sm8550,
+	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
+	.tz_cp_config_data = iris_glymur_tz_cp_config,
+	.tz_cp_config_data_size = ARRAY_SIZE(iris_glymur_tz_cp_config),
+	.num_vpp_pipe = 4,
+	.max_session_count = 16,
+	.num_cores = 1,
+	.max_core_mbpf = NUM_MBS_8K * 2,
+	.max_core_mbps = ((7680 * 4320) / 256) * 60,
+};
+
 /*
  * Shares most of SM8550 data except:
  * - inst_caps to platform_inst_cap_qcs8300
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index f5e5044ec3be01c23eb9fdcf54d144b91b03fc28..e784e3e5c2b6309450d0e899d1e46b8e301c7055 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -643,6 +643,10 @@ static const struct of_device_id iris_dt_match[] = {
 		.compatible = "qcom,glymur-iris",
 		.data = &glymur_data,
 	},
+	{
+		.compatible = "qcom,mahua-iris",
+		.data = &mahua_data,
+	},
 	{
 		.compatible = "qcom,milos-iris",
 		.data = &milos_data,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu3x.c b/drivers/media/platform/qcom/iris/iris_vpu3x.c
index f7260eda7f459ed371b5579a3e8582c1691e4190..93bc222629d4aa6a809fd2785d82098a50b48b05 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu3x.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu3x.c
@@ -365,6 +365,16 @@ static int iris_vpu36_check_core_load(struct iris_inst *inst, bool mbpf)
 	new_load = mbpf ? iris_get_mbpf(inst) : iris_get_mbps(inst);
 
 	select_core0 = core0_load + new_load <= max_load && core0_session_cnt < max_session_cnt;
+
+	if (platform_data->num_cores == 1) {
+		if (select_core0) {
+			inst->core_id = IRIS_VCODEC0;
+			return 0;
+		}
+
+		return -ENOMEM;
+	}
+
 	select_core1 = core1_load + new_load <= max_load && core1_session_cnt < max_session_cnt;
 
 	if (select_core0 && select_core1)

-- 
2.34.1

