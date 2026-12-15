Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329241;
	b=4x884K05zAz+oJgaVM6hlCTA6irDlgU6UQV73LH33V3ENempe2CrRrG0Yrt1rhZfTu+n
	 i/T4w+/MWtUGsZ22Xw3TTZMhS2F7OXssS1MwqU1UfTHBVdAwtA/bot7rovQ7V+5yKHZ7W
	 L7Bnje/hAF0aZEtOLR/uSo6tjXV5jjLLgI0DX301jfhoi0j90whK/3xEMWagTfb8zQzCn
	 uj/6CBw/SlJbL3Iied3MUa7Etd7qtS/+zU15s/YzGzBEYZtomkbZNTiEIVk1Hnpsrkwvc
	 fWx9i5kiAboozDkOpX+eoBeEvT7rjJSWZItCRLRUQtAd9FYnZyfVbLPXbZqvp6VOX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8q86mlLkSSNmpo01hcNJSCBAGiEeT3ulhAk/4pJsd5M=;
	b=KSrT/Np3jywQaRUOn4gPPK3WjjTtH7AMaNAjRW3oT+Lm/RA4Lh8nZxaAFmchmtjxULvr
	 keytCvEt2Eray03JPSPb/gyEH67qI4B8+P7YtRxnnFe3fH3vSrSazgjPXIQDaNh3WnNTF
	 y3HasIKnn6iZ42Lia6B6Y8WJ0lWk85ZCVD2wVqEwDr9lGwU4dW0zFTzFAU4yPys+VZU56
	 b7e/J8yqHMwxLLfjl/i7RzihMt4QmA6jsC+HfplFTcaA+HogEdY9OP2i1Xfy0I7U/uCaN
	 JgiKmyefTS1sJNArfdb1drMbQZBdQugodfiN/F80/AQtyrLhFTa7IcB1B7Z2PwlsyvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CKVI3d5V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtQBT34C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30248606A334
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30248606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CKVI3d5V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtQBT34C
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Nqt32932534
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8q86mlLkSSNmpo01hcNJSCBAGiEeT3ulhAk/4pJsd5M=; b=CKVI3d5V6xXM8mBs
	ydUvHBfuy60g+4VgENnhO0xMUCbaoXNkWknF52IIK+ktKwCcaMgQnxQ/dW8e0xhp
	QIAfQx4BBfCdmTbJMgoratH2zjBMmWgM2HZWA3h9wA1nLosbvBxDMG9ipaWa6ror
	gs46eWkwmkmXe+RsKSYOM+TJnLTPIgzWfvwRI6zSa8QnMf93VeLNkvK3xSGR7OJ7
	4nNS/SKHFJpszxyQDgUFzoB+Kz8RA3c6eHMIJDPdVXdk/d4hrK5M3vdiY00PTW/L
	vxIqqr/jW2LBvxdLIb11O2uRQRxTIUeJSswN/IAProIpcl6uRJmJL/9x0ZCRzObX
	nSp6vA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51mj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9211d51dd37so12605506d6.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329238; x=1797934038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8q86mlLkSSNmpo01hcNJSCBAGiEeT3ulhAk/4pJsd5M=;
        b=TtQBT34C399zEVsX0PzwRfljo2woLZiMukaxyZbWzRuY8Tl9Cx0H8esUocZ2rpRHSJ
         3x6/V4EfdzVStMB1byOVsgLbr+kRsHBloB/sZECta9tccVMuPa5RV8wQtTaVJioJT/TW
         i/yRFbjJKhCLG6YjwYJBuRe6dj3uzbwcxXAhSstHqn45e68zbUo1zQnptkV3211IVOQc
         ndwAE75LG2WmrGnBSvpUd2712z+zhAISbTFMiR17H+HX/tLFpvgys8MlPpDA/Jmpalb2
         4ZyACrBeYYZSnIws0O3IY1O8G5nknhwMlpdOeUKyr4E+HBnu1sH7B9ntSebaVyFhMoaE
         X/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329238; x=1797934038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8q86mlLkSSNmpo01hcNJSCBAGiEeT3ulhAk/4pJsd5M=;
        b=pLi+5yNVEPcXIr5EWUdbVhO5wVGM50lzdkQbIEI65xa/GK+nljLSR6kZp/A6oVsnDF
         uEN/7rMWEB2DNnad1Zv1aPH5V2Z8If5GJ6ljRx+P4g8LTDXdS+2eDxMey45JdMqX/ogy
         E4SHJrDC7P89a33csx8EBfxzvpHMSNsoJYSCei4IFzCg6vvsRz1abkhVI9g3+cciY0BC
         +tAqItQFLOTgjk2v7GGi0kfx74CwVcu948xFXt1lipgRxLhgFS5BQp2HwGzt9Klo9SAP
         Gmgj4e9WU/xljgA9H4gxp5rULL0nwuCLtAokSMvGFiPLjeavWHvxoQ7seIXftGETVPq0
         aDKw==
X-Gm-Message-State: AB4q+uE7oNmxqtNOLvOOSBRiZM3XRM3ywL1lffKTmZgmX6Srue5xJ3MN
	sx8+DqM5eyZbi5V/spYekUtDviLx6XoYz9gQwnPwGQTtEi5EB6F7Sq2tXEOsp9B6+wsG5by+4ZR
	NrWHkA8MdU7NSr1fxloCBJqJi25QFluIYfYUeNSP709A9cW9qSiU+L1krPlnjMyX2fA==
X-Gm-Gg: AZFdTZdSWJw6mYT4IwoRiXLEWK0g3GnNL/qREyFhCHqNi1mtdSMiRSZ8/ObYIDPCeu+
	LcLKea/LuuNV89fZ82EkkRdc+9okazvDwjXMi9wUztLo0GPQW1TpmA8solGKo2Qhzm+zyMpM+ny
	lFxfLGxTsg6jNc3Opg6ikjITBAeY12TvnPPEG5mit/HLyABrwsbhGfiawA+YHz7sUJ79HWHus2W
	iYnIbow4julnzR2ZD+i7+Najd8BBKUw1V1uSkcWLzJQg38LPuLcYCBALogieQ2vZYhfUaCabLWC
	RqCT4Row/wzi1mbJCicusOWkuBW1vSBf9lzpysx8qHecFXnJHF0vQooIk1jZaa/eKZSJSy27h7E
	AqV6tLJS72jDtd2oDB+cx//jlmOSifA/69mwmyS+RnuTiTgCtUDXsDK8qI6N9RNptVqkfXUcqbE
	5ws40vgemcsr+J9VZuhLlBiqcfEt3Ez5rA4pYH0e85Uo4TRo3lfGQBUOQ=
X-Received: by 2002:a05:6214:ac2:b0:91f:2208:b68d with SMTP id 6a1803df08f44-923fc1491b2mr187572856d6.28.1797329238011;
        Tue, 15 Dec 2026 02:07:18 -0800 (PST)
X-Received: by 2002:a05:6214:ac2:b0:91f:2208:b68d with SMTP id 6a1803df08f44-923fc1491b2mr187572406d6.28.1797329237463;
        Tue, 15 Dec 2026 02:07:17 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:17 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:50 +0800
Subject: [PATCH v2 2/5] media: qcom: camss: csid: Add support for CSID 900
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
Message-Id: <20261215-nord-v2-2-eba48ff9413d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=15059;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9UGSWiz4f32OZzIdjSF6fkrBn6Pf/iHAjLQ8ARSXtPQ=;
 b=HwDBy3rIxYgpdRMn4NJ2GCPp7erzAPw4nZkE4ySlN7YRnzRwlSL+rh9mArnG8haTMhH6Sd0g1
 zqI7GQduagxDvNTS2vQN/LQc6gcW48E5/f9/pAfNYErJUwVaiBkVu/2
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b211157 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=suEhYZblUYB33_TW0S4A:9 a=hmK743whTkIhnfjy:21
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6rVNT/pfO9u+
 yacHyeXLAUEu6yMkkbvefSeqETQlF3F6bM8pu7s+XM9uT8DWu4yLw8ug0jIdPBOwpjY/tkfLKwI
 U1jgqpREt6thWxwV90K0Z7Sld5yBhxgYZTtu2baaiJx2Z/e+Ors55Qm/AP3+4G0T3ibg/5bCPwX
 UPPeNl9JKv+ma1V5HDo3utslCodkVyDnnSog3vVw6XYQsLHKUT71dNbGwkQ2JnBtFAa1jDXlf6v
 baSBvVmbkcQCagcDY9u7D1/VABJcwBMhG1DNCCx/cbrDyQ4fLRAJ4DkZZt/apOf0uCzPshndTko
 EN3UTsNVd74RB2nD61OgVC9r1d8KvAudgh3JPk4WUH3RZlYT/NbYWg3U4rKt5o/I5Zzt4kKji5b
 COfvYm23x7TOsIbIXLetahw4ZXkL1UOuyeb6ICGAAkWeNcUUmDlTBhLJ9UcvK6EZWG6zzh/7R66
 zLPfKyRFrXJPLUDZOvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6JGmI234WvG3
 kvW7s8oxPb3FmwxHLj3YCC7slvzMrRBDt5qEwWmIj0hOWCSDTaS1uWiI4szYQzfKPOkDj8mzNWm
 4n6kDlpDGKySakwmsUkbTYwN2Vis3n8=
X-Proofpoint-ORIG-GUID: 9BeRjhwZ_ALJ-cPxS2h8gSByWI1W_owg
X-Proofpoint-GUID: 9BeRjhwZ_ALJ-cPxS2h8gSByWI1W_owg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Add support for the CSID 900 found on the Nord SoC. It uses separate
RUP and AUP commands like CSID 1080, but has a different register
layout, so add a new file for it.

Unlike CSID 1080, the interrupt handler clears the RUP/AUP state of all
RDIs before completing any buffer, since completing a buffer issues the
next update. DT_ID is also programmed per RDI so that RDIs on the same
VC get different CIDs.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile         |   1 +
 drivers/media/platform/qcom/camss/camss-csid-900.c | 428 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 3 files changed, 430 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index 42a14e8fe1b7f28ba5ffcbe59769093b08db4d6b..f8b455f285e022675750d022b57b2f0a2beb8e44 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -8,6 +8,7 @@ qcom-camss-objs += \
 		camss-csid-4-7.o \
 		camss-csid-340.o \
 		camss-csid-680.o \
+		camss-csid-900.o \
 		camss-csid-1080.o \
 		camss-csid-gen2.o \
 		camss-csid-gen3.o \
diff --git a/drivers/media/platform/qcom/camss/camss-csid-900.c b/drivers/media/platform/qcom/camss/camss-csid-900.c
new file mode 100644
index 0000000000000000000000000000000000000000..d6619122cc369c907e078277eaf8999e7864f51d
--- /dev/null
+++ b/drivers/media/platform/qcom/camss/camss-csid-900.c
@@ -0,0 +1,428 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * camss-csid-900.c
+ *
+ * Qualcomm MSM Camera Subsystem - CSID (CSI Decoder) Module 900
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/kernel.h>
+#include <linux/of.h>
+
+#include "camss.h"
+#include "camss-csid.h"
+#include "camss-csid-gen3.h"
+
+/* Reset and Command Registers */
+#define CSID_RST_CFG				0xC
+#define		RST_MODE				BIT(0)
+#define		RST_LOCATION				BIT(4)
+
+#define CSID_RST_CMD				0x10
+#define		SELECT_HW_RST				BIT(0)
+#define		SELECT_IRQ_RST				BIT(2)
+#define CSID_IRQ_CMD				0x14
+#define		IRQ_CMD_CLEAR				BIT(0)
+
+/* Register Update Commands, RUP/AUP */
+#define CSID_RUP_CMD				0x18
+#define CSID_AUP_CMD				0x1C
+#define		CSID_RUP_AUP_RDI(rdi)			(BIT(8) << (rdi))
+#define CSID_RUP_AUP_CMD			0x20
+#define		RUP_SET					BIT(0)
+#define		MUP					BIT(4)
+
+/* Top level interrupt registers */
+#define CSID_TOP_IRQ_STATUS			0x84
+#define CSID_TOP_IRQ_MASK			0x88
+#define CSID_TOP_IRQ_CLEAR			0x8C
+#define CSID_TOP_IRQ_SET			0x90
+#define		INFO_RST_DONE				BIT(0)
+#define		CSI2_RX_IRQ_STATUS			BIT(2)
+#define		BUF_DONE_IRQ_STATUS			BIT(3)
+
+/* Buffer done interrupt registers */
+#define CSID_BUF_DONE_IRQ_STATUS		0xA4
+#define		BUF_DONE_IRQ_STATUS_RDI_OFFSET		16
+#define CSID_BUF_DONE_IRQ_MASK			0xA8
+#define CSID_BUF_DONE_IRQ_CLEAR			0xAC
+#define CSID_BUF_DONE_IRQ_SET			0xB0
+
+/* CSI2 RX interrupt registers */
+#define CSID_CSI2_RX_IRQ_STATUS			0xB4
+#define CSID_CSI2_RX_IRQ_MASK			0xB8
+#define CSID_CSI2_RX_IRQ_CLEAR			0xBC
+#define CSID_CSI2_RX_IRQ_SET			0xC0
+
+/* CSI2 RX Configuration */
+#define CSID_CSI2_RX_CFG0			0x400
+#define		CSI2_RX_CFG0_NUM_ACTIVE_LANES		0
+#define		CSI2_RX_CFG0_DL0_INPUT_SEL		4
+#define		CSI2_RX_CFG0_PHY_NUM_SEL		20
+#define		CSI2_RX_CFG0_PHY_SEL_BASE_IDX		1
+#define		CSI2_RX_CFG0_TPG_MUX_EN			BIT(27)
+#define		CSI2_RX_CFG0_TPG_MUX_SEL		GENMASK(29, 28)
+#define CSID_CSI2_RX_CFG1			0x404
+#define		CSI2_RX_CFG1_ECC_CORRECTION_EN		BIT(0)
+#define		CSI2_RX_CFG1_VC_MODE			BIT(2)
+
+/*
+ * The full CSID has twelve RDIs and the CSID lite eight, but only
+ * MSM_CSID_MAX_SRC_STREAMS source pads are exposed to user space.
+ */
+#define MSM_CSID_MAX_SRC_STREAMS_900		MSM_CSID_MAX_SRC_STREAMS
+
+/* RDI Configuration, the full and lite CSIDs place the RDIs differently */
+#define CSID_RDI_BASE				(csid_is_lite(csid) ? 0x600 : 0x1300)
+#define CSID_RDI_CFG0(rdi)			(CSID_RDI_BASE + 0x0 + 0x200 * (rdi))
+#define		RDI_CFG0_RETIME_DIS			BIT(5)
+#define		RDI_CFG0_TIMESTAMP_EN			BIT(6)
+#define		RDI_CFG0_TIMESTAMP_STB_SEL		BIT(8)
+#define		RDI_CFG0_DECODE_FORMAT			12
+#define		RDI_CFG0_DT				16
+#define		RDI_CFG0_VC				22
+#define		RDI_CFG0_DT_ID				27
+#define		RDI_CFG0_EN				BIT(31)
+
+/* RDI Control and Configuration */
+#define CSID_RDI_CTRL(rdi)			(CSID_RDI_BASE + 0x4 + 0x200 * (rdi))
+#define		RDI_CTRL_START_CMD			BIT(0)
+
+#define CSID_RDI_CFG1(rdi)			(CSID_RDI_BASE + 0x10 + 0x200 * (rdi))
+#define		RDI_CFG1_DROP_H_EN			BIT(5)
+#define		RDI_CFG1_DROP_V_EN			BIT(6)
+#define		RDI_CFG1_CROP_H_EN			BIT(7)
+#define		RDI_CFG1_CROP_V_EN			BIT(8)
+#define		RDI_CFG1_PACKING_FORMAT_MIPI		BIT(15)
+
+/* RDI Pixel Store Configuration, full CSID only */
+#define CSID_RDI_PIX_STORE_CFG0(rdi)		(CSID_RDI_BASE + 0x14 + 0x200 * (rdi))
+#define		RDI_PIX_STORE_CFG0_EN			BIT(0)
+#define		RDI_PIX_STORE_CFG0_MIN_HBI		1
+
+/* RDI IRQ Status */
+#define CSID_CSI2_RDIN_IRQ_STATUS(rdi)		(0x114 + 0x10 * (rdi))
+#define CSID_CSI2_RDIN_IRQ_MASK(rdi)		(0x118 + 0x10 * (rdi))
+#define CSID_CSI2_RDIN_IRQ_CLEAR(rdi)		(0x11C + 0x10 * (rdi))
+#define		INFO_RUP_DONE				BIT(23)
+
+static void __csid_aup_rup_trigger(struct csid_device *csid)
+{
+	/* trigger SET in combined register */
+	writel(RUP_SET, csid->base + CSID_RUP_AUP_CMD);
+}
+
+static void __csid_addr_update(struct csid_device *csid, int port_id)
+{
+	csid->addr_update |= CSID_RUP_AUP_RDI(port_id);
+	writel(csid->addr_update, csid->base + CSID_AUP_CMD);
+
+	__csid_aup_rup_trigger(csid);
+}
+
+static void __csid_addr_update_clear(struct csid_device *csid, int port_id)
+{
+	csid->addr_update &= ~CSID_RUP_AUP_RDI(port_id);
+}
+
+static void __csid_reg_update(struct csid_device *csid, int port_id)
+{
+	csid->reg_update |= CSID_RUP_AUP_RDI(port_id);
+	writel(csid->reg_update, csid->base + CSID_RUP_CMD);
+
+	__csid_aup_rup_trigger(csid);
+}
+
+static void __csid_reg_update_clear(struct csid_device *csid, int port_id)
+{
+	csid->reg_update &= ~CSID_RUP_AUP_RDI(port_id);
+}
+
+static void __csid_configure_rx(struct csid_device *csid,
+				struct csid_phy_config *phy)
+{
+	struct camss *camss = csid->camss;
+	u8 lane_cnt = phy->lane_cnt;
+	int val;
+
+	if (!lane_cnt)
+		lane_cnt = 4;
+
+	val = (lane_cnt - 1) << CSI2_RX_CFG0_NUM_ACTIVE_LANES;
+	val |= phy->lane_assign << CSI2_RX_CFG0_DL0_INPUT_SEL;
+
+	if (camss->tpg && csid->tpg_linked &&
+	    camss->tpg[phy->csiphy_id].testgen.mode != TPG_PAYLOAD_MODE_DISABLED) {
+		val |= FIELD_PREP(CSI2_RX_CFG0_TPG_MUX_SEL, phy->csiphy_id + 1);
+		val |= CSI2_RX_CFG0_TPG_MUX_EN;
+	} else {
+		val |= (phy->csiphy_id + CSI2_RX_CFG0_PHY_SEL_BASE_IDX)
+			<< CSI2_RX_CFG0_PHY_NUM_SEL;
+	}
+
+	writel(val, csid->base + CSID_CSI2_RX_CFG0);
+
+	val = CSI2_RX_CFG1_ECC_CORRECTION_EN;
+	writel(val, csid->base + CSID_CSI2_RX_CFG1);
+}
+
+static void __csid_configure_rx_vc(struct csid_device *csid, int vc)
+{
+	int val;
+
+	if (vc > 3) {
+		val = readl(csid->base + CSID_CSI2_RX_CFG1);
+		val |= CSI2_RX_CFG1_VC_MODE;
+		writel(val, csid->base + CSID_CSI2_RX_CFG1);
+	}
+}
+
+static void __csid_ctrl_rdi(struct csid_device *csid, int enable, u8 rdi)
+{
+	int val = 0;
+
+	if (enable)
+		val = RDI_CTRL_START_CMD;
+
+	writel(val, csid->base + CSID_RDI_CTRL(rdi));
+}
+
+static void __csid_configure_rdi_pix_store(struct csid_device *csid, u8 rdi)
+{
+	u32 val;
+
+	/*
+	 * Configure pixel store to allow absorption of hblanking or idle time.
+	 * This helps with horizontal crop and prevents line buffer conflicts.
+	 * Reset state is 0x8 which has MIN_HBI=4, we keep the default MIN_HBI
+	 * and just enable the pixel store functionality.
+	 */
+	val = (4 << RDI_PIX_STORE_CFG0_MIN_HBI) | RDI_PIX_STORE_CFG0_EN;
+	writel(val, csid->base + CSID_RDI_PIX_STORE_CFG0(rdi));
+}
+
+static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8 port, u8 vc)
+{
+	/* Source pads matching RDI channels on hardware.
+	 * E.g. Pad 1 -> RDI0, Pad 2 -> RDI1, etc.
+	 */
+	struct v4l2_mbus_framefmt *input_format = &csid->fmt[MSM_CSID_PAD_FIRST_SRC + port];
+	const struct csid_format_info *format = csid_get_fmt_entry(csid->res->formats->formats,
+								   csid->res->formats->nformats,
+								   input_format->code);
+	/*
+	 * DT_ID is a two bit bitfield that is concatenated with
+	 * the four least significant bits of the five bit VC
+	 * bitfield to generate an internal CID value.
+	 *
+	 * CSID_RDI_CFG0(port)
+	 * DT_ID : 28:27
+	 * VC    : 26:22
+	 * DT    : 21:16
+	 *
+	 * CID   : VC 3:0 << 2 | DT_ID 1:0
+	 */
+	u8 dt_id = port & 0x03;
+	u32 val;
+
+	val = RDI_CFG0_TIMESTAMP_EN;
+	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
+	val |= RDI_CFG0_RETIME_DIS;
+
+	/* note: for non-RDI path, this should be format->decode_format */
+	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
+	val |= vc << RDI_CFG0_VC;
+	val |= format->data_type << RDI_CFG0_DT;
+	val |= dt_id << RDI_CFG0_DT_ID;
+	writel(val, csid->base + CSID_RDI_CFG0(port));
+
+	val = RDI_CFG1_PACKING_FORMAT_MIPI;
+	writel(val, csid->base + CSID_RDI_CFG1(port));
+
+	if (!csid_is_lite(csid))
+		__csid_configure_rdi_pix_store(csid, port);
+
+	val = 0;
+	writel(val, csid->base + CSID_RDI_CTRL(port));
+
+	val = readl(csid->base + CSID_RDI_CFG0(port));
+
+	if (enable)
+		val |= RDI_CFG0_EN;
+
+	writel(val, csid->base + CSID_RDI_CFG0(port));
+}
+
+static void csid_configure_stream(struct csid_device *csid, u8 enable)
+{
+	u8 i, k;
+
+	__csid_configure_rx(csid, &csid->phy);
+
+	for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
+		if (csid->phy.en_vc & BIT(i)) {
+			__csid_configure_rdi_stream(csid, enable, i, 0);
+			__csid_configure_rx_vc(csid, 0);
+
+			/*
+			 * Latch the write master buffer addresses programmed
+			 * by the VFE with one AUP per initial buffer, then
+			 * issue a single RUP before the RDI is started.
+			 */
+			for (k = 0; k < CAMSS_INIT_BUF_COUNT; k++)
+				__csid_addr_update(csid, i);
+
+			__csid_reg_update(csid, i);
+
+			__csid_ctrl_rdi(csid, enable, i);
+		}
+	}
+}
+
+static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
+{
+	return 0;
+}
+
+static void csid_subdev_reg_update(struct csid_device *csid, int port_id, bool is_clear)
+{
+	if (is_clear)
+		__csid_reg_update_clear(csid, port_id);
+	else
+		__csid_reg_update(csid, port_id);
+}
+
+static void csid_subdev_addr_update(struct csid_device *csid, int port_id, bool is_clear)
+{
+	if (is_clear)
+		__csid_addr_update_clear(csid, port_id);
+	else
+		__csid_addr_update(csid, port_id);
+}
+
+/**
+ * csid_isr - CSID module interrupt service routine
+ * @irq: Interrupt line
+ * @dev: CSID device
+ *
+ * Return: IRQ_HANDLED on success
+ */
+static irqreturn_t csid_isr(int irq, void *dev)
+{
+	struct csid_device *csid = dev;
+	u32 val, buf_done_val;
+	u8 reset_done;
+	int i;
+
+	val = readl(csid->base + CSID_TOP_IRQ_STATUS);
+	writel(val, csid->base + CSID_TOP_IRQ_CLEAR);
+
+	reset_done = val & INFO_RST_DONE;
+
+	buf_done_val = readl(csid->base + CSID_BUF_DONE_IRQ_STATUS);
+	writel(buf_done_val, csid->base + CSID_BUF_DONE_IRQ_CLEAR);
+
+	/*
+	 * Retire the consumed RUP/AUP of every RDI before completing any
+	 * buffer, as camss_buf_done() issues the next update for its RDI.
+	 */
+	for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
+		if (csid->phy.en_vc & BIT(i)) {
+			val = readl(csid->base + CSID_CSI2_RDIN_IRQ_STATUS(i));
+			writel(val, csid->base + CSID_CSI2_RDIN_IRQ_CLEAR(i));
+
+			if (val & INFO_RUP_DONE) {
+				__csid_addr_update_clear(csid, i);
+				__csid_reg_update_clear(csid, i);
+			}
+		}
+	}
+
+	for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
+		if ((csid->phy.en_vc & BIT(i)) &&
+		    (buf_done_val & BIT(BUF_DONE_IRQ_STATUS_RDI_OFFSET + i)))
+			camss_buf_done(csid->camss, csid_index(csid), i);
+	}
+
+	val = IRQ_CMD_CLEAR;
+	writel(val, csid->base + CSID_IRQ_CMD);
+
+	if (reset_done)
+		complete(&csid->reset_complete);
+
+	return IRQ_HANDLED;
+}
+
+/**
+ * csid_reset - Trigger reset on CSID module and wait to complete
+ * @csid: CSID device
+ *
+ * Return: 0 on success or a negative error code otherwise
+ */
+static int csid_reset(struct csid_device *csid)
+{
+	unsigned long time;
+	u32 val;
+	int i;
+
+	reinit_completion(&csid->reset_complete);
+
+	val = INFO_RST_DONE | BUF_DONE_IRQ_STATUS;
+	writel(val, csid->base + CSID_TOP_IRQ_CLEAR);
+	writel(val, csid->base + CSID_TOP_IRQ_MASK);
+
+	val = 0;
+	for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
+		if (csid->phy.en_vc & BIT(i)) {
+			/*
+			 * Only need to clear buf done IRQ status here,
+			 * RUP done IRQ status will be cleared once isr
+			 * strobe generated by CSID_RST_CMD
+			 */
+			val |= BIT(BUF_DONE_IRQ_STATUS_RDI_OFFSET + i);
+		}
+	}
+	writel(val, csid->base + CSID_BUF_DONE_IRQ_CLEAR);
+	writel(val, csid->base + CSID_BUF_DONE_IRQ_MASK);
+
+	/* Clear all IRQ status with CLEAR bits set */
+	val = IRQ_CMD_CLEAR;
+	writel(val, csid->base + CSID_IRQ_CMD);
+
+	val = RST_LOCATION | RST_MODE;
+	writel(val, csid->base + CSID_RST_CFG);
+
+	val = SELECT_HW_RST | SELECT_IRQ_RST;
+	writel(val, csid->base + CSID_RST_CMD);
+
+	time = wait_for_completion_timeout(&csid->reset_complete,
+					   msecs_to_jiffies(CSID_RESET_TIMEOUT_MS));
+
+	if (!time) {
+		dev_err(csid->camss->dev, "CSID reset timeout\n");
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static void csid_subdev_init(struct csid_device *csid)
+{
+	csid->testgen.nmodes = CSID_PAYLOAD_MODE_DISABLED;
+}
+
+const struct csid_hw_ops csid_ops_900 = {
+	.configure_stream = csid_configure_stream,
+	.configure_testgen_pattern = csid_configure_testgen_pattern,
+	.hw_version = csid_hw_version,
+	.isr = csid_isr,
+	.reset = csid_reset,
+	.src_pad_code = csid_src_pad_code,
+	.subdev_init = csid_subdev_init,
+	.reg_update = csid_subdev_reg_update,
+	.addr_update = csid_subdev_addr_update,
+};
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
index a0a4ec41e9264c285a4a510b4e903a7316da1f63..6bb5b5341673def7ab587071620dd9da4db9fb0e 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -229,6 +229,7 @@ extern const struct csid_hw_ops csid_ops_4_1;
 extern const struct csid_hw_ops csid_ops_4_7;
 extern const struct csid_hw_ops csid_ops_340;
 extern const struct csid_hw_ops csid_ops_680;
+extern const struct csid_hw_ops csid_ops_900;
 extern const struct csid_hw_ops csid_ops_1080;
 extern const struct csid_hw_ops csid_ops_gen2;
 extern const struct csid_hw_ops csid_ops_gen3;

-- 
2.34.1

