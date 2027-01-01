Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825669;
	b=2Nr/HXdrhtsgVtX3W6bRy/vg1J0XOWYf2Whj7cNkEa+pZQD2s5hDGCImUHb0tVMMxUQt
	 ZaucppBcllrTh1aYXx2Hx7G+REDF7jLupQYrT+yBB9HA5pKvHU9CrnUg7rdRMuP10RiEe
	 Rxe+CpeUXMt0e9VateXGfm2PX/oe+BZ/QsbOdyZl9zuEYjTmESo4cuLf+zvSBhOFfL2vI
	 TCUfZOIEr1exjwYiu0RZ4EY3KEpZbMRg4qVTvqn36sIXit8D6vBdQ7gcwQirNImnrGBJf
	 WQP/GZoINhSMaCWYiyfAdCd/vQcvWCIHcbNruxiPMVfvQHvZqbJbHzYqehUTAclouaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
	b=LT0eUk5l/S/W2JBZ5PXB7Q6QmKpBvFSua0HEWZgPyR2D+FoWf5xO/riWL9ZjeHzSrZEP
	 ORK46FgLbs7axuFpnLUoK9psGTXNdxueQ6TdE9GK3r9n2MlZ/AKHlyhka5fdpybYfkQMt
	 6Rz67VudR5Z9f6csh+MbyUb8GBYiK8pTiHbvgv4B5lrvxSwvytzdKlifZn8AtrdlTzl+f
	 ZpPXbdxYrcPLGLgKOXrCgYRMKjfHNlodp3htHdcFWpjzbrnIOMHaNZpXH9t8dvOLWQPwo
	 xVbdmpaqdOkuGslES/xqtwAdU295DLPIdXM90T3blzJBMX1c8AvoPDuhm4uVyT8rR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHpjMJb4;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C8B606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHpjMJb4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so79114475e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825668; x=1799430468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=kHpjMJb4uKoX6CWxNFv0ejSuBRJYIDWu9uPnN0WVQc4HfznBMRxPMZh/hDlxOMJBGv
         sEBtirInEJi1BsRlbiKQTfLb4s+3qtL8ht6JQ6emLjkwWPFUh3VfkeHo9ISpPzB6vNwy
         c0qo230KHYy9TGOUISLOUw9CbY4JykW2FCZerXDnKLq4+arGpsnSBRqGgBtGtBMD9ZKw
         5qeGz1Qo1M/ii4XtHy8WqCgYtLuean/xk0pWWrGdjCgstB5FnPTkwkcMQB5bs+0tdkGI
         u9mxOBX/tiW0iomR9QCkb65rNkj83XSL18HSIk/afW+8yLky/tDZ+uNqlYmW02cBjeG7
         U2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825668; x=1799430468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co4nmyPAfdPHMysXccKwfv2jauUc/sMTW8OF4R1CbKk=;
        b=EhgKyizE6YyM/ZKjsMo0ZQqtm68G6VCsllYEovCIvMq4+9UlpNPctqm+C8FoIr7JHz
         I55crneRxYrD0RFBkKanFyH4DhzX7oCePkzbwOyj0qu3OvsX94rW3yZft0Fk1kMggGtk
         TarFfM25SY25nHWRi8N0Es+IwZWCH83gpJqHbolWtswj8gztIYhLlPVaTMxOgMy3pY1C
         MwCT1rZqMNqOIN+aJJ2LFImSMZwMLkpondzISRCWhEpUavrDQyJFXWFqCSsoezfcZhSk
         c3nRhD6HVb/hRhMPM2zIATFdboTSB89SPNDkENUmg1IeMx1bcZ3MH3f0y9FegRO67qnW
         ALkw==
X-Gm-Message-State: AB4q+uGWm4hRfEhiwdnXXYTzbQ2Islzzcbl8YNYgEtRGegN0xH0UXoX7
	lbjOeCy3y2vR9RQnAcTKiWCkxi/+ej7ZRy8943VlS8Ui6RomCPB5/rG1Cfgi6osD//4=
X-Gm-Gg: AZFdTZfgpc0PCCji1jHC11dHoYEujclwjtoCKzROUE1nX+o8ZPSXrqlSSEEceHVHfU7
	9RD+QRTPnOvpLP2lHX7z8agRmB9ffsMkd9NkGxwzemrup+ubEYbgiiYmte4uttzTzXV8lA+P8e8
	EAWdF/N3CEGz3SNRdC4sMkEk0BuNc6ulVaGVzPDuEUsh8Qsf66T6XOrCFLufYk5FYOIixexNLYP
	93Sh54yeGrzmXehVko6zxVEfq/19SgX7CVxZmoEQRkt0hSMVPV25yVQYYyUAurFGVLNPOQPgOOU
	8ykMFr7IOYiimpJ0WWmz2uK3pkCQOlviFlxMh1PYAPUdCUGq6FXvonOXw/iQfyLnZZFnfqkguZ3
	afd5TiTdmnV44sPi1TUirQQDA9nOeTJuCthjYsvE2B350IbXc47sBZBdmqy7s0Bc9AfFejvHpUu
	HsfI/OEQ79E6QDYJkqR4Im8kxu3GAPsc6XfL2RacbTa2ypyHrlkR3LFy6cSBMGxzNb3mXev28jR
	VpWJOMVHAuIMZDGRzyqcFcl09bfmlw7zX7eA9EZMjaO6JZb5DNhGOEiyR+GrsM/Uf1AYA3QXH4F
	a7LW0QE5qRfly7WIDtZNN686ZdYD33oSfLtHmoVHhCMXTIvmgGJhLeQ7T+CHUIVsuud0qG09qAN
	XhscXoWcbe5mqwzHCTfA=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr489715925e9.15.1798825667760;
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:47 -0800 (PST)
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
Subject: [PATCH 09/10] media: meson: vdec: vp9: decode the last picture completely
Date: Fri,  1 Jan 2027 18:46:58 +0100
Message-ID: <20270101174659.883-10-sancelot88@gmail.com>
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

V4L2_DEC_CMD_STOP waits for the decoder to be idle, then returns the last
picture. But the end of its data is still in the input FIFO of the
decoder, as nothing comes after it: the picture is returned partly
decoded.

Send 4 KiB of zeros before the drain. The end of stream sequence was only
used by codecs without a drain op. VP9 now needs both.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 10 ++++++++++
 drivers/staging/media/meson/vdec/vdec.c      | 12 +++++++-----
 drivers/staging/media/meson/vdec/vdec.h      |  2 +-
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index e49b259d1..908de0e04 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -698,6 +698,15 @@ static void codec_vp9_flush_output(struct amvdec_session *sess)
 	mutex_unlock(&vp9->lock);
 }
 
+/* VP9 has no end of stream code: only push the last picture through the FIFO */
+static const u8 *codec_vp9_eos_sequence(u32 *len)
+{
+	static const u8 eos_sequence[SZ_4K];
+
+	*len = ARRAY_SIZE(eos_sequence);
+	return eos_sequence;
+}
+
 static u32 codec_vp9_num_pending_bufs(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
@@ -2291,6 +2300,7 @@ struct amvdec_codec_ops codec_vp9_ops = {
 	.threaded_isr = codec_vp9_threaded_isr,
 	.num_pending_bufs = codec_vp9_num_pending_bufs,
 	.drain = codec_vp9_flush_output,
+	.eos_sequence = codec_vp9_eos_sequence,
 	.resume = codec_vp9_resume,
 	.dst_buf_queued = codec_vp9_dst_buf_queued,
 };
diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index 7c7c8331b..fd4c9769a 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -751,17 +751,19 @@ vdec_decoder_cmd(struct file *file, void *fh, struct v4l2_decoder_cmd *cmd)
 
 	v4l2_m2m_mark_stopped(sess->m2m_ctx);
 
-	if (codec_ops->drain) {
-		vdec_wait_inactive(sess);
-		codec_ops->drain(sess);
-	} else if (codec_ops->eos_sequence) {
+	if (codec_ops->eos_sequence) {
 		u32 len;
 		const u8 *data = codec_ops->eos_sequence(&len);
 
 		esparser_queue_eos(sess->core, data, len);
-		vdec_wait_inactive(sess);
 	}
 
+	if (codec_ops->drain || codec_ops->eos_sequence)
+		vdec_wait_inactive(sess);
+
+	if (codec_ops->drain)
+		codec_ops->drain(sess);
+
 	return ret;
 }
 
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 978c5d212..d692da9ec 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -124,7 +124,7 @@ struct amvdec_ops {
  * @resume: optional call to resume after a resolution change
  * @dst_buf_queued: optional call to go on if the decoder lacked a dst buffer
  * @eos_sequence: optional call to get an end sequence to send to esparser
- *		  for flush. Mutually exclusive with @drain.
+ *		  for flush. Sent before @drain is called.
  * @isr: mandatory call when the ISR triggers
  * @threaded_isr: mandatory call for the threaded ISR
  */
-- 
2.43.0

