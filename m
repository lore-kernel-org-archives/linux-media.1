Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533330;
	b=gAvrBWmrSEMuG6onz4iEVkfBouSo/U+oFhKBL7GYcE5OFuaDstfUiEiZAGAmW7hFph6E
	 1iWxdVlDPmuDStaNmG359SlR8A5UxukSHqqyr8YCbU4CqltRdVd3JYVT/jXCpfTsEWgnE
	 1diud3032bqaQHXj/iWaOVSVRh2HizXm3nmrFhLRoBoPsm6Fc6A77IjzRz2qBMpedxVYj
	 XDr88GW2A0uh0RroMvQXrZu6HMc8JSQ10cDse2WTxxhBIIgSly8uwy0D9WwCxweZBVI+R
	 RsQoEMLwzKSq+hpNHbevMvHF4CWp52gREM3KkpzflT4k2F3pvShLR6ai9fsoOKdaAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LTritY11nFvS0H05yr2lcz99xn6uD3BKCLNUlUpR7j8=;
	b=PnebXdQthK/y+3IyROZC+5wvhxS277d7j2wR5pMhOxdJOi4/FV1JlXJ3ryPtU6sqZd0N
	 ZaRdSDSS/z5zUIUvnUyIqtjSvFjYhbs645/LAfeWieHIVxym9pnsK1zwmkzawMiXaSF/C
	 W0gPDqQlX2/VBmhumSHMBlx2EbbCUWhEdzgu+iIuMRd+O+U7u2wXcjhxaPELLYA3DeNLs
	 k1q2g/gR8GIs350kX+Eg0Me/xLgWhMIhiQ1bHJcUabs8TAcJOt3E2IdHtCne5wepnhAkx
	 Rbe+xTCdVHAj5aVCszd36RUVjh/qa8wMpCmTvRPHI3rKT1G0aOmTsGS8p8TRCA3Mvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idKy8h+N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4bXy74U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E81A606A33E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E81A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idKy8h+N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E4bXy74U
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8PHP3696404
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LTritY11nFv
	S0H05yr2lcz99xn6uD3BKCLNUlUpR7j8=; b=idKy8h+N/bI414tQJtldb9xY0x0
	xipHxfICw7tzq6FZUJcsdF7CEn/yWbWbhHTwXHHTOh718BOkCL/my0yRtwuoFgix
	mGreWL/1KLsJ2xJR9AKxLH3rqQAarqxHUWQOhwp8zU9VxH1YjM/3c6g1CFkow5hZ
	fXAMMcUNJWtmzBYUJz1roAWhsrETuo7T26XMjnn2wIawtprd4ft5vrVp/T4mFiCY
	6/GrFPMunXi2MxNG83yFhSEMvHjXQ09sjc5gzoXguXKhWie/eHmSnWUMhL3Ti/1q
	/SiTWV18u/usqN+E9OhDnql4q+Z2CiMXNLWk5jXjzP3qBL0tfOHNK37KHYw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjws58g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so18213765ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533328; x=1798138128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LTritY11nFvS0H05yr2lcz99xn6uD3BKCLNUlUpR7j8=;
        b=E4bXy74U8dk6QQ2BH/plT6rV12eI5M8HSaHXcApn1R8gsm4E9baYt5UTGkycNFF5Hl
         NapIKjQiYRy8/GCu6qwBsYnZ5rpEw/PxKGeyEbQQLHVesuET1Hmn4haFiLN+7g2R591a
         vyoE7DmdqIi66PJJygAiBdk/SbnAKpWL+iASqnw451ZHns15TmAzjDP3IkBZaPGCriDC
         pyNXExnV2/g6CM1B/732rgmBKd482jIbVwBBFrXB3OgGz04/e0VW0Tdark6V31ytXPAT
         BpC57NgNABDXLzVCPW4SdWB9a5s7jPr/ubwaKQ1gIa+RowPdOfnY5NI58hs8d5qqOFSc
         gEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533328; x=1798138128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTritY11nFvS0H05yr2lcz99xn6uD3BKCLNUlUpR7j8=;
        b=nzjd60E2wKnG7mSgzRC/hbl0V+FR7DPxZs+HBl5Bs1iKndFdzVCPJN3hu8pPirQDB6
         gpwhc5Oqf058lhjQSgpyPtuPFYE1JKsG7UuHY3RTBJfByumGxblov0F6TKR5X6YxSGG9
         0o4FYkWR2EdxabDnIWt10nmLISdwm9+y1++cT/G7tOHhvnf2ji1nOCDWEx0g1AFxHjRM
         AeNPa+h7Ac2iD70DfMy/DQ3LP17lnE5eRSr6Vtsaw3QFzuJ4EcXF7MGANYjl5BU2hNAu
         AeMEM+iGpa2LddmqhLjhSoBZDMLucPH5hb/YNFlAKcwFY17h4WRE1vj9MIZqwHQ46iS9
         8gvQ==
X-Forwarded-Encrypted: i=1; AL+hErEjGc2/g1bDhSLLK7n9G9MerTgIOe1Kd3Cv9uwuR4AVo+Yc4MVCBmTPFs695eOCfKkdenddnYopqlvJkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6yhjsgeoDdx8BI1rnqn4ZlPWIvIobqC5mU7exyMB6PV4gIw/V
	yPOCErrJX/mHZYqeEaMh7rbQrCVObobR2Znlv6Kja1bi9yZ0t8lpLd2Hk8gFvbcG1+vTQYqA6Dq
	jv10GkyBhWkVdvE5RZmCcAKzocZiCnFJd7wOduXTdQKYuOzJaD6s9ToA0v7muzH6mIA==
X-Gm-Gg: AZFdTZfOEjMM4wLceEwJ3Gus8rYKi8w7GiYCBSrS6tV9ex9gSAU9l0otnVaeNtcsQ5V
	dUB85AmOd0RborfKS58wywVeDBK8A13pvT6v2JQJI91NkJgZSBxTCkr5lDOiWpFIiABNJLFKvi1
	yONHwz2eNAZPNvBWBhyeiD9HfBtZEuDgM0PEVdX4mxBq5GcPc/MIxZePv2ESaI6GVgiChsxU79S
	Q5rfy3UsQKW9qLmtMEc9zfkE2gmkWHJzzWfMC2lJwCh2EEx3OPIWfY0ByFv27b5VfM1uijS3Bvl
	DI4A1KtNpiOXAiWE7bPJoGtq0c2lZex+k3kaNCY3frMlyDEOguio6e2SuKde/tsN45ySI/xH5dL
	wufkWS9nLukK/6/F3uq/q1ou3DAhwoybVNuHIL/D71FYdzmcdqbipmBpdJob4ZyANB6oCDoJFD9
	QOzI6pNWsse6o2
X-Received: by 2002:a17:903:2301:b0:2f0:6cc3:74e9 with SMTP id d9443c01a7336-2f54903abbdmr30015135ad.57.1797533327958;
        Thu, 17 Dec 2026 10:48:47 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2f0:6cc3:74e9 with SMTP id d9443c01a7336-2f54903abbdmr30014925ad.57.1797533327423;
        Thu, 17 Dec 2026 10:48:47 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:47 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 17/36] media: qcom: av1e: Track the firmware fence completion
Date: Fri, 18 Dec 2026 00:16:05 +0530
Message-ID: <20261217184700.2460913-18-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/ywpZXNNGzKj
 PODEoPrFF9yw2p80PyuKmTgU/zWfFIbqOjV9/IxwNw2H5Aod7DT/TPgK1m5fXjZQB3T/6oM5AkD
 ZZA1BJOYCDGU3wjWOQ8uZPsIgAn2RP4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5RmRcZKXIJKX
 KC3Kp+q8vQVAoUx0G1QSfgI9d2Zw125rQ/sOl8L4XgM/z8NQZrPK5hT/0kJOcd68qovFOk7OUc4
 7gnfp0G5EZYYJ+Db0RDnX/QU/8mCyeAzSMic4zIxUGAIAkAuThxHheQe6BsmUPvkt1VD+tMeBzA
 iKplKXtonBr+nh5uLyGUg30ybDkFdkp6KODeS12Ubq40UJKBEAumyv8y+FmwcasPC6jrvk0TMDI
 S+UZuLJPU1dAHnFHFX8nGB8CyLJyXl71D+F/aMcpiP9LcAbq1qe8vGABQgb1H8Hf7k8PU4mP3Kx
 WvD5f6qgElROR7kVkglPCaQte6dMC+rW1wR+eMloaMdTm5uo9lBoVv1gFmEIVREpZIQSQjWyt6y
 nU6PlRkohHAgBMdtXwtAX6vZ1QEZ5BJwu+qX8jqe9ry2Stwdd4ovvl081AFp9y0Y2NdTNVACM1k
 nE3NtssM3d6ug1BLZLA==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b242e90 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=LLixd_FnF7PdP5pyYvsA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: APUtBnMaWwoDQn3P3hUtVjwukdtF0n_X
X-Proofpoint-ORIG-GUID: APUtBnMaWwoDQn3P3hUtVjwukdtF0n_X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

After SysInit every command is sent to the firmware as a DMA submission:
a START_ACTIVE_FENCE packet, the session packets, then a
CLOSE_ACTIVE_FENCE packet and the doorbell. Once the firmware has
consumed the submission it writes the fence and sync ids to a sync
buffer and raises the interrupt requested by the close fence.

Place the sync buffer after the SFR in the HFI allocation, add the
start and close fence packets, and read the completed fence in the IRQ
thread on a command done interrupt. Waiters on fence_wq are woken
whenever the completed fence moves.

The submission path that sends the fences and waits on them comes with
the encode sessions in a following patch.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  |  4 ++
 drivers/media/platform/qcom/av1e/av1e_core.h  | 12 ++++
 .../platform/qcom/av1e/av1e_hfi_command.c     | 37 ++++++++++
 .../platform/qcom/av1e/av1e_hfi_command.h     |  2 +
 .../platform/qcom/av1e/av1e_hfi_defines.h     | 30 ++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.c      | 68 +++++++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.h      |  4 ++
 .../media/platform/qcom/av1e/av1e_hfi_queue.c |  9 ++-
 .../platform/qcom/av1e/av1e_hfi_response.c    |  4 ++
 drivers/media/platform/qcom/av1e/av1e_probe.c |  1 +
 .../media/platform/qcom/av1e/av1e_session.c   | 27 ++++++++
 .../media/platform/qcom/av1e/av1e_session.h   |  4 ++
 12 files changed, 201 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 7cb181c5ca4f..c26244a71e11 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -176,6 +176,10 @@ int av1e_core_init(struct av1e_core *core)
 
 	core->hwl_state = AV1E_HWL_STATE_UNINIT;
 	core->irq_events = 0;
+	/* The sync buffer is zeroed by av1e_hfi_queues_init(), fences restart */
+	core->last_fence_id = 0;
+	WRITE_ONCE(core->completed_fence_id, 0);
+	core->curr_sync_id = 0;
 
 	ret = av1e_core_hwl_start(core, fw);
 	if (ret)
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 8ae9748de25f..f868cd3ca57d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -9,6 +9,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/mutex.h>
 #include <linux/reset.h>
+#include <linux/wait.h>
 #include <media/v4l2-device.h>
 
 #include "av1e_hfi_defines.h"
@@ -67,6 +68,7 @@ struct av1e_hfi_queue_info {
 	u32 sfr_buffer_size;
 	u32 max_pkt_size_per_cmd;
 	u32 max_dma_queue_entries;
+	u32 sync_buffer_size;
 };
 
 /*
@@ -84,6 +86,7 @@ struct av1e_hfi_data {
 	size_t alloc_size;
 	struct av1e_iface_q_info queue[AV1E_IFACEQ_NUMQ];
 	struct av1e_hfi_buf sfr_buffer;
+	struct av1e_hfi_buf sync_buffer;
 	u8 *cmd_scratch;
 	u8 *msg_scratch;
 	u32 curr_header_id;
@@ -175,6 +178,11 @@ struct av1e_soc_data {
  * @hwl_state: SysInit progress.
  * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
  *	by the IRQ thread.
+ * @last_fence_id: last fence handed to the FW, under @lock.
+ * @completed_fence_id: last fence the FW wrote to the
+ *	sync buffer. Written by the IRQ thread.
+ * @curr_sync_id: sync table index of the last submission, under @lock.
+ * @fence_wq: woken whenever @completed_fence_id moves.
  */
 struct av1e_core {
 	struct device *dev;
@@ -205,6 +213,10 @@ struct av1e_core {
 	struct av1e_codec_caps caps;
 	struct av1e_vpu_info vpu_info;
 	unsigned long irq_events;
+	u32 last_fence_id;
+	u32 completed_fence_id;
+	u32 curr_sync_id;
+	wait_queue_head_t fence_wq;
 };
 
 int av1e_core_init(struct av1e_core *core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
index a02f3b7d000d..0bb23620dfc9 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
@@ -69,3 +69,40 @@ int av1e_hfi_send_sys_init(struct av1e_core *core)
 
 	return 0;
 }
+
+int av1e_hfi_send_start_fence(struct av1e_core *core, u32 fence_id)
+{
+	struct av1e_hfi_data *hfi = &core->hfi;
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	ret = av1e_hfi_build_start_fence(hfi, hfi->cmd_scratch, AV1E_HFI_SCRATCH_SIZE, fence_id);
+	if (!ret)
+		ret = av1e_hfi_cmdq_write(core, hfi->cmd_scratch);
+	if (ret)
+		dev_err(core->dev, "send start fence %u failed %d\n", fence_id, ret);
+
+	return ret;
+}
+
+/*
+ * End of a submission. The caller rings the doorbell once the close fence is
+ * queued.
+ */
+int av1e_hfi_send_close_fence(struct av1e_core *core, u32 fence_id, u32 sync_id, u32 sync_flags)
+{
+	struct av1e_hfi_data *hfi = &core->hfi;
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	ret = av1e_hfi_build_close_fence(hfi, hfi->cmd_scratch, AV1E_HFI_SCRATCH_SIZE, fence_id,
+					 sync_id, sync_flags);
+	if (!ret)
+		ret = av1e_hfi_cmdq_write(core, hfi->cmd_scratch);
+	if (ret)
+		dev_err(core->dev, "send close fence %u failed %d\n", fence_id, ret);
+
+	return ret;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
index 79953a1dd904..54604227ddbd 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
@@ -11,6 +11,8 @@
 struct av1e_core;
 
 int av1e_hfi_send_cmd_prop(struct av1e_core *core, u32 cmd_prop, u32 payload, u32 sess_id);
+int av1e_hfi_send_start_fence(struct av1e_core *core, u32 fence_id);
+int av1e_hfi_send_close_fence(struct av1e_core *core, u32 fence_id, u32 sync_id, u32 sync_flags);
 int av1e_hfi_send_sys_init(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index ecff92ab3785..1547a1a21e2b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -80,6 +80,14 @@
 #define HFI_PROP_CODEC_CAPS				0x06000003
 #define HFI_PROP_CODEC_CAPS_RESP_PAYLOAD_SIZE		15
 
+#define HFI_CMD_START_ACTIVE_FENCE			0x02000010
+#define HFI_CMD_CLOSE_ACTIVE_FENCE			0x02000011
+
+/* HFI_SYNC_BUFFER_* (u32 index into the sync buffer) */
+#define HFI_SYNC_BUFFER_COMPLETED_FENCE_ID		0
+#define HFI_SYNC_BUFFER_ACTIVE_FENCE_ID			1
+#define HFI_SYNC_BUFFER_COMPLETED_SYNC_ID		2
+
 /* struct hfi_header */
 struct av1e_hfi_header {
 	u32 size;
@@ -100,6 +108,24 @@ struct av1e_hfi_packet {
 	u32 reserved[2];
 };
 
+/* HFI_CMD_START_ACTIVE_FENCE_PACKET */
+struct av1e_hfi_cmd_start_active_fence {
+	u32 size;
+	u32 fence_id;
+	u32 sync_buffer;
+	u32 reserved[5];
+};
+
+/* HFI_CMD_CLOSE_ACTIVE_FENCE_PACKET */
+struct av1e_hfi_cmd_close_active_fence {
+	u32 size;
+	u32 fence_id;
+	u32 sync_buffer;
+	u32 sync_id;
+	u32 sync_flags;
+	u32 reserved[3];
+};
+
 /*
  * A single-packet HFI message: header, packet, then the payload.
  */
@@ -108,6 +134,8 @@ struct av1e_hfi_pkt {
 	struct av1e_hfi_packet packet;
 	union {
 		u32 payload[16];
+		struct av1e_hfi_cmd_start_active_fence start_fence;
+		struct av1e_hfi_cmd_close_active_fence close_fence;
 	};
 };
 
@@ -123,6 +151,8 @@ struct av1e_hfi_pkt {
 
 #define AV1E_HFI_MAX_PKT_SIZE_PER_CMD			0x4000
 
+#define AV1E_HFI_SYNC_BUFFER_SIZE			4096
+
 /* Queue table header */
 struct av1e_hfi_queue_table_header {
 	u32 qtable_version;
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index e7013f821038..540c8ef16f90 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -96,6 +96,74 @@ int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_
 					 &hfi->curr_packet_id);
 }
 
+/*
+ * Opens a DMA submission. Fence packets carry session id 0.
+ */
+int av1e_hfi_build_start_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			       u32 fence_id)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)scratch;
+	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE +
+		       sizeof(struct av1e_hfi_cmd_start_active_fence);
+	int ret;
+
+	if (!scratch || scratch_size < pkt_size)
+		return -EINVAL;
+
+	ret = av1e_hfi_build_pkt_header(&pkt->header, pkt_size, 0, &hfi->curr_header_id, 1);
+	if (ret)
+		return ret;
+
+	ret = av1e_hfi_build_pkt_packet(&pkt->packet, pkt_size - AV1E_HFI_HEADER_SIZE,
+					HFI_CMD_START_ACTIVE_FENCE, HFI_HOST_FLAGS_NONE,
+					HFI_PAYLOAD_STRUCTURE, &hfi->curr_packet_id);
+	if (ret)
+		return ret;
+
+	memset(&pkt->start_fence, 0, sizeof(pkt->start_fence));
+	pkt->start_fence.size = sizeof(pkt->start_fence);
+	pkt->start_fence.fence_id = fence_id;
+	pkt->start_fence.sync_buffer = hfi->sync_buffer.engine_addr;
+
+	return 0;
+}
+
+/*
+ * Closes a DMA submission. This is the only packet of a submission that asks
+ * for the host interrupt, the FW writes fence_id and sync_id to the sync
+ * buffer when everything up to here has been consumed.
+ */
+int av1e_hfi_build_close_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			       u32 fence_id, u32 sync_id, u32 sync_flags)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)scratch;
+	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE +
+		       sizeof(struct av1e_hfi_cmd_close_active_fence);
+	int ret;
+
+	if (!scratch || scratch_size < pkt_size)
+		return -EINVAL;
+
+	ret = av1e_hfi_build_pkt_header(&pkt->header, pkt_size, 0, &hfi->curr_header_id, 1);
+	if (ret)
+		return ret;
+
+	ret = av1e_hfi_build_pkt_packet(&pkt->packet, pkt_size - AV1E_HFI_HEADER_SIZE,
+					HFI_CMD_CLOSE_ACTIVE_FENCE, HFI_HOST_FLAGS_INTR_REQUIRED,
+					HFI_PAYLOAD_STRUCTURE, &hfi->curr_packet_id);
+	if (ret)
+		return ret;
+
+	memset(&pkt->close_fence, 0, sizeof(pkt->close_fence));
+	pkt->close_fence.size = sizeof(pkt->close_fence);
+	pkt->close_fence.fence_id = fence_id;
+	pkt->close_fence.sync_buffer = hfi->sync_buffer.engine_addr;
+	pkt->close_fence.sync_id = sync_id;
+	pkt->close_fence.sync_flags = sync_flags;
+
+	return 0;
+}
+
 /*
  * Checks shared by the SysInit responses: no session, at least min_size and
  * at most the bytes read from the MsgQ, then the firmware flags, which are
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
index de925b80646f..f835e9f097ad 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
@@ -16,6 +16,10 @@ struct av1e_intf_ver;
 
 int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
 			    u32 cmd_prop, u32 payload, u32 sess_id);
+int av1e_hfi_build_start_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			       u32 fence_id);
+int av1e_hfi_build_close_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			       u32 fence_id, u32 sync_id, u32 sync_flags);
 int av1e_hfi_process_cmd_init_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
 				   u32 read_len);
 int av1e_hfi_process_prop_intf_ver_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
index 72cd42c03e94..5f9c7df3ff3f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
@@ -18,6 +18,8 @@
  *   +--------------------+ alloc_daddr + sfr_offset
  *   | SFR                |  sfr_buffer_size
  *   +--------------------+
+ *   | sync buffer        |  sync_buffer_size
+ *   +--------------------+
  *
  * Read/write indexes are byte offsets from the start of each queue.
  */
@@ -200,8 +202,9 @@ int av1e_hfi_queues_allocate(struct av1e_core *core)
 	qinfo->sfr_offset = qinfo->qtable_size +
 			    qinfo->max_pkt_size_per_cmd * qinfo->max_dma_queue_entries *
 			    qinfo->num_queues;
+	qinfo->sync_buffer_size = AV1E_HFI_SYNC_BUFFER_SIZE;
 
-	hfi->alloc_size = qinfo->sfr_offset + qinfo->sfr_buffer_size;
+	hfi->alloc_size = qinfo->sfr_offset + qinfo->sfr_buffer_size + qinfo->sync_buffer_size;
 
 	/*
 	 * The firmware is given the queue table and SFR addresses through
@@ -263,6 +266,10 @@ void av1e_hfi_queues_init(struct av1e_core *core)
 	hfi->sfr_buffer.kva = hfi->alloc_kva + qinfo->sfr_offset;
 	*(u32 *)hfi->sfr_buffer.kva = qinfo->sfr_buffer_size;
 
+	hfi->sync_buffer.engine_addr = hfi->sfr_buffer.engine_addr + hfi->sfr_buffer.buffer_size;
+	hfi->sync_buffer.buffer_size = qinfo->sync_buffer_size;
+	hfi->sync_buffer.kva = hfi->sfr_buffer.kva + hfi->sfr_buffer.buffer_size;
+
 	hfi->curr_header_id = 0;
 	hfi->curr_packet_id = 0;
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
index da90d265dab5..c4f0ccf1993a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
@@ -20,6 +20,7 @@
 #include "av1e_hfi_packet.h"
 #include "av1e_hfi_queue.h"
 #include "av1e_hfi_response.h"
+#include "av1e_session.h"
 #include "av1e_vpu_common.h"
 
 /* MsgQ poll during SysInit */
@@ -151,5 +152,8 @@ irqreturn_t av1e_hfi_isr_handler(int irq, void *data)
 	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events))
 		av1e_vpu_handle_sfr(core);
 
+	if (test_and_clear_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events))
+		av1e_session_process_fence(core);
+
 	return IRQ_HANDLED;
 }
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 1e7da822679f..cdde5e1f03a5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -237,6 +237,7 @@ static int av1e_probe(struct platform_device *pdev)
 
 	core->state = AV1E_CORE_DEINIT;
 	mutex_init(&core->lock);
+	init_waitqueue_head(&core->fence_wq);
 
 	ret = av1e_map_registers(pdev, core);
 	if (ret)
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index 6a22c11dad52..f48a4be72c2a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -13,6 +13,7 @@
 #include <linux/align.h>
 #include <linux/string.h>
 
+#include "av1e_core.h"
 #include "av1e_session.h"
 
 /* Session buffer start alignment */
@@ -57,3 +58,29 @@ int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
 
 	return 0;
 }
+
+/* Fence completion: wake the submitters that wait for space or for a fence */
+void av1e_session_process_fence(struct av1e_core *core)
+{
+	u32 *sync = (u32 *)core->hfi.sync_buffer.kva;
+	u32 fence, sync_id;
+
+	if (!sync)
+		return;
+
+	/* Read the sync buffer after the FW interrupt that announced it */
+	rmb();
+	fence = READ_ONCE(sync[HFI_SYNC_BUFFER_COMPLETED_FENCE_ID]);
+	sync_id = READ_ONCE(sync[HFI_SYNC_BUFFER_COMPLETED_SYNC_ID]);
+
+	if (sync_id > core->hfi.queue_info.max_dma_queue_entries) {
+		dev_err(core->dev, "invalid sync id %u\n", sync_id);
+		return;
+	}
+
+	if (fence != READ_ONCE(core->completed_fence_id)) {
+		dev_dbg(core->dev, "fence %u sync %u completed\n", fence, sync_id);
+		WRITE_ONCE(core->completed_fence_id, fence);
+		wake_up_all(&core->fence_wq);
+	}
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index ccd3e500ac4b..f7f733cfd5f0 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -8,6 +8,8 @@
 
 #include <linux/types.h>
 
+struct av1e_core;
+
 /* Input buffer requirements, plane order is Y meta, Y, UV meta, UV */
 struct av1e_res_reqs {
 	u32 stride[4];
@@ -32,4 +34,6 @@ struct av1e_session {
 int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
 			  u32 *bits_size);
 
+void av1e_session_process_fence(struct av1e_core *core);
+
 #endif
-- 
2.43.0

