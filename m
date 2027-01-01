Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825668;
	b=p4FWTF7Bht/5CeZa8jbCVtG1YYBtz3790gdT2NkeyIlPqqSOiPCNksC+CAzp2FCWPtAr
	 KcEni6Kv5AyTemI6KO1brZpUhXUvEvQ8Vb7vKfrddYByFZugHBrghiq3thgHeBBT1u8RW
	 /Pt7vK0hOpZSGi9OG8Nuq0tkVPsMn4/+5QJ+prM5YTSspG/yRdp6nwSLCZVPzT29PY6/0
	 pK0e4VCM7oM6bySRUYMQHRkZWlVy3NKq9WvwcLq3If2ywmtnDPvIE3do2O26gqiwl7gld
	 Hoi6muEFzI/3HkH5oUD1eiece/vaX79wT8MNRhO1HOGPERJ5imPN93TOkrX/FTykFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
	b=K7kxywOxqz8Vc2Xrq++P+q+7e2ccKAoP5ylirpjNmvjwMA+YRPnTu8BKfb4yk/+R8eOa
	 NeLxS+isSmTNCKDA9shHK41w1wCQsV5MQzfHSlzYmkl4UQE8evOGmGitxyeFkL7El1uSM
	 D93SxIdn1z3Azhe285Cx8wpS7WWUHLaaLhla0LnoddD99Gw9Ii1QCZcapS2r+eDqls4Wv
	 QQqHQWcjYedTWddA/+KYuv+1t+vd7zhbae11LcoL2FhG9XLzcNT2EpJoVY7Lv1grvp+Tx
	 dkjGeO9jvFG31L2UNo/SrQMpwq4xdr7J7OvmU85eo0Yb6wsIS6iG1oMbX8doBOgsPbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGuWRVL7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC3C606A698
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC3C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGuWRVL7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so9837965e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825666; x=1799430466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=eGuWRVL7toiTuKGqpLmU0GCRl7CDB5Q393j+LnHXrsNzHEmaXm0XBs7ApR5lvdRiOM
         oGMJlYN1eUWpTq3hSjKdbWGcmMCuS1MMhNzqqQmHT+bsQh/Z0QA0kpuSxZTh7YnoTUSd
         8ceQBvKlvlE0ZT8Zep3qBwLxFmOvhgEhZ1WPUHJ91fpLD3uh0d/O3p2vXXAOzwdXQpkT
         XlqeJ/mbdoiktKjL0IQyGopilXPqxgAyDtK1gZNGxZ6cJkwubcpVPB9Ouur+31Faizqy
         hhOMPixSsG5oWTpI3qdIUfnrDA8sBVYtMQfNAiQpELT1z0BIe2xugvv4VapITEchiplV
         jWEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825666; x=1799430466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFpZLZwUMvAWBykU3dIlDrnrjdxSZZli8TdAIKFexf4=;
        b=rwERPomwZ2Z8YCMYIlUJFKmmJlo6ErA+WydgaeQLsxaslQsHe+tYQ4eE5N8Qcxu1LW
         nTGEvIBw289Yhe4tfn8/EDdE9U5TGNtsmjWVtGFjkCaoeHCYZCLlTiZkImLoOrBhCbv3
         u7gIgEZrD1NwFZmA/TutfRIqIkWhXixmvQCAYgAmCdokmSilQYGP8KheVPGhr8MJhDtf
         fKdLJfpDYPddkhVabS0LvBAYnYpf6imd1NtlWToZ+9HM0I9YPZQ3aCeqEMUihqmlquAi
         nMqrXJdaL8ZOTi6pqKqNEkYDTQUokdMB9nUYQktIuuwpIMfu31A+fpiB1WSbb4vLSvI0
         xhxQ==
X-Gm-Message-State: AB4q+uFkY8DMi6DnPw8nNwTfFzTfHxr1MLG/YJbhPKg3Km1CW0tCOUbL
	B40b8ajC12I/4MVyMrccTDTrIAUzLV3tPUO4UJZhCdMomRdfVACp1rgG2mruVj0A2FU=
X-Gm-Gg: AZFdTZdvA+pZGvxgRo0JGkRVKHzHHvWex+XpaSy1hZzMFXXmoZBX0RQbUn+v6dS9gOE
	IGkMUWJuBfmFV8a15+wyjCGGje5QW017zdbT4fATAD7vr/nIqoh//+sXYVc0sdd549z8kiOPU7w
	z1X4oaODkFH3xE3spAMIeGn0E+s4WGCOcfnBh6JuAtzEoSdf1l366PnlPJVY7BVUOJnIxIZ23+K
	qqjN43aIYSGLu+Ak6EWZyVd4/r6+ZLJcIcbIVgiZcRvs3rWgPzZlF0wLVYML1/HrHCAZfIAvY9Y
	xvqub3MjjpNzNowjLHD9WZoQzVaPs3XraB4FvMc78+xBP78r5uvmbQO503ltwpb6LV+75NfQ4bO
	BPLOBqirlS26GrhH3ES0EiFMIb9imkEK3zQIViYIixKQZkCvcPGvbxVWoCfPBIaD+UbRJQQ6i0n
	o/wFxqMXx9xr+/+fTzQIHImXz2ixOr1XPF16EtQiF7zlV4EDS3WPBZYNf3PHUwJ4+sxedKNYowU
	beg67nnqslbahQEPJMAWTB+NJLYf2VNvTq+R1X5gLds+F8YwV/LfxZhHCo7X752AdsBNTkPfVw6
	d/JddfUiyTFmWw03HeJlVD30P2dWCywf0iDUQ85LKdp8PGis2EF5lIznjMuftzTQHc0WIhAgn+D
	5CZwtN+gV5//uHVq9sCQ=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr477189585e9.18.1798825665851;
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:45 -0800 (PST)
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
Subject: [PATCH 08/10] media: meson: vdec: vp9: wait for a key frame
Date: Fri,  1 Jan 2027 18:46:57 +0100
Message-ID: <20270101174659.883-9-sancelot88@gmail.com>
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

When the stream starts on another frame, as after two quick seeks, its
references do not exist. It is decoded anyway ("couldn't find VP9 ref -1")
and playback often freezes.

Discard everything up to the first key frame. The value that tells the
firmware to skip a frame comes from the Amlogic vendor driver, where it is
VP9_10B_DISCARD_NAL too.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 31 ++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index d1028ce6b..e49b259d1 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -16,6 +16,7 @@
 /* HEVC reg mapping */
 #define VP9_DEC_STATUS_REG	HEVC_ASSIST_SCRATCH_0
 	#define VP9_10B_DECODE_SLICE	5
+	#define VP9_10B_DISCARD_NAL	6
 	#define VP9_HEAD_PARSER_DONE	0xf0
 #define VP9_RPM_BUFFER		HEVC_ASSIST_SCRATCH_1
 #define VP9_SHORT_TERM_RPS	HEVC_ASSIST_SCRATCH_2
@@ -445,6 +446,9 @@ struct codec_vp9 {
 	/* The decoder is paused until a CAPTURE buffer is free */
 	bool wait_buf;
 
+	/* A key frame was found: the references are valid */
+	bool has_keyframe;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -2148,6 +2152,27 @@ static void adapt_coef_probs(int prev_kf, int cur_kf, int pre_fc,
 	}
 }
 
+static bool codec_vp9_is_keyframe(struct codec_vp9 *vp9)
+{
+	union rpm_param *param = &vp9->rpm_param;
+
+	return !param->p.show_existing_frame &&
+	       param->p.frame_type == KEY_FRAME;
+}
+
+/* The stream starts on a frame that lacks its references, as after a seek */
+static void codec_vp9_discard_frame(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
+	union rpm_param *param = &vp9->rpm_param;
+
+	/* Hidden frames have no timestamp of their own */
+	if (param->p.show_existing_frame || param->p.show_frame)
+		amvdec_drop_ts(sess);
+
+	amvdec_write_dos(sess->core, VP9_DEC_STATUS_REG, VP9_10B_DISCARD_NAL);
+}
+
 static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 {
 	struct amvdec_core *core = sess->core;
@@ -2202,6 +2227,12 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 	codec_vp9_update_ref(vp9);
 
 	codec_vp9_fetch_rpm(sess);
+	if (!vp9->has_keyframe && !codec_vp9_is_keyframe(vp9)) {
+		codec_vp9_discard_frame(sess);
+		goto unlock;
+	}
+	vp9->has_keyframe = true;
+
 	if (vp9->rpm_param.p.show_existing_frame) {
 		codec_vp9_show_existing_frame(sess);
 		goto unlock;
-- 
2.43.0

