Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294097;
	b=U64fqhdUuVw5xa/Y67RjQhxUkaQ0hBzrwBOXlnv5fUnlEvOo32z32L0jWEf4152zT7wE
	 2IicaYmbhJglIw8BTh/HCNmQzElPLBM2/ZNtsl38ku05bvGu87GbA1QMCz6LHDsHyDW6A
	 foesbQ0QSokmol/B2I0wzmmiQmia8k7shGqA2id1RA8UfKxIqjCbBBCiVp4bO0pLwsVbU
	 tany6myhl5qQLIw3Md2QphE9BSGy4bUhkzm65PyYsj0DCg7NIRO7kiki0EXU9FpGD9q0W
	 y4AOL2llDDFHqj+o6v5cUeCa04boKvY0cO1BN3at3lNbwk9XqW3a/cb6Rmyu82kLkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZYHOGK1OnmEtjIU090e8QAlLZn/a9NzqqmHqi/vMM6Y=;
	b=Brpdm969CIqR10wbBnrGwLBXI9a/DJlODj34tS8aryOSKMWECSXwmV489zQtzcQlS9p5
	 AgIRqbfms6c80bhPsPDjZFVcu7nyGfUg56DlH/2HHBitsHbQcjMVgus3yvYEf6QgF1srz
	 //xtHqKgwkshrRhRxaJ3THQPT9d36+FfiHrJJfcEmllDtlObtAkokFsn6Vx1z0le2uWEd
	 kkfTYKgaUIOIT+TzTjnyy/fua2RJ6/GBLtWodYnZKrvtAGNfL24OdNJ3qcMu04vXN6jnm
	 W7ljAmpu2SkQcVWJMhFu9zk3VemdmruQvgGme86TnnYE3fS8SMVQ52Ih1fQlOGgefuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=csCgkAOw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Roijafi9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632BF606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=csCgkAOw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Roijafi9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGGa43707640
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 10:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYHOGK1OnmEtjIU090e8QAlLZn/a9NzqqmHqi/vMM6Y=; b=csCgkAOwhIRDTBfH
	Te57ld/ZVNSTLTLm4Rhl0lhiCoQOy5JKkZJpY0DY8tEgqPYxYQTeM7MTvSTLdajY
	uZKtviiy0GSUcQT+81WdZN4tJGxAqkM9H7NIPQBkrCmCBD2L0tSrkLbObTR2oy7X
	3mE0RSH3pG8Mv++JNRKcJkhjNyFEXTTxREX9faEbQdSJ319/zMi09FXAZRvk8R5E
	cNy7SHEKwF7QXM6CyhD+gvXkwvvgDJuqD6tJUyV/0qQsCKfGwSkHylVX69imHVEx
	XpvIyksOIUvQXvNfrwV+QdHyIG/YBwzHy8qpzGOU0UazFGZ6/ooGcvSpA2AjDI0l
	A5dE0g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rbg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 10:34:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2bde4c78so203462671cf.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294095; x=1796898895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYHOGK1OnmEtjIU090e8QAlLZn/a9NzqqmHqi/vMM6Y=;
        b=Roijafi9Z3hbTjxPJqVCz/8cotsrs5p0i2YPkFQsAgNgz5291Ids8Z5TeR387W7BSn
         44pd56LBqWcUJHS5B8ZvT572gMhQkIFnvdU2VCExsU7E+mdY0+nh4tz8ZCIaNThP0WiP
         UlT1cuYFcW9r9q4j0rviEMLp2B98cXXvrWra8kiFrxe5BkgnAQ8/poEL8EWwN20+zsIe
         9gV50CMX5iVtHS3Gl641Wmnivw5S6oDYFoX3bVntaH2SpZkGnWliYPtpJm7iJlr1+PS+
         idur70xe+i+qzfeDQXboj2/pWq4zMlegxGprZyDs3c3gDPR2SQNoUI2GISErwGHUPKsE
         quQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294095; x=1796898895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYHOGK1OnmEtjIU090e8QAlLZn/a9NzqqmHqi/vMM6Y=;
        b=Z0RqbztyLCBOazfbftrNRIeWpKxGhuUw+X3sxs5ge9FAt0K7AvHw1k3dSZBVwLS+wS
         lJJ4vwKgqePRKdukMBR+6a+0ilm98GS0/6Kkrq0spyN2iOWssDTmuSPyIiyVw54EqVyz
         2zvrVTS9y0UPDT1aEsjCOIKJX41R/x3rSMteZRyOp9T3B6wzY/Tj3eUA1kuwcaX4c5xZ
         Qmd0q7R0G3Je2vhmsCXvpvcdGDIJvvgXYl7T7XwqoUWnS2tkfBhr777dt+Ec9rfUDI3m
         C+cYhS+MFQaU0azIzAeux9kW1VpGxe8z5YIhIyETRuuEd9AJx1uhhY38YSV52jeCS0/2
         bz6Q==
X-Gm-Message-State: APuU4Z8yY16N26sCoAtsrSKtPOQkdxixAAHfxabf2me10G6dO3ycyy7C
	wKrAP+ooWd1wfwSiuPan4HCc+5F+dUAU7F3lmvexT2lQ7UqS5RjthCzutBTWrCEudgZ0Zix/bc5
	PgzULMF2cOzXV8z0cNHFaFVu7rQgmpEEhr8/Uermax/+uEbl7FAqQsmhbPhkVQf5GOeh1jyicSD
	B2
X-Gm-Gg: AZFdTZc1Xe9GMruEp+2BCgfCWHJkq1II1wxQi8V0Px9IM/ArZ8/bTRNJcDqfWvippAQ
	D0JdVQOKY91oYOGgjyAfSI+lkld5bqtG5MWeOphaG9pbeI1Ce84dDZLY+ZjYXD+qzZTtCVXY43E
	HtAilv8apQk0rILOEtz/MkF0ALIXE40hlSOd5k+JCWYa3vIaq8YXpMN9WGK7482lGG32t2dkAkj
	Jqj6mheFMYukQ8hlsOY1bbMXhkb6ctKrUBlKBqhcCskhJffmT2Opvtt5pT5FxSUOlbNBIjZbkQk
	aJDA/gyqiLiHIoLdDdNGDeDIBD/s5Ep8aBf7MDfnt6sFA2fHMY4GnAnTDJrYTfLGMsqFjicp7y8
	WAveL4eCKRSvl9FKV3SFUrHV4i6AU7N6VpyPPqMO3v7nLjB1BTD1WwNjo5OJNPuO+3h8Ge2eQrl
	CeZ06nJsSmFmI2oS+Kv4Ozwac6OhcoCwCRcN9BZsm9
X-Received: by 2002:a05:622a:98d:b0:55d:325f:ddda with SMTP id d75a77b69052e-55d76a50f08mr765235801cf.48.1796294094723;
        Thu, 03 Dec 2026 02:34:54 -0800 (PST)
X-Received: by 2002:a05:622a:98d:b0:55d:325f:ddda with SMTP id d75a77b69052e-55d76a50f08mr765235531cf.48.1796294094027;
        Thu, 03 Dec 2026 02:34:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm359578881cf.21.2026.12.03.02.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:34:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 18:34:35 +0800
Subject: [PATCH RFC 2/3] media: qcom: camss: vfe: Move VFE 680 to the gen3
 code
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
Message-Id: <20261203-camss-vfe-v1-2-d306e66476d4@oss.qualcomm.com>
References: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
In-Reply-To: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294081; l=14700;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=Jk0OUWY2RIKxhkY5/Zp/2t2r0QVR+wGxJH2PzINKNNA=;
 b=Bb9DDnQH81+OB9wClUDaMtVDEDrNTUPrxPIXJxHkYNsp4znNDxeMNVV54Gb+MtYq1JQiHJv+I
 fa2JHPlxqQ6DJfBU+E0idF+faRbM3p9Hx80UsRLIZn7Oi1df+cJ1KGr
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: R15wbgo_UhuOGZwgAY19JDyRyBxxkTb6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX0Ns0qeicoD3c
 pSQJJb+AsUOviXpDYaqriWPanDMepnkZqeDBZ0Hc/cWiShtzeHML9ZeL4AeDkTUybETarW3Xc0G
 lUpWCoouRMpgw+sTDJHNrGvJJSG+1zKKY4hT4C0iMBDD6pmD8xdgurANjpBCDSrMpnaiPDMczs3
 KbvI7yZU6DcxgWdI0PALa28khZWx6IcxCUZVBs5j0XBOobUxgC1ly2NQplJ++PTTst1+eH3llaj
 iqYy5OIyz9U12c/epaagMprSuAMRIL7UUyx9ITzM46GMPFC4yiE82tZwesYikQ1TO8ziAIcceOa
 Fb+VjyKPLYM1Bhl0Go19l8c5DAjG7t3EEjCkpQmcZjpseNB/7uS46Q74GqGD1vvVtbWflPGYoQZ
 V0n13NuMoRdhVAlVYTEiGjZ7XJi5eE039wwzcNsSx4vTYogMFUKPCiZq5396IiT6u3jO5JpdGNy
 plgMwjwbmtQVFaycSZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX9UTNig2BiyZq
 YuEOQUPuXOBC3noOk0/iVX3ZmCGqyJI0iCt/fN2HMzLDZ01N2v4cDrHTb1S2DEJs/0yK+l7uVZI
 y+DAea/E/NOVZmlfaNrYpDl6UDNL5vw=
X-Proofpoint-ORIG-GUID: R15wbgo_UhuOGZwgAY19JDyRyBxxkTb6
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1145cf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=wYCQQrhcydUhYH8igAsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

VFE 680 has the same bus write registers as VFE 780. It programs its
write masters in line based mode with the image size and stride, and
masks the TOP and BUS interrupts which are already masked at reset.

Describe it with a struct vfe_gen3_cfg and program it like the other
gen3 VFEs, in frame based mode where the image size and stride are
ignored, with clock gating disabled at the bus input. The frame
increment is unchanged as the RDI line stride is already aligned to
16 bytes.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile         |   1 -
 drivers/media/platform/qcom/camss/camss-vfe-680.c  | 244 ---------------------
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  11 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   2 +-
 drivers/media/platform/qcom/camss/camss.c          |  21 +-
 5 files changed, 26 insertions(+), 253 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index 42a14e8fe1b7f28ba5ffcbe59769093b08db4d6b..dcc338136e9c0778fb8d75593e9f5b1d11e121fd 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -25,7 +25,6 @@ qcom-camss-objs += \
 		camss-vfe-17x.o \
 		camss-vfe-340.o \
 		camss-vfe-480.o \
-		camss-vfe-680.o \
 		camss-vfe-1080.o \
 		camss-vfe-gen1.o \
 		camss-vfe-gen3.o \
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
deleted file mode 100644
index 99036e7c1e763a07c077e4ce024f3da2575a95e2..0000000000000000000000000000000000000000
--- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
+++ /dev/null
@@ -1,244 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * camss-vfe-680.c
- *
- * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module v680
- *
- * Copyright (C) 2025 Linaro Ltd.
- */
-
-#include <linux/delay.h>
-#include <linux/interrupt.h>
-#include <linux/io.h>
-#include <linux/iopoll.h>
-
-#include "camss.h"
-#include "camss-vfe.h"
-
-#define VFE_TOP_IRQn_STATUS(vfe, n)		((vfe_is_lite(vfe) ? 0x1c : 0x44) + (n) * 4)
-#define VFE_TOP_IRQn_MASK(vfe, n)		((vfe_is_lite(vfe) ? 0x24 : 0x34) + (n) * 4)
-#define VFE_TOP_IRQn_CLEAR(vfe, n)		((vfe_is_lite(vfe) ? 0x2c : 0x3c) + (n) * 4)
-#define		VFE_IRQ1_SOF(vfe, n)		((vfe_is_lite(vfe) ? BIT(2) : BIT(8)) << ((n) * 2))
-#define		VFE_IRQ1_EOF(vfe, n)		((vfe_is_lite(vfe) ? BIT(3) : BIT(9)) << ((n) * 2))
-#define VFE_TOP_IRQ_CMD(vfe)			(vfe_is_lite(vfe) ? 0x38 : 0x30)
-#define		VFE_TOP_IRQ_CMD_GLOBAL_CLEAR	BIT(0)
-#define VFE_TOP_DIAG_CONFIG			(vfe_is_lite(vfe) ? 0x40 : 0x50)
-
-#define VFE_TOP_DEBUG_11(vfe)			(vfe_is_lite(vfe) ? 0x40 : 0xcc)
-#define VFE_TOP_DEBUG_12(vfe)			(vfe_is_lite(vfe) ? 0x40 : 0xd0)
-#define VFE_TOP_DEBUG_13(vfe)			(vfe_is_lite(vfe) ? 0x40 : 0xd4)
-
-#define VFE_BUS_IRQn_MASK(vfe, n)		((vfe_is_lite(vfe) ? 0x218 : 0xc18) + (n) * 4)
-#define VFE_BUS_IRQn_CLEAR(vfe, n)		((vfe_is_lite(vfe) ? 0x220 : 0xc20) + (n) * 4)
-#define VFE_BUS_IRQn_STATUS(vfe, n)		((vfe_is_lite(vfe) ? 0x228 : 0xc28) + (n) * 4)
-#define VFE_BUS_IRQ_GLOBAL_CLEAR(vfe)		(vfe_is_lite(vfe) ? 0x230 : 0xc30)
-#define VFE_BUS_WR_VIOLATION_STATUS(vfe)	(vfe_is_lite(vfe) ? 0x264 : 0xc64)
-#define VFE_BUS_WR_OVERFLOW_STATUS(vfe)		(vfe_is_lite(vfe) ? 0x268 : 0xc68)
-#define VFE_BUS_WR_IMAGE_VIOLATION_STATUS(vfe)	(vfe_is_lite(vfe) ? 0x270 : 0xc70)
-
-#define VFE_BUS_WRITE_CLIENT_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x400 : 0xe00) + (c) * 0x100)
-#define		VFE_BUS_WRITE_CLIENT_CFG_EN	BIT(0)
-#define VFE_BUS_IMAGE_ADDR(vfe, c)		((vfe_is_lite(vfe) ? 0x404 : 0xe04) + (c) * 0x100)
-#define VFE_BUS_FRAME_INCR(vfe, c)		((vfe_is_lite(vfe) ? 0x408 : 0xe08) + (c) * 0x100)
-#define VFE_BUS_IMAGE_CFG0(vfe, c)		((vfe_is_lite(vfe) ? 0x40c : 0xe0c) + (c) * 0x100)
-#define		VFE_BUS_IMAGE_CFG0_DATA(h, s)	(((h) << 16) | ((s) >> 4))
-#define WM_IMAGE_CFG_0_DEFAULT_WIDTH		(0xFFFF)
-
-#define VFE_BUS_IMAGE_CFG1(vfe, c)		((vfe_is_lite(vfe) ? 0x410 : 0xe10) + (c) * 0x100)
-#define VFE_BUS_IMAGE_CFG2(vfe, c)		((vfe_is_lite(vfe) ? 0x414 : 0xe14) + (c) * 0x100)
-#define VFE_BUS_PACKER_CFG(vfe, c)		((vfe_is_lite(vfe) ? 0x418 : 0xe18) + (c) * 0x100)
-#define VFE_BUS_IRQ_SUBSAMPLE_PERIOD(vfe, c)	((vfe_is_lite(vfe) ? 0x430 : 0xe30) + (c) * 0x100)
-#define VFE_BUS_IRQ_SUBSAMPLE_PATTERN(vfe, c)	((vfe_is_lite(vfe) ? 0x434 : 0xe34) + (c) * 0x100)
-#define VFE_BUS_FRAMEDROP_PERIOD(vfe, c)	((vfe_is_lite(vfe) ? 0x438 : 0xe38) + (c) * 0x100)
-#define VFE_BUS_FRAMEDROP_PATTERN(vfe, c)	((vfe_is_lite(vfe) ? 0x43c : 0xe3c) + (c) * 0x100)
-#define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
-#define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
-#define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
-#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
-
-/*
- * TODO: differentiate the port id based on requested type of RDI, BHIST etc
- *
- * IFE write master IDs
- *
- * VIDEO_FULL_Y		0
- * VIDEO_FULL_C		1
- * VIDEO_DS_4:1		2
- * VIDEO_DS_16:1	3
- * DISPLAY_FULL_Y	4
- * DISPLAY_FULL_C	5
- * DISPLAY_DS_4:1	6
- * DISPLAY_DS_16:1	7
- * FD_Y			8
- * FD_C			9
- * PIXEL_RAW		10
- * STATS_BE0		11
- * STATS_BHIST0		12
- * STATS_TINTLESS_BG	13
- * STATS_AWB_BG		14
- * STATS_AWB_BFW	15
- * STATS_BAF		16
- * STATS_BHIST		17
- * STATS_RS		18
- * STATS_IHIST		19
- * SPARSE_PD		20
- * PDAF_V2.0_PD_DATA	21
- * PDAF_V2.0_SAD	22
- * LCR			23
- * RDI0			24
- * RDI1			25
- * RDI2			26
- * LTM_STATS		27
- *
- * IFE Lite write master IDs
- *
- * RDI0			0
- * RDI1			1
- * RDI2			2
- * RDI3			3
- * GAMMA		4
- * BE			5
- */
-
-/* TODO: assign an ENUM in resources and use the provided master
- *       id directly for RDI, STATS, AWB_BG, BHIST.
- *       This macro only works because RDI is all we support right now.
- */
-#define RDI_WM(n)			((vfe_is_lite(vfe) ? 0 : 24) + (n))
-
-static void vfe_global_reset(struct vfe_device *vfe)
-{
-	/* VFE680 has no global reset, simply report a completion */
-	complete(&vfe->reset_complete);
-}
-
-/*
- * vfe_isr - VFE module interrupt handler
- * @irq: Interrupt line
- * @dev: VFE device
- *
- * Return IRQ_HANDLED on success
- */
-static irqreturn_t vfe_isr(int irq, void *dev)
-{
-	return IRQ_HANDLED;
-}
-
-/*
- * vfe_halt - Trigger halt on VFE module and wait to complete
- * @vfe: VFE device
- *
- * Return 0 on success or a negative error code otherwise
- */
-static int vfe_halt(struct vfe_device *vfe)
-{
-	/* rely on vfe_disable_output() to stop the VFE */
-	return 0;
-}
-
-static void vfe_disable_irq(struct vfe_device *vfe)
-{
-	writel(0u, vfe->base + VFE_TOP_IRQn_MASK(vfe, 0));
-	writel(0u, vfe->base + VFE_TOP_IRQn_MASK(vfe, 1));
-	writel(0u, vfe->base + VFE_BUS_IRQn_MASK(vfe, 0));
-	writel(0u, vfe->base + VFE_BUS_IRQn_MASK(vfe, 1));
-}
-
-static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
-			  struct vfe_line *line)
-{
-	u8 wm = RDI_WM(rdi);
-
-	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
-}
-
-static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
-{
-	struct v4l2_pix_format_mplane *pix =
-		&line->video_out.active_fmt.fmt.pix_mp;
-	u32 stride = pix->plane_fmt[0].bytesperline;
-	u32 cfg;
-	u8 wm;
-
-	cfg = VFE_BUS_IMAGE_CFG0_DATA(pix->height, stride);
-	wm = RDI_WM(rdi);
-
-	writel(cfg, vfe->base + VFE_BUS_IMAGE_CFG0(vfe, wm));
-	writel(0, vfe->base + VFE_BUS_IMAGE_CFG1(vfe, wm));
-	writel(stride, vfe->base + VFE_BUS_IMAGE_CFG2(vfe, wm));
-	writel(0, vfe->base + VFE_BUS_PACKER_CFG(vfe, wm));
-
-	/* Set total frame increment value */
-	writel(pix->plane_fmt[0].bytesperline * pix->height,
-	       vfe->base + VFE_BUS_FRAME_INCR(vfe, wm));
-
-	/* MMU */
-	writel(VFE_BUS_MMU_PREFETCH_CFG_EN, vfe->base + VFE_BUS_MMU_PREFETCH_CFG(vfe, wm));
-	writel(~0u, vfe->base + VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, wm));
-
-	/* no dropped frames, one irq per frame */
-	writel(1, vfe->base + VFE_BUS_FRAMEDROP_PATTERN(vfe, wm));
-	writel(0, vfe->base + VFE_BUS_FRAMEDROP_PERIOD(vfe, wm));
-	writel(1, vfe->base + VFE_BUS_IRQ_SUBSAMPLE_PATTERN(vfe, wm));
-	writel(0, vfe->base + VFE_BUS_IRQ_SUBSAMPLE_PERIOD(vfe, wm));
-
-	/* We don't process IRQs for VFE in RDI mode at the moment */
-	vfe_disable_irq(vfe);
-
-	/* Enable WM */
-	writel(VFE_BUS_WRITE_CLIENT_CFG_EN,
-	       vfe->base + VFE_BUS_WRITE_CLIENT_CFG(vfe, wm));
-
-	dev_dbg(vfe->camss->dev, "RDI%d WM:%d width %d height %d stride %d\n",
-		rdi, wm, pix->width, pix->height, stride);
-}
-
-static void vfe_wm_stop(struct vfe_device *vfe, u8 rdi)
-{
-	u8 wm = RDI_WM(rdi);
-
-	writel(0, vfe->base + VFE_BUS_WRITE_CLIENT_CFG(vfe, wm));
-}
-
-static const struct camss_video_ops vfe_video_ops_680 = {
-	.queue_buffer = vfe_queue_buffer_v2,
-	.flush_buffers = vfe_flush_buffers,
-};
-
-static void vfe_subdev_init(struct device *dev, struct vfe_device *vfe)
-{
-	vfe->video_ops = vfe_video_ops_680;
-}
-
-static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
-{
-	int port_id = line_id;
-
-	camss_reg_update(vfe->camss, vfe->id, port_id, false);
-}
-
-static inline void vfe_reg_update_clear(struct vfe_device *vfe,
-					enum vfe_line_id line_id)
-{
-	int port_id = line_id;
-
-	camss_reg_update(vfe->camss, vfe->id, port_id, true);
-}
-
-const struct vfe_hw_ops vfe_ops_680 = {
-	.global_reset = vfe_global_reset,
-	.hw_version = vfe_hw_version,
-	.isr = vfe_isr,
-	.pm_domain_off = vfe_pm_domain_off,
-	.pm_domain_on = vfe_pm_domain_on,
-	.subdev_init = vfe_subdev_init,
-	.vfe_disable = vfe_disable,
-	.vfe_enable = vfe_enable_v2,
-	.vfe_halt = vfe_halt,
-	.vfe_wm_start = vfe_wm_start,
-	.vfe_wm_stop = vfe_wm_stop,
-	.vfe_buf_done = vfe_buf_done,
-	.vfe_wm_update = vfe_wm_update,
-	.reg_update = vfe_reg_update,
-	.reg_update_clear = vfe_reg_update_clear,
-};
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index afbef045ed91b11277895b5a38e0f2576a77b33f..58304d8d4d50ece62e4bc774522adb9253021787 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -46,10 +46,12 @@ struct vfe_gen3_cfg {
  * Bus client mapping:
  *
  * Full VFE:
+ * VFE_680: 24 = RDI0, 25 = RDI1, 26 = RDI2
  * VFE_690: 16 = RDI0, 17 = RDI1, 18 = RDI2
  * VFE_780: 23 = RDI0, 24 = RDI1, 25 = RDI2
  *
  * VFE LITE:
+ * VFE_680 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3
  * VFE_690 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3, 4 = RDI4, 5 = RDI5
  * VFE_780 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3, 4 = RDI4
  */
@@ -176,6 +178,15 @@ static int vfe_halt(struct vfe_device *vfe)
 	return 0;
 }
 
+const struct vfe_gen3_cfg vfe_gen3_cfg_680 = {
+	.bus_base_full = 0xC00,
+	.bus_base_lite = 0x200,
+	.test_bus_ctrl = 0xDC,
+	.wm_base = 0x200,
+	.rdi_wm_full = 24,
+	.addr_shift = 0,
+};
+
 const struct vfe_gen3_cfg vfe_gen3_cfg_690 = {
 	.bus_base_full = 0x400,
 	.bus_base_lite = 0x480,
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index 159a7c4f5ceb3b57f26a0e03e515776a158a7b7c..6da997615212f693bde9f5ea8029e823472b05cf 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -254,10 +254,10 @@ extern const struct vfe_hw_ops vfe_ops_4_8;
 extern const struct vfe_hw_ops vfe_ops_170;
 extern const struct vfe_hw_ops vfe_ops_340;
 extern const struct vfe_hw_ops vfe_ops_480;
-extern const struct vfe_hw_ops vfe_ops_680;
 extern const struct vfe_hw_ops vfe_ops_1080;
 extern const struct vfe_hw_ops vfe_ops_gen3;
 
+extern const struct vfe_gen3_cfg vfe_gen3_cfg_680;
 extern const struct vfe_gen3_cfg vfe_gen3_cfg_690;
 extern const struct vfe_gen3_cfg vfe_gen3_cfg_780;
 
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 7df72ed72959fcf08041d9ff990a98e334d2440d..c3318d82172f0fb0c1e89e8bce85359f2c32359d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4779,7 +4779,8 @@ static const struct camss_subdev_resources vfe_res_x1e80100[] = {
 		.vfe = {
 			.line_num = 4,
 			.pd_name = "ife0",
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4803,7 +4804,8 @@ static const struct camss_subdev_resources vfe_res_x1e80100[] = {
 		.vfe = {
 			.line_num = 4,
 			.pd_name = "ife1",
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4826,7 +4828,8 @@ static const struct camss_subdev_resources vfe_res_x1e80100[] = {
 		.vfe = {
 			.is_lite = true,
 			.line_num = 4,
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4849,7 +4852,8 @@ static const struct camss_subdev_resources vfe_res_x1e80100[] = {
 		.vfe = {
 			.is_lite = true,
 			.line_num = 4,
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4973,7 +4977,8 @@ static const struct camss_subdev_resources vfe_res_x1p42100[] = {
 		.vfe = {
 			.line_num = 3,
 			.pd_name = "ife0",
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4994,7 +4999,8 @@ static const struct camss_subdev_resources vfe_res_x1p42100[] = {
 		.vfe = {
 			.is_lite = true,
 			.line_num = 4,
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -5015,7 +5021,8 @@ static const struct camss_subdev_resources vfe_res_x1p42100[] = {
 		.vfe = {
 			.is_lite = true,
 			.line_num = 4,
-			.hw_ops = &vfe_ops_680,
+			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_680,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},

-- 
2.34.1

