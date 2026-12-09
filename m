Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780910;
	b=AFmkzrXIjpMy+/I2zIBC/EWbwnEgEnrAhnI/V18obYzOuLPwq5UeLmT/LfPjPlHzeDvx
	 xgB+Rd/7al4f56B+bT7ELtaYYxFCafKhFPUi01CuQk6QSXwNWnkkKoSHbD2VZ2mSOqC+h
	 4RQJm5W7EQ8hK7tNVvNjHnPoO+VkQmi47TpDOWht0cvH8HTUjifOn6RTrv03rWJywYzu2
	 mWtrlWdwYesInfsiR1FI50ACg1vYo8oMhuxCHXC2XHpSkTn6y0ynzW0IyTTmw5GWtUnrc
	 db+89PW8u5sqkSjoQDY0yLKlSXFtDnht+kIWuJZulGkNJR9xk58evH83S+z0cndpWTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BKCpmkZcnhDtO+BlP4mQhHhhE2m0nmNun6MqF5e1gPc=;
	b=Twh1AiBouSgQLvaU2W536OmE8TxL0318o3h5khYBbHbOfMo7tb6BYkWQY+m7Km1eAvKQ
	 7k2tfvcvAWj6QfuYFKipXbsushUgs+Uax5wtzUnEIuJWLIEtDtx/IAaf4PZTQdiWayZ+n
	 FmAZUMskhPiVRQw31yrJ9AO5croVD/x4GMtsUewsAszqGw0Wuj8O7h0aBEzz4zFvTtgV6
	 mp5m0P3GFuIhuXF3Cbn84Tn7/y3WJsvlxHuO79Hr34iXSMGG4xW22hh3vBkeWiYn5xW4c
	 Fh/ie5rYohHXkVStTNv8Dfn87y2kNpptBQYSqXoydzsu+B1Lm/XihL3gVwDVvs6tLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDKsrg7U;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E286B606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 01:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E286B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDKsrg7U
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so145878eec.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780909; x=1797385709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BKCpmkZcnhDtO+BlP4mQhHhhE2m0nmNun6MqF5e1gPc=;
        b=oDKsrg7UuA6YiOw0XenSA+nNFiNiBlGVSMHgOsWN7iD+zVDaExcL1/yIFuarcY5ANt
         4qG4KI6Qo1/uF2dE6GZ9Ky9UK0G/71dkfLiSXK8z3Iyl+/o2X3v70VZUkzDnCinLjZ4m
         0vjlfEPZMfZ3nKIQjTLOSwttz39TKpYaMdI+ERn0udzJ6Z05t5nLkc45HufcKFu3/gSY
         WKHImBOOKeK28QgNbpTBg168fqIOeKKizGptqZeMDFQO23Ufi6b6exjn6eJl2DwKQ4Qb
         Tau2xgL66mrgCGjRT7qLNEBUmBB1LymXMXhiT5oS7yGGaM0yOcOnzVBFhKxkc3c8Ol0K
         Ia/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780909; x=1797385709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BKCpmkZcnhDtO+BlP4mQhHhhE2m0nmNun6MqF5e1gPc=;
        b=wEUIJqvaSzUMi8MZ39LmwnAeDXrfir6yK4mmZTsQwfQs0SVt4c1YeWM6vcoaRSHkYR
         Q53F5Ixsq49f0RhVHarSrMy+S78JjFJ2oeAJqrcMSrZKfxOilwaUUvc8z39pyj/8WdcE
         nqt2jqYRXvBfYNaoRva/6dlFqWwhsVZ6xd8v/NJPf+U+VkwlQ+vCmbTD6WPZW0lGc1QS
         pgzvApb8B7J4D5/bzUKd+U2KP2HJvchUko3NQciZSeylEF4dfCyu9T7YqWcJplJuYiBG
         PScKktDdHZ9Eda2jJuREPYS74miJ+rvZNvhcOdoUrMUvALwg1bg+L4vIYu2CCODJo9zK
         Vd1w==
X-Gm-Message-State: AB4q+uFoP4JrmkhX5bv12k4d6o6QKAVlu+TJOPiVYTdoW1bV4kBGRrDi
	1CR+UaE0ykCFLN7FcAJ4PQyssO7rWMyiWDychhf3UO6O1ixolBuFqI5p
X-Gm-Gg: AZFdTZf2BUqgvXmaWo197DbEL+4I+jT0xUgUXypxJ6aO8KTh8gS96dxRjW55ZCiDNR3
	t0BzQQQaO2m3QE8xcZGKYX4yD0fXMgB6jCP02nFwGrJBNf/3UvFPZ6oXjc6OPZrmff+cMbBoE4X
	XAB+fwICBNq8zeGcbx4lX7jnY0363Y9VjRKbNnJxcmGzbai78VJgnbGTjTNbZAG9uPnkzyNS7Jp
	a0Dre8R8pQDEhNrLmlzEX2mHLv1k/9NfA5O9Qv66Yz5H68R3yIgUJFkgrSRKpcs608F+/cndUj1
	2mMNj6pjfNjoW4yJsncCF3CfFE/ZjqHpsGjdWIW+BTqN+Jj9/qtUUObikEsfVmtNBt+gE8R/lv7
	mA2wcI0yVYNLJyvNMnOQzD/n4o6MfAbWVNjaY9OVIGKqSES5Gf9Ugup9TSqn0qReeFQNmSgatXU
	LGEPgUcQUsOp5R0AgXMUhIZOI7GYPKKOnJxvj+AmedmLEI7xKTpbGGkO3tT3JE0pUHBb3GDhz4z
	/+7/U5hzvcAI3sHpfFNlfHk8k47CVn5XIGigP9OClZGq4Kq8tVkoRU4OgL9YIuxy7RWVpi1bHlQ
	M2up2HL9T5/fpJBCPindmFR6g7PKIieWFqjpqUbvSQnxg6aXYgH3rtl3sImOKxZx9a63KkgNK/7
	/WrFZr9Sh+4eo
X-Received: by 2002:a05:693c:23ca:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389bc5d3195mr1078625eec.19.1796780908822;
        Tue, 08 Dec 2026 17:48:28 -0800 (PST)
Received: from Stonking ([2401:4900:ca93:75cb:d7fa:f02a:4c73:f9b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm2236702eec.21.2026.12.08.17.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:48:28 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: dvb-ttusb-budget: fix reversed memcpy direction in ttusb_cmd()
Date: Wed,  9 Dec 2026 07:18:19 +0530
Message-ID: <20261209014820.14048-1-rokinthanp03@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Commit allocating DMA-safe buffers on struct ttusb switched ttusb_cmd()
to copy commands through ttusb->send_buf and replies through
ttusb->last_result, but both memcpy() calls had reversed or wrong
destination pointers:

  - memcpy(data, ttusb->send_buf, len) before usb_bulk_msg() sends
    stale contents of ttusb->send_buf and overwrites the caller's
    command buffer.
  - memcpy(ttusb->send_buf, ttusb->last_result, len_result) copies the
    device reply into ttusb->send_buf instead of the caller's data
    buffer.

Fix both memcpy() directions, validate len and len_result against
MAX_SEND and MAX_RCV before accessing the DMA buffers, and clamp the
debug-print reply length to MAX_RCV.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/usb/ttusb-budget/dvb-ttusb-budget.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/ttusb-budget/dvb-ttusb-budget.c b/drivers/media/usb/ttusb-budget/dvb-ttusb-budget.c
index 7a4d28c..07910ed 100644
--- a/drivers/media/usb/ttusb-budget/dvb-ttusb-budget.c
+++ b/drivers/media/usb/ttusb-budget/dvb-ttusb-budget.c
@@ -146,10 +146,15 @@ static int ttusb_cmd(struct ttusb *ttusb, u8 *data, int len, int len_result)
 	if (mutex_lock_interruptible(&ttusb->semusb) < 0)
 		return -EAGAIN;
 
+	if (len < 0 || len > MAX_SEND || len_result < 0 || len_result > MAX_RCV) {
+		err = -EINVAL;
+		goto err;
+	}
+
 	if (debug >= 3)
 		dprintk("> %*ph\n", len, data);
 
-	memcpy(data, ttusb->send_buf, len);
+	memcpy(ttusb->send_buf, data, len);
 
 	err = usb_bulk_msg(ttusb->dev, ttusb->bulk_out_pipe,
 			   ttusb->send_buf, len, &actual_len, 1000);
@@ -173,12 +178,12 @@ static int ttusb_cmd(struct ttusb *ttusb, u8 *data, int len, int len_result)
 	}
 
 	if (debug >= 3) {
-		actual_len = ttusb->last_result[3] + 4;
+		actual_len = min_t(int, ttusb->last_result[3] + 4, MAX_RCV);
 		dprintk("< %*ph\n", actual_len, ttusb->last_result);
 	}
 
 	if (len_result)
-		memcpy(ttusb->send_buf, ttusb->last_result, len_result);
+		memcpy(data, ttusb->last_result, len_result);
 
 err:
 	mutex_unlock(&ttusb->semusb);
-- 
2.55.0

