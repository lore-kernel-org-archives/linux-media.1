Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281183;
	b=uRISxe+2VRYX+7x6AAnU25B/N66Tnl4gcjSresw3bHIylv4FBmotxCXmmLUgHERGRjs0
	 rcobXNeH8+Hu7Wll1JLEcHEkxIxElDcPkuJwvQXshUPk2SNSxdkoUcyKG8JpF+pXPJMbm
	 uyePPcUXeTa8DSlCctaUg5dIJ2x42wLCghNL1k1z2bjzT7w/JDvwV/sjyQZ78mRSmFT5d
	 /UxmuIQQn2kQWVrm3/ouj8+KBvElTOehmZNXT+iOiDRwLDMn70fc8hYeY/18nmqIfxWFS
	 uMI6gelrfZIkTaJz4X4iYK/m0CtJCWZ3BLJzWQXxK5CdGrdkqlzyUsmJ8CV2TwtJCIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=;
	b=wL58DceXCuAUSxR3rf6O5kU9OB9lVZAGSLAv7XNWsJ3cnupFrpVUTyjkMdDsG+JieHas
	 iA2QC1DDh03W8+s6I4ptPgQ4rHP27s+72r3Q35Vc9FYvl0ekJNneKJV2skwl3BIwa1rQH
	 AydOmrFHlwJT9+zFzMiYbK61co9TLjmyCOO1L90JS45u9RBB0Ifmm+o9JnJWSng51napT
	 3bplb1RhvyfcWjGA5vd1mp07mg1k9B6l0dUxu+ocGSwLSfTeJKvAmN2yh5Lc+WWMtpSkP
	 pyKOl/BNG4siyzOdAcm1gdDDa7qjrxUPTy5eaaFQfKzS+YR7MXfIfLPi6z3lfxCO6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hifkik6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gV/RHflT";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEEB606A330
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 06:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEEB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hifkik6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gV/RHflT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kcSe1388713
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 06:59:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=; b=hifkik6sQMFk577z
	hsNwrup6V9GGLHxo1+7mI4Qb7zw3FHHy632O6CW8/qDpyAYpy6UDsI8giZhu0uzk
	4Y0yvi4z0ij12blXVPmpZnTVhdGxtIdFK6ptK4rNJjSZmX7Inu1OXmLhbjqZclbK
	RFRjo8dE8qggNHjh39SbPuhPp1N3VbmQZ645QlN2GtHdA+UvcYf8oBcG+wEL5XR/
	vGHkXMH2990mLj1xRSzB4m3is+xsTHqj6Ec2OyKsl3n9KTk9+incUzDCydpFBwgM
	LTBUcB+hS3rwCNYdcm8QHsiUq4fjlSzhCVw9shoJL+ipVmQzh07vUhCJrxek96t/
	0QiA7g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f281g3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 06:59:41 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso11283688a91.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 22:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281181; x=1796885981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=;
        b=gV/RHflTiiNMN/69qpjMkamdBXk/JjOSvDqJY0YQ+WWLzyrkWmP24eXluXR7uoQOQE
         2d+ocVTXQq79IJ1vu8QA5qeHHkiTv8OqxjaJhd6S40FlB4avcq0fMxGzROhRaJMxnvjq
         U3jvd2ZhIQX/zIUk3X/5+GGLXTKFunIsF9yutepf4cAyCpgTxlreSeziPe/7CNeXskKu
         bHUV58D2b/y9Pf93oIfIp0UF/9FdFlUmJbmZK7ccybKN81hjJmxkcQmHezO4h7O1kAEK
         i+h3pDPWA2b/OcqiR2c0QTrUkOKvutSxPEDLSRg6Da6UxnzwOyd98RA0evro0TUZIavA
         TpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281181; x=1796885981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=;
        b=1lpG5/nH2YSD66iN3js/ksASD5q+WyMCJDnhtrCk3yasAdR/Qc6pm6RddMobks7Q3n
         gLYo03ooy6xJzey3ILH0OaUwRBm0AXEF61mTXtI981sNsWYPw3vRoeKGH/PGn4opVwBW
         iff34F4/OBCOEv1OsUcjjQDJpTlJG6kf9wv0Kgr9Me5ibysId7qf56vcMEfGx9I3zfrT
         wbUpPjmBM55zTi4xqRZZuva0AMcnRgJzvlm86C62Ebrhk92bHiVvqVUUZman1GlJqdFa
         1vIwrMbvdJrToWdLX2yEuYE811c8EyIGJPQuVIlAapCqlzPWGb9amQmy49cjK9kqrwdP
         SCbw==
X-Forwarded-Encrypted: i=1; AL+hErGK7IduMsJE2FIO0Wl5lppVY9YsfZuRa3CTp0EtNi2h3efkx331MyKa7iAQjHgcY5RTZsFbYETiXID+Dg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8H6D/PLN36a3hTgv5UA9kCOyQlyD4LeZF80wcqC+YEnKsJyx0b
	fZ9k9F8R6u6eyQrBACXnYZoX/3nq2DBzaNBgbZNPcLFpTCYEYUiFhsjS0Eofi9A8uVXw7UuNTqO
	Eyvccx2MYD8AnBPpldJWSrnFzcCEg0oGmpVvzpEh5Bs2gzT/RWY9NYVmRNwGpTlupOQ==
X-Gm-Gg: AZFdTZfONvHKONdV3rlfPP1wbc91BcOkhtDuxdd/R1uGriXSdWua78V8FlWSxhOFCSc
	pCPE9E9ApVplHnDlVcsi7Oe3OekNfgZqX3wWKDJGH/PWNWYQUgb0t4L86Jg7X5/yvC6Sxhlcz2h
	M//zS+kmSKHI6G6I1Y9IuRv5A8VG/TyyyRmRm46JSrLt59c682HSqQETpIRSnGOHnDCTxEP6D2B
	x36VYKHUIpwaEaHwjse6x6RxIY7oLjw5lEJUGK85pNmz86Ksi21bA4CVAkGk5StsMnr9WsUjweB
	6EqFA6ovigqW/NKa/hmfGEvjSZS/EGesFYGgmmfbGWc8cSwBPSgr/EI93UvLvsgXDnWOQnQq6RW
	EFle2hH/IFG1l+1jglTUwCbkB1BeXVLjv27yHUSiXGWRgW8FgpFbHmKc2MeNvrBK9pOYapfaA6z
	LDC6B3gvo=
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37174756a91.14.1796281180860;
        Wed, 02 Dec 2026 22:59:40 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37174741a91.14.1796281180333;
        Wed, 02 Dec 2026 22:59:40 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:39 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:29:07 +0530
Subject: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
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
Message-Id: <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
In-Reply-To: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=2555;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=bStMM5+qTOUVyOcgvZdDAF7LCHB1F1tGNRMjQL6CD14=;
 b=RCjDrmDT3RKBHgMe0E8HhauHoFqmTJfaV6wnh3/l8dW1CPtCm3l65tJRaycqSQjw65fabOk7X
 X5sYRN7ddk7CdGeAotgTIApuu88sV/4yDot3Uojnit2qtX8Hw88cxtL
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX2/AeyHswoApI
 CAOUFBwQ7BBoj0nw6ZP9SUUP+Pfhu/i504n9WEorAI7dDCwHK4T3g9hdxFaZSIWW9b4X+tp84bR
 5vNAgyf82hZFc4rRq2RT0H5C+oe8obN6DJQACMeRUf20HMEQRHMY6P80OiP2+HNAGoXIJXPBfm7
 ORTSFkuO8kmIbxX6hsePqf55UPReDplojoKDzFIad3Z/Rm7DtWLScO/uDdHbf5iSTfZ+2I+WxFZ
 xS1uvI/yvf2p8fG5NJRvCvFLZFs95slQSSxaG5E1r3XDq9ACghAh3athKN3SXYaFUIqh7k0WvcO
 uWIwzFcwqmYZrtu4HlxqTlBmWTaxQ+COirH/pG4n1Xo+K6Ul9qiiDArqQlXIB4Ha/GvPUsH3KnN
 13CJwCSqy0aCehLe1YG/9UBkRAXgGfd1A0uW+G/uV6Z+X9hbhc98xaPCOmwRx1IBg+7XSicNuWX
 nBYAnwAxCWmTr6I5Now==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX1UkRpj2sFu7a
 yPKR7iOiei/2bUihYZRrIULms5U4rmYzGVAYqSvxUKmlS9p1WM4HJFaPspNDgmopCfMYer+RLux
 Y3nO9RGAJoO7ScyqQtJF5xruMxQMUFE=
X-Proofpoint-ORIG-GUID: qi2MxICUMgYEIK2za6sjDr_4nP06lut7
X-Proofpoint-GUID: qi2MxICUMgYEIK2za6sjDr_4nP06lut7
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11135d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Hq6AXxkF2pLUmTS5_VcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

The threaded IRQ handler reads and clears the interrupt registers
under core->lock. Power-off disables the IRQ without waiting for a
queued handler. If the handler is woken and queued around the same
time power-off is entered, it runs after the VPU is powered down and
accesses the registers of powered-off hardware.

disable_irq() cannot be used to wait for the handler. The caller of
power-off holds core->lock and blocks in disable_irq() waiting for the
handler, while the handler blocks waiting for core->lock.

The IRQ is enabled only in power-on and disabled only in power-off,
both under core->lock, and it starts disabled due to IRQF_NO_AUTOEN.
So the IRQ disabled state tells whether the VPU is powered on. In the
threaded handler, check it after taking core->lock. If the IRQ is
already disabled, the handler was queued before power-off and the VPU
is already powered off, so return without accessing the hardware.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Cc: stable@vger.kernel.org
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index ed8d6e0368b4..bbc5d632473d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/irq.h>
 #include <linux/pm_runtime.h>
 
 #include "iris_firmware.h"
@@ -98,6 +99,18 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 		return IRQ_NONE;
 
 	mutex_lock(&core->lock);
+	/*
+	 * Power-on enables the IRQ and power-off disables it, both under
+	 * core->lock, so with core->lock held the IRQ is disabled only when
+	 * the VPU is powered off. This happens when the threaded handler was
+	 * queued and then blocked on core->lock while power-off was running.
+	 * Bail out without touching the registers of the powered-off VPU.
+	 */
+	if (irqd_irq_disabled(irq_get_irq_data(irq))) {
+		mutex_unlock(&core->lock);
+		return IRQ_HANDLED;
+	}
+
 	pm_runtime_mark_last_busy(core->dev);
 	iris_vpu_clear_interrupt(core);
 	if (iris_vpu_watchdog(core, core->intr_status))

-- 
2.34.1

