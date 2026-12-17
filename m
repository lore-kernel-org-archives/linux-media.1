Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533247;
	b=zKcLwYeGRWNZLiKHSIdnYQmOxE3v8DyHqNyXqCzdOU7qY6cc7Hvi95kpJPxW5p/ND02R
	 hsPw1ISVAzzG0PObTUC6ruOsqQEbdSX+WRVtteazAdW91PA75BKFYxUctJGQBSPwx+2vA
	 CNbfXANGGvynE/YvDMkTLjDj2lVPp1DFA8v5yrhHd9x+3MKwjDygDpjjXOAw7+wUGC/Bv
	 /KaJVBF602PaSCGKLry5dJRKgdbiKoJiNu3TDrsj258L/seo35a/WcJX/2yVx33jwlpM/
	 qQLRE6p+9+lixaNDd/JOG9oJjUXU8JzQ5l7y3cgIxsA1y3cCZEBLD/J26rmxWfNWFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=heXjF8G9xl4SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=;
	b=IkKpWvRWVQZvEdtusxRxUohTHfZM2pg75pJxkSrGSk5K1ycCjqVGeyqly4iddS30nzFj
	 kCSM2zSnzV2KksEVbGicQz2tYblSD4c/iUYeBB0qIGkkhB88uAOPu7HiC+15vKbXBITsH
	 ceGR1istENlbI29EXPCR0+y3RdsHD60zh+WxFA01+ghL5VqgPlEiTwZKgG7df+qMIJJAG
	 I3QWY6vyz3qVlOQcDERTdZB9l0C9I/SmVAkA95LK7ViV0Fid8jMBu4Jb5JPijKcF4j3XY
	 qQaQ3fbeILH1DnB7Kv8QUTWFcjxAFLDpP1oQ0rxC4vcqCESF9AHIiFRyTZjlVi7r/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmuxjdrI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QY4qmLsF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48790606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48790606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmuxjdrI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QY4qmLsF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH99um046507
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=heXjF8G9xl4
	SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=; b=fmuxjdrIjqbX6uiNHSoHUUK3Qe6
	LIQjmY07V4O0plpK7ozr+7soS6+UZMQJgcmJby3slIjMhphhjGDG4od0vgjygGdn
	9NWnsqikQ39iUQN4g92APe64LbdHwqvahUU1hSalv8HJkWwTL9N0/u/1RY9h58gg
	2XlEhs7scNXHACQzUTCjjVeWSLNzTZksR7MVOwIOnkSKZiOtdjlr6roAQuAoSLOq
	JQV2rq/FWEEjJUfcf5e37ATLThpzHwAuZ29Bb5fh5Rg/xyjmDzGvHk57vDEAKJ5M
	ew+ChnRjcd6Hpvde4zzurVj9GbGAKiEyi3r1JrB2pnvr6839DcF4pJxvZKg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgknb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso4063465ad.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533244; x=1798138044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heXjF8G9xl4SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=;
        b=QY4qmLsF71V+gfjTAwmR26eJ9tNsd8KTFepDlwX1cFQNqtytDGl2R/v/pIY2OCrq68
         MVYxYo8/TY7nzyS3/nlKwPTJDyj/feKOKCU5M+bvb0A3jktqJCVULUQxLbwYzouRifPc
         0wBjaMhH6parO5SvYOOaWtyao66yusgV8SeSJbDWSsbZVPPrvjuYbsHlHu14LEqMls/Y
         NF77VFTe6szyB0JxTyCPu8ZYVd41yHlBRIJoP6vs584+pIhp2rOKDr+LPHsjzBbj+DqT
         WEwD/6ayjF3NphLcmKJKGSTOLcb0JF7azxro4RfPsbAh3q1gqH1NG+cE2pW+ESnvJAJj
         z4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533244; x=1798138044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=heXjF8G9xl4SgBkBmZkQG8Na2OrsECoOvyMLNxnPMLM=;
        b=kErboqZjkqHrYQbCFO1N1N2tZN2vLc0X/6nPVZzoIpsG9r7nEzi5knmg8NTSxc9X4P
         S+83gmCTPm7lQYq9pyvNoH+QQmtE5nHgcRDy92OCONgcpQKDWb+ibJv52iSNA15r0SZ4
         kBOJE6zAp1ypv99nBfmXeNwN8/4y5URfbGNNgohyeLAKlqpz0XhijxMD42rr7YvUDric
         k2K9A0t/aqwer2agJofZWrS/XD5WzIh3yr9gqRFism35tleNSD7q/qj6PrcnqCMENV71
         hwomFMikbDcj/Hl726WvfrH4fcSHI+c3YCQtWFsEukN9AQ0XjL2wM670zOG2V8gXYLxc
         o6EA==
X-Forwarded-Encrypted: i=1; AL+hErGxpxCOJ4wnCyLjE7FFVe11UYdbjBoLTCN2QkI5PasNnHky3izia5gqFhSWi+1rSO4eS+vBSwk0QcHaqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgEpeRfzIFCSX19+Xq2HZsWm4NQptyUrdWP9R6r4GMi6vZxBhn
	QB0eMu162bRGyJz53Rhn725udiYGLMCuAhNK1X7MadFd0lZUx9V3ixlZuahkpaE5q6FM0T5vSQB
	S/eClPYNT946MWvqu+WojF22wmPOuKOZXOlYg0q5OzKVJTFbsdexbPYryCIbx26In2g==
X-Gm-Gg: AZFdTZfZ3PhkOFqxITXl24qUAb8FEoWtN5LXCLcJ6sUdkWHDuvB18wMM4UmA6B57Bj/
	xN2HlIHiO6ctBk1KDCsvxApGdW8C1QNhteaZwHORbAmdue1yrymlI3AjgGMI3c2u+O14PqHNQRc
	XMcuZTpatbl5NZOsM/Xp5pFWgBNNWvMAuku46/YcG2YTBQIgDKj3i7rXnNEUiAoQj+ez4Ydedfc
	ZWRwUYBzOVewBosrQWiBt9C61/Lpr+zV31PaG40FLKV3B4jsuLMP1Y0CezCU97krYdmxGYBjiQK
	IN4reASjDtrLQ5OUCj6SESyRE9uX6QW4pYM6Fus6VRJldtzTCP4ZesY5SX1EtvZ3ErNK7Ne2ia5
	LTJJRaZO3F+kvriob7dbTgouyIJ+XUmZ1HJ3imJQ3RV41CJY82fAN0wwIhOiAJAR65o/tYJFrBz
	8RBMfs36NN6hu7
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr18641535ad.35.1797533243967;
        Thu, 17 Dec 2026 10:47:23 -0800 (PST)
X-Received: by 2002:a17:902:c94a:b0:2f3:e277:448c with SMTP id d9443c01a7336-2f548eb7122mr18641265ad.35.1797533243440;
        Thu, 17 Dec 2026 10:47:23 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:23 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 03/36] media: qcom: av1e: Get the clocks and resets
Date: Fri, 18 Dec 2026 00:15:51 +0530
Message-ID: <20261217184700.2460913-4-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-GUID: aH4EssCJVjod9fXJTw_iOl0XYp6tcGZ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5vEA4sAYJvSt
 +psJq6CBdOyJN6Ex9Aqv4O/ngqqdDoePSyUQD8jZd7XF5SEtfGcHQvQWgUda6va7vWtaACH4QGY
 FMIwHc1oFre2Ut/Ci2lAWEpRlBurSXueatii+GK6TI88XSCwaXg5jlq62SMChv7dU4fZQq0ykTV
 N5Ao7VA3sEMv4T3uD8Smj0QLnDKrAtZ6ZJEhsWNdG7SONa5ibNwvptzmhW+AtyzxxZHfhpTX40K
 uNZweDORf92Loaw7ZsImej9hmKBwvo8zMRwl3AKeSNrBaxb8uR2aBj7StKnZ12VXi6/sqwrGfIr
 mmrZgelX+7C163d+WJXG7H+ppgUP3SSZy7TFnEnr1cXAWaLc8rxjPxBaqdNZaZnpMl9U7iQleyh
 SeCPbeuYB2FErhb9uRWlqNkp0KxRdW9c76PbGFnDxz/0+comEeYs0UCRp5s4BCKd4iJGEAd1Bu8
 X/X6Szi7psNLTFYOLOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXzPQTypuVQJVh
 osQADO+21PLgs3eGaxvWJ8oFPztYtTbI03p25XBh9n1de+zQByXG0QEYzL/cQscFgZhFcG5fyVm
 PJFgmdtQj07ruf9QjEEHBDXYb30hDiQ=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242e3d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=9jfhBSbsR7aIG3yBOv8A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: aH4EssCJVjod9fXJTw_iOl0XYp6tcGZ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Take the clocks and the block resets named in the binding at probe.
A DT that misses one of them now fails probe instead of failing later
when the block is powered on.

The clock and reset names are fixed by the binding, so they are tables
in the driver.

The clocks and resets are not used yet; they are enabled and pulsed by
the power on sequence, which comes later in the series.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  | 13 ++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 64 +++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index a19088a09a2f..9c8d44b2b6a9 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -6,8 +6,16 @@
 #ifndef __AV1E_CORE_H__
 #define __AV1E_CORE_H__
 
+#include <linux/reset.h>
+
 struct device;
 
+/* Clocks, named in av1e_clk_names[] */
+#define AV1E_NUM_CLKS				10
+
+/* Block resets, named in av1e_reset_names[] */
+#define AV1E_NUM_RESETS				5
+
 /*
  * struct av1e_core - AV1E core
  *
@@ -15,12 +23,17 @@ struct device;
  * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
  * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
  *	offsets are all relative to the wrapper.
+ * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
+ * @resets: block resets named in av1e_reset_names[]
  */
 struct av1e_core {
 	struct device *dev;
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	struct clk_bulk_data *clock_tbl;
+	u32 clk_count;
+	struct reset_control_bulk_data *resets;
 };
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index b1cf075431fe..6f6803dd2e1b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -3,12 +3,68 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/reset.h>
 
 #include "av1e_core.h"
 
+/* Names from qcom,glymur-av1e.yaml, enabled in this order */
+static const char * const av1e_clk_names[AV1E_NUM_CLKS] = {
+	"axi",
+	"qmip-ahb",
+	"iface",
+	"core",
+	"core-axi",
+	"noc-xo",
+	"gdsc-noc-ahb",
+	"noc-core-axi",
+	"noc-ahb",
+	"core-apb",
+};
+
+static int av1e_init_clocks(struct av1e_core *core)
+{
+	u32 i;
+
+	core->clock_tbl = devm_kcalloc(core->dev, AV1E_NUM_CLKS, sizeof(*core->clock_tbl),
+				       GFP_KERNEL);
+	if (!core->clock_tbl)
+		return -ENOMEM;
+
+	for (i = 0; i < AV1E_NUM_CLKS; i++)
+		core->clock_tbl[i].id = av1e_clk_names[i];
+	core->clk_count = AV1E_NUM_CLKS;
+
+	return devm_clk_bulk_get(core->dev, AV1E_NUM_CLKS, core->clock_tbl);
+}
+
+static const char * const av1e_reset_names[AV1E_NUM_RESETS] = {
+	"core",
+	"core-axi",
+	"gdsc-noc-ahb",
+	"noc-core-axi",
+	"noc-xo",
+};
+
+static int av1e_init_resets(struct av1e_core *core)
+{
+	u32 i;
+
+	core->resets = devm_kcalloc(core->dev, AV1E_NUM_RESETS, sizeof(*core->resets),
+				    GFP_KERNEL);
+	if (!core->resets)
+		return -ENOMEM;
+
+	for (i = 0; i < AV1E_NUM_RESETS; i++)
+		core->resets[i].id = av1e_reset_names[i];
+
+	return devm_reset_control_bulk_get_exclusive(core->dev, AV1E_NUM_RESETS,
+						     core->resets);
+}
+
 /*
  * Glymur DT splits the wrapper around the AV1ECC block at 0x20000:
  * "top-noc", "ubwc-rd" and "ps".
@@ -43,6 +99,14 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_clocks(core);
+	if (ret)
+		return ret;
+
+	ret = av1e_init_resets(core);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, core);
 
 	return 0;
-- 
2.43.0

