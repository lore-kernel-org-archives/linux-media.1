Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825657;
	b=OK+ucHgJxaNYn2sVnT3CI3gi5gTCLNFW6SJ5LRBAEyBsohTx/fxuz6nChEnbImTHlJKJ
	 sBq4MPm0CUl1PZRcd3gkzorPqOJeh0V4Y7xxrcJ0OfeDtMGyqBJaRAu3isqa5TlPdYF8Z
	 KlNtdtM65cDq0bSOGpMGRxge+cw0dFMhCavvnCpp9hBPdCLBs5YwjyB4jSO19ip+sEI/C
	 qgqixySzdNKLdb+qcLPowz3rwx4j2umR7jc1PxpQFu8UfDxcKVADS6VziTanDaEcqG2dS
	 rxDQMw3ViQP0kZxu2+xHr1ejUIn0C8Rpb5FexFvMlPJIqiSVv6CFP7PexBpFE5U6MrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
	b=bYKT00SB4ipIJyOvUgHmUZcWHceBd/bOGP3ZPOhRfXxnLn7wO9gM9Jk+O0M16d7U+DEX
	 2LVwiScF6S16bxxQK9Rb0Hd8SMrBKNlLaltE6ymHVOldS40Vx5l8GzC7hfEfyJ+Vw5b2B
	 5DQ4i9ZYyF8IqJtfY/MQasVyGC/Q391/7IvwwEHfSk+5T4Xp1e/0IlZPP+5k6McGCD9e/
	 co98Z3FnARbh2pKuFUF6WFMNzNYmniuMFW8a3aqy4rVjCz52wqlNaBJxD9kQ//ZBR9flZ
	 7cGpzsZSifi1vAXccGQhL8gklLOXomuo7h23Wv1+uDD6XRPwDPI/KOvB3GfKB9O3+LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+AESkiO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F255A606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F255A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+AESkiO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so56817995e9.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825655; x=1799430455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=a+AESkiOPVHQn8NwhhXaaOBBsCNdnBuWlBbX0G5dVGCHNMbd5QpXRUxEQIuf2EDRQY
         34y9DXAcUFAyoYkCWcRxsYP55eHQH7qLHEatHBWpNBhFQfkQhhT6R+0JqztJzTFxCHLS
         mpsurh3w7eyZzKFmbfCiEx5RHgOYdvm4NN5g2vZXnPgGYi68GtwfXPCwEN5+wglVV9cn
         bv37n3hkMuIrfI71TR6SeiPX7HxzSr7MKw3+493aKa4R42UE6dkZpRGeoBQA+d9sbQPU
         cSiw/iZcj9WS7DN0QG1eyQEXNlBECR+9f/gWs9eh6bUzSGria4Kw2r1dIaBiHnXE2iZ9
         nNng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825655; x=1799430455;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=H4Mdr4PF67qLuqMWgPzYdQgRSxP/q0X4W+H4tX588yPn8CE7PWOARU4PJRVkjVO4Wl
         xRt4VS6A+ctnF40GFx4FKEfr6ysS/CZY8G87z2MDo0SsQggXRP+zetdbiyV8RhmZfOAl
         yOx4Pxp3UuxysTaqqQry73utTestdyAWXZF7CYmQkRbmqjVgKFSZtJj1sNKB1zeavt5H
         R8XMEicl83ioJhjN8RAyxX5bUsspuTm8ulWIVcqGpVZk0h/4BMbl3A1xt3OlVYSiNE9Y
         2TrJgLyiFy+NKENUdQj755LTLf0G32bo0qqkcJfIAODZ/eR4dlkrlFYJn7pqpcSSpjJt
         x5zA==
X-Gm-Message-State: AB4q+uEq0LuvZ25HokfvLTWfk2mNL6IFg1qhcIMIDPA8Pym2YTP9X+8O
	BMz5CyH8ZL2KqneRiD+wHQU1DNVuMIUPiwV/f+LocyODGA2bkicWhY1in4ObAMZGP1Q=
X-Gm-Gg: AZFdTZcEum22MJp5D1I0jB/3cG5ZhFVkQb8zfkxNcGDlVmQ9buWXERFTHTf7nOjvzKY
	KMP2Alv5+ZiW9vZzP8dBf1qqmfCtDYRyStilfOjS39UKezBYvaLod0QTDezeGsIRmJWSsWFX0Sb
	NWFuCBRv65dMG8d4Edqiqew+Ws56Vyro+SkBvzVc8QQYvbKSJV9EE+vf6+Pm7ReQhGlIbnNVCtz
	cgsRThCw81MPKM4cBAa+6EZJv2RTxzeCEvODbPMSGZrdZTDxOWpRgS+r7ChHmkWb3WhMaePlNsZ
	WBur7ELlaqTswCrBM56LdxtxDp+9EUlAbf+G2xnASc7kuMU4H4RFt+So1blkJOdUOjyWMnKeDed
	OMvxy2yaXeIhr7/xFpcec95popVr2hfRW5g04Wi2OBjNOnTO01JgYJAlmQEjJHAWCNWZ7qkIdEI
	5Cfk05UXRz/x/Lbh+/w8DAviN+gtcghPXeU07FrEXs4tatHZepRZMzO+ms8UvRYkf6eMZtL0wmc
	K3PaLM0Q/BJcyHrcvQuQYVyiA49LOEwq1nZjMOQ8fCNz3FfK0+TlAQmTd0FrLwYJI3BT2mS+BX0
	eMjv/b6WKYGtwfoxzMB4LDuKEYqFZ3mPsWzD7vROQ24No1dfBToLOGXYD21RtlErfcyyuO1cuNT
	qC6ENMy8Jp0FAxOaOqY0=
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr508411015e9.35.1798825655315;
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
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
Subject: [PATCH 03/10] media: meson: vdec: resume if the CAPTURE buffers already fit
Date: Fri,  1 Jan 2027 18:46:52 +0100
Message-ID: <20270101174659.883-4-sancelot88@gmail.com>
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

The firmware can parse the stream header after userspace allocated its
CAPTURE buffers, but before it starts the queue. amvdec_src_change() then
clears changed_format and waits for new buffers. If the old ones fit,
userspace has no reason to change them: STREAMON does not resume the
decoder, and no picture ever comes. With ffmpeg this happens at random
when a video starts.

Remember the resolution the buffers were allocated for, and resume at
STREAMON if it is still the right one and there are enough of them.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec.c | 17 ++++++++++++++++-
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..7c7c8331b 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -250,6 +250,8 @@ static int vdec_queue_setup(struct vb2_queue *q, unsigned int *num_buffers,
 		}
 
 		process_num_buffers(q, sess, num_buffers, true);
+		sess->cap_width = sess->width;
+		sess->cap_height = sess->height;
 		break;
 	default:
 		return -EINVAL;
@@ -278,6 +280,19 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	schedule_work(&sess->esparser_queue_work);
 }
 
+/*
+ * The stream header can be parsed while userspace allocates its buffers. If
+ * they fit anyway, userspace has no reason to change them.
+ */
+static bool vdec_cap_fits(struct amvdec_session *sess)
+{
+	return sess->changed_format ||
+	       (sess->cap_width == sess->width &&
+		sess->cap_height == sess->height &&
+		sess->num_dst_bufs >=
+			v4l2_ctrl_g_ctrl(sess->ctrl_min_buf_capture));
+}
+
 static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct amvdec_session *sess = vb2_get_drv_priv(q);
@@ -301,7 +316,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	if (sess->status == STATUS_NEEDS_RESUME &&
 	    q->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
-	    sess->changed_format) {
+	    vdec_cap_fits(sess)) {
 		codec_ops->resume(sess);
 		sess->status = STATUS_RUNNING;
 		return 0;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..9af51da76 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -209,6 +209,8 @@ enum amvdec_status {
  * @keyframe_found: flag set once a keyframe has been parsed
  * @num_dst_bufs: number of destination buffers
  * @changed_format: the format changed
+ * @cap_width: width when the destination buffers were allocated
+ * @cap_height: height when the destination buffers were allocated
  * @canvas_alloc: array of all the canvas IDs allocated
  * @canvas_num: number of canvas IDs allocated
  * @vififo_vaddr: virtual address for the VIFIFO
@@ -258,6 +260,8 @@ struct amvdec_session {
 	unsigned int keyframe_found;
 	unsigned int num_dst_bufs;
 	unsigned int changed_format;
+	u32 cap_width;
+	u32 cap_height;
 
 	u8 canvas_alloc[MAX_CANVAS];
 	u32 canvas_num;
-- 
2.43.0

