Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825671;
	b=JV0PLzjvsIg6mJvE8VwaPYgQlftkHC/rRrgIjMom9iI4F13IRtOV+Y7K0DxSHZ89uhho
	 yPXTwQ/mh/bIkHe8+pVbjPhKbquXoRrAdIBKe9CD0UBaCeXYYaX5VKt2s2bpnSeBG6Z5j
	 nvpeoh8yRE5pv92P3rXBYwZoJHB/g5Gi7rXUPj0WnKlDugNYcSrx45Xiy87Czz02geASL
	 IzN1zt4ZLWc2zophshRyyPX0MYSE8npBvnU6SoeP1sc555c2HlQ6Z7cIsJiEDLm3iz7ic
	 gMmgy1yeFNcTlHb2+3jpwGN1PYNR4uYg6fT23h+VSyp77JPNsTDG9avPjmdUxy2N6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
	b=AGvF3CDWXQrJL3sv6jexzy7THwCOf17eIHXt45iH4VnGAOQuPJjXvc+1GCBHVsA0T6Sn
	 d0jO2baJbRt0RCJaIvwpY7MsKlAfQARmz41JlDAnS9U3bRbQFJ7Veze0Bdghxab2uELd3
	 /rchRRE9JTUEqkx5Gd/LaUIDllXfjO7ru5LDpJOdVCEr5o9MAd+kQH1CHWYiiwDelfUpb
	 DutIOJUJAJkNmzPT3kZzsk9XYG4NkD6Su/foFIN6tNME6LlpLHRlaMRSxtjnXj/Upbm9v
	 5oldPgpzSbkgwie3uYHopIaT+N1756zuDHZTo90jM//jL7aBAj7xdp03PTkwc5mC0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5ZMHO3F;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF32606A69D
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF32606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5ZMHO3F
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so56818945e9.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825670; x=1799430470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
        b=G5ZMHO3FdfCNMOtQ8PMaEJDmGwr8j1//AAYFK8h+EHDDPL9cCPz3K1PoDrx8HDwj1Y
         oeI96EHvqI58GpJZRYAnttor4fxf0rskyBCPYZBuAPRGjLSW0/yqs/9HWw8eMGodhkVi
         Ac5CUBa/s416OliFQOECNlB9wzA1rQTJozzByejOW+8f0ZC/c3vsN2aBLzdMhLASGXVP
         IK22eJf5f/uCSYUeE8ui527sMMz/kkG+Z52lHsolHfPTx9FPaiHNp7S/yYzbZQYmMfuR
         w+q7cQ4ljk3kcAlbceFKQq/kd0dIwDErym3mPm1FpNNAyiBQKQHIkxSHSLv0tCeiGrrv
         XIwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825670; x=1799430470;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WuLDDwlYvMHJQMJKhbutYGo6ackS+XF963a5FPvnuA=;
        b=qNGhrI9Ksh5Yva+PZB1f3k+3MqdeRjp4AkFx2Wgmz4qrF7RJd2p8UIBdKzf0SRHjoW
         BBBFgMMP3TCnnwQ8Vhdw7n7k5SQFdXFJKPAgGw986WQtqIelyYqOfSiCRP/88ENTvNMN
         E6osnopDGAJ5Vg/ZxNL84vgB5H3wP7JnoMdvXr6bJ6ibZ9ueB397gGZr+4xXvM3JZy+o
         ezy+w0dXwpTG7bobuP/P+P+FSWE+wPjhh2oCJhSsA9kai2ajHaku1aYUCwk9Ugavyoa1
         fyK7l/RhhS1oM/iqjuQoZdRYY2oMCHUeQAkWUjqF/9sDJnHMIdjhohihdP95U7DmSMRQ
         Yysw==
X-Gm-Message-State: AB4q+uEb6C+xmUVNJtJD9Gg4jEEmls21nhwx30WffS723tvL3k38gt4g
	3fIJufXIJeM9l/NgoSPgvYb31A+Pq/WXlyG2I5smGhA/KyoDKoPxDHocQymaNPBwHNo=
X-Gm-Gg: AZFdTZfdMqBQXH+qQKNE+fgoD0e8giml9zjMT0OeuxKC7AaGfM/m9wuVoKnryhhM7d9
	o5oEmRWiY1ZT4qDOnST8WT1bSBhb3af9tj/HehY3RfeTIhyn6/by1gCXOx2vcUtzwyJdm3i69Pq
	rRzUWKRu0xEMAXCm87vfb4e+9MuguYZ3zQGraiSSLmlUN5VEKAiS4+r4EokYw1A5igWzs2x0pJq
	4jRAkuinHtMSp717CarrkbQJF7TMEeGB5Xd/jM8+wH+hnJDYNJKXyu1n7jKz+pQUXoh0WY9gEJ7
	grUxAGIjY+5zLuunrhsOhTAdyk7KuwpQ3J/OY124Wk6lJH3luxV8tSkNjGUnhslAyXxTGAReX84
	hIxbleMxFjL8X4AmKvGLIWys6zhc7+XvnZHHjaFPq9KLJ1ZiulggYhpIe70HDZBeQ6e7krW9YS5
	vgPoS+g9wtXRQEaVq+aTfVWEUt3F86CSpdCns18Q+b7LLPrgiGoU99jIl9oqY3/3oMjseflZ0fG
	9SaDc1Sk0VC+F5wKDw5681tHTDtUFef2NeNTrLiK0fLn+fzoJGk1oi0iSCg/Ns+B+MmnD0BsoLb
	TJBnn1Amh2l7mXp1YPYi9hotkcUuwbGgHVINyZ8dN64TCcFuRNZxBv/kc5PSVxx5bRlkrcNIjux
	2haPkPI8/3eNXFVC31wPZfCtF+sQK5MyDpl7paSbf
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr542137275e9.24.1798825669581;
        Fri, 01 Jan 2027 09:47:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:49 -0800 (PST)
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
Subject: [PATCH 10/10] media: meson: vdec: vp9: show existing frames without the firmware
Date: Fri,  1 Jan 2027 18:46:59 +0100
Message-ID: <20270101174659.883-11-sancelot88@gmail.com>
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

A packet with show_existing_frame has a single byte, and nothing to
decode. The firmware often misses the header of the frame that follows:
that frame is lost, and the next ones are wrong up to the next key frame.
In 46 recorded runs of a clip with 279 such packets, 26 frames were lost,
21 of them right after such a packet. Why the firmware does this is not
known.

Do not send these packets to the firmware. Keep the reference to show with
the timestamp, which is in output order, and output the frame once all
that comes before it is complete. Do the same in a flush, where no header
follows, and forget the current and previous frames there: they are freed.

A show_existing_frame inside a larger packet still goes to the firmware.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c  | 60 ++++++++++++-------
 drivers/staging/media/meson/vdec/esparser.c   | 31 +++++++++-
 drivers/staging/media/meson/vdec/vdec.h       |  2 +
 .../staging/media/meson/vdec/vdec_helpers.c   | 21 ++++++-
 .../staging/media/meson/vdec/vdec_helpers.h   | 12 +++-
 5 files changed, 100 insertions(+), 26 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 908de0e04..fb49c16b8 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -672,26 +672,30 @@ vp9_loop_filter_frame_init(struct amvdec_core *core, struct segmentation *seg,
 	}
 }
 
+static void codec_vp9_update_ref(struct codec_vp9 *vp9);
+static void codec_vp9_show_refs(struct amvdec_session *sess);
+
 static void codec_vp9_flush_output(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	struct vp9_frame *tmp, *n;
 
 	mutex_lock(&vp9->lock);
+	/* No header follows the last frame: it may still have to be shown */
+	codec_vp9_update_ref(vp9);
+	codec_vp9_show_refs(sess);
+
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (!tmp->done) {
-			if (tmp->show)
-				amvdec_dst_buf_done(sess, tmp->vbuf,
-						    V4L2_FIELD_NONE);
-			else
-				v4l2_m2m_buf_queue(sess->m2m_ctx, tmp->vbuf);
-
+			v4l2_m2m_buf_queue(sess->m2m_ctx, tmp->vbuf);
 			vp9->frames_num--;
 		}
 
 		list_del(&tmp->list);
 		kfree(tmp);
 	}
+	vp9->cur_frame = NULL;
+	vp9->prev_frame = NULL;
 
 	/* The references are gone: do not start the picture that waits */
 	vp9->wait_buf = false;
@@ -1496,23 +1500,13 @@ static void codec_vp9_show_frame(struct amvdec_session *sess)
 	}
 }
 
-/*
- * Nothing to decode: output a frame that was hidden so far. The references and
- * the previous frame stay the same for the next frame.
- */
-static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
+/* Output a frame that was hidden so far */
+static void codec_vp9_show_ref(struct amvdec_session *sess, int ref)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	union rpm_param *param = &vp9->rpm_param;
-	int idx = vp9->ref_frame_map[param->p.frame_to_show_idx & 0x7];
-	struct vp9_frame *tmp, *frame;
-
-	/* The last decoded frame is complete, and comes first */
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
-		if (tmp->show)
-			codec_vp9_frame_done(sess, tmp);
+	int idx = vp9->ref_frame_map[ref & 0x7];
+	struct vp9_frame *frame = codec_vp9_get_frame_by_idx(vp9, idx);
 
-	frame = codec_vp9_get_frame_by_idx(vp9, idx);
 	if (frame && !frame->done) {
 		codec_vp9_frame_done(sess, frame);
 	} else {
@@ -1520,9 +1514,25 @@ static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
 		dev_dbg(sess->core->dev, "Can't show frame %d\n", idx);
 		amvdec_drop_ts(sess);
 	}
+}
+
+/*
+ * The last decoded frame is complete. Output it, then the references that the
+ * packets right after it ask to show: these never went to the firmware. The
+ * references and the previous frame stay the same for the next frame.
+ */
+static void codec_vp9_show_refs(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	struct vp9_frame *tmp;
+	int ref;
+
+	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
 
-	/* Go to the next frame */
-	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DECODE_SLICE);
+	while ((ref = amvdec_next_show_ref(sess)) >= 0)
+		codec_vp9_show_ref(sess, ref);
 }
 
 static void vp9_tree_merge_probs(unsigned int *prev_prob,
@@ -2234,6 +2244,7 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	vp9->prev_frame = vp9->cur_frame;
 	codec_vp9_update_ref(vp9);
+	codec_vp9_show_refs(sess);
 
 	codec_vp9_fetch_rpm(sess);
 	if (!vp9->has_keyframe && !codec_vp9_is_keyframe(vp9)) {
@@ -2243,7 +2254,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	vp9->has_keyframe = true;
 
 	if (vp9->rpm_param.p.show_existing_frame) {
-		codec_vp9_show_existing_frame(sess);
+		/* Not a packet of its own. Show it, and go to the next frame */
+		codec_vp9_show_ref(sess, vp9->rpm_param.p.frame_to_show_idx);
+		amvdec_write_dos(core, VP9_DEC_STATUS_REG,
+				 VP9_10B_DECODE_SLICE);
 		goto unlock;
 	}
 
diff --git a/drivers/staging/media/meson/vdec/esparser.c b/drivers/staging/media/meson/vdec/esparser.c
index 4a3a892ec..7d320d99e 100644
--- a/drivers/staging/media/meson/vdec/esparser.c
+++ b/drivers/staging/media/meson/vdec/esparser.c
@@ -287,6 +287,27 @@ static u32 esparser_get_offset(struct amvdec_session *sess)
 	return offset;
 }
 
+/*
+ * A VP9 packet of a single byte has show_existing_frame set: there is nothing
+ * to decode. The firmware often misses the header that follows such a packet,
+ * so the driver shows the frame itself. Returns the reference, or -1.
+ */
+static int esparser_vp9_show_ref(struct amvdec_session *sess,
+				 struct vb2_buffer *vb, u32 payload_size)
+{
+	const u8 *vaddr;
+
+	if (sess->fmt_out->pixfmt != V4L2_PIX_FMT_VP9 || payload_size != 1)
+		return -1;
+
+	/* frame_marker = 2, profile 0 to 2, show_existing_frame = 1 */
+	vaddr = vb2_plane_vaddr(vb, 0);
+	if (!vaddr || (*vaddr & 0xc8) != 0x88 || (*vaddr & 0x30) == 0x30)
+		return -1;
+
+	return *vaddr & 0x7;
+}
+
 static int
 esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 {
@@ -297,6 +318,7 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	u32 payload_size = vb2_get_plane_payload(vb, 0);
 	dma_addr_t phy = vb2_dma_contig_plane_dma_addr(vb, 0);
 	u32 num_dst_bufs = 0;
+	int show_ref = esparser_vp9_show_ref(sess, vb, payload_size);
 	u32 offset;
 	u32 pad_size;
 
@@ -322,7 +344,8 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 
 	offset = esparser_get_offset(sess);
 
-	ret = amvdec_add_ts(sess, vb->timestamp, vbuf->timecode, offset, vbuf->flags);
+	ret = amvdec_add_ts(sess, vb->timestamp, vbuf->timecode, offset,
+			    vbuf->flags, show_ref);
 	if (ret) {
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 		return ret;
@@ -335,6 +358,12 @@ esparser_queue(struct amvdec_session *sess, struct vb2_v4l2_buffer *vbuf)
 	vbuf->field = V4L2_FIELD_NONE;
 	vbuf->sequence = sess->sequence_out++;
 
+	if (show_ref >= 0) {
+		atomic_inc(&sess->esparser_queued_bufs);
+		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
+		return 0;
+	}
+
 	if (sess->fmt_out->pixfmt == V4L2_PIX_FMT_VP9) {
 		payload_size = vp9_update_header(core, vb);
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index d692da9ec..61bd6c77c 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -34,6 +34,7 @@ struct amvdec_buffer {
  * @offset: offset in the VIFIFO where the associated packet was written
  * @flags: flags from the v4l2 buffer
  * @used_count: times this timestamp was checked for a match with a dst buffer
+ * @show_ref: VP9 reference to show again, or -1 for a packet to decode
  */
 struct amvdec_timestamp {
 	struct list_head list;
@@ -42,6 +43,7 @@ struct amvdec_timestamp {
 	u32 offset;
 	u32 flags;
 	u32 used_count;
+	int show_ref;
 };
 
 struct amvdec_session;
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.c b/drivers/staging/media/meson/vdec/vdec_helpers.c
index 633d04f62..824134b87 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.c
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.c
@@ -228,7 +228,8 @@ int amvdec_set_canvases(struct amvdec_session *sess,
 EXPORT_SYMBOL_GPL(amvdec_set_canvases);
 
 int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
-		  struct v4l2_timecode tc, u32 offset, u32 vbuf_flags)
+		  struct v4l2_timecode tc, u32 offset, u32 vbuf_flags,
+		  int show_ref)
 {
 	struct amvdec_timestamp *new_ts;
 	unsigned long flags;
@@ -241,6 +242,7 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 	new_ts->tc = tc;
 	new_ts->offset = offset;
 	new_ts->flags = vbuf_flags;
+	new_ts->show_ref = show_ref;
 
 	spin_lock_irqsave(&sess->ts_spinlock, flags);
 	list_add_tail(&new_ts->list, &sess->timestamps);
@@ -249,6 +251,23 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 }
 EXPORT_SYMBOL_GPL(amvdec_add_ts);
 
+int amvdec_next_show_ref(struct amvdec_session *sess)
+{
+	struct amvdec_timestamp *tmp;
+	unsigned long flags;
+	int ret = -1;
+
+	spin_lock_irqsave(&sess->ts_spinlock, flags);
+	tmp = list_first_entry_or_null(&sess->timestamps,
+				       struct amvdec_timestamp, list);
+	if (tmp)
+		ret = tmp->show_ref;
+	spin_unlock_irqrestore(&sess->ts_spinlock, flags);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(amvdec_next_show_ref);
+
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts)
 {
 	struct amvdec_timestamp *tmp;
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.h b/drivers/staging/media/meson/vdec/vdec_helpers.h
index 8f53c11dc..761513ceb 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.h
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.h
@@ -55,9 +55,19 @@ void amvdec_dst_buf_done_offset(struct amvdec_session *sess,
  * @tc: timecode to add
  * @offset: offset in the VIFIFO where the associated packet was written
  * @flags: the vb2_v4l2_buffer flags
+ * @show_ref: VP9 reference to show again, or -1 for a packet to decode
  */
 int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
-		  struct v4l2_timecode tc, u32 offset, u32 flags);
+		  struct v4l2_timecode tc, u32 offset, u32 flags, int show_ref);
+
+/**
+ * amvdec_next_show_ref() - Reference that the next output has to show again
+ *
+ * @sess: current session
+ *
+ * Returns -1 if the next output comes from a decoded packet.
+ */
+int amvdec_next_show_ref(struct amvdec_session *sess);
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts);
 
 /**
-- 
2.43.0

