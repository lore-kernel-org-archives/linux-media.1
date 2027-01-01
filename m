Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825662;
	b=I7Ybk6ioYvh4pXjSvxsYpm+7WbGch5rsnGd2hzC/gOP0G4pFMKg7Y8mk/YfAWRwN9Hd7
	 Ur1YglwFlqu5Zp980kNQE+FtQSMUHCKZAZAQyK4lDzzi2Hwy7faZ6asGGiQcne0OoaofK
	 nJBfbNyPjNCrme7gjsRw6KYPoC2RlqpXKrhYyIu0A+qW2Ao4Zo2DO/zDJTVFk1atnYM/t
	 8047T/9NuvRlr9uQPJUfygz3Mv0giW/Bd4BblYwwS2/uziXcnM/FlhTCded/hZhOde8hW
	 mxHdRa0MZtFbemZMjNvKrAJGYkly+7odG/RJ2xvp0ewVXu/1S9Nw2Kmc8SEnv77Ho/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
	b=xudtfLWm2X9GBvnK/Th/ZypH7RHQRQp4XFmD8u/d6hQtpmbsSGojDlz0/kFJ8csLcyrt
	 1MiRzVa9OBbOH2rIXanXXjyoPEbAIcSzBqORGy4uo2kb/ilMCtZENIEv5uBJBWFsMfDUl
	 Ypwss0/ROOUzEETVKFyenXA06AB+FD7TkqYF4rRDqYP6y155VaFUoydm6t9ieSbrqEKBX
	 vu+nr9h1GgXWI4NoV+FHCNehSaTwv6scx0RMDtpIUJQ60vJSt0om8TPM18v05VZJveH41
	 8W0asy+1DSf85OeiQev8pW009W1HDAlIA8xkWUPeZsvf0UjRTpQM+o6TWuD1dwQrf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pDi4oLo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCB5606A68D
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCB5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pDi4oLo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63728915e9.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825660; x=1799430460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
        b=0pDi4oLoYnL8FiU/VZbsr6sDl0aLfUuDdByJ8Z225DLTqTB6O+9t+cTVLzSfOt3SeG
         52MhGZ9CV3Nmhs1w8B3S6bwNnfW4q7Sueus1ZsLfOJaOkSo2yyAtLZv3lBZHEAiq5ZuO
         dQ+Jcz1mb4si5cjc+m8mFRvJ3OASUJIR0SX68ykKvoRWefwa0ksHIS2M2pBrJq/LUYhW
         a0cKS1bRxiiLd3x5C6FTqvzO0d4bug+gsDeO2ripoN5ilwxgBZ357nVRojcWScZUtOky
         EjOPGw5ex77GkRmG1aDn8aI+y36Cmvf87d06Hr1kKs1H7NJUPPcl8dpa0n2zJW31E3Of
         C79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825660; x=1799430460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6hfgiSterTllrlqR75N3MxPrkacsH1Ghz6QuCCxujs=;
        b=yDghUTkDwNC7VCzfmawKwfXqe2FUHJESyHeVLTZnHcw3MjQ8PJJ9BjdYEiGqG+1FAh
         18JZyp6ONAt5vCjYwKNHSVRmhv1wUzj+vAVhHIgEEcMZo/qXPcRUhYU1G4xXsg6bPyYJ
         QnmRBpclEpkPNJsbKILKQjz/ahobw5JKflWTPYc3bcOk2xOxQAuRyGtcYOcGT8oUvk92
         hFqyYUOCQTB1F8VdxKa+psw2xMEEsJ5uXrWtneR4gS7ILBHnunA2IOG3JJIpzW8H1Zfa
         E4E19TJH1MRYO0gsdU/b27YYParnhyFqXXO0Vyeq1qfKYaJkGd4i+4HnAfxGQoMKY84w
         2Vrw==
X-Gm-Message-State: AB4q+uEHx/7seMV4QcHx71lrB8iB/9bURUS4okVnqeSlwr/KthjQEKYN
	GeRRWRxsXjXJDUiMmFK8/brgc8Q7QfIREYuAH3IouPLL/28otrqSzwg2cvjjJzQ0PI4=
X-Gm-Gg: AZFdTZe2GWtq343XFATLTFdlY7uhZyp1VK/zrt2dAwx9tgectN9+tq8e343rvuoP0Ex
	KQzz/2HpYYxKnYSMsLR9qgGTWVXdEvxW2Pd6FqrjEUOykf6lwAP7DbW+pZA3MZvZcZngzzWdCNy
	oK5nUcZOGmOmXhnC3jiflH8hGdYGYGZ5mSJEE37PCkRzou1DSh6OKGqD/H6/kfr5BlTSbOWOYjI
	9+aY0hHbbnlrf3W8k0e8Q6iAphBQR14IU/4ViPFSxixMGQqKPZGpW93PonaGsJAAE1+FU14zV6v
	YCd9vVOH102p8iU36i8Bb1a3kxgw3odhIu5vPPcqNBoCF2Z9C0kqZSgwO4ymZ/y4riGmMHXVLmi
	hVOokZVq/BiE0XE+6lmctRbjvHQW5RMaCJHCwkRcrROE1w1OHElx+IXmu4FnDG37VFMcAMlEJcb
	BT0DpMzLkuNIOwG16p61J4bDLspz8IHkA8FfjjVLRyoVrkW0UjPSzEvsbdCurx0cPnzOaadl46S
	fL14Y2cd3KdcjQVABsACS0WpjZO6Iq8mdwjrOCuycW22jRMSM6+H32jh1M4mKezEU50X1Nz3nu6
	SooS5zESLzmms35PFzmX0Rcu6BJF6+fqQwnw8W0y0Uxu1l60b8WNscTLQZxC/LadJqBkHiz92bi
	LmJgLji9kriXqCznpC3s=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr545220195e9.27.1798825659936;
        Fri, 01 Jan 2027 09:47:39 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:39 -0800 (PST)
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
Subject: [PATCH 05/10] media: meson: vdec: vp9: handle show_existing_frame
Date: Fri,  1 Jan 2027 18:46:54 +0100
Message-ID: <20270101174659.883-6-sancelot88@gmail.com>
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

A header with show_existing_frame has no picture to decode: it shows a
frame that was decoded before, usually a hidden one. The driver only logs
it, then takes a new buffer and decodes into it with stale parameters. The
output is wrong, and so are the references of what follows.

Output the frame of the reference map instead, after the last decoded one,
and go to the next header. The references and the previous frame do not
change.

If the frame was already output, its buffer belongs to userspace and it is
not shown again. Drop the timestamp, so that the next pictures keep
theirs.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c  | 80 ++++++++++++++-----
 .../staging/media/meson/vdec/vdec_helpers.c   | 20 +++++
 .../staging/media/meson/vdec/vdec_helpers.h   |  7 ++
 3 files changed, 85 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 067c06fac..5dfd44e9e 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1240,16 +1240,6 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 	return new_frame;
 }
 
-static void codec_vp9_show_existing_frame(struct codec_vp9 *vp9)
-{
-	union rpm_param *param = &vp9->rpm_param;
-
-	if (!param->p.show_existing_frame)
-		return;
-
-	pr_debug("showing frame %u\n", param->p.frame_to_show_idx);
-}
-
 static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
@@ -1258,7 +1248,8 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 	struct vp9_frame *tmp, *n;
 
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
-		if (tmp->show)
+		/* Userspace has the buffer if it was shown later on */
+		if (tmp->show || tmp->done)
 			continue;
 
 		/*
@@ -1295,15 +1286,13 @@ static void codec_vp9_process_frame(struct amvdec_session *sess)
 	if (!vp9->cur_frame)
 		return;
 
-	pr_debug("frame %d: type: %08X; show_exist: %u; show: %u, intra_only: %u\n",
-		 vp9->cur_frame->index,
-		 param->p.frame_type, param->p.show_existing_frame,
+	pr_debug("frame %d: type: %08X; show: %u, intra_only: %u\n",
+		 vp9->cur_frame->index, param->p.frame_type,
 		 param->p.show_frame, param->p.intra_only);
 
 	if (param->p.frame_type != KEY_FRAME)
 		codec_vp9_sync_ref(vp9);
 	codec_vp9_update_next_ref(vp9);
-	codec_vp9_show_existing_frame(vp9);
 
 	if (codec_hevc_use_mmu(core->platform->revision, sess->pixfmt_cap,
 			       vp9->is_10bit))
@@ -1452,21 +1441,34 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame)
 	return false;
 }
 
+static void codec_vp9_frame_done(struct amvdec_session *sess,
+				 struct vp9_frame *frame)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+
+	if (frame->done)
+		return;
+
+	pr_debug("Doning %u\n", frame->index);
+	amvdec_dst_buf_done(sess, frame->vbuf, V4L2_FIELD_NONE);
+	frame->done = 1;
+	vp9->frames_num--;
+}
+
 static void codec_vp9_show_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	struct vp9_frame *tmp, *n;
 
 	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
-		if (!tmp->show || tmp == vp9->cur_frame)
+		if (tmp == vp9->cur_frame)
 			continue;
 
-		if (!tmp->done) {
-			pr_debug("Doning %u\n", tmp->index);
-			amvdec_dst_buf_done(sess, tmp->vbuf, V4L2_FIELD_NONE);
-			tmp->done = 1;
-			vp9->frames_num--;
-		}
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
+
+		if (!tmp->done)
+			continue;
 
 		if (codec_vp9_is_ref(vp9, tmp) || tmp == vp9->prev_frame)
 			continue;
@@ -1477,6 +1479,35 @@ static void codec_vp9_show_frame(struct amvdec_session *sess)
 	}
 }
 
+/*
+ * Nothing to decode: output a frame that was hidden so far. The references and
+ * the previous frame stay the same for the next frame.
+ */
+static void codec_vp9_show_existing_frame(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	union rpm_param *param = &vp9->rpm_param;
+	int idx = vp9->ref_frame_map[param->p.frame_to_show_idx & 0x7];
+	struct vp9_frame *tmp, *frame;
+
+	/* The last decoded frame is complete, and comes first */
+	list_for_each_entry(tmp, &vp9->ref_frames_list, list)
+		if (tmp->show)
+			codec_vp9_frame_done(sess, tmp);
+
+	frame = codec_vp9_get_frame_by_idx(vp9, idx);
+	if (frame && !frame->done) {
+		codec_vp9_frame_done(sess, frame);
+	} else {
+		/* Missing, or already given to userspace: one output less */
+		dev_dbg(sess->core->dev, "Can't show frame %d\n", idx);
+		amvdec_drop_ts(sess);
+	}
+
+	/* Go to the next frame */
+	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DECODE_SLICE);
+}
+
 static void vp9_tree_merge_probs(unsigned int *prev_prob,
 				 unsigned int *cur_prob,
 				 int coef_node_start, int tree_left,
@@ -2167,6 +2198,11 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	codec_vp9_update_ref(vp9);
 
 	codec_vp9_fetch_rpm(sess);
+	if (vp9->rpm_param.p.show_existing_frame) {
+		codec_vp9_show_existing_frame(sess);
+		goto unlock;
+	}
+
 	if (codec_vp9_process_rpm(vp9)) {
 		vp9->resume_now = false;
 		WRITE_ONCE(vp9->src_change_task, current);
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.c b/drivers/staging/media/meson/vdec/vdec_helpers.c
index f02c21d5a..633d04f62 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.c
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.c
@@ -270,6 +270,26 @@ void amvdec_remove_ts(struct amvdec_session *sess, u64 ts)
 }
 EXPORT_SYMBOL_GPL(amvdec_remove_ts);
 
+void amvdec_drop_ts(struct amvdec_session *sess)
+{
+	struct amvdec_timestamp *tmp;
+	unsigned long flags;
+
+	spin_lock_irqsave(&sess->ts_spinlock, flags);
+	tmp = list_first_entry_or_null(&sess->timestamps,
+				       struct amvdec_timestamp, list);
+	if (tmp)
+		list_del(&tmp->list);
+	spin_unlock_irqrestore(&sess->ts_spinlock, flags);
+
+	if (!tmp)
+		return;
+
+	kfree(tmp);
+	atomic_dec(&sess->esparser_queued_bufs);
+}
+EXPORT_SYMBOL_GPL(amvdec_drop_ts);
+
 static void dst_buf_done(struct amvdec_session *sess,
 			 struct vb2_v4l2_buffer *vbuf,
 			 u32 field, u64 timestamp,
diff --git a/drivers/staging/media/meson/vdec/vdec_helpers.h b/drivers/staging/media/meson/vdec/vdec_helpers.h
index 4bf3e61d0..8f53c11dc 100644
--- a/drivers/staging/media/meson/vdec/vdec_helpers.h
+++ b/drivers/staging/media/meson/vdec/vdec_helpers.h
@@ -60,6 +60,13 @@ int amvdec_add_ts(struct amvdec_session *sess, u64 ts,
 		  struct v4l2_timecode tc, u32 offset, u32 flags);
 void amvdec_remove_ts(struct amvdec_session *sess, u64 ts);
 
+/**
+ * amvdec_drop_ts() - Forget the oldest timestamp, no picture comes out for it
+ *
+ * @sess: current session
+ */
+void amvdec_drop_ts(struct amvdec_session *sess);
+
 /**
  * amvdec_set_par_from_dar() - Set Pixel Aspect Ratio from Display Aspect Ratio
  *
-- 
2.43.0

