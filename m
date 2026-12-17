Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533363;
	b=X+r7qkIoQG1fleoEvVxPUX5Xm5D7UGQTZK1CUYsFMzj/fcnx/Gaj8ShztPtepFGFWaRx
	 nOyVyfnDXPLLlyuFoufmZaeGXP8xjft/VowSVepUN2zDEc85RdXqNtKkvcchsXiz0ZLp5
	 PeKqtEMpRb1jiYgYcWkHJ/r+RlfqpHhMBdgtGgncLh5cMPxrg8lb976WBBzJSrHdVAlTq
	 9oaR/SFID0l+ZhYilCErPmqh+cVfsRQjhKWS7E7PZSRFupYeIyEwfW4/WoHigc3GaEL9X
	 WrdQBPFIhwIb/ohGkgwBRP8nTdNjwnRj5UEsxnAD+AiEDhwEvLABRXYP+i8aZyWKllA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nl04iFJCQp0MITL5Zihew5diSS6HmSX2icgUhiH+nyo=;
	b=Z0fQY6lFO7gT5F/25iNrkGpfiVmeB016zUVivHkASVmr0PyGGhj2gZ4Q2y/r/5Pz0UP8
	 dR+SvnXFDxEadLrZRrFrtWX30LXqg/Ze9twGIPRipuUolJ5tZnH7bvnV4DxXNNPRdNluj
	 bMbIOQnosZfejKS+r5vpV2XFkoRulHFTbZuUptm1x0YZ2IpsRJDV07rm0tZiD0IF7KQR4
	 1SI0JCW7htCbbD1FgQ2NEwwdvs+pmSQgYx0eqj9P960tVApfxqrtHPUjQcllT43enQ1UJ
	 GtPXTzFcA6HXGe7+qqtTDpg0Nq2pUju7pDicEyT/HnfVV+T8afAeuhl8o7avNK1D62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hy9CDZHf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IbMccG4m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474EF606B792
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474EF606B792
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hy9CDZHf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IbMccG4m
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8TEJ891052
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=nl04iFJCQp0
	MITL5Zihew5diSS6HmSX2icgUhiH+nyo=; b=hy9CDZHfvLeiBlNHx6lUbJATHmV
	Hpw+FIOKo3yRNy8pmR5S8P4tCZVcfMohecylznP/9sVbGa36jG/GscZB0i+wPSvH
	XQQwuFLcEO40WYU5aRapHWsHSO/GwGjP5GEwgpjaK3IEtamfMU28NYMxN2ZMLfRY
	MHTTWwD28BJGAFLsNouvJJyeAk52OeNBOuFpq9mvlQT6GPVlOhGnC2Abnb6u8U/b
	wzFhWOdzZVAA/QXlaxH+QY5CVwE2jIkx+IUrpQ3Yf3LoMui/He84TMBEqCO/LrCv
	GI46CPKD4wOVL70sZCWi5WUBlxH37dwqVAFdpHOrZ8DRivp4nmvhvTBvbgg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s20pw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f531930252so14165985ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533360; x=1798138160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nl04iFJCQp0MITL5Zihew5diSS6HmSX2icgUhiH+nyo=;
        b=IbMccG4mcvCKoItMCNAt3z3X7y5AhBGT1vmtqMhqmXcqdDKT8Sr743mfmke7U9NE52
         btzXmAQYwRYUAOKgH5YwYtwJZ+gjjltXTHCZ9MkqoxqZubBL3Miqs1Wy24r9E8jU9Xpf
         vfqux3iGY0V1t6kS03RvqAFmBohduuiTjH9ENoUAfyuSFYHCFoNdaDSlqWOzpdLB3Cr7
         NvpHUnLUSndNUESPrkKCo7qvo7o7bhFlBxs4VpFQ1YuqkTQhd2Prv2gNroz0EaYiG3pS
         GYaE+RvKXg2NGAsJiIja2aiMbfmrqK9nR/EbgJrwkOidnhobx7Do5J/zS624jG7zXgqB
         S3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533360; x=1798138160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nl04iFJCQp0MITL5Zihew5diSS6HmSX2icgUhiH+nyo=;
        b=I704wQ46CMyF+SyFew4wrRNa07dVw+4yCOAtx5OS4tOEPaeY12QIMU1W+n9BOF+sIM
         M+FQTx6QDghSowGJkYUJqkoQNYeM7YAkS+kT37Alw4K/gp9Rf2jQLmnpzJURfyKYW25E
         +ZiyWllToi4/BbHMmWT0UYZ79HRtYYi3VAxojG1yDL0SIU0Ol0vNmeSax3kv6FwgtKWK
         xXkiMkGvO0X2ipSNrzHtOLtXfsmXyMtPWEXmTCiXJXI7Ev+7ej0mJva+e1//DpV9Ft9T
         pe94WCVIkDon5GJD0CPahx/ahvcMFRLiPjgsHNnlAbyoFtvJxJX88Fini2aU/WW3Db8p
         +AWg==
X-Forwarded-Encrypted: i=1; AL+hErEwIKKRjAtRpxtxJeDLxSaTxZ3iinaGhE/TcgY5CoW3ygyg5ZZ7wo+iqYd3YV+SX6/dyOONmNy/SvmJZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiXIYNSWQn6C0aGXE0GACvSMDsA+AnmZGYcSvWOYfV9CcqdTPS
	xDE0SRx6Ok4DZX3q2BT98D4owtrvYUpMkCDJADipRXdcypyuI3KVX/izsO42g4Bu7Qh2+wrFjp2
	ftjxC0CIDidfJCSaVcH5ESlLAdLXwDc/Rwq2e4Q/y8SX6d94yBGtE7zQiLh3Uq7nD4g==
X-Gm-Gg: AZFdTZfCgxzdDi2lyK5jCNrDNnOOq8k7kGRMFj8u26RbZfCeQ0xnyGscDjijSb3fg2k
	tSuBF/pZb4hkMhU3CaeNrrLi4A0YlBT4cBdNbWWXxiVav8XUUhzRLr2B55nnuCGGbBJlBd2I2Bp
	jAgXWDDri5yUy6gvikitCGcqfmPiN/6XWEsyCuz2Q1mXDKdBE0Dq5o5zMDaS+Ou/BX3zfLC1XCP
	0j97dp0VozSozDhmP3mAtf8+4muXX3yoNUJ1bPhtGNi8fiu7KF6asGz3WNK5F3VVkT/uLYScYH2
	Q6HOwelziWP3/2kDrIOkkgutoBQBh2bPwO5upt/8Iq6CzUI4nHgJk970wAyaz7Cs0tSy9/kEnRJ
	MD/2rW6ee0Zynb5AuLyQIo2HE2spiqjbLmg6blqIJGwKR8+w+AxOdLAAd+Jg0cYGoyA/ZE4L7Es
	w6qzL9jCrgB2ol
X-Received: by 2002:a17:902:da92:b0:2e9:a16b:c251 with SMTP id d9443c01a7336-2f5488dc775mr27167445ad.3.1797533359880;
        Thu, 17 Dec 2026 10:49:19 -0800 (PST)
X-Received: by 2002:a17:902:da92:b0:2e9:a16b:c251 with SMTP id d9443c01a7336-2f5488dc775mr27167115ad.3.1797533359189;
        Thu, 17 Dec 2026 10:49:19 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:18 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 22/36] media: qcom: av1e: Queue frames to the firmware
Date: Fri, 18 Dec 2026 00:16:10 +0530
Message-ID: <20261217184700.2460913-23-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ETu--6i95wylPaUme4oNVMAl4p68YBzS
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242eb1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=J6KGU61rDrtUaItrEckA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: ETu--6i95wylPaUme4oNVMAl4p68YBzS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/781mlZb2NWx
 3H6324GCoeMTXYWf2NS9ZQjHOFG8Tgyp2/DtOvN6u2rETPVOHAWFiaIswIC5pRbFEV882BbOrmI
 JB5ZbLAf3tX1dq/Zo4HZbthwzd/+lfE2MUMK2zBEE/rerBtmo+pg5JEBMEIcsewPf9hE5sLXtcO
 r7rd95uUV61n/EzIyOUwhF+Q8DEUi7aaVL3EtJqF2OIl3uR7R+zhp0XeslEU9cgEx4nCtPeQzaX
 0IN7lPcArw+Evj5E3fIA5Jaj0yIOyeyVvYRlIbaloGWhUxRSTtrwWvV0bjju5YyBPQoqEkAbwbC
 pmMNg/YRldzHsbk55sfUujNjZ/VnUAGccc44zeQMnwwV6yqp2ex0Be4Dvf/sQjqtEYnBSIsK02/
 QaaUheKWUW+B6Ca2+BUUdTctfKjob9ZA+8k6221Sj+W3tHD1JMbxKS6TNuA06xSkrxkcI1jpWva
 owMFyYCURd5Nf6mnLBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/tdg7kANTI4Z
 +e25SB1+hP8ikcYbuqmPWPRxY+o7F52N4FDMEEHB08RbSSsNlQc0BLvpaIZehHrWkma7ZCemN4w
 tRXNKGZ+fXZqK/K2ZjFPkNszKm+qyaE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Wire the encoder to mem2mem and videobuf2. Both queues use dma-contig
buffers. One mem2mem device is shared by all files.

Once both queues stream, the session of the file is created on first use,
configured from the format and started. Until the controls are added the
rate control, bitrate and GOP are fixed defaults. Every mem2mem job sends
one OUTPUT and one CAPTURE buffer with HFI_CMD_SESSION_ENC_FRAME and
finishes right away, the firmware pipelines up to AV1E_MAX_INFLIGHT
frames. STREAMOFF stops the session and returns the buffers it held. A
session or core error fails both queues. S_FMT returns -EBUSY once
buffers are allocated.

The firmware frame done messages are handled in the next patch, until
then the buffers are only returned on STREAMOFF.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Kconfig      |   2 +
 drivers/media/platform/qcom/av1e/av1e_core.h  |   6 +
 .../platform/qcom/av1e/av1e_hfi_packet.c      |   7 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |  14 +-
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 544 +++++++++++++++++-
 drivers/media/platform/qcom/av1e/av1e_vidc.h  |   2 +
 6 files changed, 572 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
index 14a0703571c1..d18b243da5cc 100644
--- a/drivers/media/platform/qcom/av1e/Kconfig
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -5,10 +5,12 @@ config VIDEO_QCOM_AV1E
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on IOMMU_DMA || COMPILE_TEST
 	depends on PM
+	select V4L2_MEM2MEM_DEV
 	select QCOM_MDT_LOADER
 	select QCOM_SCM
 	select QCOM_PAS
 	select PM_OPP
+	select VIDEOBUF2_DMA_CONTIG
 	help
 	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
 	  AV1E hardware AV1 video encoder found on Glymur SoCs. The driver
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index e8e673718490..2c1a1dcaad24 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -22,6 +22,7 @@ struct device;
 struct icc_bulk_data;
 struct iommu_domain;
 struct qcom_pas_context;
+struct v4l2_m2m_dev;
 
 /* Size of the HFI scratch buffers */
 #define AV1E_HFI_SCRATCH_SIZE			4096
@@ -112,6 +113,9 @@ struct av1e_codec_caps {
 	u32 max_width;
 	u32 min_height;
 	u32 max_height;
+	u32 max_frame_rate;
+	u32 min_qp;
+	u32 max_qp;
 };
 
 /* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
@@ -183,6 +187,7 @@ struct av1e_soc_data {
  * @hwl_state: SysInit progress.
  * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
  *	by the IRQ thread.
+ * @m2m_dev: shared by all encoder instances, the VPU runs one job at a time.
  * @sess_lock: protects @sessions and every session state. Taken by the
  *	IRQ thread, which never takes @lock.
  * @sessions: sessions that hold a session id.
@@ -224,6 +229,7 @@ struct av1e_core {
 	struct av1e_codec_caps caps;
 	struct av1e_vpu_info vpu_info;
 	unsigned long irq_events;
+	struct v4l2_m2m_dev *m2m_dev;
 	spinlock_t sess_lock;		/* @sessions, session states */
 	struct list_head sessions;
 	struct ida sess_ida;
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index 01827b97ec06..d2ce136045d3 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -424,5 +424,12 @@ int av1e_hfi_process_prop_caps_resp(struct av1e_core *core, struct av1e_hfi_pkt
 		payload[10] & 0x07, payload[11], payload[12], payload[13],
 		(payload[14] & 0xffff0000) >> 16);
 
+	/* Q16, saturated so a large FW value cannot wrap to no limit */
+	caps->max_frame_rate = min_t(u32, payload[7], U16_MAX) << 16;
+
+	/* QP range, not reported by the FW */
+	caps->min_qp = 0;
+	caps->max_qp = 63;
+
 	return 0;
 }
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index c54bef2d6e25..3e7f24323ead 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -14,6 +14,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/reset.h>
+#include <media/v4l2-mem2mem.h>
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
@@ -178,7 +179,7 @@ static int av1e_register_video_device(struct av1e_core *core)
 	vdev->ioctl_ops = &av1e_v4l2_ioctl_ops_enc;
 	vdev->vfl_dir = VFL_DIR_M2M;
 	vdev->v4l2_dev = &core->v4l2_dev;
-	vdev->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE;
+	vdev->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE | V4L2_CAP_STREAMING;
 	video_set_drvdata(vdev, core);
 
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
@@ -197,6 +198,7 @@ static void av1e_v4l2_release(struct v4l2_device *v4l2_dev)
 {
 	struct av1e_core *core = container_of(v4l2_dev, struct av1e_core, v4l2_dev);
 
+	v4l2_m2m_release(core->m2m_dev);
 	ida_destroy(&core->sess_ida);
 	mutex_destroy(&core->lock);
 	kfree(core);
@@ -302,15 +304,23 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_fw_deinit;
 
+	core->m2m_dev = v4l2_m2m_init(&av1e_m2m_ops);
+	if (IS_ERR(core->m2m_dev)) {
+		ret = PTR_ERR(core->m2m_dev);
+		goto err_v4l2_unreg;
+	}
+
 	ret = av1e_register_video_device(core);
 	if (ret)
-		goto err_v4l2_unreg;
+		goto err_m2m_release;
 
 	/* From here on the core is freed by the last v4l2_device_put() */
 	core->v4l2_dev.release = av1e_v4l2_release;
 
 	return 0;
 
+err_m2m_release:
+	v4l2_m2m_release(core->m2m_dev);
 err_v4l2_unreg:
 	v4l2_device_unregister(&core->v4l2_dev);
 err_fw_deinit:
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 74c7d39fa2cf..8e84066d013c 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -6,6 +6,15 @@
 /*
  * V4L2 stateful encoder interface.
  *
+ * One open file is one FW session, its id is only taken at the first STREAMON
+ * so that opens are not limited by the FW session count. Opening the device
+ * boots the firmware. The V4L2 calls map onto these HFI commands:
+ *
+ *   STREAMON (both queues)	HFI_CMD_OPEN, properties,
+ *				HFI_CMD_SESSION_GET_SEQ_HEADER, HFI_CMD_START
+ *   device_run			HFI_CMD_SESSION_ENC_FRAME
+ *   STREAMOFF			HFI_CMD_STOP, HFI_CMD_CLOSE
+ *
  * The OUTPUT queue takes linear NV12: Y plane of bytesperline x height
  * followed by the UV plane, both aligned as the firmware requires. The
  * CAPTURE queue returns one AV1 temporal unit (OBU stream, "Section 5" low
@@ -16,6 +25,8 @@
 #include <linux/slab.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
+#include <media/v4l2-mem2mem.h>
+#include <media/videobuf2-dma-contig.h>
 
 #include "av1e_core.h"
 #include "av1e_session.h"
@@ -29,30 +40,66 @@
 #define AV1E_DEF_WIDTH			1280
 #define AV1E_DEF_HEIGHT			720
 
+/* Encoding defaults */
+#define AV1E_DEF_BITRATE		10000000
+#define AV1E_DEF_GOP			60
+#define AV1E_DEF_FPS			30
+
 /* Room for the temporal delimiter and sequence header added by the driver */
 #define AV1E_BITS_HEADROOM		4096
 
 /* Upper bound for a user supplied CAPTURE sizeimage */
 #define AV1E_MAX_BITS_SIZE		SZ_32M
 
+/* Frames queued to the FW per session */
+#define AV1E_MAX_INFLIGHT		8
+
+struct av1e_buf {
+	struct v4l2_m2m_buffer m2m;
+	struct list_head list;
+	u32 daddr;
+	u32 tag;
+};
+
 /*
  * struct av1e_inst - one open file
  *
  * @lock: serialises the ioctls.
+ *	It is the vb2 queue lock as well.
+ * @buf_lock: protects the in-flight lists and the state flags, which are
+ *	touched from device_run, the IRQ thread and the ioctls.
  * @in_width/@in_height: OUTPUT format size, the height is the aligned Y
  *	scanline count.
+ *	It is the crop bounds, @crop is what gets encoded.
  * @dst_min_size: CAPTURE sizeimage the FW needs for the OUTPUT format.
+ * @closing: release in progress, no new job is started.
  */
 struct av1e_inst {
 	struct v4l2_fh fh;
 	struct av1e_core *core;
 	struct mutex lock;		/* see @lock */
+	spinlock_t buf_lock;		/* see @buf_lock */
+	struct av1e_session sess;
 
 	struct v4l2_pix_format_mplane fmt_src;
 	struct v4l2_pix_format_mplane fmt_dst;
 	u32 dst_min_size;
 	u32 in_width;
 	u32 in_height;
+	struct v4l2_rect crop;
+	struct v4l2_fract timeperframe;
+
+	struct av1e_dyn_props dyn;
+	struct list_head src_inflight;
+	struct list_head dst_inflight;
+	u32 num_src_inflight;
+	u32 num_dst_inflight;
+	u32 tag;
+	u32 sequence_out;
+	u32 sequence_cap;
+	bool started;
+	bool error;
+	bool closing;
 };
 
 static struct av1e_inst *av1e_fh_to_inst(struct v4l2_fh *fh)
@@ -65,6 +112,11 @@ static struct av1e_inst *av1e_file_to_inst(struct file *filp)
 	return av1e_fh_to_inst(file_to_v4l2_fh(filp));
 }
 
+static struct av1e_buf *av1e_to_buf(struct vb2_v4l2_buffer *vbuf)
+{
+	return container_of(vbuf, struct av1e_buf, m2m.vb);
+}
+
 /*
  * The firmware range narrows the driver one, a zero max means no limit. Both
  * ends are even for NV12, an empty range falls back to the driver defaults.
@@ -137,8 +189,16 @@ static int av1e_set_src_fmt(struct av1e_inst *inst, u32 width, u32 height)
 		return ret;
 
 	inst->fmt_src.colorspace = inst->fmt_src.colorspace ?: V4L2_COLORSPACE_REC709;
+	/*
+	 * Stateful encoder spec: the crop is reset to the whole OUTPUT format,
+	 * the application sets the visible size with S_SELECTION.
+	 */
 	inst->in_width = inst->fmt_src.width;
 	inst->in_height = inst->fmt_src.height;
+	inst->crop.left = 0;
+	inst->crop.top = 0;
+	inst->crop.width = inst->in_width;
+	inst->crop.height = inst->in_height;
 
 	dst->width = inst->in_width;
 	dst->height = inst->in_height;
@@ -156,6 +216,430 @@ static int av1e_set_src_fmt(struct av1e_inst *inst, u32 width, u32 height)
 	return 0;
 }
 
+/* Atomic context, core->sess_lock held */
+static void av1e_session_err(struct av1e_session *sess)
+{
+	struct av1e_inst *inst = sess->priv;
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+
+	WRITE_ONCE(inst->error, true);
+	vb2_queue_error(v4l2_m2m_get_src_vq(ctx));
+	vb2_queue_error(v4l2_m2m_get_dst_vq(ctx));
+}
+
+static const struct av1e_session_ops av1e_session_ops = {
+	.error = av1e_session_err,
+};
+
+static int av1e_job_ready(void *priv)
+{
+	struct av1e_inst *inst = priv;
+	unsigned long flags;
+	int ready;
+
+	/*
+	 * The core fence space is not checked here. A fence completes once
+	 * the FW has read its submission, av1e_session_submit() waits briefly.
+	 */
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	ready = inst->started && !inst->error && !inst->closing &&
+		inst->num_src_inflight < AV1E_MAX_INFLIGHT &&
+		inst->num_dst_inflight < AV1E_MAX_INFLIGHT;
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	return ready;
+}
+
+static bool av1e_take_inflight(struct av1e_inst *inst, struct av1e_buf *buf, bool src)
+{
+	unsigned long flags;
+	bool found;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	found = !list_empty(&buf->list);
+	if (found) {
+		list_del_init(&buf->list);
+		if (src)
+			inst->num_src_inflight--;
+		else
+			inst->num_dst_inflight--;
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	return found;
+}
+
+/*
+ * Queue one frame to the FW and finish the m2m job right away, the FW
+ * pipelines frames and returns them through the MsgQ.
+ */
+static void av1e_device_run(void *priv)
+{
+	struct av1e_inst *inst = priv;
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+	struct av1e_session *sess = &inst->sess;
+	struct vb2_v4l2_buffer *src_vb, *dst_vb;
+	struct av1e_enc_frame frame = { };
+	struct av1e_dyn_props dyn;
+	struct av1e_buf *src, *dst;
+	unsigned long flags;
+	int ret;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (!inst->started || inst->error) {
+		spin_unlock_irqrestore(&inst->buf_lock, flags);
+		goto finish;
+	}
+
+	src_vb = v4l2_m2m_src_buf_remove(ctx);
+	dst_vb = v4l2_m2m_dst_buf_remove(ctx);
+	if (!src_vb || !dst_vb) {
+		/* m2m only runs the job with both queues ready */
+		if (src_vb)
+			v4l2_m2m_buf_queue(ctx, src_vb);
+		if (dst_vb)
+			v4l2_m2m_buf_queue(ctx, dst_vb);
+		spin_unlock_irqrestore(&inst->buf_lock, flags);
+		goto finish;
+	}
+
+	src = av1e_to_buf(src_vb);
+	dst = av1e_to_buf(dst_vb);
+	src->tag = ++inst->tag;
+	dst->tag = src->tag;
+	list_add_tail(&src->list, &inst->src_inflight);
+	list_add_tail(&dst->list, &inst->dst_inflight);
+	inst->num_src_inflight++;
+	inst->num_dst_inflight++;
+	dyn = inst->dyn;
+	memset(&inst->dyn, 0, sizeof(inst->dyn));
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	/* Linear NV12 in one buffer: input[1] = Y, input[3] = UV, metadata 0 */
+	frame.timestamp = src_vb->vb2_buf.timestamp;
+	frame.input[1] = src->daddr + src_vb->vb2_buf.planes[0].data_offset;
+	frame.input[3] = frame.input[1] + sess->yuv_req.size[1];
+	frame.output = dst->daddr;
+	frame.output_len = vb2_plane_size(&dst_vb->vb2_buf, 0);
+	frame.tag = src->tag;
+
+	ret = av1e_session_process_frame(sess, &frame, &dyn);
+	if (ret) {
+		dev_err(inst->core->dev, "session %u: encode frame failed %d\n", sess->id, ret);
+		if (av1e_take_inflight(inst, src, true))
+			v4l2_m2m_buf_done(src_vb, VB2_BUF_STATE_ERROR);
+		if (av1e_take_inflight(inst, dst, false))
+			v4l2_m2m_buf_done(dst_vb, VB2_BUF_STATE_ERROR);
+	}
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	/* Put back what was not sent */
+	if (ret) {
+		/* With its value, unless a newer one was set since */
+		if (dyn.frame_rate_chng && !inst->dyn.frame_rate_chng) {
+			inst->dyn.frame_rate = dyn.frame_rate;
+			inst->dyn.frame_rate_chng = true;
+		}
+		if (dyn.bitrate_chng && !inst->dyn.bitrate_chng) {
+			inst->dyn.bitrate = dyn.bitrate;
+			inst->dyn.bitrate_chng = true;
+		}
+		inst->dyn.inject_key_frame |= dyn.inject_key_frame;
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+finish:
+	v4l2_m2m_job_finish(inst->core->m2m_dev, ctx);
+}
+
+const struct v4l2_m2m_ops av1e_m2m_ops = {
+	.device_run = av1e_device_run,
+	.job_ready = av1e_job_ready,
+};
+
+static int av1e_queue_setup(struct vb2_queue *q, unsigned int *num_buffers,
+			    unsigned int *num_planes, unsigned int sizes[],
+			    struct device *alloc_devs[])
+{
+	struct av1e_inst *inst = vb2_get_drv_priv(q);
+	struct v4l2_pix_format_mplane *fmt;
+
+	fmt = V4L2_TYPE_IS_OUTPUT(q->type) ? &inst->fmt_src : &inst->fmt_dst;
+
+	if (*num_planes) {
+		if (*num_planes != 1 || sizes[0] < fmt->plane_fmt[0].sizeimage)
+			return -EINVAL;
+		return 0;
+	}
+
+	*num_planes = 1;
+	sizes[0] = fmt->plane_fmt[0].sizeimage;
+
+	return 0;
+}
+
+static int av1e_buf_init(struct vb2_buffer *vb)
+{
+	struct av1e_buf *buf = av1e_to_buf(to_vb2_v4l2_buffer(vb));
+	dma_addr_t daddr = vb2_dma_contig_plane_dma_addr(vb, 0);
+
+	INIT_LIST_HEAD(&buf->list);
+
+	buf->daddr = daddr;
+
+	return 0;
+}
+
+static int av1e_buf_prepare(struct vb2_buffer *vb)
+{
+	struct av1e_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct v4l2_pix_format_mplane *fmt;
+
+	fmt = V4L2_TYPE_IS_OUTPUT(vb->type) ? &inst->fmt_src : &inst->fmt_dst;
+	if (vb2_plane_size(vb, 0) < fmt->plane_fmt[0].sizeimage)
+		return -EINVAL;
+
+	if (V4L2_TYPE_IS_OUTPUT(vb->type)) {
+		/* The FW reads a whole frame from data_offset */
+		if (vb->planes[0].data_offset >
+		    vb2_plane_size(vb, 0) - fmt->plane_fmt[0].sizeimage)
+			return -EINVAL;
+		if (vbuf->field == V4L2_FIELD_ANY)
+			vbuf->field = V4L2_FIELD_NONE;
+		if (vbuf->field != V4L2_FIELD_NONE)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+static void av1e_buf_queue(struct vb2_buffer *vb)
+{
+	struct av1e_inst *inst = vb2_get_drv_priv(vb->vb2_queue);
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+
+	v4l2_m2m_buf_queue(inst->fh.m2m_ctx, vbuf);
+}
+
+static u32 av1e_fps_q16(const struct v4l2_fract *tpf)
+{
+	u64 q16;
+
+	if (!tpf->numerator || !tpf->denominator)
+		return AV1E_DEF_FPS << 16;
+
+	q16 = div_u64((u64)tpf->denominator << 16, tpf->numerator);
+
+	return clamp_t(u64, q16, 1, U32_MAX);
+}
+
+/* Session properties from the V4L2 state */
+static void av1e_fill_session_prop(struct av1e_inst *inst)
+{
+	struct av1e_session_prop *p = &inst->sess.prop;
+	const struct av1e_codec_caps *caps = &inst->core->caps;
+
+	memset(p, 0, sizeof(*p));
+	p->input_width = inst->in_width;
+	p->input_height = inst->in_height;
+	p->output_width = inst->crop.width;
+	p->output_height = inst->crop.height;
+	p->color_format = HFI_COLOR_FMT_NV12;
+	p->profile = HFI_AV1_PROFILE_MAIN;
+	p->level = V4L2_MPEG_VIDEO_AV1_LEVEL_5_1;
+	p->tier = HFI_AV1_TIER_MAIN;
+	p->frame_rate = av1e_fps_q16(&inst->timeperframe);
+	if (caps->max_frame_rate)
+		p->frame_rate = min(p->frame_rate, caps->max_frame_rate);
+	p->quality_vs_speed = 50;
+	p->low_power = false;
+	p->gop_size = AV1E_DEF_GOP;
+	p->secure = false;
+	p->rc_mode = AV1E_RC_PEAK_CONSTRAINED_VBR;
+	p->bitrate = AV1E_DEF_BITRATE;
+	p->peak_bitrate = 2 * AV1E_DEF_BITRATE;
+	p->min_qp = caps->min_qp;
+	p->max_qp = caps->max_qp;
+	p->initial_qp = (caps->min_qp + caps->max_qp) / 2;
+}
+
+static void av1e_return_buffers(struct av1e_inst *inst, struct vb2_queue *q,
+				enum vb2_buffer_state state)
+{
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+	struct vb2_v4l2_buffer *vbuf;
+	struct av1e_buf *buf, *tmp;
+	unsigned long flags;
+	LIST_HEAD(done);
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
+		list_splice_init(&inst->src_inflight, &done);
+		inst->num_src_inflight = 0;
+	} else {
+		list_splice_init(&inst->dst_inflight, &done);
+		inst->num_dst_inflight = 0;
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	list_for_each_entry_safe(buf, tmp, &done, list) {
+		list_del_init(&buf->list);
+		vb2_buffer_done(&buf->m2m.vb.vb2_buf, state);
+	}
+
+	for (;;) {
+		if (V4L2_TYPE_IS_OUTPUT(q->type))
+			vbuf = v4l2_m2m_src_buf_remove(ctx);
+		else
+			vbuf = v4l2_m2m_dst_buf_remove(ctx);
+		if (!vbuf)
+			break;
+		v4l2_m2m_buf_done(vbuf, state);
+	}
+}
+
+static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
+{
+	struct av1e_inst *inst = vb2_get_drv_priv(q);
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+	struct vb2_queue *other;
+	unsigned long flags;
+	int ret;
+
+	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
+		inst->sequence_out = 0;
+		other = v4l2_m2m_get_dst_vq(ctx);
+	} else {
+		inst->sequence_cap = 0;
+		other = v4l2_m2m_get_src_vq(ctx);
+	}
+
+	if (!vb2_is_streaming(other))
+		return 0;
+
+	/* The FW failed since open or since the last run: reset and reboot it */
+	ret = av1e_core_init(inst->core);
+	if (ret) {
+		dev_dbg(inst->core->dev, "core recovery failed %d\n", ret);
+		av1e_return_buffers(inst, q, VB2_BUF_STATE_QUEUED);
+		return ret;
+	}
+
+	/* The session is kept until the file is closed */
+	if (!inst->sess.id) {
+		ret = av1e_session_create(&inst->sess);
+		if (ret) {
+			dev_dbg(inst->core->dev, "no free session %d\n", ret);
+			av1e_return_buffers(inst, q, VB2_BUF_STATE_QUEUED);
+			return ret;
+		}
+	}
+
+	/* Both queues are streaming now */
+	av1e_fill_session_prop(inst);
+	/* A START failure is reported after av1e_session_start() returns */
+	WRITE_ONCE(inst->error, false);
+	ret = av1e_session_start(&inst->sess);
+	if (ret) {
+		dev_err(inst->core->dev, "session %u: start failed %d\n", inst->sess.id, ret);
+		av1e_return_buffers(inst, q, VB2_BUF_STATE_QUEUED);
+		return ret;
+	}
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	inst->started = true;
+	inst->tag = 0;
+	memset(&inst->dyn, 0, sizeof(inst->dyn));
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	return 0;
+}
+
+static void av1e_stop_streaming(struct vb2_queue *q)
+{
+	struct av1e_inst *inst = vb2_get_drv_priv(q);
+	unsigned long flags;
+	bool started;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	started = inst->started;
+	inst->started = false;
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	/* The FW is done with every buffer afterwards */
+	if (started)
+		av1e_session_stop(&inst->sess);
+
+	av1e_return_buffers(inst, q, VB2_BUF_STATE_ERROR);
+	if (started) {
+		struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+		struct vb2_queue *other = V4L2_TYPE_IS_OUTPUT(q->type) ?
+					  v4l2_m2m_get_dst_vq(ctx) : v4l2_m2m_get_src_vq(ctx);
+		struct av1e_buf *buf, *tmp;
+		LIST_HEAD(done);
+
+		/* Frames of the other queue the FW had, they stay with the driver */
+		spin_lock_irqsave(&inst->buf_lock, flags);
+		if (V4L2_TYPE_IS_OUTPUT(other->type)) {
+			list_splice_init(&inst->src_inflight, &done);
+			inst->num_src_inflight = 0;
+		} else {
+			list_splice_init(&inst->dst_inflight, &done);
+			inst->num_dst_inflight = 0;
+		}
+		spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+		list_for_each_entry_safe(buf, tmp, &done, list) {
+			list_del_init(&buf->list);
+			vb2_buffer_done(&buf->m2m.vb.vb2_buf, VB2_BUF_STATE_ERROR);
+		}
+	}
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	inst->error = false;
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+}
+
+static const struct vb2_ops av1e_vb2_ops = {
+	.queue_setup = av1e_queue_setup,
+	.buf_init = av1e_buf_init,
+	.buf_prepare = av1e_buf_prepare,
+	.buf_queue = av1e_buf_queue,
+	.start_streaming = av1e_start_streaming,
+	.stop_streaming = av1e_stop_streaming,
+};
+
+static int av1e_queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_vq)
+{
+	struct av1e_inst *inst = priv;
+	int ret;
+
+	src_vq->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
+	src_vq->io_modes = VB2_MMAP | VB2_DMABUF;
+	src_vq->drv_priv = inst;
+	src_vq->buf_struct_size = sizeof(struct av1e_buf);
+	src_vq->ops = &av1e_vb2_ops;
+	src_vq->mem_ops = &vb2_dma_contig_memops;
+	src_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
+	src_vq->lock = &inst->lock;
+	src_vq->dev = inst->core->dev;
+	ret = vb2_queue_init(src_vq);
+	if (ret)
+		return ret;
+
+	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
+	dst_vq->io_modes = VB2_MMAP | VB2_DMABUF;
+	dst_vq->drv_priv = inst;
+	dst_vq->buf_struct_size = sizeof(struct av1e_buf);
+	dst_vq->ops = &av1e_vb2_ops;
+	dst_vq->mem_ops = &vb2_dma_contig_memops;
+	dst_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
+	dst_vq->lock = &inst->lock;
+	dst_vq->dev = inst->core->dev;
+
+	return vb2_queue_init(dst_vq);
+}
+
 static int av1e_querycap(struct file *filp, void *fh, struct v4l2_capability *cap)
 {
 	strscpy(cap->driver, AV1E_DRV_NAME, sizeof(cap->driver));
@@ -262,6 +746,12 @@ static int av1e_s_fmt_vid_out(struct file *filp, void *fh, struct v4l2_format *f
 	int ret;
 
 	mutex_lock(&inst->lock);
+	if (vb2_is_busy(v4l2_m2m_get_src_vq(inst->fh.m2m_ctx)) ||
+	    vb2_is_busy(v4l2_m2m_get_dst_vq(inst->fh.m2m_ctx))) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
 	ret = av1e_try_fmt_out(inst, f, &width, &height);
 	if (ret)
 		goto unlock;
@@ -282,13 +772,20 @@ static int av1e_s_fmt_vid_out(struct file *filp, void *fh, struct v4l2_format *f
 static int av1e_s_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_format *f)
 {
 	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	int ret = 0;
 
 	mutex_lock(&inst->lock);
+	if (vb2_is_busy(v4l2_m2m_get_dst_vq(inst->fh.m2m_ctx))) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
 	av1e_try_fmt_cap(inst, f);
 	inst->fmt_dst = f->fmt.pix_mp;
+unlock:
 	mutex_unlock(&inst->lock);
 
-	return 0;
+	return ret;
 }
 
 static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsizeenum *fsize)
@@ -333,6 +830,11 @@ static int av1e_open(struct file *filp)
 
 	inst->core = core;
 	mutex_init(&inst->lock);
+	spin_lock_init(&inst->buf_lock);
+	INIT_LIST_HEAD(&inst->src_inflight);
+	INIT_LIST_HEAD(&inst->dst_inflight);
+	inst->timeperframe.numerator = 1;
+	inst->timeperframe.denominator = AV1E_DEF_FPS;
 
 	v4l2_fh_init(&inst->fh, video_devdata(filp));
 
@@ -342,6 +844,16 @@ static int av1e_open(struct file *filp)
 	if (ret)
 		goto err_fh_exit;
 
+	inst->fh.m2m_ctx = v4l2_m2m_ctx_init(core->m2m_dev, inst, av1e_queue_init);
+	if (IS_ERR(inst->fh.m2m_ctx)) {
+		ret = PTR_ERR(inst->fh.m2m_ctx);
+		goto err_fh_exit;
+	}
+	inst->fh.m2m_ctx->q_lock = &inst->lock;
+
+	/* Last, the session callbacks use the m2m context */
+	av1e_session_init(core, &inst->sess, &av1e_session_ops, inst);
+
 	v4l2_fh_add(&inst->fh, filp);
 
 	return 0;
@@ -357,6 +869,25 @@ static int av1e_open(struct file *filp)
 static int av1e_close(struct file *filp)
 {
 	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+	unsigned long flags;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	inst->closing = true;
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	/* Waits for a running job and stops the session */
+	mutex_lock(&inst->lock);
+	v4l2_m2m_streamoff(filp, ctx, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
+	v4l2_m2m_streamoff(filp, ctx, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	mutex_unlock(&inst->lock);
+
+	/* No session callback after this, the context can go */
+	av1e_session_destroy(&inst->sess);
+
+	mutex_lock(&inst->lock);
+	v4l2_m2m_ctx_release(ctx);
+	mutex_unlock(&inst->lock);
 
 	v4l2_fh_del(&inst->fh, filp);
 	v4l2_fh_exit(&inst->fh);
@@ -371,6 +902,8 @@ const struct v4l2_file_operations av1e_v4l2_file_ops = {
 	.open = av1e_open,
 	.release = av1e_close,
 	.unlocked_ioctl = video_ioctl2,
+	.poll = v4l2_m2m_fop_poll,
+	.mmap = v4l2_m2m_fop_mmap,
 };
 
 const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc = {
@@ -384,4 +917,13 @@ const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc = {
 	.vidioc_s_fmt_vid_out_mplane = av1e_s_fmt_vid_out,
 	.vidioc_s_fmt_vid_cap_mplane = av1e_s_fmt_vid_cap,
 	.vidioc_enum_framesizes = av1e_enum_framesizes,
+	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
+	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
+	.vidioc_create_bufs = v4l2_m2m_ioctl_create_bufs,
+	.vidioc_prepare_buf = v4l2_m2m_ioctl_prepare_buf,
+	.vidioc_qbuf = v4l2_m2m_ioctl_qbuf,
+	.vidioc_dqbuf = v4l2_m2m_ioctl_dqbuf,
+	.vidioc_expbuf = v4l2_m2m_ioctl_expbuf,
+	.vidioc_streamon = v4l2_m2m_ioctl_streamon,
+	.vidioc_streamoff = v4l2_m2m_ioctl_streamoff,
 };
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.h b/drivers/media/platform/qcom/av1e/av1e_vidc.h
index 96d074e402f8..c52a6d49e79b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.h
@@ -8,8 +8,10 @@
 
 struct v4l2_file_operations;
 struct v4l2_ioctl_ops;
+struct v4l2_m2m_ops;
 
 extern const struct v4l2_file_operations av1e_v4l2_file_ops;
 extern const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc;
+extern const struct v4l2_m2m_ops av1e_m2m_ops;
 
 #endif
-- 
2.43.0

