Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864035;
	b=K+6LCx4AkIbb54vDWeC6Qx6zJzVSxyQUv2XQmjotj04GTA6+z9M7IY5GystQrYSSifK0
	 NE3PxL27gXkcfK2+jsoaS77OqTH3XlKPgZ6p15d3zzzbeaVOYkMaahR6nNIFTTZm2iR59
	 H5eog6KXRvRUVx3JCWQkvnaNz0DWM2Zz371ERWiGS1eW4nJkrAhcuhtVs+1iGWk+NnBE8
	 DfSScJzaJHl69nrjk3uaz77KMP7y5wKj3iq7TxWj5iBXhdQ4+ZjpXTX2ZCwuli/JEwfha
	 Scj4PJJBGcFimMqJHd/rssR6klB753/zPkLPUc6HwSxIUPXqgOY27/nJcSgjna/6VYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864035;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	b=RcwFyfS5gr0Mug4O0mRpBAvCjHyJKih3fLJSLTrJuTURyzFXwUKn5BnBggj6v6rcyw8n
	 Fsd67smLa8CGWUv80D/KUHj5lOOjZNMEEbvJFLEwckHnlnpAR7AD5OU3skh8GF2o2NJLA
	 3YqMhmCaUpGMBnf+61rMFBITolGZvJTvcq8ToLrcmm5CtvaXRMaYXx6KJfiVDHVTUJ6Fy
	 ycmR1Qk5F1q7BtZG94u2GxIJsXks7g62+A7lUQ9lZNWHrM23mAMgg6HPfq+Iq9Ix0ijIJ
	 MHoccuc0AyUjyOf55lr+kl7kfEBslUC6OtWusp8wOIW8AlduxJpQHJvhh9PVJbnPzKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsXYqQfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8234A606A68A;
	Sat,  2 Jan 2027 04:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsXYqQfz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864035;
	b=ZGeZuKKq/M+Vkcyqn/V3vWKOWP9gQS6O2hSGHgHA4XvGfaUSFyRH2L9fPidkhsi8CdVA
	 o18U7T/AXz2nPlysYPsbfkNBL6J83qIEc/pMIKxc3BaS6uUcFZ2yf+gvEBbn/UJp+iwfY
	 wP9oqrPYxqamNzDu19ydq0od2BQWDw/L10qGsfw6VdRfXNor7BtDxr+Zzqsay9YwScglV
	 c1WuRoRM7aTABYCZdMVak4XRCzSpnA84NXgRrRhPj/BNe6DvGEaWQEBZuB+liiX6tk1zH
	 AMVxKDkXEGICOpOe+m26WvMLRBlAVYOacjS9pL1jfefaZg0Eha8YTTBq0BblHNlsuaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864035;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	b=ouoxugb6hx3dd/vrzcW8MMe9tavWmFP1jKkC33qfaSWCfO4kGnZZdMi40YB0Rz2PPg1g
	 BbloKumrTD+WerdoDvKxDTYi/PuwUFa8XbBCFFrjIVcAumNIT0+QtMCjY0ZzhHyDt4M0M
	 r6r+2ijBl1jlLUoVSMQeqzlFkIgOVBQXXSCivi15XoOhzkB2aSYPNoMQelFDMBGBScMPi
	 B7m51Ib1Y4KE8701yedmCOB3kLEYC91fp19nZqr9+OsdF5r6PwLa45gZ331VDiEbV9/NZ
	 UzOFgdw5T0bOU+WZC5VRJ4AZgdFtVFhKUyJQWTN3TaXGV+k44Ku8MTIj+rIOwWVtb+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DE101F000D1;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864035;
	bh=S2SrirCzRvUQm2OJ1iKmv62GHm+KjPjrlvNPqNEV0B0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dsXYqQfzqhzjG6hHA8hymPFam5Nzaky96/W8iPyhkDIOAK619XgSIKjH77p9bq3IO
	 fw1GzUnCGLBJ0pb4NmfRJTIYAirllldfvTPIcgqj5TT7u93J1Tcc2b0OkvMFlk7o9h
	 gt6hbYP3DLtdiEF3+zgbhNsWbXou+MvFARYFEO8t1EUGa5wlhZg9xAh50bGi8ce18e
	 qJzSE8r5q6dzX/YgTpYyktd6Ccl5oX5bgOBlPsLgJA/S98G9DUP8lY10BOTp0UMgCP
	 PIbJIiRYvQjQV8TS68DCxqPTgWMBjBNxfy0VjzhKm42zzXY5cai0FV9d4zdxmjYXkC
	 VAdftS/boarBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26BDA59435;
	Sat,  2 Jan 2027 04:27:14 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:27:14 -0600
Subject: [PATCH v3 2/4] media: venus: venc: avoid double-submitting buffers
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
Message-Id: <20270101-venus-hfi3xx-v3-2-723af9df0770@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864032; l=4277;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=mBX6BsdR+4gjZQNwend4A6g2yAExjy0idROcBsTni5U=;
 b=/xnuSK1AsCfhe4+Qwx2A/+7DpiYz+LGcq0AZXwHGzoFRVhgLh8Q/Ge+RKdk2BkUTGFI+sgPL/
 +twSd5MZv7+CT0ze9bz+Hvu3TrQxyK+zvdBLOpOuYcawqKtCFHYPaLG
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


