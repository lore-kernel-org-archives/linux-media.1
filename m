Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831550;
	b=F9XizhefqnXL14t8N7/gyyvrbbnzvo3hVaVV3nx/Ui75vx8T6KQY17qTS+74RyYvLa3/
	 SCdM+Y7exFFbeH39Umkd5gxyerUZ2BT20d9Hbh3WNVJvXD4NI77I/ruC7LaPABzKZ9B/2
	 AO7JFqvU04xXjyLLFy+dg4PlfLE/E4VXJ7A5SSKj7/mNLbny4jQtS/RmMe2pwHdV3kpCT
	 HaWMJRDeKLFcAE3/sraBfp+bM8g/sf0Gh425by8nJrMnsKB5N95QIchFx1ErUgUNqqRaW
	 ++iwhE0t4bMg3D4wxJ1XIM3m10naBxkpSIFYOo0bUwgijFeg7rDBf63Y2rF/ABIt60Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831550;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qp8meEVChX4zHM2OfHDeEliLlL5wD89zB0HKsyhmOVM=;
	b=NavTyGoA3HWJIhxnd01G0pZrfNm75WOexKt9S39OGNSucTTW06Chyn//BTRQQ+TBS1Ux
	 4HU2fSZ3kYj061EF5jKuDJjJDLOj4xx2o8hMajeDvYa1ZR2q4qXnjgmP1gDlsoXyIlpIu
	 CdVg2O1dFOEW8fQXn1rZJ8wtiICYh751SDltrX3XffaUtt9a4dDirkp+t9HrXT3CchNNB
	 6AxAAMuS8Tj83x1UPaHY5GRvFMpSfxayQ+WKgNpD7nHdJO4kM3imOW87tipHWTj4+NNy7
	 K4C8EBLjJIHbNagWiDSn10xK/ga4XHHh3MeM+6d6xoJiP81M/wwR8Ulv2Wwixtoux4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ckU8f/8D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04C7606A69B;
	Fri,  1 Jan 2027 19:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckU8f/8D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831550;
	b=IM08RSPhfwMVU/ZmWX8W1YdxYVUQee0NWACabQblqdBjuhAyLkHEfPgYRKr4b62f9nKR
	 IuCRIj+t24Tc5aJl0Oa95oE5ewnQSJibe93W/Q2QN4K2MEUa/iC2z8oWB1Y/CeQHoLekP
	 +bsza6ceHu2u16BEwNQf3LaqKh4QoHaw/oJqKL2UoaumQRDDvxqcRDTBwQkU65OeuiZPA
	 l1PyP6+m2tdgeRIsAXHFWOTV0+KhfkxdbB0pYXXSd91NiZLIzoAz8xIAPFG84xGWtf5ji
	 YAwBhDbj378f6HnZsZ3ZWfbIGcf/7IM7no6tAg9wdcWWu3JUS1YvnDxkGagjDSsIzZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qp8meEVChX4zHM2OfHDeEliLlL5wD89zB0HKsyhmOVM=;
	b=BYQZmwF7RnA7AC7fm8NiwmW/B3QfYKkuWkHC3u5I32bHKVd6oCHH/jlF9rPime/+Woep
	 proTnNlVj/vX7b7DsrkvsKiCj4E7Mzt5XCh4PpPogw+opAZKIWeWrlzXKWwSQFD2FdVum
	 TDMUbITurK0lllMLxmxtEiBwEtrN5OVtDjuoe5XsV/01lZvaGs7ea1drUTiVgPXI1Btla
	 gS66lqv4ULsV6hFWO32+dqCj17MrLItcFioUZzmGb6zZD57B/WFVPyNBkmFsd/+I5zebU
	 9mn1NkSFuI39UHUWGBBkXyUvtwiiPzrf9rE+3syOMuAshe5E21yNMZmzx5JJs3MACyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6F8F1F000D2;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831550;
	bh=qp8meEVChX4zHM2OfHDeEliLlL5wD89zB0HKsyhmOVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckU8f/8D6Z7R0wqF9vNMxMGr1i+MU07uy1lC3hwMUyq3cNr+tMthnb/GTLaUIAUIs
	 U/hQc0wN3tK+RURrH/aSi3wbAXrRvzUhCePd5+zmUvQDTExXUCmfw0aQEakmp0TW8k
	 7uQWs0OpOS5Pb5FDlhDfea83rDku/5my8z7cbIIxaWnXhCZvO5OmY8IEGGXHJI8uZz
	 Q5hT3pbidu5HL9lm+sQuhq/qe27e0HAO3o9R7hqALEc3MgMEn0SxXUn+A9d7bRDtG3
	 thhQRHub///XttYtl96Br5m7uwhf8+YMYu+tFSzM4KSV3Hx8hYrwkDvkFZ8E2jf93L
	 Ep9G8qrqP610w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66F64551A6;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:25:49 -0600
Subject: [PATCH 2/3] media: venus: venc: use static capture buffers and fix
 m2m double-submit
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
Message-Id: <20270101-venus-hfi3xx-v1-2-9d1590128219@gmail.com>
References: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831547; l=4250;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=7Y2ua72oSgZg9cyAvO1QKAtZVAF/K/GVc/GKFOA1IPM=;
 b=ltRo3TIjg9xuHaor66BlUKQqcs9fKClf/KxkggueT8LRr/n+PneaMpxTf2GMRUwDCEOEFKx50
 oF4gf4R6RUHDlWSFC9dMUU1CcqmT+8hgTm1RTB19WFTSydoiqFM6f6V
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

HFI 1xx/3xx encoder firmware operates in static output buffer mode even
when SYS_INIT capabilities advertise dynamic mode, and rejects mid-stream
buffer allocation on CAPTURE. In addition, using
venus_helper_m2m_device_run() re-submits buffers already queued by
venus_helper_vb2_buf_queue(), triggering a firmware assertion in
VBUF_ReleaseByPtrEx (vbuffer.c:1219).

- Return false from is_dynamic_bufmode() for encoder sessions on
  IS_V1() || IS_V3().
- Reject VIDIOC_CREATE_BUFS on CAPTURE_MPLANE and enforce min = 8
  capture buffers on IS_V1() || IS_V3().
- Process initial queued capture and output buffers once in
  venc_start_streaming() and use a no-op venc_m2m_device_run(), matching
  vdec.c.

Tested on Motorola Moto X4 (sdm630-motorola-payton, Venus 4.4 /
VIDEO.VE.4.4-00060).

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/helpers.c |  9 +++++++++
 drivers/media/platform/qcom/venus/venc.c    | 30 +++++++++++++++++++++++++++--
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 59eee3dd9e06..e58ed2085b88 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -547,6 +547,15 @@ static bool is_dynamic_bufmode(struct venus_inst *inst)
 	if (IS_V4(core) || IS_V6(core))
 		return true;
 
+	/*
+	 * HFI 1xx/3xx encoder firmware does not implement
+	 * HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE and operates in static output
+	 * buffer mode even when SYS_INIT capabilities list dynamic mode.
+	 */
+	if (inst->session_type == VIDC_SESSION_TYPE_ENC &&
+	    (IS_V1(core) || IS_V3(core)))
+		return false;
+
 	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
 	if (!caps)
 		return false;
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 79acf7c1ec9a..0ee76204d57e 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -569,6 +569,18 @@ venc_encoder_cmd(struct file *file, void *fh, struct v4l2_encoder_cmd *cmd)
 	return ret;
 }
 
+static int venc_create_bufs(struct file *file, void *fh,
+			    struct v4l2_create_buffers *b)
+{
+	struct venus_inst *inst = to_inst(file);
+
+	if (b->format.type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
+	    (IS_V1(inst->core) || IS_V3(inst->core)))
+		return -ENOTTY;
+
+	return v4l2_m2m_ioctl_create_bufs(file, fh, b);
+}
+
 static const struct v4l2_ioctl_ops venc_ioctl_ops = {
 	.vidioc_querycap = venc_querycap,
 	.vidioc_enum_fmt_vid_cap = venc_enum_fmt,
@@ -583,7 +595,7 @@ static const struct v4l2_ioctl_ops venc_ioctl_ops = {
 	.vidioc_s_selection = venc_s_selection,
 	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
 	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
-	.vidioc_create_bufs = v4l2_m2m_ioctl_create_bufs,
+	.vidioc_create_bufs = venc_create_bufs,
 	.vidioc_prepare_buf = v4l2_m2m_ioctl_prepare_buf,
 	.vidioc_qbuf = v4l2_m2m_ioctl_qbuf,
 	.vidioc_expbuf = v4l2_m2m_ioctl_expbuf,
@@ -1150,6 +1162,8 @@ static int venc_queue_setup(struct vb2_queue *q,
 		inst->input_buf_size = sizes[0];
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
+		if (IS_V1(core) || IS_V3(core))
+			min = 8;
 		*num_planes = inst->fmt_cap->num_planes;
 		*num_buffers = max(*num_buffers, min);
 		inst->num_output_bufs = *num_buffers;
@@ -1296,6 +1310,14 @@ static int venc_start_streaming(struct vb2_queue *q, unsigned int count)
 	if (ret)
 		goto error;
 
+	ret = venus_helper_process_initial_cap_bufs(inst);
+	if (ret)
+		goto error;
+
+	ret = venus_helper_process_initial_out_bufs(inst);
+	if (ret)
+		goto error;
+
 	inst->enc_state = VENUS_ENC_STATE_ENCODING;
 
 	mutex_unlock(&inst->lock);
@@ -1403,8 +1425,12 @@ static const struct hfi_inst_ops venc_hfi_ops = {
 	.event_notify = venc_event_notify,
 };
 
+static void venc_m2m_device_run(void *priv)
+{
+}
+
 static const struct v4l2_m2m_ops venc_m2m_ops = {
-	.device_run = venus_helper_m2m_device_run,
+	.device_run = venc_m2m_device_run,
 	.job_abort = venus_helper_m2m_job_abort,
 };
 

-- 
2.53.0


