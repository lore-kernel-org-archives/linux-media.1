Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825665;
	b=QvMn2N+pZ2vpeE9xLE5BeF5k4icKitwl63juDx8tMzsrTHWlmBlaiJQe45udExL3xGRO
	 E9DfP/Q0PLIpLkZJlzgxsxPLXCG9wAH3RAnsXy9mP0rHzfeCX3uQodwosjCzHdJLmiDm9
	 bmmyEYhmbuLnMfGFgdmxybwuIYVp0qlBE7N3XOpCbASQYHvqoP1lrQYWmDGS5ZahIRs0k
	 oaBAy3Ad+9mBcmvpF8Gg6qh1r6uS4cdOSF4/a8qiiLFZnMchyMiAh9IQF+1h7oDxAOQ0h
	 DyJtH3IkaXH9fUqK5MsT5LgZXgWRUj7FHJDxI+os1/Cn/InD8BJHbCQ0s9Gsm8dKNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
	b=RpYGIJihbXTcE7byUkNFubAlLre+ciiFZlKpy4fj9aM56ott7U4GzyAxXif0fAq84AEb
	 uFZpQ+sFWURQLKUTR5fQXINLZ+3afN2oq/phSVUj3F/lg7e3tCEJqe2OXmgAaosIUVoCD
	 jzUIt03XXNjVGxJmYsmmwIsjlJ7RF7bPWl25b4T3aK1EYiCu8X4SjeCB/SHVZRtIfugor
	 SWLqWEgrk4ZEWXy9PUdRpbGpOBvPzKFXEHZ00ili5i6o1T8b3/S4KaASkOv+VSgcLhxye
	 4IU0ZlF8C4Z9vkQBMTpT9ADept4uTyFG914oUtFT5OWa08aRfKPA0eXGU0mNPln0/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnniwpIS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873BE606A697
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873BE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnniwpIS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so79114185e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825664; x=1799430464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=ZnniwpIS5AEXZ3RrGdpGY/XM+xIIc8q26hhxnrDnmKL08xzEdPQHz146jVJWXDNmI0
         Lu1iOh4x+ibNiEWCQ6pcGSSvYQ6LweFjnmU1JIndjPBO3D65uvZ33Am7ZSmvicl/VnYs
         +VaOL489+QUP/slrhMoaTN2LA9XHicc5OB57jPASxOxteqMJphJs9OC4GyyT0XXcPTtM
         qPV9rVRgpB1II9Ry68iJkdjhEwZMJc2KgoUCDznUohvZSWwCrEhaqUIX8laTuRD7j30l
         7iyCJjWsJEmhdSj9I+rov5iqHH/rYyYi1Ok8tqbVLdWP8a8dxkg+SjTiLIz+6cw0fZxK
         HJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825664; x=1799430464;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERU0rXqvFzrGrmfDRA+7cLCwZ/73YDqhrSewkyWMWO4=;
        b=J4bYy54ETJbEQwbBQHF8moktTdjNZF/eOM/sxD70p7vxrcj9ZzngW+MfDr7wuh6wz/
         1t0tM5Lm57mR9dU42dnIK4vPU5/sPPom86Kgh+YC3iWTusxyDmM6xOK+3ubL8Tytu1uF
         w8mWnmKsrTMP67wtovgAXrFLWYT8mVacyehwtqMLIiNDYNlDiBYSQEu8ExV3kgOaV3RA
         kNR/2kF8DiCDFm6K9gcnX5BVqqH0nIb+fO9pBoSgvdYnkVb/H73exJ4CFe6tekTrHYLB
         +MG77bgDkYRuPetQb0c44WvdHaKL4MM0NJKPZNf4xc1J/LDh2K3K7BFlQOS2UUY47lFe
         LdQw==
X-Gm-Message-State: AB4q+uGLqM+j4Ruoi1mCbSTq4HANnxJPuZmvP2NFR0U7Zv7Z/sgXrFNh
	Jr7xuX+u9UzE9Q9F58vDrf6pUlog6oQbtWIc7ZQnynwd9J/ACxlXjr3c1GMwKKe8jAc=
X-Gm-Gg: AZFdTZfu61hGyZTa2FCRJKM5DAlCGxsGBOT/J4SuvRgXTQMSpnhe91aA8P+d9bj2AbF
	2mAQpPgHbI/D1WuF9xeWfvnzVoAM7aJhS4RqVsQmDKUTRp9TR/fuwbt1Mdkb4HvMv+RgW3zhgAs
	i9WryVtcR24+jpohVlyt5xWDEaR0CGTBuK6rXb+nGCNXy0J1yGHq7n7LN7p/KuMes7kEyt04kcv
	vh3BjCpBqOrw2byty2nExnJKHmBIm1MywyW2sCjdfl8XLlRtCpymdrqZoVnR0epz1gGNIgJyTmo
	btOWS+6IZI+AiZ7ADgeUShwP9GprSVz5xPHR9gHsQ/fkVk+ZspR62orTzWReCFt6IpC/Mjs+Tgs
	2JqH/+LwgqmryJbsJXlFje5FT9wNxtd/958meGv+mRn8lWV0cwfa5g4RuLHaLP1V7wiWpTtqW2Y
	VP2Rt3H7/yP0Y8qbeXkoLUzuzmjVa+yigeuWNOIkq+sVZinuwKIVs4r2phaid7RAlBQQms/4Vnl
	YT0jb565xMZ0I2DfO2iZotvX7b9GB+VkCBGtxv+a4T2z/O7LNJ5ljewuZwz86lbwSlysSzxuYAx
	qzVcm2/ep3TIJIIIYxauBCb8Pv+tve+WS90oJnwQK0KuD6kcO/e6npMGmUD/Q8pumv205CTeACf
	teSjbu7NlWVLIiijncsUSBSLPwwf4SbFclPAcDG1e
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr472339375e9.3.1798825663874;
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:43 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 07/10] media: meson: vdec: vp9: wait for a CAPTURE buffer
Date: Fri,  1 Jan 2027 18:46:56 +0100
Message-ID: <20270101174659.883-8-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a free CAPTURE buffer the next picture is not started, and nothing
starts it later: playback freezes.

Remember it, and start the picture when userspace queues a buffer. The
esparser work does this: it runs for each queued buffer, under the session
lock. Forget it in a flush, as the references are freed there.

This is no longer an error: lower the message to dev_dbg().

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 20 +++++++++++++++++++-
 drivers/staging/media/meson/vdec/esparser.c  |  9 +++++----
 drivers/staging/media/meson/vdec/vdec.h      |  2 ++
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 33f2a65af..d1028ce6b 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -442,6 +442,9 @@ struct codec_vp9 {
 	struct task_struct *src_change_task;
 	bool resume_now;
 
+	/* The decoder is paused until a CAPTURE buffer is free */
+	bool wait_buf;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -685,6 +688,9 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 	}
+
+	/* The references are gone: do not start the picture that waits */
+	vp9->wait_buf = false;
 	mutex_unlock(&vp9->lock);
 }
 
@@ -1218,7 +1224,7 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 	}
 
 	if (!vbuf) {
-		dev_err(sess->core->dev, "No dst buffer available\n");
+		dev_dbg(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
@@ -1280,6 +1286,7 @@ static void codec_vp9_process_frame(struct amvdec_session *sess)
 		codec_vp9_rm_noshow_frame(sess);
 
 	vp9->cur_frame = codec_vp9_get_new_frame(sess);
+	vp9->wait_buf = !vp9->cur_frame;
 	if (!vp9->cur_frame)
 		return;
 
@@ -2236,6 +2243,16 @@ static irqreturn_t codec_vp9_isr(struct amvdec_session *sess)
 	return IRQ_WAKE_THREAD;
 }
 
+static void codec_vp9_dst_buf_queued(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+
+	mutex_lock(&vp9->lock);
+	if (vp9->wait_buf)
+		codec_vp9_process_frame(sess);
+	mutex_unlock(&vp9->lock);
+}
+
 struct amvdec_codec_ops codec_vp9_ops = {
 	.start = codec_vp9_start,
 	.stop = codec_vp9_stop,
@@ -2244,4 +2261,5 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
 	.resume = codec_vp9_resume,
+	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/esparser.c b/drivers/staging/media/meson/vdec/esparser.c
index 4632346f0..4a3a892ec 100644
--- a/drivers/staging/media/meson/vdec/esparser.c
+++ b/drivers/staging/media/meson/vdec/esparser.c
@@ -303,10 +303,6 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	/*
 	 * When max ref frame is held by VP9, this should be -= 3 to prevent a
 	 * shortage of CAPTURE buffers on the decoder side.
-	 * For the future, a good enhancement of the way this is handled could
-	 * be to notify new capture buffers to the decoding modules, so that
-	 * they could pause when there is no capture buffer available and
-	 * resume on this notification.
 	 */
 	if (sess->fmt_out->pixfmt == V4L2_PIX_FMT_VP9) {
 		if (codec_ops->num_pending_bufs)
@@ -374,8 +370,13 @@ void esparser_queue_all_src(struct work_struct *work)
 	struct v4l2_m2m_buffer *buf, *n;
 	struct amvdec_session *sess =
 		container_of(work, struct amvdec_session, esparser_queue_work);
+	struct amvdec_codec_ops *codec_ops;
 
 	mutex_lock(&sess->lock);
+	codec_ops = sess->fmt_out->codec_ops;
+	if (sess->priv && codec_ops->dst_buf_queued)
+		codec_ops->dst_buf_queued(sess);
+
 	v4l2_m2m_for_each_src_buf_safe(sess->m2m_ctx, buf, n) {
 		if (sess->should_stop)
 			break;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 9af51da76..978c5d212 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -122,6 +122,7 @@ struct amvdec_ops {
  *	     in pair with @can_recycle
  * @drain: optional call if the codec has a custom way of draining
  * @resume: optional call to resume after a resolution change
+ * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
  *		  for flush. Mutually exclusive with @drain.
  * @isr: mandatory call when the ISR triggers
@@ -137,6 +138,7 @@ struct amvdec_codec_ops {
 	void (*recycle)(struct amvdec_core *core, u32 buf_idx);
 	void (*drain)(struct amvdec_session *sess);
 	void (*resume)(struct amvdec_session *sess);
+	void (*dst_buf_queued)(struct amvdec_session *sess);
 	const u8 * (*eos_sequence)(u32 *len);
 	irqreturn_t (*isr)(struct amvdec_session *sess);
 	irqreturn_t (*threaded_isr)(struct amvdec_session *sess);
-- 
2.43.0

