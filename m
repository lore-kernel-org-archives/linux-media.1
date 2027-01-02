Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798859998;
	b=WgWqcr/lyrMb0o89b0hZf+vczmpUrzYW3KptfzhN3z6/oKfydoTrrv8dbGudQ51rOS+H
	 GqTl0DyiYC71027ftct9EXuLmjYpu7SSQ6PS01AzIvJQbuheRFTlAjYgu2FvUtfUHxz5h
	 VP++PBFLS00T74of1nOO6p2df+/Bm2toCgfpEv83CvdUCAh0W2BsyvNTWlxszflzLH/zn
	 Xi4LCwBznsty4ssYQkmpEEhY2RlAdjL4v15MN0j6KE1msNQoCE02/V6PKK3wUgZxZ3lyK
	 HqoZt+A32gjsFs4RbYx4iHv8DNsTxn9Fzfs4kvZa9qIRlO+sbCRmYFJix5xo9X4TVww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859998;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vIVaZ2YtqKVJzwn8ZP1Vx6u8ak6LCe14JDAquktaE=;
	b=hUmdwcwCBvm+8tW09szqrLQTlaUtSCbcZX2/pljjQvGTtIU5x1S/D2K4JgNdN3anmel3
	 CRaLQQAqPaoCAOhRiuDzUOuz5P10UoQqXYizP8C9oSOSp7Nv4J6KMWPZVxnGO12cgBBDI
	 oSupGZc13XoPziISqMIY70zbtKa3uCvyMTiyGp2RZN4/TNWeWNCo3QO5QasHiOzprGnHT
	 mpPFXQOP/M4ZgyMzHS1Jyub8wM5oXQ6FszhIDRJbWXKPwyjQqdG0aOTWhUjKXTKSBLmg1
	 i9EMRPWUM5TZ496RrVXs2W3DkvgTeV1Mv0fZZ/rMJoeiyr2zXQF+yeVgB30cN4kSkhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hs/EMs1n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EA0606A692;
	Sat,  2 Jan 2027 03:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs/EMs1n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798859997;
	b=v7jceGWMheoD/sb7hCnOMhH3rMSwMuEL+ckYhSbOTERxyIZBOp68RAWaBQKrfR4sSzTu
	 wSj9fkrWu6agNUszYLfJOSK79DO8bnhl64qJeBC9gcglDbVXpXw5Q79Yxf05E8b1Yl/2S
	 P0pUfyfEzM6TT/McRm+lCb6WsFeWQQW70gD4/bJ+pk7b5xm3NB9L333PG9gLq4HM6rRLc
	 mUnFJZ9lq1o9Vivt0hZzkKRWF4X+HhhIuGgGhalvESVh0GGi2XQQRV7k20f9ixjLUNETb
	 kIGT+2uUJ5VeFI5Bv6IzdjFwTrGsKm9VhD/2McHPYfIMIQelz3mPa9FY5uAvlhrZaKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798859997;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vIVaZ2YtqKVJzwn8ZP1Vx6u8ak6LCe14JDAquktaE=;
	b=FRgbivURpt9eMhTMK1szP3D7Rw+lEWAnJ5y916hLE28HgpNjDG1YVR9Vci5ozQWOuZKh
	 3OxCPJdotQO6j2WbQvl0bsD2ZVN15yOErYKJnkdk5LjAS9Icpqm6IHyFEDtNPi/4VETJr
	 pqNRxISXWVDf7AGCFvGx0gvErNvW64CkoeFBmhTiZITjtwsBM52hhhipFuk09dwf1gRwJ
	 3WbqLEWD5L/2CNEq7KpI8HgJsR5M2HOpyMU6/nlu8mWS8YjHrUeQL6EZF/SaakpcQ6zxF
	 46ncLO+I3itejyie2bQ43wAvvKR+8v0XNEEub72ZF1paTakxSU5AHzXBf7kmP83m1EA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 514F11F000D2;
	Sat,  2 Jan 2027 03:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798859997;
	bh=y3vIVaZ2YtqKVJzwn8ZP1Vx6u8ak6LCe14JDAquktaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hs/EMs1n1MyG/Whmdv7pf5zpRzkMaJfgJIybero3U+aoXxWlmpIZr1EgsN9c7Q+Im
	 yftqPUMBvbF1hsfKNVPqJhSbILcNJWD8l1CqMs7L7cM7S871KBu9tXjUmeuQ8aTkVG
	 VHFvE2CWotdD4maMlahgdycRJi9zGkvE+55zd8DoVXZt2bW1Yykm5S+jU4RFez0Piv
	 Flq6Rtt5lHS5FNr0BmjZ9mexi77iqQFXZbJWa97BQDL5P/ukMFj/EEbbegLRqMb29f
	 C6VWDnmXWT6NrLbhUeHY5j8rAUztQQcNS/npn/N9zOGExLoIyEULcQG2IQ2LZGWzYM
	 GXNMk5vT/d8HQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D123259410;
	Sat,  2 Jan 2027 03:19:56 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 21:19:57 -0600
Subject: [PATCH v2 3/3] media: venus: venc: use static capture buffer mode
 on HFI 1xx/3xx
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
Message-Id: <20270101-venus-hfi3xx-v2-3-1e6b1c03d339@gmail.com>
References: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.varbanov@linaro.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798859994; l=4240;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=UEriZmRZAv4L6RwMP8BeoO8VuyRD8wHBdBiomvDSgo0=;
 b=073hJoMOurtQQ+anPEIbcYzFIx8PsyczyUn5oSe5sfXaJvpg4wrd9NlMbuheifuriGGiqoh/s
 oBMPmZRT1i4A10sZw2SYJVJzaPMAJUwmC+NIcFl0Ob0LX0XoVNalP9X
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

HFI 1xx/3xx encoder firmware does not implement
HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE and operates in static output
buffer mode even when SYS_INIT capabilities advertise dynamic mode.

Return false from is_dynamic_bufmode() for encoder sessions on
IS_V1() || IS_V3(), and match static firmware buffer-lifetime rules:
- Restrict dst_vq->io_modes to VB2_MMAP on IS_V1() || IS_V3() so
  userspace cannot swap DMABUF/USERPTR DMA backing mid-stream while
  firmware holds registered addresses.
- Disable VIDIOC_CREATE_BUFS via v4l2_disable_ioctl() in venc_probe()
  on IS_V1() || IS_V3() so both v4l2-compliance and userspace buffer
  pools (e.g. GStreamer v4l2bufferpool) correctly detect that dynamic
  buffer creation is unsupported without breaking count == 0 probes or
  hitting mid-stream -EBUSY failures.
- Query HFI_BUFFER_OUTPUT buffer requirements dynamically via
  venc_cap_num_buffers() instead of hardcoding a minimum buffer count.

Fixes: f03835204f70 ("media: venus: helpers: rename a helper function and use buffer mode from caps")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/helpers.c |  9 +++++++++
 drivers/media/platform/qcom/venus/venc.c    | 26 +++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 29eae5673d91..aa064c072f1a 100644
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
index 01e3e5ecee9d..d901415ea515 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1078,6 +1078,20 @@ static int venc_out_num_buffers(struct venus_inst *inst, unsigned int *num)
 	return 0;
 }
 
+static int venc_cap_num_buffers(struct venus_inst *inst, unsigned int *num)
+{
+	struct hfi_buffer_requirements bufreq;
+	int ret;
+
+	ret = venus_helper_get_bufreq(inst, HFI_BUFFER_OUTPUT, &bufreq);
+	if (ret)
+		return ret;
+
+	*num = bufreq.count_actual;
+
+	return 0;
+}
+
 static int venc_queue_setup(struct vb2_queue *q,
 			    unsigned int *num_buffers, unsigned int *num_planes,
 			    unsigned int sizes[], struct device *alloc_devs[])
@@ -1150,6 +1164,12 @@ static int venc_queue_setup(struct vb2_queue *q,
 		inst->input_buf_size = sizes[0];
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
+		if (IS_V1(core) || IS_V3(core)) {
+			ret = venc_cap_num_buffers(inst, &num);
+			if (ret)
+				break;
+			min = max(min, num);
+		}
 		*num_planes = inst->fmt_cap->num_planes;
 		*num_buffers = max(*num_buffers, min);
 		inst->num_output_bufs = *num_buffers;
@@ -1450,7 +1470,8 @@ static int m2m_queue_init(void *priv, struct vb2_queue *src_vq,
 		return ret;
 
 	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
-	dst_vq->io_modes = VB2_MMAP | VB2_USERPTR | VB2_DMABUF;
+	dst_vq->io_modes = (IS_V1(inst->core) || IS_V3(inst->core)) ?
+			   VB2_MMAP : (VB2_MMAP | VB2_USERPTR | VB2_DMABUF);
 	dst_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
 	dst_vq->ops = &venc_vb2_ops;
 	dst_vq->mem_ops = &vb2_dma_contig_memops;
@@ -1603,6 +1624,9 @@ static int venc_probe(struct platform_device *pdev)
 	vdev->v4l2_dev = &core->v4l2_dev;
 	vdev->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE | V4L2_CAP_STREAMING;
 
+	if (IS_V1(core) || IS_V3(core))
+		v4l2_disable_ioctl(vdev, VIDIOC_CREATE_BUFS);
+
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret)
 		goto err_vdev_release;

-- 
2.53.0


