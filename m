Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628497;
	b=bcGyruRTsasp/37/va5RKtxuHFJ3EKWwdlm4HyymgVfe2hhvCjbVgQsaZKjLA02/LAqE
	 drmMwrHoJ8Q1vRKh/5XG35nmc9D9uudaG+Lmy5nTWI+lOOfpv1wEYzWCuTvwTRuuB9UQz
	 YrKbo8ldkWHty673q1swvdyuuf7KbXiKGZW9/hifiFdqB4CVPYWjWhv1Qr65I5iZs2za3
	 io2F6pD6RKWUXcCoh99d0A89VsxNklXGH5r27CM1IEnX+r7J+CxypsSnJHPEkWLiPK9Py
	 cu9xo+F3LJwrTdo/n+6mB9ruls0+Uvr9RE+SgE1fDkfN86AfeWw5oil/9D8PnfmKIvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UKASOAjPmW3j4y38DCE5a2Jan9mZlsXye2TRqap+4b0=;
	b=xXrxfeacX6v8YWfhn7bLpWA1TMI6f2iVoDZsUGqMVuuZwHqqoowET0ZGNBcRzfLszuKO
	 xlfib9odiOHpYcuCzreFCqUpywzXNJfzuTzOefJQRw/ZuIxAxqJjovvc0Zf4lKStZTfgO
	 2DZ0r+VqYe2SuFLRMrPTAyN66YLAOUjlirzUD9A3mh+d9UR+qcZUhJwhRDymJ98ZXOK70
	 XEAiCqiwoGYv+RzLY3BTnFN2r9LJ8Z94YRw28aHnhnahJKdOvNnvhQ+dlGFpFrv6i6DKB
	 8czLXgKQygO75oeVcTifBDzmcczua9xsHiEmcF7SOIc9FBcX8WFgfb4OQBQf6dR8NRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgfEYk+X;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FAE606A691
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FAE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgfEYk+X
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so336038f8f.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628495; x=1797233295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKASOAjPmW3j4y38DCE5a2Jan9mZlsXye2TRqap+4b0=;
        b=AgfEYk+X2I79BlPGqIqi9oUV4U+S+FQPfAnZamah2yO8mYQ6mQ0S4ATmSZ86rvRCvV
         TR4A+hbyUCDUNmylYWsHJR6c+j5zKD76tE+jZ/Tf191Qm4r5XoBTKF2MTUMOYMyCz0Wu
         6vjNLJU4HFXwC8vKqGfnA0uZeKvtqhjCW50eQduCGuifh6McRWFyW1frMIGN8BiW6KGX
         JZm0QZvNn2b4Ltwe8fcum+oLyYz0dgm5DOcY0hs8nHW++v4QyRnfwyD/O1uhhSKx0Y1U
         IX9Tg3mucT+SwQ1zaU9mojK7rgX227Yg5nAxZKNrn7O2b9F6ln9d2J8E7BIqCdfleQjW
         BckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628495; x=1797233295;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UKASOAjPmW3j4y38DCE5a2Jan9mZlsXye2TRqap+4b0=;
        b=rX+FzVGK1pRsn/Zqc4p7xzJa4paSsawKyvV8DTuiw0WbrSb0HyqHFnDDTDnY5unQOQ
         GpzYPk6KQ2SIRokMKwGJyqxTFJjtFpDEgeejBfwi5nM220uHzGLjQe4Ys8gxnFAqVutj
         LiNI1/OejAL7sx9S/6YhcHnhLXaAskPmE1wGNx0Yxa5zGX8MyZ8a4+TmLRDhIrvnI2g6
         Bi3C+xRL97MvMBl6ADukZe+JkkNqI3tfMdYDHjos+urm8x7irnABS+sgwCUxSgeGxSzQ
         f1HXsqkGqpBG3u3D6M0JTAxSQo33KxZ2rKwlwUheuCsiH7YGjGG15C/dE+8rXiE4LW4q
         OP1w==
X-Gm-Message-State: APuU4Z9XkzEFSGXOTyw3FD/stM5OwSSksQORbCGUv9JH5ec65HolctWN
	Zz3gU3VTYm88NK3UPPn8xBUyc4i7G3qggWsfaSLNw4f8uz0cByAlK0PgJ8+eNmPX
X-Gm-Gg: AZFdTZc4JU9wrsgHi7TJLntWzuRYt2ZpZGAFYS0Qha5DFiohxGYa//XYQ1UtEMy1Stw
	P1GMd2Ma3pib+zwtqCAN1ModIS6EbEUcyMix8RquDtZ27BWT/2DY8s+gpPCjVH+CHu3kN60EYCh
	VUKn78miBMBiqPgZKXHkGF3Pwoi2niO5ORLBk2+uiujLKh9NSK/3ogN1HMEEIOe7yqAhKENWEES
	8qzNTtdnMPe1c2LbDO9CsXp2i/pcNHJWrxMVpzMpSFP6Olq80lSK6uCKQWQsE33V+eUzUFawbxr
	uq32A7ek6FZpUBZOxB1G8fl4MUIIBFHKlYVZ6vjV91+PhH105cSDkMbCx9VcHSMpQrxCeHlsa8E
	anqJGjlFmK4Fm1JRBA7GtG+6X353EG7lvhXUSDievgak1itW3g5Xgq15nXnmZhlLBLdPlcPXIQ8
	Wmuk1xHbI3mP12CFd0XZDvMqaApVcwsgIvYfjGauNbeK89JqD+nCrx3ASRDb6FYvWEqoFP6eEBg
	FEr/x/sZoDz1AykWsUTuHGFXlkD1lQHNxsMIsvysJ8sdBWoVyC5UaDXmj9CoI1prbxR+W0aY3g5
	lpbLiEmyxkK4gmdEJPO3HzgFR3lOexDOKKZYVbj4f30+SVqnT44yecsNnJFv6sylTIspQwV0
X-Received: by 2002:a7b:c7c7:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbf10ade1cmr95935285e9.2.1796628494730;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm275458255e9.12.2026.12.06.23.28.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Valery Borovsky <vebohr@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] media: rtl2832_sdr: power down on start_streaming() failure
Date: Mon,  7 Dec 2026 10:28:10 +0300
Message-ID: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

rtl2832_sdr_start_streaming() powers the device on, enables the ADC,
sets POWER_ON and wakes up the tuner before it configures the stream.
If a later step fails, the error path frees the URBs and the stream
buffers and returns the queued buffers, but leaves all of that
switched on.

vb2 does not call stop_streaming() after a failed start_streaming(),
so nothing powers the device down afterwards; it stays on until the
next successful start and stop. As POWER_ON stays set,
rtl2832_sdr_set_adc(), rtl2832_sdr_set_tuner_freq() and
rtl2832_sdr_s_ctrl() also keep writing to the hardware while no
stream is running.

This can happen, for example, when the device is unplugged while
streaming starts and submitting the URBs fails, or when allocating
the stream buffers fails.

Undo the power-up in the error path, in the same order as
rtl2832_sdr_stop_streaming() does. The buffers are still returned as
VB2_BUF_STATE_QUEUED, as vb2 expects after a failed start.

I spotted this while reviewing the driver's error paths, using Claude
Code as a review aid. Compile tested only (W=1 and sparse); not
reproduced on hardware.

Fixes: 771138920eaf ("[media] rtl2832_sdr: Realtek RTL2832 SDR driver module")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/dvb-frontends/rtl2832_sdr.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/dvb-frontends/rtl2832_sdr.c b/drivers/media/dvb-frontends/rtl2832_sdr.c
index 0330e7f08..6a92fc8f0 100644
--- a/drivers/media/dvb-frontends/rtl2832_sdr.c
+++ b/drivers/media/dvb-frontends/rtl2832_sdr.c
@@ -913,6 +913,23 @@ static int rtl2832_sdr_start_streaming(struct vb2_queue *vq, unsigned int count)
 	rtl2832_sdr_free_urbs(dev);
 	rtl2832_sdr_free_stream_bufs(dev);
 	rtl2832_sdr_cleanup_queued_bufs(dev, VB2_BUF_STATE_QUEUED);
+	rtl2832_sdr_unset_adc(dev);
+
+	/* sleep tuner */
+	if (V4L2_SUBDEV_HAS_OP(dev->v4l2_subdev, core, s_power))
+		v4l2_subdev_call(dev->v4l2_subdev, core, s_power, 0);
+	else
+		rtl2832_sdr_unset_tuner(dev);
+
+	clear_bit(POWER_ON, &dev->flags);
+
+	/* disable ADC */
+	if (d->props->frontend_ctrl)
+		d->props->frontend_ctrl(pdata->dvb_frontend, 0);
+
+	if (d->props->power_ctrl)
+		d->props->power_ctrl(d, 0);
+
 	mutex_unlock(&dev->v4l2_lock);
 
 	return ret;
-- 
2.56.0

