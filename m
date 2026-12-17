Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533380;
	b=JM+LQeBulsLoEKqJ9RcSWV2TQ87zEP2vr/IxCYhPuDz5q5+QzZ+CLRhWrDS5hY81xm4A
	 vfK3n1GgPf/hMmAC7+czk7diQFVf8jDA3QNiW3HNGI0dkk6GFaCsMeSmK70FiJ336tU70
	 R9wqeRB4PxorG6wUn7guYNcoFEfDRicRd+K3zozZgqmc7iudBpaUOmj8ukkRR7LqOJ0HO
	 3jFyI90AgjmXOqw+H5hmu96Uuk/eCN3aP0uYuPX5bAhDdNkDToSx9FhKMdNt6xx7m84nR
	 3sUProZM8paQMpUYSBLLY/k5ODrv+xOgB3zqNEvIFAHMnt6vr+h4cpWMZBQOtTyR2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IYttUs/O/CyKSbF2qIQXKl79Rq8FIKzFbznibhQhhho=;
	b=PrkWdYoyZ9np1O4bFeT/8utHH4sKuo+uls+RYxD6B6M6z6v1C8OZ6Iun5YN7uCh/xpXQ
	 ByrEQvRs+/4HtV82KWq7S1DqgeIh1h/nPfFKD1ssntChuEOrzC4xweUhfBtUgqnmQBvYF
	 mGRicqWSTbYBe3YpYII4rCP9SHFLJF7vwxrfRNnSNvQSEd5IziY/vreNgiTZ3hmHfadNF
	 hY0KyHQZQz89LbutHWCtI8NinyQtYYJi68RTI8GB2RjkdB6ouUi3PvYgB15am3mj7RmZh
	 aPVwlApRV4KkvFkE9gOS7HECGNGOnlky7P273G/dNoJ46wgeevhauA6M4DqKmDIGJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F2I/u2nm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDao4rnb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC10607124F
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC10607124F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F2I/u2nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDao4rnb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8lSM674045
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IYttUs/O/Cy
	KSbF2qIQXKl79Rq8FIKzFbznibhQhhho=; b=F2I/u2nmcGOoZfKIOUlBlSfwP5q
	cU2AMoPaR4gRbSawzhX7/WXFyZzbPSGUK3xkoNa1JFkZCHTZX9151L0NgVnq0cqY
	wmYLzxis7miPmpR1/LnO7ikKYXHPkD/T/ChKPZHMfJg57B/yIjwKamtkoOe8m4Oa
	fSw6xI6N4IDy72ECQPhCjGhWHfLKKt542im75dkKFNo/ypxuj4l/Ta0WJkulSRU2
	WQKNP7osb8k6t7hPb/sz0V4VxDZDftmwuJ9YXULk6nG2E84kr9sam3d0gEqhrtG7
	n6K3uTcPCDRbul3EkFj5O71cNhVlApWIjAsguSwkz0HMvxqVOPeHt8nv2Gg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdcea6v1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so11086085ad.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533378; x=1798138178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYttUs/O/CyKSbF2qIQXKl79Rq8FIKzFbznibhQhhho=;
        b=kDao4rnbDhVkgj027jTRJlNQ/dEdx7ReN3s3wVq+ljz7sP2m6JcxevSpqVG0xTv0ZB
         Ga48n0w5YWXyjI1EbxOi/4H9mQCFTADniYAeO9tEmVo2bl1+U/4p/Aa+SeXcrc1a1qnz
         4aamppDSiO9xrbrYYvRM0HTvnWc979WkPcZNeHkp51l1FowgLJqBIaUBKlcjDKYr+Ozj
         NBKxg+zkcvyiuMujx1kvQv7GCFv+PTXx/gGc8tLud7bzI/eEAz45AqD7DbOCQvd7m+66
         fylGMC5Lse2+ANJxKytd51RKJrilC/AcmBbxBNMI4MdynsSZuJxGigZzNhVkouNE857B
         uoCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533378; x=1798138178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYttUs/O/CyKSbF2qIQXKl79Rq8FIKzFbznibhQhhho=;
        b=DPd3ruC0j/YkqQGT3qWOGpxibUE/QKZoqt8VgRpQ+R3aPTk65j5nhJRrJ57+jDlfkC
         XPxBL4Bt/nNYEAUbJIyxF4jCNGeMLJxMT1ZpXfDl+j3mf2Gd9wKIEcDNNB9cX7kIG7vI
         dpBlpM+2zv7spIHEU6ExPMDiE9TtkXQMYHtDGBHI1XZGbaaNXxfVcH4yjNPTC73+1GyY
         bsYndhy+YYvOl0Y2H/1iJK8QeRZHWyE69Ih/FPsut8OPHrTHxvzezcocZOMeyfcXlYjb
         unwfxhwRbzn9iWHsS+6FAmslJB01wU8gwdmAoXZB0sWl/hygeWUMG4G62trAWbnx3wE2
         yrcQ==
X-Forwarded-Encrypted: i=1; AL+hErFyGNELciIN/k2A1ZbSo5+7n1XjThWuwOKa8huuP5uIThx7Qt6a/Gyp+XpuCO4e1J/Jvshvs2ofx1z6ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEmUf3rEwignuI5Mw5W3XX+l+iNImWCTTEUk5dAHp3tBaAQ3RU
	SggUTC5SctzZQZwRoebBk3NOBAGRnNGgqR9DECw7J4GD3l5e7q8ZB0b18EROKjwfpjPH6qWjaM8
	Si5t9XGElXW1DhRoqvAY3/mwhwmzNRxHRYLOWOSeN6wFt8HEgyBVfLXYxUISCSpwkEw==
X-Gm-Gg: AZFdTZfWAtjTQohinlPHsfpdM5la+VOEAQzo3udDZWawBmjnZF8YRzEfkdvesUYI46i
	DN3hGdth0byQmQgYzud4B/FC8vkAPqA1tJIO2nxa9D4dugCw6DQjB8Igxte7nr9KpkrI69oUZnY
	6kJij4wCFaXoZlbs6qvzSjgtJ43JaoeVpG7JdQsm2Kw3jb6I4UdpkfVFoSqtELhtwSa4YteMBCS
	LYIg6410LNP7RbKHaAdu0afPDEUzQKVaABi1A9PrHZTvyXL+JBUhLYji/JrU1TxTVFzHOTdA3e5
	2SSpFvVi3Wc1skXfFm70BflouaBL8L2b5D4Tom7NA/eSBwQmsfCeo6sr0jdjjM9BdO+oaDaAfSL
	2Yn7L+jNedBQvr8denRb3j8Q504WmJ+/W0DEWSwi7MCcD9mIvu7HhhfuM0A5GeLzQQiYIMvU3KG
	/7a3U6keDBz2u/
X-Received: by 2002:a17:903:160c:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f548b4e0c1mr23457585ad.23.1797533377746;
        Thu, 17 Dec 2026 10:49:37 -0800 (PST)
X-Received: by 2002:a17:903:160c:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f548b4e0c1mr23457315ad.23.1797533377188;
        Thu, 17 Dec 2026 10:49:37 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:36 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 25/36] media: qcom: av1e: Add the encoder controls
Date: Fri, 18 Dec 2026 00:16:13 +0530
Message-ID: <20261217184700.2460913-26-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242ec3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=EfeVuM9TtzXR1PeKmowA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: m_bylfmHR2SSs8sKF8u1SnVrcDCLZPKt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX4RjJblICV04j
 Kn/b1ZeSx5AdZNcvMFzvSSQK2n6qeDusde2trwnl0stdRcjd6x+mUN+pLRo/xEsFprMonC5VM91
 GcRm5lDxgyDmaWlG7vhsWY7un6ZjHmI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX393v5BM/zsc4
 lmmuVfQ0LiRHMN3yY4Muxm8romVKsKJ44q2+QQ/ZG2KzEcXfPOmMRp5ZP1JyrRd5L7riAW6dPjz
 49elbvHommUsGVCRvPBxVvedZH59hfoF7ni0W+NzSBPwThgBs5IHL/uSnHX3f2DjghGrvNPtcoT
 4Coi464G5ABKcv6+x7RBF7V9SdOLIpW8guZepOC2HRIzB8Y/Ot+PEVAeIc4HvL7MzHUR4Q5RFVB
 KJiOaO8rpfnmr6ewKB8R8eOyeP52npE6+jQn4BjYSkvjqmIGaD5NP9yUSU96Ni1Tm0nPq0x1xO8
 YMyHol73PIJDj5QlPZKLzKGBWvZc/mCVCfRhR6OCqKjMNyJ5Nj/fpy6tB1I8PwDhug4rDK7fYMN
 g+D8Gn3y435PAFjOCJsWflfBWtWdsLfE8KBpWF8kFwlE+sE6t0I8XHMejO7ZQZzlY0Jd197Y6pl
 5UXbhpe3584Cq7R9sSw==
X-Proofpoint-GUID: m_bylfmHR2SSs8sKF8u1SnVrcDCLZPKt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Add the rate control mode (VBR or CBR), bitrate and peak bitrate, GOP
size, B-frames, AV1 profile and level, the key frame request and
MIN_BUFFERS_FOR_OUTPUT. The limits come from HFI_PROP_CODEC_CAPS where
the firmware reports them. B-frames are kept at 0 until reordering is
validated.

The controls that configure the session are grabbed while it runs. The
bitrate and the key frame request are dynamic, they are sent with the
next frame. The bitrate and the peak bitrate are a control cluster, a
peak below the bitrate is raised to it, and the GOP and B-frames feed
into the reference count of the buffer requirements.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  |   3 +
 .../platform/qcom/av1e/av1e_hfi_packet.c      |   5 +
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 194 +++++++++++++++++-
 3 files changed, 194 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 2c1a1dcaad24..93fa80400a27 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -114,6 +114,9 @@ struct av1e_codec_caps {
 	u32 min_height;
 	u32 max_height;
 	u32 max_frame_rate;
+	u32 max_bit_rate;
+	u32 max_peak_bit_rate;
+	u32 max_level;
 	u32 min_qp;
 	u32 max_qp;
 };
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index d2ce136045d3..5ac48efcc42f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -426,6 +426,11 @@ int av1e_hfi_process_prop_caps_resp(struct av1e_core *core, struct av1e_hfi_pkt
 
 	/* Q16, saturated so a large FW value cannot wrap to no limit */
 	caps->max_frame_rate = min_t(u32, payload[7], U16_MAX) << 16;
+	caps->max_bit_rate = payload[8];
+	caps->max_peak_bit_rate = payload[9];
+	caps->max_level = payload[14] & 0x0000ffff;
+	dev_dbg(core->dev, "caps: fps %u bitrate %u peak %u level %u\n",
+		payload[7], caps->max_bit_rate, caps->max_peak_bit_rate, caps->max_level);
 
 	/* QP range, not reported by the FW */
 	caps->min_qp = 0;
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 9695e6d0bb38..e7258c4ce05f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -26,6 +26,7 @@
 #include <linux/sizes.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
+#include <media/v4l2-ctrls.h>
 #include <media/v4l2-event.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
@@ -49,6 +50,9 @@
 #define AV1E_DEF_GOP			60
 #define AV1E_DEF_FPS			30
 
+/* Used when the FW reports no bitrate limit in HFI_PROP_CODEC_CAPS */
+#define AV1E_DEF_MAX_BITRATE		160000000
+
 /* Room for the temporal delimiter and sequence header added by the driver */
 #define AV1E_BITS_HEADROOM		4096
 
@@ -79,6 +83,8 @@ struct av1e_buf {
  *	It is the vb2 queue lock as well.
  * @buf_lock: protects the in-flight lists and the state flags, which are
  *	touched from device_run, the IRQ thread and the ioctls.
+ * @rate_ctrls: BITRATE and BITRATE_PEAK, a cluster so that the peak is
+ *	never below the bitrate.
  * @in_width/@in_height: OUTPUT format size, the height is the aligned Y
  *	scanline count.
  *	It is the crop bounds, @crop is what gets encoded.
@@ -98,6 +104,8 @@ struct av1e_inst {
 	struct av1e_core *core;
 	struct mutex lock;		/* see @lock */
 	spinlock_t buf_lock;		/* see @buf_lock */
+	struct v4l2_ctrl_handler ctrl_handler;
+	struct v4l2_ctrl *rate_ctrls[2];
 	struct av1e_session sess;
 	struct work_struct work;
 
@@ -109,6 +117,13 @@ struct av1e_inst {
 	struct v4l2_rect crop;
 	struct v4l2_fract timeperframe;
 
+	enum av1e_rc_mode rc_mode;
+	u32 bitrate;
+	u32 peak_bitrate;
+	u32 gop_size;
+	u32 b_frames;
+	u32 level;
+
 	struct av1e_dyn_props dyn;
 	struct list_head src_inflight;
 	struct list_head dst_inflight;
@@ -179,6 +194,8 @@ static int av1e_calc_fmt(struct av1e_inst *inst, u32 width, u32 height,
 		.output_width = width,
 		.output_height = height,
 		.color_format = HFI_COLOR_FMT_NV12,
+		.gop_size = inst->gop_size,
+		.max_b_frames = inst->b_frames,
 	};
 	struct av1e_res_reqs r;
 	u32 int_size[2], bits_size;
@@ -874,18 +891,19 @@ static void av1e_fill_session_prop(struct av1e_inst *inst)
 	p->output_height = inst->crop.height;
 	p->color_format = HFI_COLOR_FMT_NV12;
 	p->profile = HFI_AV1_PROFILE_MAIN;
-	p->level = V4L2_MPEG_VIDEO_AV1_LEVEL_5_1;
+	p->level = inst->level;
 	p->tier = HFI_AV1_TIER_MAIN;
 	p->frame_rate = av1e_fps_q16(&inst->timeperframe);
 	if (caps->max_frame_rate)
 		p->frame_rate = min(p->frame_rate, caps->max_frame_rate);
 	p->quality_vs_speed = 50;
 	p->low_power = false;
-	p->gop_size = AV1E_DEF_GOP;
+	p->max_b_frames = inst->b_frames;
+	p->gop_size = inst->gop_size;
 	p->secure = false;
-	p->rc_mode = AV1E_RC_PEAK_CONSTRAINED_VBR;
-	p->bitrate = AV1E_DEF_BITRATE;
-	p->peak_bitrate = 2 * AV1E_DEF_BITRATE;
+	p->rc_mode = inst->rc_mode;
+	p->bitrate = inst->bitrate;
+	p->peak_bitrate = inst->peak_bitrate;
 	p->min_qp = caps->min_qp;
 	p->max_qp = caps->max_qp;
 	p->initial_qp = (caps->min_qp + caps->max_qp) / 2;
@@ -926,6 +944,30 @@ static void av1e_return_buffers(struct av1e_inst *inst, struct vb2_queue *q,
 	}
 }
 
+/* Controls that go into the FW session at start, -EBUSY while it runs */
+static const u32 av1e_static_ctrls[] = {
+	V4L2_CID_MPEG_VIDEO_BITRATE_MODE,
+	V4L2_CID_MPEG_VIDEO_BITRATE_PEAK,
+	V4L2_CID_MPEG_VIDEO_GOP_SIZE,
+	V4L2_CID_MPEG_VIDEO_B_FRAMES,
+	V4L2_CID_MPEG_VIDEO_AV1_PROFILE,
+	V4L2_CID_MPEG_VIDEO_AV1_LEVEL,
+};
+
+/* Under inst->lock, the handler lock, so no v4l2_ctrl_find() */
+static void av1e_grab_ctrls(struct av1e_inst *inst, bool grab)
+{
+	struct v4l2_ctrl *ctrl;
+	int i;
+
+	list_for_each_entry(ctrl, &inst->ctrl_handler.ctrls, node) {
+		for (i = 0; i < ARRAY_SIZE(av1e_static_ctrls); i++) {
+			if (ctrl->id == av1e_static_ctrls[i])
+				__v4l2_ctrl_grab(ctrl, grab);
+		}
+	}
+}
+
 static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct av1e_inst *inst = vb2_get_drv_priv(q);
@@ -986,6 +1028,8 @@ static int av1e_start_streaming(struct vb2_queue *q, unsigned int count)
 	memset(&inst->dyn, 0, sizeof(inst->dyn));
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
 
+	av1e_grab_ctrls(inst, true);
+
 	return 0;
 }
 
@@ -1006,8 +1050,10 @@ static void av1e_stop_streaming(struct vb2_queue *q)
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
 
 	/* The FW is done with every buffer afterwards */
-	if (started)
+	if (started) {
 		av1e_session_stop(&inst->sess);
+		av1e_grab_ctrls(inst, false);
+	}
 
 	av1e_return_buffers(inst, q, VB2_BUF_STATE_ERROR);
 	if (started) {
@@ -1089,6 +1135,128 @@ static int av1e_queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queu
 	return vb2_queue_init(dst_vq);
 }
 
+/*
+ * Called for the BITRATE cluster whichever of the two was set, with both
+ * new values. A peak raised here is committed with the bitrate.
+ */
+static int av1e_try_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct av1e_inst *inst = container_of(ctrl->handler, struct av1e_inst, ctrl_handler);
+	struct v4l2_ctrl *peak = inst->rate_ctrls[1];
+
+	if (ctrl->id == V4L2_CID_MPEG_VIDEO_BITRATE && peak->val < ctrl->val)
+		peak->val = ctrl->val;
+
+	return 0;
+}
+
+static int av1e_s_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct av1e_inst *inst = container_of(ctrl->handler, struct av1e_inst, ctrl_handler);
+	unsigned long flags;
+
+	switch (ctrl->id) {
+	case V4L2_CID_MPEG_VIDEO_BITRATE_MODE:
+		inst->rc_mode = ctrl->val == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR ?
+				AV1E_RC_CBR : AV1E_RC_PEAK_CONSTRAINED_VBR;
+		break;
+	case V4L2_CID_MPEG_VIDEO_BITRATE:
+		/* The cluster master, BITRATE_PEAK is set with it */
+		inst->bitrate = ctrl->val;
+		inst->peak_bitrate = inst->rate_ctrls[1]->val;
+		spin_lock_irqsave(&inst->buf_lock, flags);
+		if (inst->started) {
+			inst->dyn.bitrate = ctrl->val;
+			inst->dyn.bitrate_chng = true;
+		}
+		spin_unlock_irqrestore(&inst->buf_lock, flags);
+		break;
+	case V4L2_CID_MPEG_VIDEO_GOP_SIZE:
+		inst->gop_size = ctrl->val;
+		break;
+	case V4L2_CID_MPEG_VIDEO_B_FRAMES:
+		inst->b_frames = ctrl->val;
+		break;
+	case V4L2_CID_MPEG_VIDEO_AV1_PROFILE:
+		break;
+	case V4L2_CID_MPEG_VIDEO_AV1_LEVEL:
+		/* V4L2 and HFI number the AV1 levels the same, 2.0 = 0 */
+		inst->level = ctrl->val;
+		break;
+	case V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME:
+		spin_lock_irqsave(&inst->buf_lock, flags);
+		inst->dyn.inject_key_frame = true;
+		spin_unlock_irqrestore(&inst->buf_lock, flags);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static const struct v4l2_ctrl_ops av1e_ctrl_ops = {
+	.try_ctrl = av1e_try_ctrl,
+	.s_ctrl = av1e_s_ctrl,
+};
+
+static int av1e_init_ctrls(struct av1e_inst *inst)
+{
+	const struct av1e_codec_caps *caps = &inst->core->caps;
+	struct v4l2_ctrl_handler *hdl = &inst->ctrl_handler;
+	u32 max_bitrate = caps->max_bit_rate ?: AV1E_DEF_MAX_BITRATE;
+	u32 max_peak = caps->max_peak_bit_rate ?: max_bitrate;
+	u8 max_level = V4L2_MPEG_VIDEO_AV1_LEVEL_7_3;
+	u8 def_level = V4L2_MPEG_VIDEO_AV1_LEVEL_5_1;
+
+	/* The peak sent is at least the bitrate, so it bounds the bitrate too */
+	max_bitrate = min(max_bitrate, max_peak);
+	if (caps->max_level && caps->max_level < max_level)
+		max_level = caps->max_level;
+	def_level = min(def_level, max_level);
+
+	v4l2_ctrl_handler_init(hdl, 9);
+	/* S_CTRL waits for STREAMON, which sends the controls and grabs them */
+	hdl->lock = &inst->lock;
+
+	v4l2_ctrl_new_std_menu(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_BITRATE_MODE,
+			       V4L2_MPEG_VIDEO_BITRATE_MODE_CBR,
+			       ~(BIT(V4L2_MPEG_VIDEO_BITRATE_MODE_VBR) |
+				 BIT(V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)),
+			       V4L2_MPEG_VIDEO_BITRATE_MODE_VBR);
+	inst->rate_ctrls[0] = v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_BITRATE,
+						1, max_bitrate, 1,
+						min_t(u32, AV1E_DEF_BITRATE, max_bitrate));
+	inst->rate_ctrls[1] = v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops,
+						V4L2_CID_MPEG_VIDEO_BITRATE_PEAK, 1, max_peak, 1,
+						min_t(u32, 2 * AV1E_DEF_BITRATE, max_peak));
+	v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_GOP_SIZE, 1, S32_MAX, 1,
+			  AV1E_DEF_GOP);
+	/* B-frames are not supported, the FW is kept at P frames only */
+	v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_B_FRAMES, 0, 0, 1, 0);
+	v4l2_ctrl_new_std_menu(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_AV1_PROFILE,
+			       V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+			       ~BIT(V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN),
+			       V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN);
+	v4l2_ctrl_new_std_menu(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_AV1_LEVEL, max_level, 0,
+			       def_level);
+	v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops, V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME, 0, 0, 0, 0);
+	/* Read only, one OUTPUT buffer is enough to encode */
+	v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_MIN_BUFFERS_FOR_OUTPUT, 1, 1, 1, 1);
+
+	if (hdl->error) {
+		int ret = hdl->error;
+
+		v4l2_ctrl_handler_free(hdl);
+		return ret;
+	}
+
+	v4l2_ctrl_cluster(ARRAY_SIZE(inst->rate_ctrls), inst->rate_ctrls);
+
+	/* Takes the defaults into inst */
+	return v4l2_ctrl_handler_setup(hdl);
+}
+
 static int av1e_querycap(struct file *filp, void *fh, struct v4l2_capability *cap)
 {
 	strscpy(cap->driver, AV1E_DRV_NAME, sizeof(cap->driver));
@@ -1315,6 +1483,8 @@ static int av1e_subscribe_event(struct v4l2_fh *fh, const struct v4l2_event_subs
 	switch (sub->type) {
 	case V4L2_EVENT_EOS:
 		return v4l2_event_subscribe(fh, sub, 2, NULL);
+	case V4L2_EVENT_CTRL:
+		return v4l2_ctrl_subscribe_event(fh, sub);
 	default:
 		return -EINVAL;
 	}
@@ -1348,16 +1518,21 @@ static int av1e_open(struct file *filp)
 
 	v4l2_fh_init(&inst->fh, video_devdata(filp));
 
+	ret = av1e_init_ctrls(inst);
+	if (ret)
+		goto err_fh_exit;
+	inst->fh.ctrl_handler = &inst->ctrl_handler;
+
 	av1e_dim_limits(core, &min_w, &max_w, &min_h, &max_h);
 	ret = av1e_set_src_fmt(inst, clamp(AV1E_DEF_WIDTH, min_w, max_w),
 			       clamp(AV1E_DEF_HEIGHT, min_h, max_h));
 	if (ret)
-		goto err_fh_exit;
+		goto err_ctrls;
 
 	inst->fh.m2m_ctx = v4l2_m2m_ctx_init(core->m2m_dev, inst, av1e_queue_init);
 	if (IS_ERR(inst->fh.m2m_ctx)) {
 		ret = PTR_ERR(inst->fh.m2m_ctx);
-		goto err_fh_exit;
+		goto err_ctrls;
 	}
 	inst->fh.m2m_ctx->q_lock = &inst->lock;
 
@@ -1368,6 +1543,8 @@ static int av1e_open(struct file *filp)
 
 	return 0;
 
+err_ctrls:
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
 err_fh_exit:
 	v4l2_fh_exit(&inst->fh);
 	mutex_destroy(&inst->lock);
@@ -1402,6 +1579,7 @@ static int av1e_close(struct file *filp)
 
 	v4l2_fh_del(&inst->fh, filp);
 	v4l2_fh_exit(&inst->fh);
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
 	mutex_destroy(&inst->lock);
 	kfree(inst);
 
-- 
2.43.0

