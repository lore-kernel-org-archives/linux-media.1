Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158937;
	b=zmsebdi7LmIFe70op8JYNMlwCbQCn70HzDicVGn+jqbETlDJ1xuagA1LVALDWHKd/GDA
	 4MsvI37zCKnLZfZ2LAYB+/J+CncsngR0rn8Y2dYo059kHng8JEvfXIuR/+86jZetoHUVY
	 V9p62NsaQhhjENIS7MLWVL48ns/sBRUQK9o+6MkkS8jUFM4zf+Gd4iFL0Ns0v+iyyk1i7
	 4i7+SrE20fQmLrHJT97SYEX1NaU/V/Zer8kZRh6VAQ/8ZhKIrCK6MAYGZFDeUP6ovlpUc
	 T+gtPjCzFD69+a1QWHXEvNbFI+ZIvHAKktey9AzNGzW8Ilo/v2j4a9JWoyazXivFsfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hYHRs09K2oICd+xF/juOSSxOIES76nWile03NJXo3l8=;
	b=g9udr2bjyFBRbG+Apss+HMjGw+Ys2Vpe+pfr833RQ4nPpYCmAvSbmh5Is+VnHVv57agu
	 ILr6cLrF/hcNBM9oNLOUoP7wB8VpVFIpzQp72VmbUmcZVp87uM/ZB1fEtqgSlWiQOM+Hq
	 ZYkEF/bCM4+6Nb3oQVhQl7LGkux5JDU8sGiiBO7kLOBMnjASgwXs1RBDBmN5dnMHS0YwA
	 EBRlkYuVHPR8E5IydkzCmgzdwsP08qF4RMZyUl2HUNVw5lQ+jjAN4ntMqfXhZL20B7pFZ
	 S7b+pIQBvTB5Sgdk9CXosx7siSf5OSv0kS75A7JrsARyddVyNOovpdAVuuNt2oMhmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COAx72Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuP03sd5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30796606A69E
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 21:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30796606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COAx72Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuP03sd5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfSfb079567
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 21:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hYHRs09K2oICd+xF/juOSSxOIES76nWile03NJXo3l8=; b=COAx72CtAhYkeWaw
	m5mYmgAQ3mzDK7CRAgcUKqTfRhJ0YFGVgUE3yY+3TXjRGJbMbeDSsTeToRzzH4Ka
	U8sU/LSR6faaQ0PonhROkLuR0D/NVgo4JgBastGkSgYPTQPOH+WaGTxbzK0bDUPO
	rYSPrOLMosovuGtKVZLox7p0t0HsGDNumVMHuRIlKHPoVAw/SOkpiV5zqZH2dHa/
	9jfpcnAQJ3qplO53cgml2hYu9KKpZUgELCsd9WFHtptTjSB/r8SlLtaR8E4JEx2C
	fRnWEWV0QocKQ+aS86C5IrxIQrNqr5Z0QLuE0NY85sKJljUwq99ujsov5MjoD54J
	z8nuZQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8885b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 21:02:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13304564eec.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 13:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158935; x=1796763735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hYHRs09K2oICd+xF/juOSSxOIES76nWile03NJXo3l8=;
        b=AuP03sd5XoTdiaVjp5OGmXmTrH1Z1skxktMXq42CBpGIjrkps7AVtppmB/Q11qJ5E9
         W9hzDgleTd3vS7C/GA8UFk4VnwhI54ah7N2eFLjSdPxIvQgjBZDQ8TXvu0kC70GXSCEp
         41fqp/yT5nlFQkbFQ03ib6Md0pgDwHSzQPqeZI9340dYRpXOddGUTgoSWMOpbGwUiBDt
         5wrZXjzmoaJc9CaPL4A4e9bg8zTXq9ehnVo8wGuJlWxIx/8WIObbgQXvI4K/yRmhElGo
         2R1wn6Rqp35JQbMSJ7Cye9yEvQIHvEsWflSmdaxeX+7dfOcqn2zFLN4d0QQHt1C6jPNF
         wqjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158935; x=1796763735;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hYHRs09K2oICd+xF/juOSSxOIES76nWile03NJXo3l8=;
        b=mJQLNdMsrksPpBx5yB4iQGEbBkPOkPK3FDEXx/eDoexWguMGnabwybpEphxHOHToKZ
         dAthPMEBWBUCLKSJJzACFX3IeF64ao6gluUzbwN2EKf/rXncN2UZfOrYlrIL0m+I82UG
         db1N8lTqEPydpk6qYlXBUrMp+jGy9kb9p4VPkVyNL7xj382Su8u2orwEALvQG4kESjdk
         1gsrO3RTkKFtHx87kdw5FzvxRPhu05TMltmR5aLOeapupcazFtZk+plBaALaO+zoHLgd
         MpQj8f2VuxNZzHbnRtYq4TprFfB/vy3gEVFFTryTWg9q2ZA/QdIE7KieoMdxQBSgjpKW
         La6A==
X-Forwarded-Encrypted: i=1; AL+hErGInBgXClO3Le+ALyiCXDUKIg5Z/23Y3zjdanpKbebPjaerrq1F5uiJOa4HGAt7CHmE3mhHzQGPuBgwuw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VsBsOnogAOIPgiUfEdqVBqUmkJJFitXKSmmOfUzLZRIZJwGh5
	C2SDpU93d5LzK+fDZ9J+lYN2kcpUgbdFHKKLQTiQ8Ey7jXpufyt+N+JFYQVlrGLUJMiZiPz0Loj
	3dNa347lMzPq1eTQLj72qAvhS80Xh4Ye/01/C2xfhdxOu4NtjJWhh3AWUxMQ5t+edDg==
X-Gm-Gg: AZFdTZe7KzcahUKb0IiwsUto442SCpjnasRkBbd0cFjs+3ovquj8rMdsk8/dVSAPHu9
	9HkIEJJ6TrWAyfBP2QN1zwoMrkanM4xlaej8Wj6w7ry3NoB527+/yYh7wWurIyvwZBypldkvhd7
	UhUF9EdbWyKyb+WrB8XSzoucmhJq7GaW4FCutSeyuKjII7XyUdKrq7erah5ltFLvkY82k5rLI6C
	jwzGL/9yETt+0VADFXumoW6cL2vEgTT1NQcgzQZVcPdOtsPiFN4EcDpDTR7iYBzR3DDbyTugKoL
	21noLsccYsohNMC1yex3ay1gJClA7YM2ZCp7n2d9yh5CCQzblJbebrro645ul6npqOR7OiLEK6a
	W949SeTc4St6fFxvbcBhv5Eb6myXxzkcRE0x4FBADOL4sTk4PWoO6wG/tpGpHe5h6BGgDiFBSZU
	eyxvOPCILq6fmjfE6xkhYdSjXY+ty+
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr26901684eec.2.1796158934065;
        Tue, 01 Dec 2026 13:02:14 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr26901628eec.2.1796158933196;
        Tue, 01 Dec 2026 13:02:13 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:12 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 3/5] phy: qcom-mipi-csi2: restructure D-PHY into core.c and dphy-regs.h
Date: Tue,  1 Dec 2026 13:02:05 -0800
Message-Id: <20261201210207.1049452-4-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX2Y0DOBUTZgLx
 Qayzf6eNH1WJp3aXt+9rJA9zEglArOAPphA9/oLRHUfKkF4gORpn4THUeQkhgSp9XU/sgTZiKU1
 m8n4DQc+3oLRfgYGtC+JnQcR50qYXys=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f35d7 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=y7rHMCc4GYgO1vdMbGkA:9 a=IDpa0dEuiruemo8Q:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: U6MIiblsC76RDy9Z1HsBRO0rVqek5HNy
X-Proofpoint-GUID: U6MIiblsC76RDy9Z1HsBRO0rVqek5HNy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfXy/Ur1nEy61pK
 KuqbxeZVYQeKM3+dgG11qc7GOdJb+L4RbuYFmF69SqW3rpWwd52k/Gh3l92LLIdosOiocNK+/mv
 MvV9w57ULqMyJybK7joWzFwdPP2eGE8XAyrT8kPuU+batSZA8//gcM9C8Fo//nsEVZQZefdmtlE
 CkFi8EBsv+jN7A3sZP8nKdTXzlv6u2iFaCT46O+nwEHvXa81/lZSu7nekx3jA+e9loDYF+JzHTp
 qeMoxDdFvz//X/2h8pj3z8rHSgy8WTDMq8ln9w2T443Gh6HF49fBFm9O1l1nnAizMri1L1zGqB7
 KQigc6vvOcp1aK+QbV9j983fIYj3uWDu0ButZu5dOG0q29QDCo63dE1T5TcRuZe6LEjvM6RhSiw
 xkyidrO4m0/rEicmwUM0JCilqxg2ZhsFSr6VnX5zQUij9CLuXP9rwisVVbvgfeHl5S2o8qU64D8
 Nuf5Z23M39j608Rnlxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010083

Restructure phy-qcom-mipi-csi2-3ph-dphy.c: its functions
(csi2phy_dev_to_regs(), hw_version_read()/reset()/settle_cnt_calc()/
gen2_config_lanes()/lanes_enable()/lanes_disable()) and the D-PHY
hw_ops table move into phy-qcom-mipi-csi2-core.c, while its register
data (lane_regs_x1e80100[] and the x1e80100 soc_cfg plus its clk/
supply/genpd name arrays) moves into a new
phy-qcom-mipi-csi2-dphy-regs.h. There is no longer a separate
code-bearing D-PHY source file: core.c now holds every PHY-framework
and D-PHY register-programming function plus the hw_ops table that
binds them, and the new header holds nothing but const data, #included
at the top of core.c. The per-SoC soc_cfg reaches the hw_ops table
through an extern in the shared phy-qcom-mipi-csi2.h.
This keeps the maintainability and readability.

The CSIPHY_3PH_CMN_* common-control register macros and the
CSIPHY_DEFAULT_PARAMS/_SETTLE_CNT_LOWER_BYTE/_SKEW_CAL param_type
values both move into that shared header too, since the new
dphy-regs.h's register tables need the param_type values and
core.c's register-write/read functions need the CTRL/STATUS offset
macros, the mipi_csi2_dphy_4nm_x1e extern drops out of the shared
header, since the soc_cfg object is now static and consumed only by
core.c.

No functional change: register addresses, values, and param_type
tags are unchanged.

Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Makefile                 |   3 +-
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    | 232 ++++++++++++++++-
 ...-dphy.c => phy-qcom-mipi-csi2-dphy-regs.h} | 238 +-----------------
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h     |  21 +-
 4 files changed, 249 insertions(+), 245 deletions(-)
 rename drivers/phy/qualcomm/{phy-qcom-mipi-csi2-3ph-dphy.c => phy-qcom-mipi-csi2-dphy-regs.h} (56%)

diff --git a/drivers/phy/qualcomm/Makefile b/drivers/phy/qualcomm/Makefile
index 4b5e6640a6fa..bae82e18c674 100644
--- a/drivers/phy/qualcomm/Makefile
+++ b/drivers/phy/qualcomm/Makefile
@@ -7,8 +7,7 @@ obj-$(CONFIG_PHY_QCOM_IPQ806X_SATA)	+= phy-qcom-ipq806x-sata.o
 obj-$(CONFIG_PHY_QCOM_M31_USB)		+= phy-qcom-m31.o
 obj-$(CONFIG_PHY_QCOM_M31_EUSB)		+= phy-qcom-m31-eusb2.o
 
-phy-qcom-mipi-csi2-objs			+= phy-qcom-mipi-csi2-core.o \
-					   phy-qcom-mipi-csi2-3ph-dphy.o
+phy-qcom-mipi-csi2-objs			+= phy-qcom-mipi-csi2-core.o
 obj-$(CONFIG_PHY_QCOM_MIPI_CSI2)	+= phy-qcom-mipi-csi2.o
 
 obj-$(CONFIG_PHY_QCOM_PCIE2)		+= phy-qcom-pcie2.o
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
index 8bebc943a771..8a89ece01261 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
@@ -9,20 +9,233 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/pm_opp.h>
 #include <linux/phy/phy.h>
 #include <linux/phy/phy-mipi-dphy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
-#include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
-#include <linux/reset.h>
 #include <linux/slab.h>
+#include <linux/time64.h>
 
 #include "phy-qcom-mipi-csi2.h"
+/* D-PHY register tables and per-SoC soc_cfg objects (pure data). */
+#include "phy-qcom-mipi-csi2-dphy-regs.h"
+
+#define CSIPHY_2PH_LN_CSI_2PHASE_CTRL9n(n)		((0x200 * (n)) + 0x24)
+
+/*
+ * 3 phase CSI has 19 common status regs with only 0-10 being used
+ * and 11-18 being reserved.
+ */
+#define CSI_COMMON_STATUS_NUM				11
+/*
+ * There are a number of common control registers
+ * The offset to clear the CSIPHY IRQ status starts @ 22
+ * So to clear CSI_COMMON_STATUS0 this is CSI_COMMON_CONTROL22, STATUS1 is
+ * CONTROL23 and so on
+ */
+#define CSI_CTRL_STATUS_INDEX				22
+
+/*
+ * There are 43 COMMON_CTRL registers with regs after # 33 being reserved
+ */
+#define CSI_CTRL_MAX					33
+
+static inline const struct mipi_csi2phy_device_regs *
+csi2phy_dev_to_regs(struct mipi_csi2phy_device *csi2phy)
+{
+	return &csi2phy->soc_cfg->reg_info;
+}
+
+static void phy_qcom_mipi_csi2_hw_version_read(struct mipi_csi2phy_device *csi2phy)
+{
+	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
+	u32 tmp;
+
+	writel(CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_SHOW_REV_ID, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 6));
+
+	tmp = readl_relaxed(csi2phy->base +
+			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 12));
+	csi2phy->hw_version = tmp;
+
+	tmp = readl_relaxed(csi2phy->base +
+			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 13));
+	csi2phy->hw_version |= (tmp << 8) & 0xFF00;
+
+	tmp = readl_relaxed(csi2phy->base +
+			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 14));
+	csi2phy->hw_version |= (tmp << 16) & 0xFF0000;
+
+	tmp = readl_relaxed(csi2phy->base +
+			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 15));
+	csi2phy->hw_version |= (tmp << 24) & 0xFF000000;
+
+	dev_dbg_once(csi2phy->dev, "CSIPHY 3PH HW Version = 0x%08x\n", csi2phy->hw_version);
+}
+
+/*
+ * phy_qcom_mipi_csi2_reset - Perform software reset on CSIPHY module
+ * @csi2phy: CSIPHY device
+ */
+static void phy_qcom_mipi_csi2_reset(struct mipi_csi2phy_device *csi2phy)
+{
+	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
+
+	writel(CSIPHY_3PH_CMN_CSI_COMMON_CTRL0_PHY_SW_RESET,
+	       csi2phy->base + CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 0));
+	usleep_range(5000, 8000);
+	writel(0x0, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 0));
+}
+
+static void
+phy_qcom_mipi_csi2_lanes_disable(struct mipi_csi2phy_device *csi2phy,
+				 struct mipi_csi2phy_stream_cfg *cfg)
+{
+	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
+
+	writel(0, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 5));
+
+	writel(0, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 6));
+}
+
+/*
+ * phy_qcom_mipi_csi2_settle_cnt_calc - Calculate settle count value
+ *
+ * Helper function to calculate settle count value. This is
+ * based on the CSI2 T_hs_settle parameter which in turn
+ * is calculated based on the CSI2 transmitter link frequency.
+ *
+ * Return settle count.
+ */
+static u8 phy_qcom_mipi_csi2_settle_cnt_calc(s64 link_freq, u32 timer_clk_rate)
+{
+	u32 t_hs_prepare_max_ps;
+	u32 timer_period_ps;
+	u32 t_hs_settle_ps;
+	u8 settle_cnt;
+	u32 ui_ps;
+
+	ui_ps = div64_u64(PSEC_PER_SEC, link_freq);
+	ui_ps /= 2;
+	t_hs_prepare_max_ps = 85000 + 6 * ui_ps;
+	t_hs_settle_ps = t_hs_prepare_max_ps;
+
+	timer_period_ps = div_u64(PSEC_PER_SEC, timer_clk_rate);
+
+	if ((t_hs_settle_ps / timer_period_ps) < 6)
+		return 0;
+
+	settle_cnt = t_hs_settle_ps / timer_period_ps - 6;
+
+	return settle_cnt;
+}
+
+static void
+phy_qcom_mipi_csi2_gen2_config_lanes(struct mipi_csi2phy_device *csi2phy,
+				     u8 settle_cnt)
+{
+	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
+	const struct mipi_csi2phy_lane_regs *r = regs->init_seq;
+	int i, array_size = regs->lane_array_size;
+	u32 val;
+
+	for (i = 0; i < array_size; i++, r++) {
+		switch (r->param_type) {
+		case CSIPHY_SETTLE_CNT_LOWER_BYTE:
+			val = settle_cnt & 0xff;
+			break;
+		case CSIPHY_SKEW_CAL:
+			/* TODO: support application of skew from dt flag */
+			continue;
+		default:
+			val = r->reg_data;
+			break;
+		}
+		writel(val, csi2phy->base + r->reg_addr);
+		if (r->delay_us)
+			udelay(r->delay_us);
+	}
+}
+
+static int phy_qcom_mipi_csi2_lanes_enable(struct mipi_csi2phy_device *csi2phy,
+					   struct mipi_csi2phy_stream_cfg *cfg)
+{
+	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
+	struct mipi_csi2phy_lanes_cfg *lane_cfg = &cfg->lane_cfg;
+	u8 settle_cnt;
+	u8 val;
+	int i;
+
+	if (cfg->link_freq <= 0)
+		return -EINVAL;
+
+	settle_cnt = phy_qcom_mipi_csi2_settle_cnt_calc(cfg->link_freq, csi2phy->timer_clk_rate);
+	if (!settle_cnt)
+		return -ENODEV;
+
+	/*
+	 * CSI_COMMON_CTRL5 is a physical lane power-up bitmap:
+	 * - Bits [0,2,4,6] → D-PHY data lanes(LN0, LN2, LN4, LN6)
+	 * - Bits [1,3,5] → C-PHY trio lanes(LN1, LN3, LN5)
+	 * - Bit [7] → D-PHY clock lane(LNCK) dedicated clock enable
+	 */
+	val = BIT(lane_cfg->clk.pos);
+	for (i = 0; i < cfg->num_data_lanes; i++)
+		val |= BIT(lane_cfg->data[i].pos * 2);
+
+	writel(val, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 5));
+
+	/* Lane configuration for polarity @ CSIPHY-base + CTRL9 */
+	for (i = 0; i < cfg->num_data_lanes; i++) {
+		if (lane_cfg->data[i].pol) {
+			u8 pos = lane_cfg->data[i].pos;
+
+			writel(BIT(2), csi2phy->base + CSIPHY_2PH_LN_CSI_2PHASE_CTRL9n(pos * 2));
+		}
+	}
+
+	if (lane_cfg->clk.pol)
+		writel(BIT(2), csi2phy->base + CSIPHY_2PH_LN_CSI_2PHASE_CTRL9n(lane_cfg->clk.pos));
+
+	val = CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_COMMON_PWRDN_B;
+	writel(val, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 6));
+
+	val = 0x02;
+	writel(val, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 7));
+
+	val = 0x00;
+	writel(val, csi2phy->base +
+	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 0));
+
+	phy_qcom_mipi_csi2_gen2_config_lanes(csi2phy, settle_cnt);
+
+	/* IRQ_MASK registers - disable all interrupts */
+	for (i = CSI_COMMON_STATUS_NUM; i < CSI_CTRL_STATUS_INDEX; i++) {
+		writel(0, csi2phy->base +
+		       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, i));
+	}
+
+	return 0;
+}
+
+const struct mipi_csi2phy_hw_ops phy_qcom_mipi_csi2_ops_3ph_1_0 = {
+	.hw_version_read = phy_qcom_mipi_csi2_hw_version_read,
+	.reset = phy_qcom_mipi_csi2_reset,
+	.lanes_enable = phy_qcom_mipi_csi2_lanes_enable,
+	.lanes_disable = phy_qcom_mipi_csi2_lanes_disable,
+};
 
 static int
 phy_qcom_mipi_csi2_set_clock_rates(struct mipi_csi2phy_device *csi2phy,
@@ -239,11 +452,10 @@ static int phy_qcom_mipi_csi2_attach_pm_domains(struct mipi_csi2phy_device *csi2
 
 	/* Single power-domain devices are already attached by the bus core. */
 	if (csi2phy->soc_cfg->num_genpds == 1)
-		return dev_pm_domain_attach(csi2phy->dev, 0);
+		return dev_pm_domain_attach(csi2phy->dev, false);
 
-	pd_names = devm_kzalloc(csi2phy->dev,
-				sizeof(char *) * csi2phy->soc_cfg->num_genpds,
-				GFP_KERNEL);
+	pd_names = devm_kcalloc(csi2phy->dev, csi2phy->soc_cfg->num_genpds,
+				sizeof(*pd_names), GFP_KERNEL);
 	if (!pd_names)
 		return -ENOMEM;
 
@@ -370,7 +582,6 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, csi2phy);
 
 	csi2phy->soc_cfg = device_get_match_data(&pdev->dev);
-
 	if (!csi2phy->soc_cfg)
 		return -EINVAL;
 
@@ -392,10 +603,9 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "Failed to get clocks\n");
 
-	if (num_clk != ret) {
+	if (num_clk != ret)
 		return dev_err_probe(dev, -ENODEV, "clock count %d expected %d\n",
 				     ret, num_clk);
-	}
 
 	for (i = 0; i < num_clk; i++) {
 		if (!csi2phy->clks[i].id)
@@ -420,7 +630,7 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 	}
 
 	num_supplies = csi2phy->soc_cfg->num_supplies;
-	csi2phy->supplies = devm_kzalloc(dev, sizeof(*csi2phy->supplies) * num_supplies,
+	csi2phy->supplies = devm_kcalloc(dev, num_supplies, sizeof(*csi2phy->supplies),
 					 GFP_KERNEL);
 	if (!csi2phy->supplies)
 		return -ENOMEM;
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
similarity index 56%
rename from drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c
rename to drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
index 966d79c98f9b..2f07cd487b8d 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
@@ -1,50 +1,15 @@
-// SPDX-License-Identifier: GPL-2.0
+/* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Qualcomm MSM Camera Subsystem - CSIPHY Module 3phase v1.0
+ * Qualcomm MSM Camera Subsystem - CSIPHY Module 3phase v1.0, D-PHY register data
  *
  * Copyright (c) 2011-2015, The Linux Foundation. All rights reserved.
  * Copyright (C) 2016-2026 Linaro Ltd.
  */
-
-#include <linux/delay.h>
-#include <linux/interrupt.h>
-#include <linux/io.h>
-#include <linux/time64.h>
+#ifndef __PHY_QCOM_MIPI_CSI2_DPHY_REGS_H__
+#define __PHY_QCOM_MIPI_CSI2_DPHY_REGS_H__
 
 #include "phy-qcom-mipi-csi2.h"
 
-#define CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(offset, n)	((offset) + 0x4 * (n))
-#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL0_PHY_SW_RESET	BIT(0)
-#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL5_CLK_ENABLE	BIT(7)
-#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_COMMON_PWRDN_B	BIT(0)
-#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_SHOW_REV_ID	BIT(1)
-#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL10_IRQ_CLEAR_CMD	BIT(0)
-#define CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(offset, n)	((offset) + 0xb0 + 0x4 * (n))
-
-#define CSIPHY_2PH_LN_CSI_2PHASE_CTRL9n(n)		((0x200 * (n)) + 0x24)
-
-/*
- * 3 phase CSI has 19 common status regs with only 0-10 being used
- * and 11-18 being reserved.
- */
-#define CSI_COMMON_STATUS_NUM				11
-/*
- * There are a number of common control registers
- * The offset to clear the CSIPHY IRQ status starts @ 22
- * So to clear CSI_COMMON_STATUS0 this is CSI_COMMON_CONTROL22, STATUS1 is
- * CONTROL23 and so on
- */
-#define CSI_CTRL_STATUS_INDEX				22
-
-/*
- * There are 43 COMMON_CTRL registers with regs after # 33 being reserved
- */
-#define CSI_CTRL_MAX					33
-
-#define CSIPHY_DEFAULT_PARAMS				0
-#define CSIPHY_SETTLE_CNT_LOWER_BYTE			2
-#define CSIPHY_SKEW_CAL					7
-
 /* 4nm 2PH v 2.1.2 2p5Gbps 4 lane DPHY mode */
 static const struct
 mipi_csi2phy_lane_regs lane_regs_x1e80100[] = {
@@ -161,197 +126,6 @@ mipi_csi2phy_lane_regs lane_regs_x1e80100[] = {
 	{.reg_addr = 0x0c64, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
 };
 
-static inline const struct mipi_csi2phy_device_regs *
-csi2phy_dev_to_regs(struct mipi_csi2phy_device *csi2phy)
-{
-	return &csi2phy->soc_cfg->reg_info;
-}
-
-static void phy_qcom_mipi_csi2_hw_version_read(struct mipi_csi2phy_device *csi2phy)
-{
-	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
-	u32 tmp;
-
-	writel(CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_SHOW_REV_ID, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 6));
-
-	tmp = readl_relaxed(csi2phy->base +
-			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 12));
-	csi2phy->hw_version = tmp;
-
-	tmp = readl_relaxed(csi2phy->base +
-			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 13));
-	csi2phy->hw_version |= (tmp << 8) & 0xFF00;
-
-	tmp = readl_relaxed(csi2phy->base +
-			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 14));
-	csi2phy->hw_version |= (tmp << 16) & 0xFF0000;
-
-	tmp = readl_relaxed(csi2phy->base +
-			    CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(regs->common_regs_offset, 15));
-	csi2phy->hw_version |= (tmp << 24) & 0xFF000000;
-
-	dev_dbg_once(csi2phy->dev, "CSIPHY 3PH HW Version = 0x%08x\n", csi2phy->hw_version);
-}
-
-/*
- * phy_qcom_mipi_csi2_reset - Perform software reset on CSIPHY module
- * @phy_qcom_mipi_csi2: CSIPHY device
- */
-static void phy_qcom_mipi_csi2_reset(struct mipi_csi2phy_device *csi2phy)
-{
-	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
-
-	writel(CSIPHY_3PH_CMN_CSI_COMMON_CTRL0_PHY_SW_RESET,
-	       csi2phy->base + CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 0));
-	usleep_range(5000, 8000);
-	writel(0x0, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 0));
-}
-
-/*
- * phy_qcom_mipi_csi2_settle_cnt_calc - Calculate settle count value
- *
- * Helper function to calculate settle count value. This is
- * based on the CSI2 T_hs_settle parameter which in turn
- * is calculated based on the CSI2 transmitter link frequency.
- *
- * Return settle count.
- */
-static u8 phy_qcom_mipi_csi2_settle_cnt_calc(s64 link_freq, u32 timer_clk_rate)
-{
-	u32 t_hs_prepare_max_ps;
-	u32 timer_period_ps;
-	u32 t_hs_settle_ps;
-	u8 settle_cnt;
-	u32 ui_ps;
-
-	ui_ps = div64_u64(PSEC_PER_SEC, link_freq);
-	ui_ps /= 2;
-	t_hs_prepare_max_ps = 85000 + 6 * ui_ps;
-	t_hs_settle_ps = t_hs_prepare_max_ps;
-
-	timer_period_ps = div_u64(PSEC_PER_SEC, timer_clk_rate);
-
-	if ((t_hs_settle_ps / timer_period_ps) < 6)
-		return 0;
-
-	settle_cnt = t_hs_settle_ps / timer_period_ps - 6;
-
-	return settle_cnt;
-}
-
-static void
-phy_qcom_mipi_csi2_gen2_config_lanes(struct mipi_csi2phy_device *csi2phy,
-				     u8 settle_cnt)
-{
-	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
-	const struct mipi_csi2phy_lane_regs *r = regs->init_seq;
-	int i, array_size = regs->lane_array_size;
-	u32 val;
-
-	for (i = 0; i < array_size; i++, r++) {
-		switch (r->param_type) {
-		case CSIPHY_SETTLE_CNT_LOWER_BYTE:
-			val = settle_cnt & 0xff;
-			break;
-		case CSIPHY_SKEW_CAL:
-			/* TODO: support application of skew from dt flag */
-			continue;
-		default:
-			val = r->reg_data;
-			break;
-		}
-		writel(val, csi2phy->base + r->reg_addr);
-		if (r->delay_us)
-			udelay(r->delay_us);
-	}
-}
-
-static int phy_qcom_mipi_csi2_lanes_enable(struct mipi_csi2phy_device *csi2phy,
-					   struct mipi_csi2phy_stream_cfg *cfg)
-{
-	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
-	struct mipi_csi2phy_lanes_cfg *lane_cfg = &cfg->lane_cfg;
-	u8 settle_cnt;
-	u8 val;
-	int i;
-
-	if (cfg->link_freq <= 0)
-		return -EINVAL;
-
-	settle_cnt = phy_qcom_mipi_csi2_settle_cnt_calc(cfg->link_freq, csi2phy->timer_clk_rate);
-	if (!settle_cnt)
-		return -ENODEV;
-
-	/*
-	 * CSI_COMMON_CTRL5 is a physical lane power-up bitmap:
-	 * - Bits [0,2,4,6] → D-PHY data lanes(LN0, LN2, LN4, LN6)
-	 * - Bits [1,3,5] → C-PHY trio lanes(LN1, LN3, LN5)
-	 * - Bit [7] → D-PHY clock lane(LNCK) dedicated clock enable
-	 */
-	val = BIT(lane_cfg->clk.pos);
-	for (i = 0; i < cfg->num_data_lanes; i++)
-		val |= BIT(lane_cfg->data[i].pos * 2);
-
-	writel(val, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 5));
-
-	/* Lane configuration for polarity @ CSIPHY-base + CTRL9 */
-	for (i = 0; i < cfg->num_data_lanes; i++) {
-		if (lane_cfg->data[i].pol) {
-			u8 pos = lane_cfg->data[i].pos;
-
-			writel(BIT(2), csi2phy->base + CSIPHY_2PH_LN_CSI_2PHASE_CTRL9n(pos * 2));
-		}
-	}
-
-	if (lane_cfg->clk.pol)
-		writel(BIT(2), csi2phy->base + CSIPHY_2PH_LN_CSI_2PHASE_CTRL9n(lane_cfg->clk.pos));
-
-	val = CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_COMMON_PWRDN_B;
-	writel(val, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 6));
-
-	val = 0x02;
-	writel(val, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 7));
-
-	val = 0x00;
-	writel(val, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 0));
-
-	phy_qcom_mipi_csi2_gen2_config_lanes(csi2phy, settle_cnt);
-
-	/* IRQ_MASK registers - disable all interrupts */
-	for (i = CSI_COMMON_STATUS_NUM; i < CSI_CTRL_STATUS_INDEX; i++) {
-		writel(0, csi2phy->base +
-		       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, i));
-	}
-
-	return 0;
-}
-
-static void
-phy_qcom_mipi_csi2_lanes_disable(struct mipi_csi2phy_device *csi2phy,
-				 struct mipi_csi2phy_stream_cfg *cfg)
-{
-	const struct mipi_csi2phy_device_regs *regs = csi2phy_dev_to_regs(csi2phy);
-
-	writel(0, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 5));
-
-	writel(0, csi2phy->base +
-	       CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(regs->common_regs_offset, 6));
-}
-
-static const struct mipi_csi2phy_hw_ops phy_qcom_mipi_csi2_ops_3ph_1_0 = {
-	.hw_version_read = phy_qcom_mipi_csi2_hw_version_read,
-	.reset = phy_qcom_mipi_csi2_reset,
-	.lanes_enable = phy_qcom_mipi_csi2_lanes_enable,
-	.lanes_disable = phy_qcom_mipi_csi2_lanes_disable,
-};
-
 static const char * const x1e_clks[] = {
 	"core",
 	"timer",
@@ -369,7 +143,7 @@ static struct mipi_csi2_genpd x1e_genpds[] = {
 	{ .name = "mx", .scaled = true },
 };
 
-const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_4nm_x1e = {
+static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_4nm_x1e = {
 	.ops = &phy_qcom_mipi_csi2_ops_3ph_1_0,
 	.reg_info = {
 		.init_seq = lane_regs_x1e80100,
@@ -383,3 +157,5 @@ const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_4nm_x1e = {
 	.genpds = x1e_genpds,
 	.num_genpds = ARRAY_SIZE(x1e_genpds),
 };
+
+#endif /* __PHY_QCOM_MIPI_CSI2_DPHY_REGS_H__ */
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h b/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
index 6cf9e5b956f7..2040117123fd 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
@@ -13,6 +13,20 @@
 #define CSI2_MAX_DATA_LANES	4
 #define CSI2_DEFAULT_CLK_LANE	7
 
+/* 3-phase CSIPHY common-control register layout. */
+#define CSIPHY_3PH_CMN_CSI_COMMON_CTRLn(offset, n)	((offset) + 0x4 * (n))
+#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL0_PHY_SW_RESET	BIT(0)
+#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL5_CLK_ENABLE	BIT(7)
+#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_COMMON_PWRDN_B	BIT(0)
+#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL6_SHOW_REV_ID	BIT(1)
+#define CSIPHY_3PH_CMN_CSI_COMMON_CTRL10_IRQ_CLEAR_CMD	BIT(0)
+#define CSIPHY_3PH_CMN_CSI_COMMON_STATUSn(offset, n)	((offset) + 0xb0 + 0x4 * (n))
+
+/* mipi_csi2phy_lane_regs.param_type values */
+#define CSIPHY_DEFAULT_PARAMS			0
+#define CSIPHY_SETTLE_CNT_LOWER_BYTE		2
+#define CSIPHY_SKEW_CAL				7
+
 struct mipi_csi2phy_lane {
 	u8 pos;
 	u8 pol;
@@ -95,6 +109,11 @@ struct mipi_csi2phy_device {
 	u32 hw_version;
 };
 
-extern const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_4nm_x1e;
+/*
+ * D-PHY hw_ops table: defined in core.c next to the programming functions it
+ * binds, and referenced from the per-SoC soc_cfg objects in
+ * phy-qcom-mipi-csi2-dphy-regs.h.
+ */
+extern const struct mipi_csi2phy_hw_ops phy_qcom_mipi_csi2_ops_3ph_1_0;
 
 #endif /* __PHY_QCOM_MIPI_CSI2_H__ */
-- 
2.34.1

