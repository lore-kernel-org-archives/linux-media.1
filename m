Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798859997;
	b=thMTFcagV0UZfEeWv8vy3cS48H53BzihHSvblBmG/GjkWXqN68JhY09zL6QBm2892cM/
	 0LifdtsygqF56nk2KE1hlM0Yc0OGIffuyebPvR/LR8wfh/XhUttBXS+jx43hgumWauZW0
	 p0eX+CNIQqBCeevyd+y0OIU5bcmLKiaNDkT7tqLiOm/Ww2N1tuqRPT3m5kTAIa0s7/jt3
	 AFozcx29dDO0/Qnp6MXtSD28PP0v9Bq/M/E4Xzku3d87zlD7/8/cIFFGM7mgSfvtculAQ
	 NgyHgdpHrKJ6QR9NnsoxOakfpy2N+Sdlnz0jSff/mQtN96mVtGMKR1RShPjRDbPrLGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859997;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	b=LUpwwz5Bry7MbMqcuw+3KTr6+z0mlP3EMEnyCbigLEsWK3rhbxnSaHUDN957Rh3Zt1/s
	 ohYm4lzZXdnVwDpPZkm86ZZi9Eck33p9SameO0rUZTkrdzYJTLdgdFstWlZyorKBQu57D
	 PX+5HymEV/f7frSZwfd3TqPxueBcfIZU7Z/ufX3EheBlFzj8jFoM6mvCC86Sf8m56TpEo
	 M6ar4UK0jUss/yZX9l9xUevovPfzGzqLUruBLlcOz/s9vQulzt4TFZx3x1j3aDBPy9I1A
	 JrtuKO0pWL3ofHnG9n39kuhZZCDSt0CMBAVoe6BOfjJGjg5+4K0+5o/kvlawUfl0nPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb8CopXR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A91606A68B;
	Sat,  2 Jan 2027 03:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb8CopXR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798859997;
	b=mseUOhUt9P+6ZyH6kOjYlT6jhuyzp9bOEXM+6DNu8lQniMVg1N+i5b06uoC1SKofIBSq
	 hXbNHEXMNAjoX5FovMzWTMWX5d3f8fbT72LPT2lrFEqS39f6p4UJXpEhqGp2LW9fHgmxQ
	 PxPhhs9aK/G+WmCTc393d2YMBrbFQ84EZ1ra+MIQTpIjgUZEvvGzm72bZRTm+aauDF/qP
	 v4DvlSYRtsKHfOoeElWRnyjep10N6t+kmJP3b3XZLud8F72QJnIMa8mr+9KOwddMPNjmv
	 o+m0/itjWzbBLBl3Vpax5Gc1zR0IukWVKxnvhYxsLWmJQRg2QTXgdyT2QemV6JLA1xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798859997;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	b=VLfI2CEO4PQRt3FCs/6HwLgKZ17wco2obCIXgOqr3CZokE3TQg3yOM7Ezuui/Rq7295t
	 ESLED8LKF+l50nzc1QqRxdQbKmF2cQSxqm2QmzBS3R/WocACCbZwIFe6A8G/dKqKy1quJ
	 +fa8xaIIMlvOZhkp1WhO3t/lyksrDqlM89z1qfDmV4wkxot08QyhFXhBXJE+6It5fDe1V
	 +WnROqiGVWnG5VBpYvxTVTyXmTIHufFJd0/BhuJJ0EAKbGBOyAhegj4C1HhtS9MkVSU8S
	 9Rw5LRdWCsybOWnlMSUozRbaPZdz8QByYHbHLuOlK10HeQeUtIVavJTUot+z4/c7/LQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FD2E1F000C4;
	Sat,  2 Jan 2027 03:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798859997;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lb8CopXRm4TucJortGCdY1xZ41PO65PhRpPnbB07u0pQMU5daFL+dQQCsbbsF+aRv
	 KHOFDG2zW6sGyaSnkkJdWsf+4BkMS4PgYUnMgp+wNsSmZFG+wPGLgpfbmxuPQ0ss0F
	 jZtf5OSdPmN3jDawQ/zUjblsJGZqNUf3YCFHLu3DTsF8hGiHx8aXrXmEtAo27M7TqP
	 S2coqJEbFckF446pR2GThY0Vqpe21x+QCxu73e8M9bIiHtWM6wwwio0w23yD8Cilez
	 GWdap7iYvZ1romwqowQ1SSJduGPQ1zcg6eoW4W5abruCg2cKillEPcxFNg1A68m7lQ
	 J6/03hMQr21Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9505C5940D;
	Sat,  2 Jan 2027 03:19:56 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 21:19:56 -0600
Subject: [PATCH v2 2/3] media: venus: venc: avoid double-submitting buffers
 in m2m device_run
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
Message-Id: <20270101-venus-hfi3xx-v2-2-1e6b1c03d339@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798859994; l=4277;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=mBX6BsdR+4gjZQNwend4A6g2yAExjy0idROcBsTni5U=;
 b=dPRGC44mpz9vip1fwCy0lKNMis9n3mRcPFMsmRO/Rh3D5BwE8ViJwicMpyx3FrhuusWaTBUwo
 4697J409UdNB9T+5I3lJKdax1pLPnfmkfYVF/YGtrxyeKU14MaUM35x
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

venus_helper_m2m_device_run() re-submits buffers that were already
queued to firmware by venus_helper_vb2_buf_queue(), triggering a
firmware assertion in VBUF_ReleaseByPtrEx (vbuffer.c:1219) on Venus 4.4
(SDM630).

Switch venc_m2m_ops.device_run to a local no-op venc_m2m_device_run()
(matching vdec.c), submit initial queued capture and output buffers once
in venc_start_streaming(), and drop the now-unused
venus_helper_m2m_device_run() helper.

Set inst->enc_state = VENUS_ENC_STATE_ENCODING before submitting initial
buffers so venc_buf_done() cannot clobber a restarted session back to
VENUS_ENC_STATE_STOPPED. On initial submission failure, signal
venus_helper_vb2_queue_error() and return 0 so vb2_start_streaming()
does not see a non-empty done_list and stop_streaming() performs full
HFI and internal-buffer teardown.

Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
VIDEO.VE.4.4-00060).

Fixes: aaaa93eda64b ("[media] media: venus: venc: add video encoder files")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/helpers.c | 25 -------------------------
 drivers/media/platform/qcom/venus/helpers.h |  1 -
 drivers/media/platform/qcom/venus/venc.c    | 20 +++++++++++++++++++-
 3 files changed, 19 insertions(+), 27 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 59eee3dd9e06..29eae5673d91 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -1668,31 +1668,6 @@ int venus_helper_vb2_start_streaming(struct venus_inst *inst)
 }
 EXPORT_SYMBOL_GPL(venus_helper_vb2_start_streaming);
 
-void venus_helper_m2m_device_run(void *priv)
-{
-	struct venus_inst *inst = priv;
-	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
-	struct v4l2_m2m_buffer *buf, *n;
-	int ret;
-
-	mutex_lock(&inst->lock);
-
-	v4l2_m2m_for_each_dst_buf_safe(m2m_ctx, buf, n) {
-		ret = session_process_buf(inst, &buf->vb);
-		if (ret)
-			return_buf_error(inst, &buf->vb);
-	}
-
-	v4l2_m2m_for_each_src_buf_safe(m2m_ctx, buf, n) {
-		ret = session_process_buf(inst, &buf->vb);
-		if (ret)
-			return_buf_error(inst, &buf->vb);
-	}
-
-	mutex_unlock(&inst->lock);
-}
-EXPORT_SYMBOL_GPL(venus_helper_m2m_device_run);
-
 void venus_helper_m2m_job_abort(void *priv)
 {
 	struct venus_inst *inst = priv;
diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
index 358e4f39c9c0..a3fb23b0b1b4 100644
--- a/drivers/media/platform/qcom/venus/helpers.h
+++ b/drivers/media/platform/qcom/venus/helpers.h
@@ -25,7 +25,6 @@ void venus_helper_vb2_buf_queue(struct vb2_buffer *vb);
 void venus_helper_vb2_stop_streaming(struct vb2_queue *q);
 int venus_helper_vb2_start_streaming(struct venus_inst *inst);
 void venus_helper_vb2_queue_error(struct venus_inst *inst);
-void venus_helper_m2m_device_run(void *priv);
 void venus_helper_m2m_job_abort(void *priv);
 int venus_helper_get_bufreq(struct venus_inst *inst, u32 type,
 			    struct hfi_buffer_requirements *req);
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 79acf7c1ec9a..01e3e5ecee9d 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1298,6 +1298,20 @@ static int venc_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	inst->enc_state = VENUS_ENC_STATE_ENCODING;
 
+	ret = venus_helper_process_initial_cap_bufs(inst);
+	if (ret) {
+		venus_helper_vb2_queue_error(inst);
+		mutex_unlock(&inst->lock);
+		return 0;
+	}
+
+	ret = venus_helper_process_initial_out_bufs(inst);
+	if (ret) {
+		venus_helper_vb2_queue_error(inst);
+		mutex_unlock(&inst->lock);
+		return 0;
+	}
+
 	mutex_unlock(&inst->lock);
 
 	return 0;
@@ -1403,8 +1417,12 @@ static const struct hfi_inst_ops venc_hfi_ops = {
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


