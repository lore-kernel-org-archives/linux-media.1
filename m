Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533343;
	b=tYESRpj6Za58KptOEed8rkhHuFZ6Ve42G1fGyNfRcrDk+pfG1EuJ6hnl55WQXAMo2p3Q
	 mLdM5aFTfoeit3nG22iacsQxgIxneo8+n2riRKd5Bv+6ITT/94weJkyACg2DLRpnGZj7R
	 1j/uFESFlqytCBJRfnP0n5Oa8CLOsLzJbVal/FrqhpovDs2H1WvPoh3EBfUikiR8nVuBn
	 j+PYEmcVB/NDuuCp/8Hf5wXjF6qEfU7ftQxqXWzaocFiVTeLF/Jydx+PahnpVUwtGzidM
	 qeQi0hSab0ollBwLCTgrYIgLvb/tSbPeM/Uij+vjcXDVJh8vpsbH5tmD0s8iXcxGntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VhmpdPhyI8W7k+Y4vYmQQSSSLXERRW79UltXvFI0/Kw=;
	b=2xv/fBy+hC4AN6gUa/5EoVJz3RQRHWdgVi6FgPxJDbauFry5Weani0Z2jnBUgzehXflU
	 Yfu78GYekc1BrD/3gbflT3vx+D/UiKRehqy2P09mH5C5EFgEEU/9iq0fKuFWh5Pqlb+fH
	 WnZEmey2uSMpFcRBldgLehVuvQCaLEW0ZuLFQAOecEKlcaBRsRWtOBLVLsVK94iF/0V+c
	 ccSaYPiIeU1GX6Qq8XKnBfv5GfJAET8iVUwIF+IfD16q7R7Tnepr8jiwUUcBlkEr9uk8j
	 OsMzj/T3yJO+RRa25ioJgVwNhpdMpuce472tVnnjLF3a6V9cblK953XZxHqSzeQsJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XLDQjV0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqiF3SA0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE0960A3816
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE0960A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XLDQjV0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqiF3SA0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8PDS3696405
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VhmpdPhyI8W
	7k+Y4vYmQQSSSLXERRW79UltXvFI0/Kw=; b=XLDQjV0OiS2N7IZFxhe0XH4/04+
	ldxPKC4He3C/YUd4ynvxvuPLnq7XCI2kxXBEGaLBSEXe6RqvH96tNio2zFckOmNP
	Cb6ojKSf73y+1G7TThB9SUcua01Sam3MKxb/pv2h7L0AuMDlYrGl6xlkZ6kL2MBk
	q94OE4YUoMX6kKHbpCheYu/LpciBOvUJOAzuB6Ap+CH8n7f0YqB1ovqrXIxR1W3g
	3Pi3LAVvvJx/kjnHzWaGIp1lur0v6AMCqAJG5Qky+YsNh2JG6YPjFJQcHguDNrg/
	yipLd8vKbzoTpeSS1pfevn1Plaiw8jRKiWQ0fcP9+l0+in0DHffHk29TwLg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjws59m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040056fd0so8777395ad.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533341; x=1798138141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhmpdPhyI8W7k+Y4vYmQQSSSLXERRW79UltXvFI0/Kw=;
        b=XqiF3SA0857uluJYJ49pEVb38oH0hhzJKeSxvr3cUGwDo3LEG3CYf7DXq/G3lxET8s
         4PVzxyq01FNYGgOXySX5MwguzLgCcSWejC07ezablKiYR/km+7SQANrCv2mzomgd8mLO
         LYpW8CzPvhFwM1ByVPZXaMeOUC6x+1EA6N7cNT5zlL1ULm/M8I9mFStQ5XpWsf9YK6Q0
         PgwahcuanPvnuUoJYINvbvT1he2ESC2NECNzEeQwIyPK095AB7Rdgiw2yAWNZ8cAaouF
         Z5+DtUQxX2xwlf4mmbuKnhvz9HlUutpNC+6Ozg7ZiHpoXdDbXr2k9xNgSY8yEdf+13vr
         0I2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533341; x=1798138141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhmpdPhyI8W7k+Y4vYmQQSSSLXERRW79UltXvFI0/Kw=;
        b=ujUAsi+qsv4nVAwWtFKgXqf93gJBFk0Cx9LXT/wNJHHhJlH9C+efQClkEDNtV0Ols2
         iR0T9EwCEq8BvEfVlKscSsHHcJ7AT4DrnpLE2ACA3hOvXfMjLSTg9hSP0jPoK84hJD1+
         SjhRddZpFAw1xHtnaZYrkb994mP52ZoT0dck8LAJymn1isJXqFnbgQi6vxEmsnZvNtCi
         y0J3pvnSrGC1d0LZlg0yluv6FEDuQ/DkUJC67OEdXQHwSfWZtyFSn/wmOXweOvGQ5sdR
         xeGFCYQVr2SiOp68G95NBlW5oWFI7XW9b6OHt585imSLZW2vl1iUyOngD+i+OFbvhRTi
         PGqA==
X-Forwarded-Encrypted: i=1; AL+hErH+I2ik6NUhDcxLrzUFm0Nz79xEjePm9m2fSQl8pE4/8VbQXlmPGgp8Nc9ckCSNg/VF7c5ofIAqeepqHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDHYAucUVsVTzz9BigFwQ8vUjsJ1cqbMMca+6ZCiUSt4eFyWpx
	OOfvWQn6BCACtcZnmOAc2rdx6XUrY01y5tYOGq9uQWJY4Vo3Y11tOe1had2aynsXpP/rZWJQkHy
	83RneW1mlksZsij3uJ+u7ftHJdyVYDHWxA7VsN96fl8jK8S44uG4m5YGkeoP6pRGgmQ==
X-Gm-Gg: AZFdTZe4u2NMQMvLKl2TvmLMouE/4oLXKWQ8S+2+i4m/9CodPVDWdXSMM8SoOGIbJpp
	hzCFl4ZGTnud2PxuuSkCD7DFrh90ohUferF9US74K0HCG1t4u7F//SCerd7E0L9EluRn9whXzbG
	JLQHQ2qumQdyzm9aB3BWYcyHNVZGtOnSPoOagqabm0W2FykZPbdIFebIQr80RpI25NyAMVWp5RE
	z2hoxTdqUW3FbZAdxqw68o/MKfIo6kspbnivWEf6wRQcMCa3gNIrkrfrRsAzfkhwHZjg4VmPlwY
	e23LOiyZ6tLay8ogCv2VBeV6zyj2hPMW38jyXTDBvAJ4Tjo5aqV9vdVxMBkdQmwxq7+3gV4EoKP
	s7S9KbiIYebY+wPrqJ/oeGkssZYfCLAQMDeeRe0tA3dK1+dk5IfYi31sDHd8pYCdtx1SU6xehK9
	VoXmXPS6Oj99o3
X-Received: by 2002:a17:903:2c50:b0:2f1:91d5:dcd3 with SMTP id d9443c01a7336-2f53b49062dmr28179235ad.35.1797533341173;
        Thu, 17 Dec 2026 10:49:01 -0800 (PST)
X-Received: by 2002:a17:903:2c50:b0:2f1:91d5:dcd3 with SMTP id d9443c01a7336-2f53b49062dmr28179085ad.35.1797533340520;
        Thu, 17 Dec 2026 10:49:00 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:59 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 19/36] media: qcom: av1e: Add the encode sessions
Date: Fri, 18 Dec 2026 00:16:07 +0530
Message-ID: <20261217184700.2460913-20-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXwqDVsqJjD5bb
 JM2lK38rCxgKGrANAbCXsttcGHlaOUinCK8XISVnh3iN8kHkwFXSv/NlCc8HretFNeUwtyrXPQF
 k+DWs98Sy8BAQ/c4UwF2SKFkLWFq60U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXwEtJvjGR34DI
 TJEMNxvtWlddT+SFAMihrlzOqDWBRWHtrfKt8Sa3JdT5USGDGEisJS9JET29TTvOc14py89gNja
 qN0n6S1QbXeAlwBSx6fYfmiNDgqXGFBwaKMj8vy9nX+e5+Kec509ZitzdDbM+eU8Hja/ULHSA0D
 N8Bt3gT56MDG2gNAKzHUIIjU7kC9JruGYC+Sr1BDFfOGraZztL5mUH59NW5kWioQYlC66LlBnsY
 h5YJcD4/X2ETXrn5Q0px0NL7X6vz58nitpUlqGdmFjeytMznAOsvR2Dpl8DySTrzNVhNxcX/VCr
 NW79TMZ96Wyw9oXXNPOqqMQLkKxyHqjt1ix/D2sP60S1c32BuJkqyJJP9ALrQLJBt/1dAT2vQtO
 tColFKHkMWniIbWjrGuz8HmCBTv8Wj3mm3BXWNcx1oiydceKpKBDQt6cVswu5Yuqgs16QMtvgf3
 Ih6XKOmmy7lGtla0Nww==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b242e9e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=LhGmFGnaZMVzSTEXFOIA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: V0dNilcC-GPeSp2grr7gSaZnw_sXHGGf
X-Proofpoint-ORIG-GUID: V0dNilcC-GPeSp2grr7gSaZnw_sXHGGf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Each open encoder instance owns one firmware session, identified by a
session id in the HFI header of every packet. Commands for a session are
sent as fenced DMA submissions. The firmware answers them on the MsgQ,
asynchronously to the fence that carried them.

Add struct av1e_session and the session list of the core.
av1e_session_create() allocates a session id from 1 to AV1E_MAX_SESSIONS
and adds the session to the list, the IRQ thread looks it up there for
every MsgQ packet.

av1e_session_submit() wraps the session packets in a start and a close
fence, waiting for a free sync table entry first, and rings the
doorbell. av1e_session_start() opens and starts the firmware session and
waits for the OPEN response, av1e_session_stop() stops and closes it and
waits for the CLOSE response and for its fence. A session started before
the last firmware boot is not known to the firmware anymore and is not
sent to it, core->boot_id tells the boots apart.

The MsgQ handler moves the session on the OPEN and CLOSE responses. A
failed command moves it to the error state and reports it through
av1e_session_ops.

The session configuration follows in the next patch. The V4L2 instance
that creates, starts, stops and destroys sessions is added three patches
later.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  |   1 +
 drivers/media/platform/qcom/av1e/av1e_core.h  |  13 +
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  14 +
 .../media/platform/qcom/av1e/av1e_hfi_queue.c |  15 +
 .../media/platform/qcom/av1e/av1e_hfi_queue.h |   1 +
 .../platform/qcom/av1e/av1e_hfi_response.c    |  37 +-
 .../platform/qcom/av1e/av1e_hfi_response.h    |   1 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |   5 +
 .../media/platform/qcom/av1e/av1e_session.c   | 441 ++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_session.h   |  54 +++
 10 files changed, 581 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index c26244a71e11..bb9a9dbf493f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -189,6 +189,7 @@ int av1e_core_init(struct av1e_core *core)
 
 	/* SysInit is polled, the interrupt is only needed from here on */
 	av1e_core_set_irq(core, true);
+	WRITE_ONCE(core->boot_id, core->boot_id + 1);
 	core->state = AV1E_CORE_INIT;
 
 	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n",
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index f868cd3ca57d..e33173ecb829 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -7,8 +7,11 @@
 #define __AV1E_CORE_H__
 
 #include <linux/dma-mapping.h>
+#include <linux/idr.h>
+#include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/reset.h>
+#include <linux/spinlock.h>
 #include <linux/wait.h>
 #include <media/v4l2-device.h>
 
@@ -170,6 +173,8 @@ struct av1e_soc_data {
  * @lock: serialises core init/deinit.
  *	CmdQ writes are made under it too.
  * @state: written under @lock.
+ * @boot_id: counts the cold boots, under @lock. A session started on an
+ *	earlier boot is gone from the FW.
  * @removed: the platform device is gone, under @lock. The core itself lives
  *	until the last file is closed (@v4l2_dev release), but the hardware
  *	must not be touched again.
@@ -178,6 +183,10 @@ struct av1e_soc_data {
  * @hwl_state: SysInit progress.
  * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
  *	by the IRQ thread.
+ * @sess_lock: protects @sessions and every session state. Taken by the
+ *	IRQ thread, which never takes @lock.
+ * @sessions: sessions that hold a session id.
+ * @sess_ida: session ids 1..AV1E_MAX_SESSIONS.
  * @last_fence_id: last fence handed to the FW, under @lock.
  * @completed_fence_id: last fence the FW wrote to the
  *	sync buffer. Written by the IRQ thread.
@@ -213,10 +222,14 @@ struct av1e_core {
 	struct av1e_codec_caps caps;
 	struct av1e_vpu_info vpu_info;
 	unsigned long irq_events;
+	spinlock_t sess_lock;		/* @sessions, session states */
+	struct list_head sessions;
+	struct ida sess_ida;
 	u32 last_fence_id;
 	u32 completed_fence_id;
 	u32 curr_sync_id;
 	wait_queue_head_t fence_wq;
+	u32 boot_id;
 };
 
 int av1e_core_init(struct av1e_core *core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index b867145f94cb..3a18f16ccfbe 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -140,12 +140,16 @@
 
 #define HFI_CMD_START_ACTIVE_FENCE			0x02000010
 #define HFI_CMD_CLOSE_ACTIVE_FENCE			0x02000011
+#define HFI_MSG_EVENT_NOTIFY_2				0x02000020
 
 /* HFI_SYNC_BUFFER_* (u32 index into the sync buffer) */
 #define HFI_SYNC_BUFFER_COMPLETED_FENCE_ID		0
 #define HFI_SYNC_BUFFER_ACTIVE_FENCE_ID			1
 #define HFI_SYNC_BUFFER_COMPLETED_SYNC_ID		2
 
+#define HFI_SYNC_FLAGS_SET_COMPLETED_FENCE_ID		0x1
+#define HFI_SYNC_FLAGS_NEED_PREEMPTION			0x2
+
 /* struct hfi_header */
 struct av1e_hfi_header {
 	u32 size;
@@ -198,6 +202,15 @@ struct av1e_hfi_cmd_close_active_fence {
 	u32 reserved[3];
 };
 
+/* HFI_EVENT_NOTIFY_DATA */
+struct av1e_hfi_event_notify {
+	u32 size;
+	u32 event_id;
+	u32 data1;
+	u32 data2;
+	u32 reserved[3];
+};
+
 /*
  * A single-packet HFI message: header, packet, then the payload.
  */
@@ -209,6 +222,7 @@ struct av1e_hfi_pkt {
 		struct av1e_hfi_cmd_start_active_fence start_fence;
 		struct av1e_hfi_cmd_close_active_fence close_fence;
 		struct av1e_hfi_buffer buffer;
+		struct av1e_hfi_event_notify event_notify;
 	};
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
index 5f9c7df3ff3f..e25265e26178 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
@@ -169,6 +169,21 @@ int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *rea
 	return av1e_hfi_iface_read(core, AV1E_IFACEQ_MSGQ, buf, buf_size, read_len);
 }
 
+/* Free bytes in the CmdQ, as av1e_hfi_queue_try_write() counts them */
+u32 av1e_hfi_cmdq_space(struct av1e_core *core)
+{
+	struct av1e_iface_q_info *q = &core->hfi.queue[AV1E_IFACEQ_CMDQ];
+	u32 read_idx = READ_ONCE(q->qhdr->qheader_read_idx);
+	u32 write_idx = q->qhdr->qheader_write_idx;
+
+	lockdep_assert_held(&core->lock);
+
+	if (read_idx >= q->q_size || write_idx >= q->q_size)
+		return 0;
+
+	return write_idx >= read_idx ? q->q_size - (write_idx - read_idx) : read_idx - write_idx;
+}
+
 /*
  * This does not ring the doorbell; callers raise HOST_INT_REQ once after
  * queueing all packets of a command (e.g. av1e_hfi_send_sys_init()).
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
index 66d904aec061..fcc926f34b6b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
@@ -12,6 +12,7 @@ int av1e_hfi_queues_allocate(struct av1e_core *core);
 void av1e_hfi_queues_init(struct av1e_core *core);
 void av1e_hfi_queues_deallocate(struct av1e_core *core);
 int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *read_len);
+u32 av1e_hfi_cmdq_space(struct av1e_core *core);
 int av1e_hfi_cmdq_write(struct av1e_core *core, const void *pkt);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
index c4f0ccf1993a..ff0581fa321e 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
@@ -124,6 +124,39 @@ int av1e_hfi_handle_sys_init_resp(struct av1e_core *core)
 	return err;
 }
 
+/* Drain the MsgQ and dispatch each packet */
+void av1e_hfi_process_msg_queue(struct av1e_core *core)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)core->hfi.msg_scratch;
+	u32 read_len;
+	int ret;
+
+	for (;;) {
+		ret = av1e_hfi_msgq_read(core, pkt, AV1E_HFI_SCRATCH_SIZE, &read_len);
+		if (ret == -ENODATA)
+			break;
+		if (ret) {
+			dev_err(core->dev, "MsgQ read failed %d\n", ret);
+			break;
+		}
+
+		/* A short packet would be parsed with the previous message's fields */
+		if (pkt->header.size < sizeof(pkt->header) + sizeof(pkt->packet) ||
+		    pkt->header.size > read_len) {
+			dev_err_ratelimited(core->dev, "MsgQ: bad packet size %u, read %u\n",
+					    pkt->header.size, read_len);
+			continue;
+		}
+
+		/* The host only sends single-packet messages and expects the same back */
+		if (pkt->header.num_packets != 1)
+			dev_warn_ratelimited(core->dev, "MsgQ: %u packets, only the first is handled\n",
+					     pkt->header.num_packets);
+
+		av1e_session_process_msg_pkt(core, pkt);
+	}
+}
+
 /*
  * Read and clear the VPU interrupt, record the event for the IRQ thread.
  */
@@ -152,8 +185,10 @@ irqreturn_t av1e_hfi_isr_handler(int irq, void *data)
 	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events))
 		av1e_vpu_handle_sfr(core);
 
-	if (test_and_clear_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events))
+	if (test_and_clear_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events)) {
 		av1e_session_process_fence(core);
+		av1e_hfi_process_msg_queue(core);
+	}
 
 	return IRQ_HANDLED;
 }
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
index 10dc162c3504..a18db340f408 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
@@ -11,6 +11,7 @@
 struct av1e_core;
 
 int av1e_hfi_handle_sys_init_resp(struct av1e_core *core);
+void av1e_hfi_process_msg_queue(struct av1e_core *core);
 irqreturn_t av1e_hfi_isr(int irq, void *data);
 irqreturn_t av1e_hfi_isr_handler(int irq, void *data);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index cdde5e1f03a5..ffa714179dd9 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -197,6 +197,7 @@ static void av1e_v4l2_release(struct v4l2_device *v4l2_dev)
 {
 	struct av1e_core *core = container_of(v4l2_dev, struct av1e_core, v4l2_dev);
 
+	ida_destroy(&core->sess_ida);
 	mutex_destroy(&core->lock);
 	kfree(core);
 }
@@ -237,6 +238,9 @@ static int av1e_probe(struct platform_device *pdev)
 
 	core->state = AV1E_CORE_DEINIT;
 	mutex_init(&core->lock);
+	spin_lock_init(&core->sess_lock);
+	INIT_LIST_HEAD(&core->sessions);
+	ida_init(&core->sess_ida);
 	init_waitqueue_head(&core->fence_wq);
 
 	ret = av1e_map_registers(pdev, core);
@@ -311,6 +315,7 @@ static int av1e_probe(struct platform_device *pdev)
 err_fw_deinit:
 	av1e_fw_deinit(core);
 err_free:
+	ida_destroy(&core->sess_ida);
 	mutex_destroy(&core->lock);
 	kfree(core);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index f48a4be72c2a..d56834effef6 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -8,13 +8,27 @@
  *
  * The buffer requirements of the firmware are computed by
  * av1e_calc_buffer_reqs().
+ *
+ * Every command after SysInit is sent as a DMA submission:
+ *
+ *   START_ACTIVE_FENCE, <session packets>, CLOSE_ACTIVE_FENCE, doorbell
+ *
+ * The FW writes the fence and sync ids to the sync buffer once it has
+ * consumed the submission and raises the interrupt requested by the close
+ * fence.
+ *
+ * Session responses arrive on the MsgQ, independently of the fences.
  */
 
 #include <linux/align.h>
+#include <linux/interrupt.h>
 #include <linux/string.h>
 
 #include "av1e_core.h"
+#include "av1e_hfi_command.h"
+#include "av1e_hfi_queue.h"
 #include "av1e_session.h"
+#include "av1e_vpu_common.h"
 
 /* Session buffer start alignment */
 #define AV1E_BUFFER_START_ALIGN			4096
@@ -24,6 +38,174 @@
 #define AV1E_NV12_HEIGHT_ALIGN			32
 #define AV1E_NV12_SIZE_ALIGN			128
 
+typedef int (*av1e_session_cmd_fn)(struct av1e_session *sess, const void *arg);
+
+static void av1e_session_set_state(struct av1e_session *sess, enum av1e_session_state state)
+{
+	spin_lock(&sess->core->sess_lock);
+	sess->state = state;
+	spin_unlock(&sess->core->sess_lock);
+
+	wake_up_all(&sess->state_wq);
+}
+
+static enum av1e_session_state av1e_session_get_state(struct av1e_session *sess)
+{
+	enum av1e_session_state state;
+
+	spin_lock(&sess->core->sess_lock);
+	state = sess->state;
+	spin_unlock(&sess->core->sess_lock);
+
+	return state;
+}
+
+static bool av1e_session_fence_done(struct av1e_core *core, u32 fence_id)
+{
+	return (s32)(READ_ONCE(core->completed_fence_id) - fence_id) >= 0;
+}
+
+static bool av1e_session_fence_space(struct av1e_core *core)
+{
+	return READ_ONCE(core->last_fence_id) - READ_ONCE(core->completed_fence_id) <
+	       core->hfi.queue_info.max_dma_queue_entries;
+}
+
+/* The FW that @sess was started on is still running */
+static bool av1e_session_alive(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+
+	return READ_ONCE(core->state) == AV1E_CORE_INIT &&
+	       READ_ONCE(core->boot_id) == sess->boot_id;
+}
+
+/*
+ * Wait until the FW has consumed @fence_id. Returns 0 when done, also when the
+ * core failed or was reset since that FW is not running anymore then.
+ */
+static int av1e_session_wait_fence(struct av1e_session *sess, u32 fence_id)
+{
+	struct av1e_core *core = sess->core;
+	long ret;
+
+	ret = wait_event_timeout(core->fence_wq,
+				 !av1e_session_alive(sess) ||
+				 av1e_session_fence_done(core, fence_id),
+				 msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
+	if (!ret) {
+		dev_err(core->dev, "timeout waiting for fence %u, completed %u\n", fence_id,
+			READ_ONCE(core->completed_fence_id));
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+/*
+ * Wrap @fn in start/close fences and ring the doorbell. The sync table has
+ * max_dma_queue_entries + 1 entries, at most max_dma_queue_entries
+ * submissions are outstanding.
+ */
+static int av1e_session_submit(struct av1e_session *sess, av1e_session_cmd_fn fn,
+			       const void *arg)
+{
+	struct av1e_core *core = sess->core;
+	u32 max_entries = core->hfi.queue_info.max_dma_queue_entries;
+	u32 fence_id, sync_id;
+	long wait;
+	int ret, ret_close;
+
+	/* A file left open after unbind must not wake the device again */
+	if (!av1e_session_alive(sess))
+		return -EIO;
+
+	mutex_lock(&core->lock);
+
+	while (av1e_session_alive(sess) && !av1e_session_fence_space(core)) {
+		mutex_unlock(&core->lock);
+		wait = wait_event_timeout(core->fence_wq,
+					  !av1e_session_alive(sess) ||
+					  av1e_session_fence_space(core),
+					  msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
+		mutex_lock(&core->lock);
+		if (!wait) {
+			dev_err(core->dev, "session %u: no free fence\n", sess->id);
+			ret = -ETIMEDOUT;
+			goto unlock;
+		}
+	}
+
+	if (!av1e_session_alive(sess)) {
+		ret = -EIO;
+		goto unlock;
+	}
+
+	/*
+	 * Room for a whole submission, so that the close fence cannot fail
+	 * after the start one. None is larger than AV1E_HFI_MAX_PKT_SIZE_PER_CMD.
+	 */
+	if (av1e_hfi_cmdq_space(core) <= AV1E_HFI_MAX_PKT_SIZE_PER_CMD) {
+		dev_err(core->dev, "session %u: CmdQ full\n", sess->id);
+		ret = -ENOSPC;
+		goto unlock;
+	}
+
+	fence_id = core->last_fence_id + 1;
+	ret = av1e_hfi_send_start_fence(core, fence_id);
+	if (ret)
+		goto unlock;
+
+	WRITE_ONCE(core->last_fence_id, fence_id);
+	sess->last_fence_id = fence_id;
+
+	ret = fn(sess, arg);
+
+	/* Close the submission even if a packet failed, the FW has the start */
+	sync_id = (core->curr_sync_id + 1) % (max_entries + 1);
+	ret_close = av1e_hfi_send_close_fence(core, fence_id, sync_id,
+					      HFI_SYNC_FLAGS_SET_COMPLETED_FENCE_ID);
+	if (!ret_close) {
+		core->curr_sync_id = sync_id;
+		av1e_vpu_host_int_req(core);
+	}
+
+	if (!ret)
+		ret = ret_close;
+
+unlock:
+	mutex_unlock(&core->lock);
+
+	return ret;
+}
+
+static int av1e_sess_send(struct av1e_session *sess, u32 cmd_prop, u32 payload)
+{
+	return av1e_hfi_send_cmd_prop(sess->core, cmd_prop, payload, sess->id);
+}
+
+static int av1e_session_cmd_start(struct av1e_session *sess, const void *arg)
+{
+	int ret;
+
+	ret = av1e_sess_send(sess, HFI_CMD_OPEN, sess->id);
+	if (ret)
+		return ret;
+
+	return av1e_sess_send(sess, HFI_CMD_START, 0);
+}
+
+static int av1e_session_cmd_stop(struct av1e_session *sess, const void *arg)
+{
+	int ret;
+
+	ret = av1e_sess_send(sess, HFI_CMD_STOP, 0);
+	if (ret)
+		return ret;
+
+	return av1e_sess_send(sess, HFI_CMD_CLOSE, 0);
+}
+
 /*
  * Linear NV12 only. Fills @r (input layout) and @bits_size, with no session
  * so that the format ioctls can use it.
@@ -59,6 +241,147 @@ int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
 	return 0;
 }
 
+void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
+		       const struct av1e_session_ops *ops, void *priv)
+{
+	memset(sess, 0, sizeof(*sess));
+	sess->core = core;
+	sess->ops = ops;
+	sess->priv = priv;
+	sess->state = AV1E_SESS_INACTIVE;
+	INIT_LIST_HEAD(&sess->list);
+	init_waitqueue_head(&sess->state_wq);
+}
+
+/* Allocate the session id and add the session to core->sessions */
+int av1e_session_create(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+	int id;
+
+	id = ida_alloc_range(&core->sess_ida, 1, AV1E_MAX_SESSIONS, GFP_KERNEL);
+	if (id < 0)
+		return id == -ENOSPC ? -EBUSY : id;
+
+	sess->id = id;
+
+	spin_lock(&core->sess_lock);
+	sess->state = AV1E_SESS_CREATED;
+	list_add_tail(&sess->list, &core->sessions);
+	spin_unlock(&core->sess_lock);
+
+	return 0;
+}
+
+/* Only after av1e_session_init() */
+void av1e_session_destroy(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+
+	if (!sess->id)
+		return;
+
+	av1e_session_stop(sess);
+
+	spin_lock(&core->sess_lock);
+	list_del_init(&sess->list);
+	sess->state = AV1E_SESS_INACTIVE;
+	spin_unlock(&core->sess_lock);
+
+	/* The IRQ thread may still be using the session it looked up */
+	synchronize_irq(core->irq);
+
+	ida_free(&core->sess_ida, sess->id);
+	sess->id = 0;
+}
+
+static bool av1e_session_state_left(struct av1e_session *sess, enum av1e_session_state state)
+{
+	return av1e_session_get_state(sess) != state || !av1e_session_alive(sess);
+}
+
+int av1e_session_start(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+	enum av1e_session_state state;
+	int ret;
+
+	state = av1e_session_get_state(sess);
+	if (state != AV1E_SESS_CREATED) {
+		dev_err(core->dev, "session %u: start in state %d\n", sess->id, state);
+		return -EINVAL;
+	}
+
+	/* Before submitting, the OPEN response moves the session on */
+	sess->boot_id = READ_ONCE(core->boot_id);
+	av1e_session_set_state(sess, AV1E_SESS_STARTING);
+
+	ret = av1e_session_submit(sess, av1e_session_cmd_start, NULL);
+	if (ret)
+		goto err_stop;
+
+	wait_event_timeout(sess->state_wq, av1e_session_state_left(sess, AV1E_SESS_STARTING),
+			   msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
+
+	state = av1e_session_get_state(sess);
+	if (state != AV1E_SESS_STARTED) {
+		dev_err(core->dev, "session %u: start failed, state %d\n", sess->id, state);
+		ret = -EIO;
+		if (state == AV1E_SESS_STARTING)
+			ret = -ETIMEDOUT;
+		goto err_stop;
+	}
+
+	return 0;
+
+err_stop:
+	av1e_session_stop(sess);
+
+	return ret;
+}
+
+/*
+ * Waits for the CLOSE response and for the submission to be consumed, after
+ * that the FW does not touch any session buffer.
+ */
+int av1e_session_stop(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+	enum av1e_session_state state;
+	bool fw_alive;
+	int ret = 0;
+
+	state = av1e_session_get_state(sess);
+	if (state == AV1E_SESS_INACTIVE || state == AV1E_SESS_CREATED)
+		return 0;
+
+	fw_alive = av1e_session_alive(sess);
+	if (state != AV1E_SESS_STOPPING && state != AV1E_SESS_STOPPED && fw_alive) {
+		av1e_session_set_state(sess, AV1E_SESS_STOPPING);
+
+		ret = av1e_session_submit(sess, av1e_session_cmd_stop, NULL);
+		if (!ret) {
+			/* A session error on the way does not end it, the CLOSE still comes */
+			wait_event_timeout(sess->state_wq,
+					   av1e_session_get_state(sess) == AV1E_SESS_STOPPED ||
+					   !av1e_session_alive(sess),
+					   msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
+			ret = av1e_session_wait_fence(sess, sess->last_fence_id);
+		}
+
+		state = av1e_session_get_state(sess);
+		if (state != AV1E_SESS_STOPPED) {
+			dev_err(core->dev, "session %u: stop failed, state %d\n", sess->id, state);
+			if (!ret)
+				ret = -EIO;
+		}
+	}
+
+	av1e_session_set_state(sess, AV1E_SESS_CREATED);
+
+	return ret;
+}
+
 /* Fence completion: wake the submitters that wait for space or for a fence */
 void av1e_session_process_fence(struct av1e_core *core)
 {
@@ -84,3 +407,121 @@ void av1e_session_process_fence(struct av1e_core *core)
 		wake_up_all(&core->fence_wq);
 	}
 }
+
+/* Called with core->sess_lock held */
+static void av1e_session_error_locked(struct av1e_session *sess)
+{
+	if (sess->state == AV1E_SESS_ERROR)
+		return;
+
+	sess->state = AV1E_SESS_ERROR;
+	if (sess->ops && sess->ops->error)
+		sess->ops->error(sess);
+	wake_up_all(&sess->state_wq);
+}
+
+static void av1e_session_error(struct av1e_session *sess)
+{
+	spin_lock(&sess->core->sess_lock);
+	av1e_session_error_locked(sess);
+	spin_unlock(&sess->core->sess_lock);
+}
+
+/*
+ * Move @sess from @from to @to if it is in @from. Returns false if the
+ * session was in another state.
+ */
+static bool av1e_session_transition(struct av1e_session *sess, enum av1e_session_state from,
+				    enum av1e_session_state to)
+{
+	bool ok;
+
+	spin_lock(&sess->core->sess_lock);
+	ok = sess->state == from;
+	if (ok)
+		sess->state = to;
+	spin_unlock(&sess->core->sess_lock);
+
+	wake_up_all(&sess->state_wq);
+
+	return ok;
+}
+
+/* Handle one MsgQ packet. Runs in the IRQ thread. */
+void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt)
+{
+	u32 sess_id = pkt->header.session_id;
+	u32 type = pkt->packet.type;
+	u32 flags = pkt->packet.flags;
+	struct av1e_session *sess = NULL, *s;
+	bool ok, stale;
+
+	if (!sess_id || sess_id > AV1E_MAX_SESSIONS) {
+		dev_err_ratelimited(core->dev, "MsgQ: invalid session %u, type 0x%08x\n",
+				    sess_id, type);
+		return;
+	}
+
+	/* The session stays valid until destroy, which waits for this thread */
+	spin_lock(&core->sess_lock);
+	list_for_each_entry(s, &core->sessions, list) {
+		if (s->id == sess_id) {
+			sess = s;
+			break;
+		}
+	}
+	spin_unlock(&core->sess_lock);
+
+	if (!sess) {
+		dev_err_ratelimited(core->dev, "MsgQ: session %u not found, type 0x%08x\n",
+				    sess_id, type);
+		return;
+	}
+
+	ok = (flags & HFI_FW_FLAGS_SUCCESS) &&
+	     !(flags & (HFI_FW_FLAGS_SESSION_ERROR | HFI_FW_FLAGS_SYSTEM_ERROR));
+
+	dev_dbg(core->dev, "MsgQ: session %u type 0x%08x flags 0x%x\n", sess_id, type, flags);
+
+	switch (type) {
+	case HFI_CMD_OPEN:
+		if (!ok)
+			av1e_session_error(sess);
+		else if (!av1e_session_transition(sess, AV1E_SESS_STARTING, AV1E_SESS_STARTED))
+			dev_warn(core->dev, "session %u: unexpected open done\n", sess_id);
+		break;
+	case HFI_CMD_CLOSE:
+		if (!ok)
+			dev_err(core->dev, "session %u: close failed flags 0x%x\n", sess_id, flags);
+		/*
+		 * The FW session is gone either way. A late CLOSE of a stop
+		 * that gave up keeps the state set since then.
+		 */
+		spin_lock(&core->sess_lock);
+		stale = sess->state != AV1E_SESS_STOPPING && sess->state != AV1E_SESS_ERROR;
+		if (!stale)
+			sess->state = AV1E_SESS_STOPPED;
+		spin_unlock(&core->sess_lock);
+		if (stale)
+			dev_warn(core->dev, "session %u: unexpected close done\n", sess_id);
+		wake_up_all(&sess->state_wq);
+		break;
+	case HFI_CMD_START:
+	case HFI_CMD_STOP:
+		if (!ok) {
+			dev_err(core->dev, "session %u: cmd 0x%08x failed flags 0x%x\n", sess_id,
+				type, flags);
+			if (type != HFI_CMD_STOP)
+				av1e_session_error(sess);
+		}
+		break;
+	case HFI_MSG_EVENT_NOTIFY_2:
+		dev_info(core->dev, "session %u: event 0x%x data 0x%x 0x%x\n", sess_id,
+			 pkt->event_notify.event_id, pkt->event_notify.data1,
+			 pkt->event_notify.data2);
+		break;
+	default:
+		dev_warn(core->dev, "session %u: unhandled pkt 0x%08x\n", sess_id, type);
+		break;
+	}
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index f7f733cfd5f0..92d0818610ac 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -6,9 +6,28 @@
 #ifndef __AV1E_SESSION_H__
 #define __AV1E_SESSION_H__
 
+#include <linux/list.h>
 #include <linux/types.h>
+#include <linux/wait.h>
 
 struct av1e_core;
+struct av1e_hfi_pkt;
+struct av1e_session;
+
+/* Valid session ids are 1..AV1E_MAX_SESSIONS */
+#define AV1E_MAX_SESSIONS			31
+
+#define AV1E_SESS_TIMEOUT_MS			2000
+
+enum av1e_session_state {
+	AV1E_SESS_INACTIVE,
+	AV1E_SESS_CREATED,
+	AV1E_SESS_STARTING,
+	AV1E_SESS_STARTED,
+	AV1E_SESS_STOPPING,
+	AV1E_SESS_STOPPED,
+	AV1E_SESS_ERROR,
+};
 
 /* Input buffer requirements, plane order is Y meta, Y, UV meta, UV */
 struct av1e_res_reqs {
@@ -22,18 +41,53 @@ struct av1e_session_prop {
 	u32 input_height;
 };
 
+/*
+ * struct av1e_session_ops - MsgQ events forwarded to the V4L2 instance
+ *
+ * @error: session or core error. Runs in the IRQ thread with
+ *	core->sess_lock held, must not sleep.
+ */
+struct av1e_session_ops {
+	void (*error)(struct av1e_session *sess);
+};
+
 /*
  * struct av1e_session - one FW encode session
+ *
+ * @state is written by the submit path and by the MsgQ handler, both under
+ * core->sess_lock.
+ * @last_fence_id: fence of the last submission for this session, waited on
+ *	before buffers the FW may still access are freed.
+ * @boot_id: core->boot_id the session was started on. After a reset the FW
+ *	does not know the session, nor its fences.
  */
 struct av1e_session {
+	struct av1e_core *core;
+	const struct av1e_session_ops *ops;
+	void *priv;
+	struct list_head list;
+	u32 id;
+	enum av1e_session_state state;
+	wait_queue_head_t state_wq;
+
 	struct av1e_session_prop prop;
 	struct av1e_res_reqs yuv_req;
 	u32 bits_buff_size;
+	u32 last_fence_id;
+	u32 boot_id;
 };
 
+void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
+		       const struct av1e_session_ops *ops, void *priv);
 int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
 			  u32 *bits_size);
 
+int av1e_session_create(struct av1e_session *sess);
+void av1e_session_destroy(struct av1e_session *sess);
+int av1e_session_start(struct av1e_session *sess);
+int av1e_session_stop(struct av1e_session *sess);
+
+void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt);
 void av1e_session_process_fence(struct av1e_core *core);
 
 #endif
-- 
2.43.0

