Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825655;
	b=DsP3CHBKHHbNAbV/WyBdzRjaQLR+sBR48Op0YBn335K1vLLzdnR/xGAzrkjQ9VlsqBSC
	 rZ0J26oX2HRbax5qZ81TOcUIIfZfgaLtNxGq+ss8kGvkI6PtB7hm1eqbaKnYUM4Vkd19z
	 +w4CIirqZelvET/NBFePapPpWjffHiyD5ajAlgUntZxX89GMTvk48BiM856Kbqi45vKG4
	 wSLkUZ5EI8lOpSm+rru/WyNERIjO7fVi9rjfVr2B8bpjd4IWsYeSrengCQbb3BakHnBZq
	 faOkA+B9yZLXOy8ocjqyTF9KL+PibC39YEHWvRRPHFFxk6CaMD/+85vKbwt8udEKSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
	b=iD14g/ehvzopAvMvUeCPO49mrTN+lQFqazo8RvcD4tQv9vxdUKJEEfMa5QbZzUfmnUrX
	 9RYpsfPyPkBGTvCYnCxKoZqYAE3Zd3h/0CoKwU8CM/cxKRVC86ORsDJJ8s7A6pz+6VS5P
	 cr6De3KICIKKheb9aje/aVRb6xAttalpIgo1lReg7qL1X5CgJoqDVSC4f2UqcPNhQKire
	 hp1dfeUGGS7X9AAP13HQSVwa/pbWDwqgNjIYy0SK02EHMGlR0/TBji4tWBvmTTxJY1tbq
	 Y9sUEIQ9RJsu9tKARQspjj74eJ3d1CD3f7W007WYgTo9FcUbXMTbeWdVSvhlHneGNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9GBEYZP;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2D0606A68D
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2D0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9GBEYZP
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3126683f8f.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825653; x=1799430453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=J9GBEYZPNmn5DbAYWAYAYvEJWuY7B2zkjQl++Q65P2IgdsTui9V6M3BvPhUTX3//3A
         axSu/J7FOu0mQh7fbIHXkCxQBayKdTeMKc3vqAC1BAH/e3Etu5tPv1zDEkp7FDrqSM8/
         0Zh27l14V4oGeRbFvEFaHXtHJwBQE/QES10afHg5Cn7g8elSC27GedyDiqyaTaWG92T1
         4NTZ6re+/DW7C7HkPeuBw13QRfgrmHfgKPkxF7AhyfDryQDdZEEqJNVVSXyX0eYT3vPM
         Dd7tPR7IbCo4DUkWasuQfDM3rQ3lvfEZeEf5IjPkxQTw7tjN42yeiQmyYQIx2ozrZTVF
         8CuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825653; x=1799430453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=HjS4RzGkhN7CJ0FZq2DqSerpvGaYxRH7we606AaReN4gtC4KKQBhNklnPJXQihsIB3
         kfC3hrX9Mcj9XrUpiHKPbB2sLVwXO2LrYW4F7ziHf47LDp7hJe0mihje4/vdnDwIKIK/
         dZHNU4L1kpaSlorrf1vnxJgBzbQokujY/Fwi6ZD191nU2gtbinyzra38C0LmQnAXmCSc
         9FRH76ewT8DjB1oCqOBOSSXfoA7X9nzj+rxOMc/WSZJIm3g4EDuzQOTMvA7Aj/Ljc7Od
         CO4Ki31WBdM0Jhgy08En8QLo2r7oyDliOZQCp8D6zpytil/OrOVcjm3siW9LoV/3J+P7
         rdbQ==
X-Gm-Message-State: AB4q+uFNG/BS5IGnxDB9ea+z50c5ep7RAPE3dFKOknx2FYI7egqzmOc8
	+sazATjm5I75jrgqB2SC0+3dUsb3LNY3p20XrS/d/UknldfpbUUWu39a29Zlfu/5Pss=
X-Gm-Gg: AZFdTZceIlqProD1I8eCONz8CqyBcul+6+EkS1DwqiQbNcIXiH1PV9eLjsgbFjPG/DO
	oiv2RbhR7gPQrY/sJFSOCvpKrxmek3KYAHOwsXUKWyLVZGgsusTGl5qLKOeW9nxH9WliAWVmKm1
	1yzvYcOpfbtvPa+psyxici3sc44hrVHlakpMuaHvR/mXz1tbguSR20ynMIpLJ8KNIuTAb9euGdu
	vRRB//Jip7X4zxIjEpP69fpXIaApgkut6kynsJm4XRuBU4XvBRNOy43QANfACz9xyGMxJ2yj9e8
	/gLwse6tRFWRxCElbJo0N7LQPAtVLTgg/LOt5O3zd72WzrvoklrcbGHNKE3+/ARBmUQT0FKDk/L
	2OuNahXAt6cFvtDc2iO1GRTTNmthLZvTUjUNwS2j4fVErfawppgG1HM12sAytY6PHWEUiZNr1zu
	qvuWDo8a8iH8fL1Mh8lhuszfqweSs7mAvPuptspuG2J9UE9mNL7UPRBPcqO3CXnTyam5hYTq1Zz
	Nb3BjqovSR8AlIeLcP0bqI7PgojohoZwe0SEBQEtEnDLsMhStBz4f+kAj4cmXmfj/qAwSLrhMC8
	h0BudjhzJM77U6U+BrhhQ7VHgBgbtrvDNOlANoWSmDp+8NpSJQpg/JNvezprwmnTgrrJ9gSbd1f
	lPAhBcp41O1UVew/V5is=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr516137205e9.10.1798825653305;
        Fri, 01 Jan 2027 09:47:33 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:32 -0800 (PST)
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
Subject: [PATCH 02/10] media: meson: vdec: vp9: do not deadlock when the buffers already fit
Date: Fri,  1 Jan 2027 18:46:51 +0100
Message-ID: <20270101174659.883-3-sancelot88@gmail.com>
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

codec_vp9_threaded_isr() calls amvdec_src_change() with vp9->lock held. If
the CAPTURE queue already streams with buffers that fit, that function
calls the resume op at once, which takes the same lock: the IRQ thread
waits for itself, and no picture is decoded.

Note that the resume was asked for, and do it at the end of the source
change, once the previous frames are cleaned up.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 29 ++++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 263744f5d..de7ccfb27 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -438,6 +438,10 @@ struct codec_vp9 {
 	/* VP9 context lock */
 	struct mutex lock;
 
+	/* Set while the IRQ thread, which holds the lock, reports a change */
+	struct task_struct *src_change_task;
+	bool resume_now;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -1359,13 +1363,13 @@ static void codec_vp9_process_lf(struct codec_vp9 *vp9)
 				: (param->p.seg_lf_info[i] & 0x3f);
 }
 
-static void codec_vp9_resume(struct amvdec_session *sess)
+static void codec_vp9_do_resume(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 
-	mutex_lock(&vp9->lock);
+	lockdep_assert_held(&vp9->lock);
+
 	if (codec_hevc_setup_buffers(sess, &vp9->common, vp9->is_10bit)) {
-		mutex_unlock(&vp9->lock);
 		amvdec_abort(sess);
 		return;
 	}
@@ -1374,7 +1378,20 @@ static void codec_vp9_resume(struct amvdec_session *sess)
 	codec_hevc_setup_decode_head(sess, vp9->is_10bit);
 	codec_vp9_process_lf(vp9);
 	codec_vp9_process_frame(sess);
+}
+
+static void codec_vp9_resume(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
 
+	/* Called back by our own amvdec_src_change(): finish there first */
+	if (READ_ONCE(vp9->src_change_task) == current) {
+		vp9->resume_now = true;
+		return;
+	}
+
+	mutex_lock(&vp9->lock);
+	codec_vp9_do_resume(sess);
 	mutex_unlock(&vp9->lock);
 }
 
@@ -2152,7 +2169,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	codec_vp9_fetch_rpm(sess);
 	if (codec_vp9_process_rpm(vp9)) {
+		vp9->resume_now = false;
+		WRITE_ONCE(vp9->src_change_task, current);
 		amvdec_src_change(sess, vp9->width, vp9->height, 16);
+		WRITE_ONCE(vp9->src_change_task, NULL);
 
 		/* No frame is actually processed */
 		vp9->cur_frame = NULL;
@@ -2164,6 +2184,9 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 		if (vp9->frames_num)
 			codec_vp9_save_refs(vp9);
 
+		if (vp9->resume_now)
+			codec_vp9_do_resume(sess);
+
 		goto unlock;
 	}
 
-- 
2.43.0

