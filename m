Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533311;
	b=h7SosDIMeek5sUNP6ja4tA8Limv6Acjkev1KRhqowMCiOKVMho0Z98yxMyBd6xed+3Kz
	 ybZjorCBA8lPu+Mfs7mbtGdkwMjd+JyCoAOUrMWNE18pwXTdtv1LFb8+tSWYFRMP565oM
	 3dfARPogjie9M8uUuU7SKNUiqHtuqCAn8xLkStlVAuN86rNMaXtbaQGPilC9jpY6hrRKX
	 8Ti1kbiT1AIs8y+1C+s3SaB61I+u2iHbYTnynQbw7CUMIPKS18ZuiuhYBIhglW0hmYWNT
	 l9gktRoPgCeJFU0Jl18kIiQ9gsIgFzQoFMLff6JWShVqLEfSi3xxBtbtb/7QDntytQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8PpMdEMHhnnbjhy8s27AYibXumNacp17+2dD8F0z6KQ=;
	b=OX6JtRyKJj3JAAQvqIXAHHkhCT/gOueLdFfbFlspKvlqOn9eGZlr4OT/vvd5CNbGmL1j
	 coOvQcKm4yxhC++Th12RQE8EDMPNxJ0mZt+hwKwIpwrQs9ef3DL5bWEsaOVLaC3uDxxA9
	 8fQ7aAgUByNpBJbNu3+1U3T3xhkh2QuM530RA195x3QVkDo3eXNZMZ4TGpGPvAqWBnOsW
	 tULvcjOlQ4Ihvp1DHGB9CD1SLFHolWQlGy7tO/Ud1Oa2TaJeiU2iD/BC7sBX6KPafQQGB
	 U51l4BuQYm+DXJ4Qd/GjhuA1A6yQEeP0gss9e7AkEmyPjQ7avpsuuoANENg7DphoS2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bNDDVX6z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D1K22U1R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4778606A32D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4778606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bNDDVX6z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D1K22U1R
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8R7G2100912
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8PpMdEMHhnn
	bjhy8s27AYibXumNacp17+2dD8F0z6KQ=; b=bNDDVX6zY5jwdWfnfa3U1QNgP0y
	+AplFpPGGIWSucM7N6xylXbvR1XjhWWx2S8yVCM83Z07svTZTAVjW1m28BjeEgew
	RkOECKIOMCpmEHhgQSo8VEykFd3ZZ+1bOD8+nW1cMoH7yIQArrrWQXwqYbsmP69c
	ReEpeI7DHd01PHcPSPxB7ZbIabs/7xaGS6dgzwcbGt8FWqrpWR6v2ZxlWVYZGu6B
	BZn7ZyKBNoKAanLlbRcQK27iYxMiAxcW8MzJtyVNn3x/1HI881P01mEna3E8MWfR
	cHczXT4alCjtRPirNiDuTvo111gtsBvDbejdAtQvQN6LLzm/B7SYci1J/Rw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvejbde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so10188765ad.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533309; x=1798138109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8PpMdEMHhnnbjhy8s27AYibXumNacp17+2dD8F0z6KQ=;
        b=D1K22U1RwHrvyt3GYxTCLzqR943dXdv2S9A/gMZyTDK3sNTTTO7ibN/an2pkJYZIQB
         jwxZUjDsFn+FNnZdKnbeXkvsyOXnnm/vuLmyqpCrS7TszW0pxMoSdm0zASBHIm6CLfnK
         YBktiOLz2rRuSbYovYDlUIre0pbDQY78UYplnnD2rEkMAD0/eaRmhHNLGRxoA4cYGm/2
         5hsog/1j09XPDG1DqxwCGD4XsyrsLzesOvsN00jClBalvyUWv0111KqYyGHE7FzoaGsU
         pBF+wnXDP0qNAZeDt1YJrY9+q6uACLqW+uYd+UiOXCWjU+EOaLoMjnpUTsTyNVd5rTde
         1+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533309; x=1798138109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8PpMdEMHhnnbjhy8s27AYibXumNacp17+2dD8F0z6KQ=;
        b=LamX1ZMIqdXnWC9ZZXkr27yyE9OV+NXtM115lpQ2aJwdlZmkNfZJ65XYhKPncE4HkK
         gFAhmgHL9XiJ17dpiDCOoxljFMoLwExwXBKj4GSzhn3e9dH6ownNW7765kzu0CurrFI9
         VY6N5+aYKG89V3iNikF+JSOvuZdFiOEZUwv9yrgcQ2ER9MMv/9eF1lZENixUIQiAUq/1
         pKdakLcbalXB6hZY3g5XoXHL4GNaiLxXNYOW0LIr7CohknICgvzrdLDbxRuF+Z3F/MwT
         utS5cZQlTgWdNbCTgQInUmmDAV84u531yZ0/C/dRrzCrCH4tl09wgqTMzBiAh47in/Wj
         WbzQ==
X-Forwarded-Encrypted: i=1; AL+hErH+GuqfQMrTTI+AGqqzrzbwqj9tljdt2+P5+23auqzrktyDMRyPoQDDGWzQEwgM3BHPRqkCJLVTvDvsXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYAEzLLlgJfuX/OelUL3Qf2pHkDv2j6HCke2wtYzlugmYjp35G
	fqjFeLL8YRoAa1iXAzfq5Bvi3q/zNncESFGNWC6sg/3PUpXFjW/267TebQKf8x48/iuZb+y0EaR
	GVbHUFThlWdVBdGvwqLAXjlS+z0TtQSi1QOdd2P6nt2i9s9vbY6ujE6qzDC1k58k49Q==
X-Gm-Gg: AZFdTZchNlYChR0mCt5mslkdDlPZJEkoH9vwH1lwR6T00QRDmOjaGHrU0R7Q4mp3KmZ
	J7WF1eg7PyuhLvAMToJaHaIgxbd8eOx2esYEJuOUCp8+ML5lpnnPXXjv8q4jH90VRUi8hX95rxy
	WN4cMAkc6dBvSJfKyT2ae8ewuwnt3jLxatHy/teAPN/1Wos0s58vKgoPJYAbM5UNhlgPdrr8mfi
	1PJ2LGmBn6QxilGxuCPsuJddpinD8lmhgqgOUBXIs8Y5iYFdutfLHTryOMz84mXdB/NcQTaOGSt
	UFFMilhw8/PUh10cr3ZWEbG29IWdoEwcdSvgkBvgx8yB4pkG6Harx8JMftNzRy4+hKo4+Eio09L
	tgBxyZpDorNDXFm0tCORinmxVXkJJTc81lOTaWpYbaiOQnecAuePMbL1VWS5g4uwY0OVYTGFd6J
	II5mlll+y2Ef1w
X-Received: by 2002:a17:903:26cd:b0:2f0:22b2:bfec with SMTP id d9443c01a7336-2f548c75f75mr25025485ad.29.1797533309090;
        Thu, 17 Dec 2026 10:48:29 -0800 (PST)
X-Received: by 2002:a17:903:26cd:b0:2f0:22b2:bfec with SMTP id d9443c01a7336-2f548c75f75mr25025275ad.29.1797533308473;
        Thu, 17 Dec 2026 10:48:28 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:28 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 14/36] media: qcom: av1e: Wait for the HFI system init responses
Date: Fri, 18 Dec 2026 00:16:02 +0530
Message-ID: <20261217184700.2460913-15-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/epz4rGcoPD2
 rZAB4gDzjYhSCWK0uT1FuyaI4ZVsfoCKygKJ8XuQ/spODG113yNRS41rhbeyBkt/y7UK6B5gKlY
 abXrQ6nzeZLJ5jFw7ONCSAmLQmRC694=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX+DjHF8XYU2dm
 7iG8SjDvzBXKk3IlySTLHC3My1rvJ+9uxQZttqcLpFT8uN2DU1IiCqHaSCIxcQVV63UBa4UNxxB
 VksNF3k2TAEW4nDvDFDUi+Jj4tNPN2PAFCL5UW8DI+yB3sfBIL/ge9kx/6rfz7JqRQsk067mLbq
 FCIqsOed1uZfyTWSgazGRo13H04q1z+qYczinOtSmmTW+9+/qV9rEmUZIAF5pgnnpRP1/B1XTTz
 Tohe5dJ0wDBlRaOlLof22sBvCrIdiF6v8abT3CoJKUdp0GUPVUtlPNH4DQeM/GrU3StMSVYXxhT
 wD4Elpg9vNbNY++1qALkwS1QEk3QbrNoGpBBVLIfdOj1RoRwRXbt57OonnI0k1M8mPtwwEjmi1X
 Z7wLuZoI6EVaNX7cpot7F0Oiwm4i5LTuNvgbtsBCFr7OFufNNgIH+8TbO1m/DSwNosxhvqpHZ24
 SCej+g+ZjSv1fgH9tfQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b242e7e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=w9pIFpPgSLNuX5InQI8A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: CDZt7uX6QEgD_HOS3QkYhu_UpuUbTTeb
X-Proofpoint-ORIG-GUID: CDZt7uX6QEgD_HOS3QkYhu_UpuUbTTeb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

The firmware answers the system init packets on the message queue in a
fixed order: its HFI interface version, the codec caps, then the
HFI_CMD_INIT response. Poll the message queue for them, for up to one
second, before the core is declared up. The interrupt is not used yet.

A different major interface version fails the boot, a different minor
one is only reported. For now only the codec type is taken from the
caps; the limits they carry are used later in the series.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Makefile     |   1 +
 drivers/media/platform/qcom/av1e/av1e_core.c  |  10 ++
 drivers/media/platform/qcom/av1e/av1e_core.h  |  21 ++++
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  17 +++
 .../platform/qcom/av1e/av1e_hfi_packet.c      |  85 +++++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.h      |  10 ++
 .../media/platform/qcom/av1e/av1e_hfi_queue.c | 100 ++++++++++++++-
 .../media/platform/qcom/av1e/av1e_hfi_queue.h |   1 +
 .../platform/qcom/av1e/av1e_hfi_response.c    | 119 ++++++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_response.h    |  13 ++
 10 files changed, 376 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_response.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_response.h

diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index 2659a931d108..661df784a4e6 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -4,6 +4,7 @@ qcom-av1e-y += av1e_core.o \
              av1e_hfi_command.o \
              av1e_hfi_packet.o \
              av1e_hfi_queue.o \
+             av1e_hfi_response.o \
              av1e_probe.o \
              av1e_resources.o \
              av1e_session.o \
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 27173bc6d133..8af93bba7f9d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -16,6 +16,7 @@
 #include "av1e_firmware.h"
 #include "av1e_hfi_command.h"
 #include "av1e_hfi_queue.h"
+#include "av1e_hfi_response.h"
 #include "av1e_vpu_common.h"
 
 /* Load the firmware and boot the VPU: INIT_VPU, then GET_VPU_INFO */
@@ -90,6 +91,10 @@ static int av1e_core_hwl_start(struct av1e_core *core, const struct firmware *fw
 	if (ret)
 		goto err_vpu_deinit;
 
+	ret = av1e_hfi_handle_sys_init_resp(core);
+	if (ret)
+		goto err_vpu_deinit;
+
 	return 0;
 
 err_vpu_deinit:
@@ -156,6 +161,8 @@ int av1e_core_init(struct av1e_core *core)
 	if (ret)
 		goto err_queue_deallocate;
 
+	core->hwl_state = AV1E_HWL_STATE_UNINIT;
+
 	ret = av1e_core_hwl_start(core, fw);
 	if (ret)
 		goto err_power_off;
@@ -164,6 +171,9 @@ int av1e_core_init(struct av1e_core *core)
 
 	core->state = AV1E_CORE_INIT;
 
+	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n",
+		 core->intf_ver.host_intf_ver, core->intf_ver.engine_intf_ver);
+
 	mutex_unlock(&core->lock);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 5ae396c1c5d0..77d7f45ef1cd 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -28,6 +28,14 @@ enum av1e_core_state {
 	AV1E_CORE_INIT,
 };
 
+/* SysInit progress, drives av1e_hfi_process_sys_init_resp() */
+enum av1e_hwl_state {
+	AV1E_HWL_STATE_UNINIT,
+	AV1E_HWL_STATE_INTF_VER,
+	AV1E_HWL_STATE_CODEC_CAPS,
+	AV1E_HWL_STATE_INIT,
+};
+
 /*
  * One HFI queue: header, firmware address, kernel mapping and the size the
  * host allocated. The firmware can write the shared header, so the indexes
@@ -63,6 +71,7 @@ struct av1e_hfi_queue_info {
  * @alloc_kva/@alloc_daddr/@alloc_size: one DMA buffer, laid out as drawn in
  *	av1e_hfi_queue.c.
  * @cmd_scratch: CmdQ packet build buffer.
+ * @msg_scratch: MsgQ read buffer.
  */
 struct av1e_hfi_data {
 	struct av1e_hfi_queue_info queue_info;
@@ -72,6 +81,7 @@ struct av1e_hfi_data {
 	struct av1e_iface_q_info queue[AV1E_IFACEQ_NUMQ];
 	struct av1e_hfi_buf sfr_buffer;
 	u8 *cmd_scratch;
+	u8 *msg_scratch;
 	u32 curr_header_id;
 	u32 curr_packet_id;
 };
@@ -82,6 +92,14 @@ struct av1e_intf_ver {
 	u32 engine_intf_ver;
 };
 
+/*
+ * struct av1e_codec_caps - firmware codec caps
+ * Filled by av1e_hfi_process_prop_caps_resp() from HFI_PROP_CODEC_CAPS.
+ */
+struct av1e_codec_caps {
+	u32 codec;
+};
+
 /* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
 struct av1e_vpu_info {
 	u32 hw_version;
@@ -145,6 +163,7 @@ struct av1e_soc_data {
  *	until the last file is closed (@v4l2_dev release), but the hardware
  *	must not be touched again.
  * @powered: av1e_vpu_power_on() is in effect, under @lock.
+ * @hwl_state: SysInit progress.
  */
 struct av1e_core {
 	struct device *dev;
@@ -167,8 +186,10 @@ struct av1e_core {
 	enum av1e_core_state state;
 	bool removed;
 	bool powered;
+	enum av1e_hwl_state hwl_state;
 	struct av1e_hfi_data hfi;
 	struct av1e_intf_ver intf_ver;
+	struct av1e_codec_caps caps;
 	struct av1e_vpu_info vpu_info;
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index cb9864ec26a9..ecff92ab3785 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -19,6 +19,13 @@
 #define HFI_INTERFACE_MAJOR_VERSION			3
 #define HFI_INTERFACE_MINOR_VERSION			0
 
+/* HFI_FW_FLAGS_* (hfi_packet.flags, firmware to host) */
+#define HFI_FW_FLAGS_NONE				0x00000000
+#define HFI_FW_FLAGS_SUCCESS				0x00000001
+#define HFI_FW_FLAGS_INFORMATION			0x00000002
+#define HFI_FW_FLAGS_SESSION_ERROR			0x00000004
+#define HFI_FW_FLAGS_SYSTEM_ERROR			0x00000008
+
 /* HFI_HOST_FLAGS_* (hfi_packet.flags, host to firmware) */
 #define HFI_HOST_FLAGS_NONE				0x00000000
 #define HFI_HOST_FLAGS_INTR_REQUIRED			0x00000001
@@ -60,8 +67,18 @@
 #define HFI_VIDEO_ARCH_LX				0x1
 #define HFI_VIDEO_ARCH_DX				0x2
 
+#define HFI_CODEC_DECODE_AVC				1
+#define HFI_CODEC_ENCODE_AVC				2
+#define HFI_CODEC_DECODE_HEVC				3
+#define HFI_CODEC_ENCODE_HEVC				4
+#define HFI_CODEC_DECODE_VP9				5
+#define HFI_CODEC_DECODE_MPEG2				6
+#define HFI_CODEC_DECODE_AV1				7
+#define HFI_CODEC_ENCODE_AV1				8
+
 #define HFI_PROP_INTERFACE_VERSION			0x06000002
 #define HFI_PROP_CODEC_CAPS				0x06000003
+#define HFI_PROP_CODEC_CAPS_RESP_PAYLOAD_SIZE		15
 
 /* struct hfi_header */
 struct av1e_hfi_header {
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index 2e876e478b8b..d38c55fbe7c2 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -10,6 +10,7 @@
  * the payload. The layout is defined by the firmware and must not change.
  */
 
+#include <linux/device.h>
 #include <linux/string.h>
 
 #include "av1e_core.h"
@@ -94,3 +95,87 @@ int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_
 					 cmd_prop, host_flags, payload_info,
 					 &hfi->curr_packet_id);
 }
+
+/*
+ * Checks shared by the SysInit responses: no session, at least min_size and
+ * at most the bytes read from the MsgQ, then the firmware flags, which are
+ * separate bits.
+ */
+static int av1e_hfi_check_sys_resp(struct av1e_core *core, const char *name,
+				   const struct av1e_hfi_pkt *pkt, u32 read_len, u32 min_size)
+{
+	u32 flags = pkt->packet.flags;
+
+	if (pkt->header.session_id || pkt->header.size < min_size ||
+	    pkt->header.size > read_len) {
+		dev_err(core->dev, "%s resp: unexpected session_id %u / size %u (min %u read %u)\n",
+			name, pkt->header.session_id, pkt->header.size, min_size, read_len);
+		return -EBADMSG;
+	}
+
+	if (flags & HFI_FW_FLAGS_SYSTEM_ERROR) {
+		dev_err(core->dev, "%s resp: system error\n", name);
+		return -EIO;
+	}
+
+	if (!(flags & HFI_FW_FLAGS_SUCCESS)) {
+		dev_err(core->dev, "%s resp: unhandled flags 0x%x\n", name, flags);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+int av1e_hfi_process_cmd_init_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+				   u32 read_len)
+{
+	return av1e_hfi_check_sys_resp(core, "HFI_CMD_INIT", pkt, read_len,
+				       AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE);
+}
+
+int av1e_hfi_process_prop_intf_ver_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+					u32 read_len, struct av1e_intf_ver *intf_ver)
+{
+	int ret;
+
+	ret = av1e_hfi_check_sys_resp(core, "HFI_PROP_INTERFACE_VERSION", pkt, read_len,
+				      AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE + sizeof(u32));
+	if (ret)
+		return ret;
+
+	intf_ver->engine_intf_ver = pkt->payload[0];
+
+	/* If major version mismatches, cannot proceed. If minor, warn and proceed */
+	if ((intf_ver->host_intf_ver & 0xffff0000) !=
+	    (intf_ver->engine_intf_ver & 0xffff0000)) {
+		dev_err(core->dev, "HFI major version mismatch host 0x%x engine 0x%x\n",
+			intf_ver->host_intf_ver, intf_ver->engine_intf_ver);
+		return -EPROTO;
+	}
+	if ((intf_ver->host_intf_ver & 0xffff) != (intf_ver->engine_intf_ver & 0xffff))
+		dev_warn(core->dev, "HFI minor version mismatch host 0x%x engine 0x%x\n",
+			 intf_ver->host_intf_ver, intf_ver->engine_intf_ver);
+
+	return 0;
+}
+
+int av1e_hfi_process_prop_caps_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+				    u32 read_len, struct av1e_codec_caps *caps)
+{
+	u32 *payload = pkt->payload;
+	int ret;
+
+	ret = av1e_hfi_check_sys_resp(core, "HFI_PROP_CODEC_CAPS", pkt, read_len,
+				      AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE +
+				      HFI_PROP_CODEC_CAPS_RESP_PAYLOAD_SIZE * sizeof(u32));
+	if (ret)
+		return ret;
+
+	if (payload[0] != HFI_CODEC_ENCODE_AV1) {
+		dev_err(core->dev, "unhandled codec type %u in caps\n", payload[0]);
+		return -EPROTO;
+	}
+	caps->codec = payload[0];
+
+	return 0;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
index 47d7c33c7f76..de925b80646f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
@@ -8,9 +8,19 @@
 
 #include <linux/types.h>
 
+struct av1e_core;
+struct av1e_codec_caps;
 struct av1e_hfi_data;
+struct av1e_hfi_pkt;
+struct av1e_intf_ver;
 
 int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
 			    u32 cmd_prop, u32 payload, u32 sess_id);
+int av1e_hfi_process_cmd_init_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+				   u32 read_len);
+int av1e_hfi_process_prop_intf_ver_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+					u32 read_len, struct av1e_intf_ver *intf_ver);
+int av1e_hfi_process_prop_caps_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+				    u32 read_len, struct av1e_codec_caps *caps);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
index f05813f73c68..72cd42c03e94 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
@@ -27,6 +27,81 @@
 
 #include "av1e_core.h"
 #include "av1e_hfi_queue.h"
+#include "av1e_vpu_common.h"
+
+static int av1e_hfi_queue_try_read(struct av1e_iface_q_info *q, u32 buf_size, u8 *buf,
+				   bool *tx_req_set, u32 *read_len)
+{
+	struct av1e_hfi_queue_header *qhdr = q->qhdr;
+	u32 read_idx, write_idx, pkt_size, new_read_idx, queued, i;
+	u8 *size_bytes = (u8 *)&pkt_size;
+	u32 q_size = q->q_size;
+	u8 *qstart = q->kva;
+
+	*read_len = 0;
+	*tx_req_set = false;
+
+	read_idx = READ_ONCE(qhdr->qheader_read_idx);
+	write_idx = READ_ONCE(qhdr->qheader_write_idx);
+
+	/* Queue is empty: ask for an interrupt with the next packet, then look again */
+	if (read_idx == write_idx) {
+		WRITE_ONCE(qhdr->qheader_rx_req, 1);
+		/* The FW sees rx_req before the write_idx read, a packet it adds is not missed */
+		mb();
+		write_idx = READ_ONCE(qhdr->qheader_write_idx);
+		if (read_idx == write_idx)
+			return -ENODATA;
+	}
+
+	if (read_idx >= q_size || write_idx >= q_size)
+		return -EINVAL;
+
+	/* Order the payload reads after the write_idx read. */
+	rmb();
+
+	/*
+	 * The first u32 of a packet is its size. Handle the size word itself
+	 * wrapping around the end of the queue; with 4-byte aligned packets it
+	 * never wraps.
+	 */
+	if (read_idx + sizeof(u32) > q_size) {
+		for (i = 0; i < sizeof(u32); i++)
+			size_bytes[i] = qstart[(read_idx + i) % q_size];
+	} else {
+		pkt_size = *(u32 *)(qstart + read_idx);
+	}
+
+	/* A packet never runs past what the firmware has queued */
+	queued = write_idx > read_idx ? write_idx - read_idx : q_size - read_idx + write_idx;
+	if (pkt_size < sizeof(u32) || pkt_size > buf_size || pkt_size > queued) {
+		/* The bad packet would stay at the head, drop what is queued */
+		WRITE_ONCE(qhdr->qheader_read_idx, write_idx);
+		return -EBADMSG;
+	}
+
+	new_read_idx = read_idx + pkt_size;
+	if (new_read_idx < q_size) {
+		memcpy(buf, qstart + read_idx, pkt_size);
+	} else {
+		new_read_idx -= q_size;
+		memcpy(buf, qstart + read_idx, pkt_size - new_read_idx);
+		memcpy(buf + pkt_size - new_read_idx, qstart, new_read_idx);
+	}
+
+	/* Payload reads are done before the slot is released. */
+	mb();
+	WRITE_ONCE(qhdr->qheader_read_idx, new_read_idx);
+
+	/* clear qheader_rx_req since the queue is not empty */
+	if (new_read_idx != READ_ONCE(qhdr->qheader_write_idx))
+		WRITE_ONCE(qhdr->qheader_rx_req, 0);
+
+	*tx_req_set = READ_ONCE(qhdr->qheader_tx_req) == 1;
+	*read_len = pkt_size;
+
+	return 0;
+}
 
 static int av1e_hfi_queue_try_write(struct av1e_iface_q_info *q, const u8 *pkt)
 {
@@ -72,6 +147,26 @@ static int av1e_hfi_queue_try_write(struct av1e_iface_q_info *q, const u8 *pkt)
 	return 0;
 }
 
+/* Read one packet, then tell the firmware if it waits for space */
+static int av1e_hfi_iface_read(struct av1e_core *core, u32 qidx, void *buf, u32 buf_size,
+			       u32 *read_len)
+{
+	bool tx_req_set;
+	int ret;
+
+	ret = av1e_hfi_queue_try_read(&core->hfi.queue[qidx], buf_size, buf, &tx_req_set,
+				      read_len);
+	if (!ret && tx_req_set)
+		av1e_vpu_host_int_req(core);
+
+	return ret;
+}
+
+int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *read_len)
+{
+	return av1e_hfi_iface_read(core, AV1E_IFACEQ_MSGQ, buf, buf_size, read_len);
+}
+
 /*
  * This does not ring the doorbell; callers raise HOST_INT_REQ once after
  * queueing all packets of a command (e.g. av1e_hfi_send_sys_init()).
@@ -118,7 +213,8 @@ int av1e_hfi_queues_allocate(struct av1e_core *core)
 		return -ENOMEM;
 
 	hfi->cmd_scratch = kzalloc(AV1E_HFI_SCRATCH_SIZE, GFP_KERNEL);
-	if (!hfi->cmd_scratch) {
+	hfi->msg_scratch = kzalloc(AV1E_HFI_SCRATCH_SIZE, GFP_KERNEL);
+	if (!hfi->cmd_scratch || !hfi->msg_scratch) {
 		av1e_hfi_queues_deallocate(core);
 		return -ENOMEM;
 	}
@@ -179,7 +275,9 @@ void av1e_hfi_queues_deallocate(struct av1e_core *core)
 	struct av1e_hfi_data *hfi = &core->hfi;
 
 	kfree(hfi->cmd_scratch);
+	kfree(hfi->msg_scratch);
 	hfi->cmd_scratch = NULL;
+	hfi->msg_scratch = NULL;
 
 	if (hfi->alloc_kva)
 		dma_free_attrs(core->dev, hfi->alloc_size, hfi->alloc_kva,
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
index b0169984bab2..66d904aec061 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
@@ -11,6 +11,7 @@ struct av1e_core;
 int av1e_hfi_queues_allocate(struct av1e_core *core);
 void av1e_hfi_queues_init(struct av1e_core *core);
 void av1e_hfi_queues_deallocate(struct av1e_core *core);
+int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *read_len);
 int av1e_hfi_cmdq_write(struct av1e_core *core, const void *pkt);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
new file mode 100644
index 000000000000..bc88567c17a4
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * FW to host HFI handling.
+ *
+ * The SysInit responses are polled from the MsgQ before the interrupt is
+ * enabled.
+ */
+
+#include <linux/iopoll.h>
+
+#include "av1e_core.h"
+#include "av1e_hfi_packet.h"
+#include "av1e_hfi_queue.h"
+#include "av1e_hfi_response.h"
+
+/* MsgQ poll during SysInit */
+#define AV1E_HFI_MSGQ_READ_SLEEP_US		40
+#define AV1E_HFI_SYS_INIT_TIMEOUT_US		USEC_PER_SEC
+
+/*
+ * The firmware answers the SysInit packets in a fixed order: interface
+ * version, codec caps, then CMD_INIT. A packet of another type is skipped,
+ * one of these out of order is a protocol error.
+ */
+static int av1e_hfi_process_sys_init_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
+					  u32 read_len)
+{
+	int ret;
+
+	switch (pkt->packet.type) {
+	case HFI_PROP_INTERFACE_VERSION:
+	case HFI_PROP_CODEC_CAPS:
+	case HFI_CMD_INIT:
+		break;
+	default:
+		dev_warn(core->dev, "sys init: skipping packet 0x%08x\n", pkt->packet.type);
+		return 0;
+	}
+
+	switch (core->hwl_state) {
+	case AV1E_HWL_STATE_UNINIT:
+		if (pkt->packet.type != HFI_PROP_INTERFACE_VERSION)
+			break;
+		ret = av1e_hfi_process_prop_intf_ver_resp(core, pkt, read_len, &core->intf_ver);
+		if (ret)
+			return ret;
+		core->hwl_state = AV1E_HWL_STATE_INTF_VER;
+		return 0;
+	case AV1E_HWL_STATE_INTF_VER:
+		if (pkt->packet.type != HFI_PROP_CODEC_CAPS)
+			break;
+		ret = av1e_hfi_process_prop_caps_resp(core, pkt, read_len, &core->caps);
+		if (ret)
+			return ret;
+		core->hwl_state = AV1E_HWL_STATE_CODEC_CAPS;
+		return 0;
+	case AV1E_HWL_STATE_CODEC_CAPS:
+		if (pkt->packet.type != HFI_CMD_INIT)
+			break;
+		ret = av1e_hfi_process_cmd_init_resp(core, pkt, read_len);
+		if (ret)
+			return ret;
+		core->hwl_state = AV1E_HWL_STATE_INIT;
+		return 0;
+	default:
+		break;
+	}
+
+	dev_err(core->dev, "unexpected sys init response 0x%08x in state %d\n",
+		pkt->packet.type, core->hwl_state);
+
+	return -EPROTO;
+}
+
+/* Read and handle one MsgQ packet: 0 once SysInit is done, -EAGAIN to poll on */
+static int av1e_hfi_sys_init_step(struct av1e_core *core)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)core->hfi.msg_scratch;
+	u32 read_len;
+	int ret;
+
+	ret = av1e_hfi_msgq_read(core, pkt, AV1E_HFI_SCRATCH_SIZE, &read_len);
+	if (ret == -ENODATA)
+		return -EAGAIN;
+	if (ret) {
+		dev_err(core->dev, "sys init: MsgQ read failed %d\n", ret);
+		return ret;
+	}
+
+	ret = av1e_hfi_process_sys_init_resp(core, pkt, read_len);
+	if (ret)
+		return ret;
+
+	return core->hwl_state == AV1E_HWL_STATE_INIT ? 0 : -EAGAIN;
+}
+
+/*
+ * Poll the MsgQ until all SysInit responses are in. The IRQ is still disabled
+ * at this point.
+ */
+int av1e_hfi_handle_sys_init_resp(struct av1e_core *core)
+{
+	int ret, err;
+
+	ret = read_poll_timeout(av1e_hfi_sys_init_step, err, err != -EAGAIN,
+				AV1E_HFI_MSGQ_READ_SLEEP_US, AV1E_HFI_SYS_INIT_TIMEOUT_US,
+				false, core);
+	if (ret) {
+		dev_err(core->dev, "timeout waiting for sys init responses, state %d\n",
+			core->hwl_state);
+		return ret;
+	}
+
+	return err;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
new file mode 100644
index 000000000000..c4cd95d12f7f
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_HFI_RESPONSE_H__
+#define __AV1E_HFI_RESPONSE_H__
+
+struct av1e_core;
+
+int av1e_hfi_handle_sys_init_resp(struct av1e_core *core);
+
+#endif
-- 
2.43.0

