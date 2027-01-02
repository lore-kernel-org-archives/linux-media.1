Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798866397;
	b=vIC4VDuhBziLXx3E0/8Cz2TMZxkZYkc+19DiSLiPMIGEmxkqnoN4N9WqX5BrNYYI7AY+
	 0MxXXcwDOS43IHxSErQF8/sUZw4w2/1/y22G1ZHMR37dy53jw5e6VnslCXW+neqLmwMtL
	 XGZ77BDtV7XkKC7tvQtK5y51b9sM4nN8Bd4p8krcjEZKfhpSm79FAAcDz1TN29sSVySEk
	 WpYhQmbk4X5K6TirExt7AAPe4Lztqnb/NeA8XW0I9tzSu6GCmkBZFEhhF5JOI7kClYSsT
	 sB1y9cNx7n6eePWHksuLFASFITUopsWpQvhZ5AWH3bLKjjszfuln93jEz0F1/qAyk4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866397;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rck2sBKZc29zF2uHK0R9qVug+DWXSrLeJ+q5KD3swGw=;
	b=nTE8sZhH7dpjjn7erWqkDkXWb1GPZhXxE+cqGBra2UTkrj3ifejLoqVVoJp/jg+J/YOp
	 0dQK3d/ePDr7H/Vds2yG0CtTIz/Fko8Hb2XANUiYX8UCuQTPZ02V08bbc6c7+qPNQYiRv
	 XCFt9r1BXIrQ1RnFN/p1uC9sPkE47LVf0XfWgY84a3XfNirdxA5s0NZOGZMhlN3e4eiJ1
	 6CpCzuUIWI+WZjoQVyz0s0USBD7xkwntSUgaFNIEHXR1XPcGWumDtHkQlZUp12699mAF6
	 5yPqzHHR26BMp9n25044m8OCxImY2A1QOVARvTO3m/aIz2LvejNTaMEBeTxlIUWXMuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBw4hLhJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38123606A69F;
	Sat,  2 Jan 2027 05:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBw4hLhJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798866396;
	b=oeTFu+p1NS533ON6UeaXdCJpEF/Ks5RgbdFFVQwjSTXzQGfzDqYnJFEB76INHcUo1IsX
	 WqIcBGcBgtOGaLnQQrmqVaKZhgYumpmrUXv36DH89en33Bobmp7RU7zyGVgqf+CHwayZh
	 ew5dzd9JDhvAOxVMnSPnGsQ9KFwRh9cfOnYAMzIJO5iDEj5FCtc2jWvwT32u0NjgfgjKT
	 fVAZBgniWSHYadmsQHdm/HRVeD5oJ7a6CYVz+HgsKOtEaYKeE6Dvm2M4gue4CvnyAKGsk
	 9jcfzjnjZnTs8oMRkl76OIfc2hbiKo8MfVr3fYXRS6DlAiT6CyDdSQL4Uj24rOAbJLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798866396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rck2sBKZc29zF2uHK0R9qVug+DWXSrLeJ+q5KD3swGw=;
	b=zFiseYwwzC+epg6Xq7Z1k6ynNGizaLqu52qPrG1AsYKAioZwe4VVyCf1TTg6lkK5WK1s
	 ff5SzhPyem1dq1uunUWsNA8qzleEyiPMbDIWSz/0Gtfzouf1DJoM6rqgv9OGwQNpiokiR
	 pVXzVeiyKP273PtFNM6DCbJ1Ye7dSpQYQdkqppmjNRGFB4eQFF16Hr7DIti4xQhY5G2tD
	 GjxRIrtWcZmlETTUPOg2BaWOzfnbmEJqtAEIS0ll/kaRIOoRmb/YgriGex4sMQZ4BWxD9
	 96nn+dVCmMzEItFptG7TXSpq6WLj85vzK0cSQx6d4YRhWLWPt5vhlEy4pMvVBIm8Q4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F8261F000C4;
	Sat,  2 Jan 2027 05:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798866396;
	bh=Rck2sBKZc29zF2uHK0R9qVug+DWXSrLeJ+q5KD3swGw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FBw4hLhJIT4OoANbrrre9EoLKG3PQDdCiX2vJ+ytlQfg4RLEI+GiSHtBFZj5MOGjS
	 J6QY8Hl32rco/mU8wOGGf8WnKcNkgT4mij3cGQ5SqMmQAsGo/zjVhUpQrFyEOBSfZb
	 Jd7ZMCtNliYus+iZu4IoqCZPya8SJDBvJ+vUzO/JD9qT09Fif3167Kusr6k7anQKWe
	 IpNMB23mM5/GBkduOotK/OUcHunxbIBPWtz/HPsfEbGYnkOG0WzN6KI9zlFiYWAExt
	 l4rgp9MFdMrSA0fpvfRBhMJotnd7oX0YHK2T8agyM9gFDNpwgh0Ho6owIG6c7VlLEa
	 URp6uVonUnVhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF69759488;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 23:06:37 -0600
Subject: [PATCH v4 4/4] media: venus: venc: use static capture buffer mode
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
Message-Id: <20270101-venus-hfi3xx-v4-4-b5321827f598@gmail.com>
References: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798866394; l=5570;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=g1vD+tabUzeq4Gz/rV6anLA4D/2YeC0D4vpdvODZ/5A=;
 b=ivWtOxa4t+PJqIRZONrQuKDGSlHyMrF3SAtwu9jSkiboZjhFYUfbqJs48wcFp9ZMoPPIkzjLu
 8SaOnMV7s1YBZ7FDeCYaM+d6LbaQahNuzWF5285e64RWfJHaTIsaZmr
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
 drivers/media/platform/qcom/venus/helpers.c |  9 +++++
 drivers/media/platform/qcom/venus/venc.c    | 51 ++++++++++++++++++++++++-----
 2 files changed, 52 insertions(+), 8 deletions(-)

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
index 2262559c1d64..3ec43256a2cf 100644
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
@@ -1164,10 +1182,23 @@ static int venc_queue_setup(struct vb2_queue *q,
 		break;
 	}
 
-	return ret;
+	if (ret && !inst->buf_count) {
+		mutex_lock(&inst->lock);
+		if (hfi_session_deinit(inst)) {
+			hfi_session_abort(inst);
+			inst->state = INST_UNINIT;
+		}
+		inst->session_error = 0;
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
@@ -1457,7 +1488,8 @@ static int m2m_queue_init(void *priv, struct vb2_queue *src_vq,
 		return ret;
 
 	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
-	dst_vq->io_modes = VB2_MMAP | VB2_USERPTR | VB2_DMABUF;
+	dst_vq->io_modes = (IS_V1(inst->core) || IS_V3(inst->core)) ?
+			   VB2_MMAP : (VB2_MMAP | VB2_USERPTR | VB2_DMABUF);
 	dst_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
 	dst_vq->ops = &venc_vb2_ops;
 	dst_vq->mem_ops = &vb2_dma_contig_memops;
@@ -1610,6 +1642,9 @@ static int venc_probe(struct platform_device *pdev)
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


