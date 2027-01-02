Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864036;
	b=WmOGnD9sHYfSeZpKLF05RU3szcgquqjk73fKeGFhTlHS7rlYYwQeY16chu+eQEsiMdqC
	 F8EZcweCpIw4NRjmygOiEhc5MfSP8jFCTFbNYB42+A7VVxXLxtMe0bgrazYYQCcXXDRJq
	 g1kRatQs0OChYyVVSgSk3AjviDBkh36kVjEbcn2Vxu4bsQ9zZboNXEeYf+gmkmoyqHn52
	 mMfWVQ6LoENzGe3dMuu7e+iR5WJ1m41PSeBPZGMXqwezs/gfABmIZPnUHp62jwoUq8pYg
	 dpWkwZEpufrlpYFY3Bl1RpRBflZUzGBlcuD6H7d6NXcOY/NKzVciINvdfMRBGL+Bk+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864036;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JP2gyYgskgsoLYcWQUxk6lsg1Gt6QVpNCpRJ6+Dgn84=;
	b=fNOuhiuYYBi164MlcuY6FIanspxSejBz1RnsiOxUSHFjkPnT4WXphDzp7XxegSjxjx0P
	 LmdTglEwtpu09pzRoAsUcAhCJivtXi0Gs3FPlni09SdNEMZCjmq1yL9ofz7VdSUgnAN2f
	 JVZpL1CZ92JkaxfGb3j7TwSaai2f1jRKhgj35WgDxLnnlD9sMxuReZeAxlQ56UF7EL50S
	 +5M1YHGYAreghEOKyBxeLaO1iJTVlWAhJgfCINN0IbckC1Q7PjNuZDPaXzU8RqT9drezQ
	 U/N7OkNXAO3JBtezuJ+OYMk+9ehnl3T1jEudksHG3ktrMs6Gg24SCxMLkgdRl+yd6Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcBEQufx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19BE606A699;
	Sat,  2 Jan 2027 04:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcBEQufx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864035;
	b=p/8yicyAjPIuWuzU1H3czkhPd/3Imapg24NaS5zgwqQ2ESD+ZJCE2PS2XKvCJp9dfGBD
	 713mYLzn2K9YgsVnr3E4TAg2RvAmTRIvJC9WXb0gvXT4LVhDcalTkvF7IUn5IxOxT2cGM
	 dYojnyuuxJkvc4aYZ83GPKbARjG5CWhqln4Kg2eDJUqt9DJGpQs3xoPHXO9l6WOPoalaT
	 QLmX8vopTWgfv4ysok47Au21fxwh6wPhmxw92MvYCXyxvDSg/8l6vR3ZT3l9UE5A9qwmq
	 aYcJ/iOOrkD6xpGwHrSYKdDx0TTWvRZEVXpNod+rm47S0OKLoorLmRPrLn0PU6d4V0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864035;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JP2gyYgskgsoLYcWQUxk6lsg1Gt6QVpNCpRJ6+Dgn84=;
	b=teg1DSy2tj2cqJKI/cdupqnGt61XPzHQQU6N9NZHy+TOBfeyvHXkxsmztpvPpRtRemD5
	 8JcSs2A+qnflfKi3RvNXEe4uG/TkX0ZkjE1GEJJaYNdMEcPpy8Xp3LDzBFGhsIIxRR+1U
	 3bySWkhoO+w9vVOuGn7puPWniuLzuCLL8yRwbZ9uOsz+wSk1jNDdCULsqUyc7KboyPepA
	 MYvQwxsb5TIO35hURrsJTa22T0lgioh+OsFdTrEPpegIgmsDpwk7JfxMmndKOD5dGLA05
	 YbpwnLJob/GAgv/T3dEccYd9dMhU+bv+vJRz6PmPJiSRlayatR1lSUlb8xdO51RMDcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36DAC1F000D3;
	Sat,  2 Jan 2027 04:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864035;
	bh=JP2gyYgskgsoLYcWQUxk6lsg1Gt6QVpNCpRJ6+Dgn84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DcBEQufxV0T++BnWYK0RoRPzM6P+m04fJTQgMVkhs4tyAc8CsdYPjyn0NAlmYjbUb
	 pufJS/nlz2xl6s5Dh8wSSP9L/rrG1wGU9+o85DWkmOux3QhyENqAEDLlmfB+k5K/ni
	 W3yLLyD7H+Qlk0at1EJS1NNkt4g2CaHWqU8k+TaElA2awk4GLCIsKYhNtRpQo9g1FO
	 1Ze9f70Th/GwAwhLneCatFm1ARoJQR0bUnsjknC25nX5gqVULGYoATZzkB9PBRWcEO
	 HGJz7kRarLx1Nqw/ZCLu/sBPzsOLwkhEwn5/nc3H1DdMwRV5gsUmDU+tFZdIjRZP98
	 og6/MXM0GXK/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1EDF5943D;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:27:16 -0600
Subject: [PATCH v3 4/4] media: venus: venc: use static capture buffer mode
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
Message-Id: <20270101-venus-hfi3xx-v3-4-723af9df0770@gmail.com>
References: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864032; l=5525;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=Via4OiqmRJbFRzxyQLXTK5sqQqqgMliMqNMO6cBYOWI=;
 b=GARMXsrHKN8qq6HRSSTx4JRAKDeZkeY1Yqh4LDeYSkx+yCqpVIylE9Y/0OpaCFvEeVtJ8Zo0K
 H3JInErDiObBf6OB7Ja1K+fRJjBnVXhtwIB7pMTYHuUucberuBv6qEY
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
  venc_cap_num_buffers() using max(count_actual, count_min) to match
  venc_verify_conf(), instead of hardcoding a minimum buffer count.
- Keep runtime PM active across the buffer-requirement HFI queries in
  venc_queue_setup() and deinit (or abort) the HFI session on error if
  no buffers are allocated yet so a firmware session slot is not leaked.

Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
VIDEO.VE.4.4-00060).

Fixes: f03835204f70 ("media: venus: helpers: rename a helper function and use buffer mode from caps")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/helpers.c |  9 ++++++
 drivers/media/platform/qcom/venus/venc.c    | 48 ++++++++++++++++++++++++-----
 2 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 9245fdddda7a..3d5ee8673437 100644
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
index a80a89c86ba8..520c7aca48a4 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1078,6 +1078,22 @@ static int venc_out_num_buffers(struct venus_inst *inst, unsigned int *num)
 	return 0;
 }
 
+static int venc_cap_num_buffers(struct venus_inst *inst, unsigned int *num)
+{
+	enum hfi_version ver = inst->core->res->hfi_version;
+	struct hfi_buffer_requirements bufreq;
+	int ret;
+
+	ret = venus_helper_get_bufreq(inst, HFI_BUFFER_OUTPUT, &bufreq);
+	if (ret)
+		return ret;
+
+	*num = max_t(u32, bufreq.count_actual,
+		     hfi_bufreq_get_count_min(&bufreq, ver));
+
+	return 0;
+}
+
 static int venc_queue_setup(struct vb2_queue *q,
 			    unsigned int *num_buffers, unsigned int *num_planes,
 			    unsigned int sizes[], struct device *alloc_devs[])
@@ -1128,10 +1144,6 @@ static int venc_queue_setup(struct vb2_queue *q,
 	if (ret)
 		goto put_power;
 
-	ret = venc_pm_put(inst, false);
-	if (ret)
-		return ret;
-
 	switch (q->type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
 		*num_planes = inst->fmt_out->num_planes;
@@ -1150,6 +1162,12 @@ static int venc_queue_setup(struct vb2_queue *q,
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
@@ -1164,10 +1182,20 @@ static int venc_queue_setup(struct vb2_queue *q,
 		break;
 	}
 
-	return ret;
+	if (ret && !inst->buf_count) {
+		mutex_lock(&inst->lock);
+		if (hfi_session_deinit(inst) || inst->session_error)
+			hfi_session_abort(inst);
+		mutex_unlock(&inst->lock);
+	}
+
 put_power:
-	venc_pm_put(inst, false);
-	return ret;
+	if (ret) {
+		venc_pm_put(inst, false);
+		return ret;
+	}
+
+	return venc_pm_put(inst, false);
 }
 
 static int venc_buf_init(struct vb2_buffer *vb)
@@ -1454,7 +1482,8 @@ static int m2m_queue_init(void *priv, struct vb2_queue *src_vq,
 		return ret;
 
 	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
-	dst_vq->io_modes = VB2_MMAP | VB2_USERPTR | VB2_DMABUF;
+	dst_vq->io_modes = (IS_V1(inst->core) || IS_V3(inst->core)) ?
+			   VB2_MMAP : (VB2_MMAP | VB2_USERPTR | VB2_DMABUF);
 	dst_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
 	dst_vq->ops = &venc_vb2_ops;
 	dst_vq->mem_ops = &vb2_dma_contig_memops;
@@ -1607,6 +1636,9 @@ static int venc_probe(struct platform_device *pdev)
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


