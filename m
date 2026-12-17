Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533263;
	b=1/AtqksqN6A4WMfQhwztBxFVaSGCM2e7SotwNpfWJl3oCuGTR80HrllOcnsOYM6C3jPX
	 8U0uVuApziWcOT9V9DlUf2yRp2p7lAngrdHLRK42Y6rH+cmafyNYZkp4lROmVx2x/LpFk
	 Q2pdbx/HSKfIheN2lcbovbIVV4NjiZ2Mvh8HPKb+1r+l0/kbnC59RLcFarAFGVbgrTVf1
	 TIzhDpWRiYssuyMnwUq2QN4ZDWoPvgPMC7B/wa22WUYVC/raxfVL1mDo3W7qFnD0D4Cdm
	 JyyfcdIMk6y98R61aOefB0X5by6HqX/NiBLHkhE0maf63ArITF5qg66UYFw4bavZa8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0eueRN54KD4/0Y8irHfisO8L9jfBQHtycJNmdaqpaA=;
	b=ctozwDDr0vYMr9ekU0lwXFY142Hriu01UwefKh/NmVBMT4Tge07Y2g28vrvUd2cYBvXz
	 zVS8AKD4Hti9w9Gz63QSOCuv0d9O7L2Hobc86M+bMjdLPcqP8dX8stWpha18xVLNICBCi
	 Sh75oUMytCLxKiVmrruHky5A+7pzHJjJOj1aEn70iCU75l/vs/8wLWO23hc4ZceC861gw
	 Qn8gzoK8PT5Hj/GjbS6p1ozY43LChLtbKRVDvGbyzDQmGzta8N2WoijOvBVZpHH4lKc0N
	 Ub/AqB0oAwOQ7RgLXUMQBvOQlJAqG3di4r59rlq0eOra4ne7scoo6Cc+i0emJM2HyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qes5VpCZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QF4poeLB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0F9606A688
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0F9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qes5VpCZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QF4poeLB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMEos1264193
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y0eueRN54KD
	4/0Y8irHfisO8L9jfBQHtycJNmdaqpaA=; b=Qes5VpCZH+6NIDeQoJOyyq0KLDE
	/Ris6cSU9Ezf3iO1gKU1eh9bqjSuk3Fss9zpsjWp0nVzrXaSIf458hS/Qk4OASAk
	0W7arh7raheHAvfBXeeX0In0SYAhLUtq6TyAI91Sldy1MAcLFBy8G2HMjClM2Gcs
	R2lzL8KJY4cBRo20vBaQNmxhPNUuhmAlyLRCKdnsudWsw9pF6VaUEk5bCcY6F3m9
	KV2WyLrKamAEZBAMi2wjJoVEe5mSHyMNrAeJUdHyIUzXYLx19zizn18/9M5AAkxR
	uy31wPA2+uN07uEDa9+Sy2LF4OTBlwzpxV77uYCkfePx/7bsSRArbdqeKwg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310cc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53b32627eso15364415ad.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533261; x=1798138061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0eueRN54KD4/0Y8irHfisO8L9jfBQHtycJNmdaqpaA=;
        b=QF4poeLBNj++ChI43HJ09H3ZmTQD4ivzCjeG/YdzjmLPxLaAXfJ8Qi9tOVjHiOAbVM
         ZUgrFpUIkPurV2zySwaoP5CMbrrt0MUfE7oRWn5kEPpBJklCDG8HGAjpHjrnpIKNEvcq
         IRrut+e5TOvQsi/hJMvybvkQHeZahre0p4hnrlBimcM1pRg+NtGAZCJXcqPEJwgIPHGj
         GQ8zgtxQ2Ez/0OJzR7XAHxKCfNF++lpaIcrexQeomo78asITDY36cquyGAt8QPWc4Hu/
         vsG+NstNh7SLmM8HdMdNm4pKvALrwmbXJ2P0+ZyOviTeZzgisxJzC6jmKPRWcqhWz3vD
         iy5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533261; x=1798138061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0eueRN54KD4/0Y8irHfisO8L9jfBQHtycJNmdaqpaA=;
        b=qiLrwaJ7T9HJRnmTTsCpBlBViT5UjuVCOMv8NEbhrsNUKtNI7aXSAuqaCHF445PmDB
         6tfZHLWaxyglSjSYtWaPEKoR/mLW/hgh2qn2S+DszDMgQrEMe6UNuqOSDQz7n4nlxWX5
         prPu2DFlYSFzs7Zt3tm2YUOj3FX1j+SCpKRJZqB2lww3TbtmiZ91fG/yNgDwIrxaodV4
         mwvMkcRBrP91WN0Re9WDWm43DNcdLGMjoPtpubojE21uJPxVRu7/6NZYzFATXlM83cRv
         mG6OtQV3DhLHaN6rbkZK7BxLXDJ8qGtQBUAsln94GEcqKgR/z1ydIwgvRcj5+r7c0hBl
         CXjg==
X-Forwarded-Encrypted: i=1; AL+hErFEosoFlAbBebdJjtluhFVYgezsoT62zs0SEB8g2b/XVCuAA6SFLzwet/1KjMV2eGHejBsX0Y6ohP87xg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxhR15lQi9B4fEcgWKHcsJkExRzev0bRqEk+MHGuvHudNINzuX
	l6GJY2nR2U3OI6k2pghhAR5HU93hXXp4U7BWNI0OX/CeYFvUGOhFwzJlL7csW5oVL2Vo2S+QO6q
	aBskWlmPydg42CVqb+OyUeps8FddrDHwzDqv2mutpys48aLobsi7BK5OFR3z0dMsJIA==
X-Gm-Gg: AZFdTZfAibupbbkTTuHNmDUOp722481kRmb5E79IIC8yTJaFQid4M6ptkHsySEvN1yG
	Gr++AFUE3SWIUBog5W1NPUdjcyQikU87CHPTGhO63fr+rSfMevNvBH4v0/FuUmXCiD3AqY6caWu
	TGd/KGCQpS8LLEN8ENA35KLIs6odw0tn6GGb3zqXddb7wr3JLr0GaJ67EPIVM2bJx45zH7XxNUY
	S8xnlQNeMVEZls8NWiteatdq5rIV0C8RbqYkdA+GyXBxFBoHzGhdxcEWKH146rTMLIjnk7DBqD4
	owsMMw5xjnwB55jP7Zn0wpsexZ/o+ivvmgbW7Ewa09T0mC85LdOWggjX7O+S6juBr+N81EBRL/n
	+LIYQdI0VMQVG+YLpJlLgaiXMWIhzalibXxuI+mIVUqGgjLxll7+UOeRDvh3ZJ3860R/JnIVfeY
	+Z38i+hYZr/Anh
X-Received: by 2002:a17:903:2acc:b0:2f3:feb7:1cf8 with SMTP id d9443c01a7336-2f548fe94dfmr23803395ad.52.1797533260441;
        Thu, 17 Dec 2026 10:47:40 -0800 (PST)
X-Received: by 2002:a17:903:2acc:b0:2f3:feb7:1cf8 with SMTP id d9443c01a7336-2f548fe94dfmr23803035ad.52.1797533259825;
        Thu, 17 Dec 2026 10:47:39 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:39 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 06/36] media: qcom: av1e: Add the V4L2 encoder device
Date: Fri, 18 Dec 2026 00:15:54 +0530
Message-ID: <20261217184700.2460913-7-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5OlhmAGKesX3
 tR6VcHyOMgOq7u0wvwpvKLqbNJ7OqKSAhncQluWRFX/7kWbcgRrP9zScNJxb4lTBY8fBtLIZnVh
 O9TUwguMxShpp6/LFGxu+ed7g0UKb6w=
X-Proofpoint-GUID: WkYiDMkDww-1L5Flax9WNncPqTtFS8Ki
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242e4d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=DjiKvAQY8EyhrhoJH8kA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX6+7MAAKE43gY
 1wI6rrwLKV/RWY8fL6VlioRR9D+6wbHL8gv6gAqgNAvQ/hDrEZlRwbMeAS3czAmZ4dEQN0ym2YR
 n/xysHoEKz5W1SGq7F0D7uykzGL1Kjinbj+DaUD9BlKM1TLNNzJEsYvruGoimu4EsovA0CrgHFV
 5LEyMze875E5ui2o2+Teimg79SBVRUWNHTqXeK058MYnxRgZxUaSURQ+KESNXih1GaeQvTx7cH3
 nFR4CUeAjHo7GBD8WnEVDqwGxOPFFbt3rOSza5hnm79bw+yqH2HjL7D2nUeXugmwG5yCKKUS9JB
 3iHgRKET5go7X7a3ppDEuWFzxw4ztlJgCGb/zAVyt59CobAaxjo+k0SPxsZThZmOALWgmuTag0K
 gqtdnL5hHVkXJM1oeYVPBZIRkThWD5tP9NKTIbAmtfNgg1cMWxlMcaxJ0qQzzmFEHPmjViOELFL
 EGLXuNJ5+olxeALSWng==
X-Proofpoint-ORIG-GUID: WkYiDMkDww-1L5Flax9WNncPqTtFS8Ki
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Register a V4L2 device and a mem2mem video device for the encoder and
implement the stateful encoder format negotiation: linear NV12 on the
OUTPUT queue and AV1 on the CAPTURE queue, one temporal unit per CAPTURE
buffer.

The OUTPUT layout follows the firmware buffer requirements, which the
driver computes itself: the strides and scanlines are aligned as the
firmware needs and the CAPTURE size is derived from the frame size. The
frame size is limited to 128..8192 until the firmware reports its own
limits.

Open files may outlive the platform device, so the core is no longer
devm allocated and is freed by the V4L2 device release.

Buffers and streaming come with the frame encoding, so the video device
does not report V4L2_CAP_STREAMING yet.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Makefile     |   4 +-
 drivers/media/platform/qcom/av1e/av1e_core.h  |   3 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |  88 ++++-
 .../media/platform/qcom/av1e/av1e_session.c   |  59 +++
 .../media/platform/qcom/av1e/av1e_session.h   |  35 ++
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 346 ++++++++++++++++++
 drivers/media/platform/qcom/av1e/av1e_vidc.h  |  15 +
 7 files changed, 543 insertions(+), 7 deletions(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_session.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_session.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vidc.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vidc.h

diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index bc25d6a705c2..1d941e462a7d 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -1,4 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-av1e-y += av1e_probe.o
+qcom-av1e-y += av1e_probe.o \
+             av1e_session.o \
+             av1e_vidc.o
 
 obj-$(CONFIG_VIDEO_QCOM_AV1E) += qcom-av1e.o
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 3b26cdbeb9a5..7f6c2094b478 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -7,6 +7,7 @@
 #define __AV1E_CORE_H__
 
 #include <linux/reset.h>
+#include <media/v4l2-device.h>
 
 struct dev_pm_domain_list;
 struct device;
@@ -42,6 +43,8 @@ struct av1e_core {
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	struct v4l2_device v4l2_dev;
+	struct video_device *vdev_enc;
 	struct icc_bulk_data *icc_tbl;
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 5e414890ad72..e3a2925b8e16 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -13,6 +13,7 @@
 #include <linux/reset.h>
 
 #include "av1e_core.h"
+#include "av1e_vidc.h"
 
 static int av1e_init_icc(struct av1e_core *core)
 {
@@ -157,40 +158,114 @@ static int av1e_map_registers(struct platform_device *pdev, struct av1e_core *co
 	return PTR_ERR_OR_ZERO(core->ps_base);
 }
 
+static int av1e_register_video_device(struct av1e_core *core)
+{
+	struct video_device *vdev;
+	int ret;
+
+	vdev = video_device_alloc();
+	if (!vdev)
+		return -ENOMEM;
+
+	strscpy(vdev->name, "qcom-av1e-encoder", sizeof(vdev->name));
+	vdev->release = video_device_release;
+	vdev->fops = &av1e_v4l2_file_ops;
+	vdev->ioctl_ops = &av1e_v4l2_ioctl_ops_enc;
+	vdev->vfl_dir = VFL_DIR_M2M;
+	vdev->v4l2_dev = &core->v4l2_dev;
+	vdev->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE;
+	video_set_drvdata(vdev, core);
+
+	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
+	if (ret) {
+		video_device_release(vdev);
+		return ret;
+	}
+
+	core->vdev_enc = vdev;
+
+	return 0;
+}
+
+/* Last reference, all files are closed and the video device is released */
+static void av1e_v4l2_release(struct v4l2_device *v4l2_dev)
+{
+	struct av1e_core *core = container_of(v4l2_dev, struct av1e_core, v4l2_dev);
+
+	kfree(core);
+}
+
+static void av1e_remove(struct platform_device *pdev)
+{
+	struct av1e_core *core = platform_get_drvdata(pdev);
+
+	if (!core)
+		return;
+
+	/* No new open or ioctl, files already open only get to close */
+	video_unregister_device(core->vdev_enc);
+
+	v4l2_device_unregister(&core->v4l2_dev);
+
+	v4l2_device_put(&core->v4l2_dev);
+}
+
 static int av1e_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct av1e_core *core;
 	int ret;
 
-	core = devm_kzalloc(dev, sizeof(*core), GFP_KERNEL);
+	/*
+	 * Not devm, open files may outlive the device. Nothing devres releases
+	 * may point into it (the reset and ICC arrays).
+	 */
+	core = kzalloc_obj(*core);
 	if (!core)
 		return -ENOMEM;
 	core->dev = dev;
 
 	ret = av1e_map_registers(pdev, core);
 	if (ret)
-		return ret;
+		goto err_free;
 
 	ret = av1e_init_icc(core);
 	if (ret)
-		return ret;
+		goto err_free;
 
 	ret = av1e_init_power_domains(core);
 	if (ret)
-		return ret;
+		goto err_free;
 
 	ret = av1e_init_clocks(core);
 	if (ret)
-		return ret;
+		goto err_free;
 
 	ret = av1e_init_resets(core);
 	if (ret)
-		return ret;
+		goto err_free;
 
 	platform_set_drvdata(pdev, core);
 
+	ret = v4l2_device_register(dev, &core->v4l2_dev);
+	if (ret)
+		goto err_free;
+
+	ret = av1e_register_video_device(core);
+	if (ret)
+		goto err_v4l2_unreg;
+
+	/* From here on the core is freed by the last v4l2_device_put() */
+	core->v4l2_dev.release = av1e_v4l2_release;
+
 	return 0;
+
+err_v4l2_unreg:
+	v4l2_device_unregister(&core->v4l2_dev);
+err_free:
+	kfree(core);
+
+	return ret;
 }
 
 static const struct of_device_id av1e_dt_match[] = {
@@ -203,6 +278,7 @@ MODULE_DEVICE_TABLE(of, av1e_dt_match);
 
 static struct platform_driver qcom_av1e_driver = {
 	.probe = av1e_probe,
+	.remove = av1e_remove,
 	.driver = {
 		.name = "qcom-av1e",
 		.of_match_table = av1e_dt_match,
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
new file mode 100644
index 000000000000..6a22c11dad52
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Encode sessions.
+ *
+ * The buffer requirements of the firmware are computed by
+ * av1e_calc_buffer_reqs().
+ */
+
+#include <linux/align.h>
+#include <linux/string.h>
+
+#include "av1e_session.h"
+
+/* Session buffer start alignment */
+#define AV1E_BUFFER_START_ALIGN			4096
+
+/* NV12 linear stride/height alignment */
+#define AV1E_NV12_STRIDE_ALIGN			256
+#define AV1E_NV12_HEIGHT_ALIGN			32
+#define AV1E_NV12_SIZE_ALIGN			128
+
+/*
+ * Linear NV12 only. Fills @r (input layout) and @bits_size, with no session
+ * so that the format ioctls can use it.
+ */
+int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
+			  u32 *bits_size)
+{
+	u32 y_size, uv_size;
+
+	if (!p->input_width || !p->input_height)
+		return -EINVAL;
+
+	memset(r, 0, sizeof(*r));
+
+	r->stride[1] = ALIGN(p->input_width, AV1E_NV12_STRIDE_ALIGN);
+	r->height[1] = ALIGN((p->input_height + 1) / 2, AV1E_NV12_HEIGHT_ALIGN);
+	r->size[1] = ALIGN(r->stride[1] * r->height[1], AV1E_NV12_SIZE_ALIGN);
+	r->height[1] *= 2;
+	r->size[1] *= 2;
+
+	r->stride[3] = ALIGN(p->input_width, AV1E_NV12_STRIDE_ALIGN);
+	r->height[3] = ALIGN((p->input_height + 1) / 2, AV1E_NV12_HEIGHT_ALIGN);
+	r->height[3] = ALIGN((r->height[3] + 1) / 2, AV1E_NV12_HEIGHT_ALIGN);
+	r->size[3] = ALIGN(r->stride[3] * r->height[3], AV1E_NV12_SIZE_ALIGN);
+	r->height[3] *= 2;
+	r->size[3] *= 2;
+
+	y_size = r->size[1];
+	uv_size = r->size[3];
+
+	*bits_size = ALIGN((y_size + uv_size) / 2, AV1E_BUFFER_START_ALIGN);
+
+	return 0;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
new file mode 100644
index 000000000000..ccd3e500ac4b
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_SESSION_H__
+#define __AV1E_SESSION_H__
+
+#include <linux/types.h>
+
+/* Input buffer requirements, plane order is Y meta, Y, UV meta, UV */
+struct av1e_res_reqs {
+	u32 stride[4];
+	u32 height[4];
+	u32 size[4];
+};
+
+struct av1e_session_prop {
+	u32 input_width;
+	u32 input_height;
+};
+
+/*
+ * struct av1e_session - one FW encode session
+ */
+struct av1e_session {
+	struct av1e_session_prop prop;
+	struct av1e_res_reqs yuv_req;
+	u32 bits_buff_size;
+};
+
+int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
+			  u32 *bits_size);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
new file mode 100644
index 000000000000..a749f1241c73
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -0,0 +1,346 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * V4L2 stateful encoder interface.
+ *
+ * The OUTPUT queue takes linear NV12: Y plane of bytesperline x height
+ * followed by the UV plane, both aligned as the firmware requires. The
+ * CAPTURE queue returns one AV1 temporal unit (OBU stream, "Section 5" low
+ * overhead format) per buffer.
+ */
+
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <media/v4l2-fh.h>
+#include <media/v4l2-ioctl.h>
+
+#include "av1e_core.h"
+#include "av1e_session.h"
+#include "av1e_vidc.h"
+
+#define AV1E_DRV_NAME			"qcom-av1e"
+
+/* Frame size limits and default format */
+#define AV1E_DEF_MIN_DIM		128
+#define AV1E_DEF_MAX_DIM		8192
+#define AV1E_DEF_WIDTH			1280
+#define AV1E_DEF_HEIGHT			720
+
+/* Room for the temporal delimiter and sequence header added by the driver */
+#define AV1E_BITS_HEADROOM		4096
+
+/* Upper bound for a user supplied CAPTURE sizeimage */
+#define AV1E_MAX_BITS_SIZE		SZ_32M
+
+/*
+ * struct av1e_inst - one open file
+ *
+ * @lock: serialises the ioctls.
+ * @in_width/@in_height: OUTPUT format size, the height is the aligned Y
+ *	scanline count.
+ * @dst_min_size: CAPTURE sizeimage the FW needs for the OUTPUT format.
+ */
+struct av1e_inst {
+	struct v4l2_fh fh;
+	struct av1e_core *core;
+	struct mutex lock;		/* see @lock */
+
+	struct v4l2_pix_format_mplane fmt_src;
+	struct v4l2_pix_format_mplane fmt_dst;
+	u32 dst_min_size;
+	u32 in_width;
+	u32 in_height;
+};
+
+static struct av1e_inst *av1e_fh_to_inst(struct v4l2_fh *fh)
+{
+	return container_of(fh, struct av1e_inst, fh);
+}
+
+static struct av1e_inst *av1e_file_to_inst(struct file *filp)
+{
+	return av1e_fh_to_inst(file_to_v4l2_fh(filp));
+}
+
+/*
+ * Compute the OUTPUT layout for @width x @height with the firmware buffer
+ * requirements and the matching CAPTURE size.
+ */
+static int av1e_calc_fmt(struct av1e_inst *inst, u32 width, u32 height,
+			 struct v4l2_pix_format_mplane *src, u32 *dst_size)
+{
+	struct av1e_session_prop prop = {
+		.input_width = width,
+		.input_height = height,
+	};
+	struct av1e_res_reqs r;
+	u32 bits_size;
+	int ret;
+
+	ret = av1e_calc_buffer_reqs(&prop, &r, &bits_size);
+	if (ret)
+		return ret;
+
+	src->width = width;
+	/* Y scanlines, so that UV starts at bytesperline * height */
+	src->height = r.height[1];
+	src->pixelformat = V4L2_PIX_FMT_NV12;
+	src->field = V4L2_FIELD_NONE;
+	src->num_planes = 1;
+	src->plane_fmt[0].bytesperline = r.stride[1];
+	src->plane_fmt[0].sizeimage = r.size[1] + r.size[3];
+	memset(src->plane_fmt[0].reserved, 0, sizeof(src->plane_fmt[0].reserved));
+
+	if (dst_size)
+		*dst_size = bits_size + AV1E_BITS_HEADROOM;
+
+	return 0;
+}
+
+static int av1e_set_src_fmt(struct av1e_inst *inst, u32 width, u32 height)
+{
+	struct v4l2_pix_format_mplane *dst = &inst->fmt_dst;
+	u32 dst_size;
+	int ret;
+
+	ret = av1e_calc_fmt(inst, width, height, &inst->fmt_src, &dst_size);
+	if (ret)
+		return ret;
+
+	inst->fmt_src.colorspace = inst->fmt_src.colorspace ?: V4L2_COLORSPACE_REC709;
+	inst->in_width = inst->fmt_src.width;
+	inst->in_height = inst->fmt_src.height;
+
+	dst->width = inst->in_width;
+	dst->height = inst->in_height;
+	dst->pixelformat = V4L2_PIX_FMT_AV1;
+	dst->field = V4L2_FIELD_NONE;
+	dst->num_planes = 1;
+	dst->plane_fmt[0].bytesperline = 0;
+	dst->plane_fmt[0].sizeimage = dst_size;
+	inst->dst_min_size = dst_size;
+	dst->colorspace = inst->fmt_src.colorspace;
+	dst->xfer_func = inst->fmt_src.xfer_func;
+	dst->ycbcr_enc = inst->fmt_src.ycbcr_enc;
+	dst->quantization = inst->fmt_src.quantization;
+
+	return 0;
+}
+
+static int av1e_querycap(struct file *filp, void *fh, struct v4l2_capability *cap)
+{
+	strscpy(cap->driver, AV1E_DRV_NAME, sizeof(cap->driver));
+	strscpy(cap->card, "Qualcomm AV1 encoder", sizeof(cap->card));
+
+	return 0;
+}
+
+static int av1e_enum_fmt_vid_out(struct file *filp, void *fh, struct v4l2_fmtdesc *f)
+{
+	if (f->index)
+		return -EINVAL;
+
+	f->pixelformat = V4L2_PIX_FMT_NV12;
+
+	return 0;
+}
+
+static int av1e_enum_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_fmtdesc *f)
+{
+	if (f->index)
+		return -EINVAL;
+
+	f->pixelformat = V4L2_PIX_FMT_AV1;
+	f->flags = V4L2_FMT_FLAG_COMPRESSED;
+
+	return 0;
+}
+
+static int av1e_g_fmt(struct file *filp, void *fh, struct v4l2_format *f)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	mutex_lock(&inst->lock);
+	f->fmt.pix_mp = V4L2_TYPE_IS_OUTPUT(f->type) ? inst->fmt_src : inst->fmt_dst;
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_try_fmt_out(struct av1e_inst *inst, struct v4l2_format *f, u32 *width,
+			    u32 *height)
+{
+	struct v4l2_pix_format_mplane *pix = &f->fmt.pix_mp;
+	int ret;
+
+	/* Clamp first, ALIGN() of a huge size wraps */
+	*width = ALIGN(clamp(pix->width, AV1E_DEF_MIN_DIM, AV1E_DEF_MAX_DIM), 2);
+	*height = ALIGN(clamp(pix->height, AV1E_DEF_MIN_DIM, AV1E_DEF_MAX_DIM), 2);
+
+	ret = av1e_calc_fmt(inst, *width, *height, pix, NULL);
+	if (ret)
+		return ret;
+
+	if (pix->colorspace == V4L2_COLORSPACE_DEFAULT)
+		pix->colorspace = V4L2_COLORSPACE_REC709;
+	pix->flags = 0;
+	memset(pix->reserved, 0, sizeof(pix->reserved));
+
+	return 0;
+}
+
+static void av1e_try_fmt_cap(struct av1e_inst *inst, struct v4l2_format *f)
+{
+	struct v4l2_pix_format_mplane *pix = &f->fmt.pix_mp;
+	u32 sizeimage = min_t(u32, pix->plane_fmt[0].sizeimage, AV1E_MAX_BITS_SIZE);
+
+	*pix = inst->fmt_dst;
+	/* Bigger than the FW minimum is fine, never smaller */
+	pix->plane_fmt[0].sizeimage = max(sizeimage, inst->dst_min_size);
+}
+
+static int av1e_try_fmt_vid_out(struct file *filp, void *fh, struct v4l2_format *f)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	u32 width, height;
+	int ret;
+
+	mutex_lock(&inst->lock);
+	ret = av1e_try_fmt_out(inst, f, &width, &height);
+	mutex_unlock(&inst->lock);
+
+	return ret;
+}
+
+static int av1e_try_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_format *f)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	mutex_lock(&inst->lock);
+	av1e_try_fmt_cap(inst, f);
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_s_fmt_vid_out(struct file *filp, void *fh, struct v4l2_format *f)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	struct v4l2_pix_format_mplane *pix = &f->fmt.pix_mp;
+	u32 width, height;
+	int ret;
+
+	mutex_lock(&inst->lock);
+	ret = av1e_try_fmt_out(inst, f, &width, &height);
+	if (ret)
+		goto unlock;
+
+	inst->fmt_src.colorspace = pix->colorspace;
+	inst->fmt_src.xfer_func = pix->xfer_func;
+	inst->fmt_src.ycbcr_enc = pix->ycbcr_enc;
+	inst->fmt_src.quantization = pix->quantization;
+	ret = av1e_set_src_fmt(inst, width, height);
+	if (!ret)
+		*pix = inst->fmt_src;
+unlock:
+	mutex_unlock(&inst->lock);
+
+	return ret;
+}
+
+static int av1e_s_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_format *f)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	mutex_lock(&inst->lock);
+	av1e_try_fmt_cap(inst, f);
+	inst->fmt_dst = f->fmt.pix_mp;
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsizeenum *fsize)
+{
+	if (fsize->index)
+		return -EINVAL;
+
+	if (fsize->pixel_format != V4L2_PIX_FMT_NV12 && fsize->pixel_format != V4L2_PIX_FMT_AV1)
+		return -EINVAL;
+
+	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	fsize->stepwise.min_width = AV1E_DEF_MIN_DIM;
+	fsize->stepwise.max_width = AV1E_DEF_MAX_DIM;
+	fsize->stepwise.step_width = 2;
+	fsize->stepwise.min_height = AV1E_DEF_MIN_DIM;
+	fsize->stepwise.max_height = AV1E_DEF_MAX_DIM;
+	fsize->stepwise.step_height = 2;
+
+	return 0;
+}
+
+static int av1e_open(struct file *filp)
+{
+	struct av1e_core *core = video_drvdata(filp);
+	struct av1e_inst *inst;
+	int ret;
+
+	inst = kzalloc_obj(*inst);
+	if (!inst)
+		return -ENOMEM;
+
+	inst->core = core;
+	mutex_init(&inst->lock);
+
+	v4l2_fh_init(&inst->fh, video_devdata(filp));
+
+	ret = av1e_set_src_fmt(inst, AV1E_DEF_WIDTH, AV1E_DEF_HEIGHT);
+	if (ret)
+		goto err_fh_exit;
+
+	v4l2_fh_add(&inst->fh, filp);
+
+	return 0;
+
+err_fh_exit:
+	v4l2_fh_exit(&inst->fh);
+	mutex_destroy(&inst->lock);
+	kfree(inst);
+
+	return ret;
+}
+
+static int av1e_close(struct file *filp)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	v4l2_fh_del(&inst->fh, filp);
+	v4l2_fh_exit(&inst->fh);
+	mutex_destroy(&inst->lock);
+	kfree(inst);
+
+	return 0;
+}
+
+const struct v4l2_file_operations av1e_v4l2_file_ops = {
+	.owner = THIS_MODULE,
+	.open = av1e_open,
+	.release = av1e_close,
+	.unlocked_ioctl = video_ioctl2,
+};
+
+const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc = {
+	.vidioc_querycap = av1e_querycap,
+	.vidioc_enum_fmt_vid_out = av1e_enum_fmt_vid_out,
+	.vidioc_enum_fmt_vid_cap = av1e_enum_fmt_vid_cap,
+	.vidioc_g_fmt_vid_out_mplane = av1e_g_fmt,
+	.vidioc_g_fmt_vid_cap_mplane = av1e_g_fmt,
+	.vidioc_try_fmt_vid_out_mplane = av1e_try_fmt_vid_out,
+	.vidioc_try_fmt_vid_cap_mplane = av1e_try_fmt_vid_cap,
+	.vidioc_s_fmt_vid_out_mplane = av1e_s_fmt_vid_out,
+	.vidioc_s_fmt_vid_cap_mplane = av1e_s_fmt_vid_cap,
+	.vidioc_enum_framesizes = av1e_enum_framesizes,
+};
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.h b/drivers/media/platform/qcom/av1e/av1e_vidc.h
new file mode 100644
index 000000000000..96d074e402f8
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_VIDC_H__
+#define __AV1E_VIDC_H__
+
+struct v4l2_file_operations;
+struct v4l2_ioctl_ops;
+
+extern const struct v4l2_file_operations av1e_v4l2_file_ops;
+extern const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc;
+
+#endif
-- 
2.43.0

