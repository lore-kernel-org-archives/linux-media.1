Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798866396;
	b=46a/Ndn3+NsyOWlZtHRVpU+3MvaFk4g1QYD495PTom8Ji0BQRfE/mB+O3yC6FvOvmeGQ
	 6CcC/cJt3Wq8An0+tCsVJ8kxNB1QkohiSEyfmCyMrS8JC2PLXL0XmT4Nc5gpzJvevM/Jt
	 NKP1KFZYnFrodUkUz3z6ic0yotyLnK8t178rAcvJjJp3k9xvy6dDVRYdIXvSKcIcANBiB
	 +h8x0bqUCPaVRdrsGACLnRitI+3NjYm6u4RBTISL8duZkZH63lfL4t7MWKqXqlBXtzRJf
	 ZcpfzoJrIlStt47LYz5VjqCpmlYUwwLDSa35uoTHO0BAt+8OZ2rNtAKUJXLMc5PuFqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	b=Nxih2uhfAdlWZK5OI5vk8mbU17Js605otAb3J1JC0mILzxI+JMllZKsifn1gQGI/rkzF
	 a3xWRuMsXwxL8ieh7o0n4Zpc6+FWKjw8zb8+pHu2dvrcg9DfPe54R+0nbz0GtWEh3Nxx1
	 4X31SJmSLB3zqT78GzHSkUHdPCXvR1U1bcpHsYunHJm/MFQElAZ++cKoOgKGE2ZfAU7yH
	 Z9NWu/t7X0ZS9jfV4Hethbp4bWqe9zCdmKQognhhWW5Tsoh+5foidxFHzYkRYKqvc2NIP
	 5qNmkx9VeK/CEHmDRVMogAXU13+w9g25nGKQjVjQuz4A1U/qNFTZ+9hYsJWhod/qtOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OG8w57Yo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B550606A688;
	Sat,  2 Jan 2027 05:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OG8w57Yo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798866396;
	b=QRAfrOY9R3zlbdPsWf4/Ah6a2HOxZxUOOwXTru5pwABWK/sQ80jzUQhjpDqFjHzulzRz
	 fFED7DTGftFcMoiHWbfuiIOi8tM9mWifcv8KiyhYllHjDf2IgesisYTkJ421eN7vLBNIi
	 1SbIv0iO/Q9BMl9vNb27r1Bz86/rIjVxNAO3rxqDf/mE9SXTh8XFSeYDFepPK48QyscL5
	 JooUOX8IAGe9FkC1jxwgqOB/uda0MBE24Fyh2aQBaOjQbbbwTysza0h52LqcVm1D45ROw
	 AnQswLPQPBchc6g0xhpT0iSk6Q7Fq7WKgtWoAkgRzebkuBhE1OWolXF0TU0QnsQD6cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798866396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	b=wF1gHLOzjV9ihN7puXqBnrBNoBE6AHedVa2wMeUl8jHqYHQ4IlkA7qHbKFYkHd3gmLir
	 q7492pffypOUOquPrD11LEAcMEFwg3c7AjgUSuYY9BBnUEGBD8d0OkQpw/6NBFtLe8iuh
	 yFJalGdrtf7r5shxXqtik68UjiKmwGX+XN8B/CmAWsRu1HAeTsTv9gskgkaf0etJK0nTW
	 olre/jRcqvfFgUiC2tUsqUZ4ATEqmXVdjVhbfKCcbIymc4b4zvIo6lSMzc1mZ/6kJ8+su
	 bJ/WZ/BZsrHIpqEL/ED9hac38oTcics1hgX5ege99HxBSxdYvIhfUpSJlcWJi0HbH4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C52771F000D0;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798866396;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OG8w57Yor+Ni0YXb9whWkVKe2Gytr51UAhwOfLcYkJxhoqRSEsZn/HMYkZjrVwLho
	 uwPpL8ZN+9FDzxTfNOIoKbp9A0bGxNkVWE4fk8Xo0B1tQjtmgL1nSDF6gSy49VJ2s0
	 hfdb2lRK9G51esapF9T1IdKyurOe3uBu7BOwwhMUqCXC3WOWEitp+I+sYULeIZ/4u3
	 EaJkNkR0jcRm74kz+WNpgfOOdGviCBniHQuE2LTsKejv3zpl5W7qdj9gM5R7by9V0G
	 HkCJ24U881c7n5UnAUdKhtjvZZiW/w0acUO1XnwbgsM/vNiLcERQ5dF2nPhbLMXidM
	 PMo0A1/1ZBQIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CF8659480;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 23:06:35 -0600
Subject: [PATCH v4 2/4] media: venus: venc: avoid double-submitting buffers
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
Message-Id: <20270101-venus-hfi3xx-v4-2-b5321827f598@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798866394; l=4277;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=mBX6BsdR+4gjZQNwend4A6g2yAExjy0idROcBsTni5U=;
 b=F8HpyyAiwxcD/kfozhtJxmKtgS/h6dxbj86R3wRGurAMaxfRa8rGtTX3SvqhwBUltFz/aJslP
 bmAvYjZgUMJBanBmbClEYiyYxgk9tTWI2RQSbIgivSt5xh8eE6NbeIV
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


