Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755405;
	b=MTWp6s0hgHuRkggolJfC7ByfpoBkyW8noSOOOMvaOJmcfgW8CYQ79PPdBhl/n9LH3XjK
	 i4/GlP0FwB1IEHmLD01f6goM7U+6/Ju0Ph75FOsf91SCRI5qWIbgYwB6wz8+p68/2G958
	 OjJSi7MwoBsrKNzOuamg3ywNld6R2h56g5vX3C84XBz9cJR4rguQ3nMIBGPk5sZ6KJdYl
	 aWIkHZuehWkUJk0aR/8xrMYB17OB564DkJcbktnAErtsYH2tH8kRce7y5t0oF+NE5sB3B
	 LRuBSP5K4HaZa8Jvo/Pbs1Lut5A1spTfvI5EjKgSOW1BEWq/4qrci2U1JvfCdMGSuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
	b=UWwWKFmPVa+mGP5WCX3vrR6GProH0CegyEFcbviEhj1qHDOxhx6UXkDY+XmPuS94VfzU
	 eZfla7etnYUmszmISuXdLAzUM+yWk50Vp44x6dcNzTrLplEQ1x/jld8IpOUPKPr/mU8TG
	 HFtwKvAY0NOFWFZrbe21f1h6hZykDo2rbXi0Cdg4d426IzW9OYok+I3WzQG6nJFMuoOqu
	 5qREr1WtG9AtYOxVQnmK9/MGxNJ9FFek39U/Ez+kE2u9Ht2PaIMs6Ag6SNIAu9dccTgJl
	 yT8zj1mw/ajalebOHapQu6IyqsXxeiRLOm6nzNO+Sx0STcNM0AJE52KB35oVL0Oj06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD2E606A6AF
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD2E606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfUo7VTS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so116049f8f.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755403; x=1797360203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=vfUo7VTSeWLihGC2aKZCC0mbUUnyVU9ucn9cqXdYaexldiVFh4Mugzx8scs6oHz2bW
         lpBvukQINBE5T02n7pr4WZmxE1sUCC3csxRwIZe61k84OQSWWznMo8ati8PFPSB3Fp/q
         0SHWdr95oteUORoLzorameYZ2DgJPm1nngBwRJhbTV4Nsu3ZyCvZEZDMZduY6MDv3hMf
         zY9PnoJ39TJ424nWc+DlV8orR1J6UJ3hZy6okahKm+IMK5jKBCFc/8OmV0mKIYe3dKRZ
         qClzgg7Eey/Neh/yQCoch5AL9DcU+z4sLUhwPhA2W795O4qeF4F/Hi7hT6bkKCR1rE7U
         BOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755403; x=1797360203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3jMDma6HE70rL7TZtH00Ye09uJ/VnyljwpebKI3Dv0=;
        b=b/E+O5B/ZskWxgtJ/iIEJfgAVvroiCkgtQQMupzYBAhBUA/PPcKs2pW8upAS1o3BLz
         mOTY5XqaNK7BNf+pLvEqrq/BVVhi6KpzI5VivSUogULEvAvIRMhKIbCfTyf7lHIjaxwK
         SyFaaTwUcgP87J0M9Debv5gO7bM8NYpU37k5Q56G1VzjgFYBKWny5g1lFEIvKvGIbDqU
         YDdzSS5apnz3OZOfVdbhlsXtx9r1Tk+bX9BHJFAinXgd2qXuSXXYMGmeRHgrmy0agM8f
         yAz2YST5Za55P+EhOtxddI9qV4+6ZkvKRT0X525qadzw/GM2zVAN3qsEgWyRoEzTUiiV
         l3Ww==
X-Forwarded-Encrypted: i=1; AL+hErGDUj9NmS3nBHlaFTrX4BYgPrYrz+4TN4Ngo9hz9fc0pFRoLHNN7fV/SlPXAMIq+dc7R474zcrfWur7jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVymk905mBC7PREazXqU0PD2AOfohiUL9kY+XifqMIjdA6roan
	KW068SXE/YDJvRfmRlFY9vp/bKkymrJvvaULm3LM6Cpinb5B0424Z7gtu/S9NxqA
X-Gm-Gg: AZFdTZfoRMoQEyvNGwFBhfglJeZIvHbo1bfOB9W5aF22cN9ieLKbtrYiLHWem7OhSjo
	anyEb/qWuL2yB6eKdxNlqXMPdrLgCZ/MhtcjM9T8gWCDeKR9muRcTcdIgc6DxwZkbBNUNT4l6RO
	+MhRuMylc6LgTbuJNg8/9BnwYlkNeJN4IdfSHS9mWVYz/pUlcxN4AbiimB4PCUXbk2X3Cmyxf51
	vG4uSzit0YQz14jhvSdVc2I1MoBSEUmIlWfeyAaxnoSqbbPVtan1xQcL2ym/v34xKfYmrnACy7l
	SPKvCYzpmVzLz2QseqelgqZBUqgOtGzAdsaAhGTcDEduvzPdWUbpACGphmmqIu7xcTW3oAVPcG2
	Jh79ZqhJ89XiyYhQm7L9f6fMyoc81GOvnOUArs6PIbUo1mtmj/4ymODlQUXP5z9FmA/nQpeOknk
	h5id98gUaLCKD0CMCu76m/eiogZzbwOvKN9vFoRKwPn04ifBrxIzCZVupjaLwhkl/NbYSoXgVsB
	CyauuKs5emWD64cL3YitF6l+e0VAqqzkvFIq6O+IDpTblql5lvla96yDL0EZgKTKXOH+HD5/PEh
	mH5bs/Fae8O3MdUW+qADmCvk3dVjh6WG7DBgMETJSYmRaEnFdWP6ls7KX505jEevd9Ua64wRuEt
	+GXBtDgH2dCB1nApL+BZdOt9MSl4C5bcTMuQF383zbO8=
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr473129f8f.6.1796755403539;
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:23 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 6/7] media: iris: abort a pending source change or drain when OUTPUT is restarted
Date: Tue,  8 Dec 2026 18:42:52 +0000
Message-ID: <20261208184253.3579777-7-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Restarting the OUTPUT queue starts a seek. The decoder interface says it
aborts a source change sequence and finishes or aborts a drain, and that
decoding then resumes without V4L2_DEC_CMD_START.

iris keeps DRC/DRC_LAST or DRAIN/DRAIN_LAST across STREAMOFF/STREAMON of
OUTPUT, and iris_process_streamon_input() pauses the input port again
because of them. The CAPTURE queue also keeps last_buffer_dequeued, so
VIDIOC_DQBUF keeps returning -EPIPE. A client that follows the
specification waits forever. With DRC still set, the source change that
the firmware reports for the new position is rejected by
iris_inst_sub_state_change_drc() and no event is queued for it. Seen
with FFmpeg's v4l2m2m decoder in mpv and Firefox: H.264 stopped after a
few consecutive seeks (9 of 40), HEVC as well.

On STREAMON(OUTPUT), clear a pending DRC or DRAIN sequence. If the
firmware paused the CAPTURE port at the LAST buffer, resume it the same
way V4L2_DEC_CMD_START does. Clear last_buffer_dequeued on the CAPTURE
queue and the mem2mem stopped state; without the latter, a later drain
never queues V4L2_EVENT_EOS again, because iris only queues it when
v4l2_m2m_has_stopped() is false and nothing clears it.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../media/platform/qcom/iris/iris_common.c    | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 62842c3ac220..c6b6aa20a3e4 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -46,6 +46,53 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
 }
 
+/*
+ * Restarting the OUTPUT queue starts a seek: it aborts a source change or a
+ * drain sequence that is still pending, and decoding resumes without
+ * V4L2_DEC_CMD_START (dev-decoder.rst, Drain and Dynamic Resolution Change).
+ * Resume the CAPTURE port if the firmware paused it at the LAST buffer, and
+ * let the CAPTURE queue be dequeued again.
+ */
+static int iris_abort_drc_and_drain(struct iris_inst *inst)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	struct vb2_queue *dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	enum iris_inst_sub_state clear_sub_state = 0;
+	int ret = 0;
+
+	if (inst->sub_state & IRIS_INST_SUB_DRC)
+		clear_sub_state |= IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
+	if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+		clear_sub_state |= IRIS_INST_SUB_DRAIN | IRIS_INST_SUB_DRAIN_LAST;
+
+	if (!clear_sub_state)
+		return 0;
+
+	/*
+	 * The firmware pauses the CAPTURE port at the LAST buffer of the
+	 * sequence. Resume it only in that case and only while CAPTURE is
+	 * streaming: a stopped CAPTURE port is restarted by STREAMON(CAPTURE).
+	 */
+	if (inst->sub_state & IRIS_INST_SUB_OUTPUT_PAUSE &&
+	    inst->sub_state & (IRIS_INST_SUB_DRC_LAST | IRIS_INST_SUB_DRAIN_LAST) &&
+	    vb2_is_streaming(dst_vq)) {
+		if (inst->sub_state & IRIS_INST_SUB_DRC_LAST)
+			ret = hfi_ops->session_resume_drc(inst,
+							  V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		else if (hfi_ops->session_resume_drain)
+			ret = hfi_ops->session_resume_drain(inst,
+							    V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+		clear_sub_state |= IRIS_INST_SUB_OUTPUT_PAUSE;
+	}
+
+	vb2_clear_last_buffer_dequeued(dst_vq);
+	v4l2_m2m_clear_state(inst->m2m_ctx);
+
+	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
+}
+
 int iris_process_streamon_input(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -64,6 +111,12 @@ int iris_process_streamon_input(struct iris_inst *inst)
 			return ret;
 	}
 
+	if (inst->domain == DECODER) {
+		ret = iris_abort_drc_and_drain(inst);
+		if (ret)
+			return ret;
+	}
+
 	if (inst->domain == DECODER &&
 	    (inst->sub_state & IRIS_INST_SUB_DRC ||
 	     inst->sub_state & IRIS_INST_SUB_DRAIN ||
-- 
2.43.0

