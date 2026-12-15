Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341619;
	b=SVqdX1XF4UnC1KuXggS8QhDiDZJx2LQ4LnA3KfI15w6KOPDsJPH0aCEBae/a/xo9iWuq
	 GMulerJvzHMGa7CPanLcm6IYSlN9GGX0j7entchZ/iFb5qP9JYH3g+TwOQshkO717LXFf
	 t0fLTNDDQc+u2XBkOgFmG/01Xc26d5qdXq9aSQvwoq0oiSo9BZsFgSJHl4sJQW7rRYGtC
	 vKZUyWSljRNe2rMPgq//jBsVvUFAtoQDXL96ik0dshXPyn6Psm2fhK4nzw04eCeS61NLI
	 WyvLC8cL2/RoseaZHLlGt6zgC+UHgsB5tLlfWVxd9r13ei02rOWh6uo3RDfcfqzwXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
	b=SjQHrynUEW5dTun1XzJwOq2xTFYw/IqkI4+yEdfLtWCYShdf8HVUjoGifpioBOgiqCBD
	 9pHqTYqk7ohyIUpF6dhL3+nRL3xpB9i9gVCMtVTBbX54JTYo+fGCPr2eRsXSPzeQvoo78
	 WFkHqrWhIjKaGqUeGvX8bQrUhlyyyMVAFA5f8Sy8ce58kbMZfk374Q5h8BQSO7rweIxGs
	 UG2p+1KZ25Fw28rAR3S4xtUUIrfqXP0lUQOSV50BpUd6aYzXE/w1k4T6m5mfg6kudiTAp
	 yosKxbcU4p09Kv38QZRXTypKDHt9PebiFUydBERcmX2jNIjfZLklHCLn+kPPrXF6qWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkfyKOvu;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE80606A331
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE80606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkfyKOvu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so627185e9.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 05:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341617; x=1797946417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
        b=TkfyKOvuW5jKxABjl/SVQAbXNIn4VXmhX+LYiIQudn8HcK7FtfGRRopm1fJcMmKdFO
         cGniFmWQhYymEPHTyQOMpci/BRdwEZcKWNWVU4RQPSiyYuaAsgCx0TyHr3NG3j3eL/MR
         hV+pY0nhRB8iWDD3LuZhjphDrtITP2ioU+/Ja3d5rx6PfcW7SxMyDoF+IDhCGKFzQJ+1
         LWqjD/XKp+V1f2Jj/VJoDacTCSYO6pfrASiPl6nbJtV+XyVzlffk0iR2Cq/IOcdEYlOr
         fhhlm+QY7V6Sq7fMFDKCPnwOFo1kNta8uxHIeNzcK1wI3SOJBSzmTezwzPCuMBaXIq5r
         SvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341617; x=1797946417;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
        b=nFsyK8bZRt5rkfErqB8KEb7nQTTHQ2olEl25NzVCHvpW/+VIfyCHHBjBFruXqBxwWb
         pfXx7McrqaaUmH2HrlRvJkmCq3yhLjAbKWv7hhH5h/vC96Mkp8fuKX1i9wQtyMzrV3pp
         aNrQ5DYYoyA+iHfzMYa4XIudNWgdrywgqkBawaWoQ7wFmFpvprpJkVwGGZnV8poleIZf
         fgRpzg9CcpHsy06XOdIb3TboTmpICK+1jY/lS0yQ/HRJu1vkLFvuRsl9dI5WjYnrZfHT
         29BxTALsY1o17rgyc/KoEk99V7GOxnF8Y5OdZAsWdaSNQhDajxXkXe+DSQcVssNK7HAa
         w/yA==
X-Forwarded-Encrypted: i=1; AL+hErFka9AbX4cpYK3J0bQl1cVp2EU930jwcDiPCt/vagoa0H7zApiQQJDudRYrIt1G+IbKtHl73BkdBftjRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaAHNKmFvACkIyV8IuKpfj6DQlRnAstmW36WxO7MydTwHMcFy4
	BO8/XDGf3lKEZLkf0K6Xg45zod/Yx7lzSNOSZ71mPiOpbZNH9ulzD1KUrFePyGrCouI=
X-Gm-Gg: AZFdTZdEmE7egHR2dJmeIlkwmzEJHjPzP9fqRqIAnWx8dtnYs/zhQRiudPUsZdzPmke
	qWWAtoIhyn5KUr3oo7T5NmCYu4RcdawMb165iQkxGKLgKwqXUYgvSialMALgEhmco05qxXloyO8
	Nv/LASSxf3/BL6K83YKxeKxncRfu77Fx4qcORRedYd5ZNoPh+OkkNYy1FGsuqbHS9L5fCGb2csq
	tmVCGSf98R+eOEpmDZrC/cieBXUqdEel86CPapzV3GDVfso3T3fKygKDEV3DfFw40y+grgX+hco
	gfIiWliA7bgpX2T88zx5lZX4395PQ2sN0/S4DoctAHP03ZHMaLb/2bLgLyi5r/D2QagT7FkDNU6
	oL6iiSw6PJ1RjNDycNnlL0fOnjbFjvBs2B5SDt+zZ0Eu5ldxoaxIuqjdF+oLQ2V/KGba1+K1pUr
	0wZjsOH81JUyCa4GYmzNaYz+h3DSn5ManztEBgXiLW2wo3qysK8sg7XBewcw586s8J3o3s126iR
	KbV+xwYWUQSFupwATNUBuIIL8rNxc+PftHesj/wgmXUdO6ipQVVksrQthtvpY1+iod+OJM445aD
	L+3ZtONgegprqujGWzrMELbDtZgykonVC5HzuhSNjykws8b5ffA5SKcLPbpiovzOAr2/AS5phsX
	P0jM=
X-Received: by 2002:a05:600c:2d81:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc2e5c2de0mr162167205e9.1.1797341617375;
        Tue, 15 Dec 2026 05:33:37 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm56272175e9.0.2026.12.15.05.33.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 05:33:37 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Sean Young <sean@mess.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: lirc: drop the lirc_dev reference in lirc_unregister()
Date: Tue, 15 Dec 2026 16:33:33 +0300
Message-ID: <20261215133333.66860-1-ahmetbilalyazicioglu@gmail.com>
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

lirc_register() initializes dev->lirc_dev and takes a reference on
dev->dev, which is dropped by lirc_release_device(). However,
lirc_unregister() calls cdev_device_del() without dropping the
reference from device_initialize().

This prevents both lirc_release_device() and rc_dev_release() from
being called, leaking the rc_dev structure, raw event state, device
names and the raw event thread's task_struct.

Restore the put_device() after cdev_device_del(). It was removed by
commit 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more
than once"). Open files keep the lirc device alive through the cdev,
and lirc_open() holds a separate reference on dev->dev, so the device
is not released prematurely.

I found the leak with kmemleak during repeated unbind/bind cycles of an
RTL2832U USB stick (dvb_usb_rtl28xxu), using tests scripted with the
help of Claude Code.

Tested on media-next with KASAN, kmemleak and kprobes. Before the
fix, five unbind/bind cycles resulted in five calls to
lirc_unregister() and rc_free_device(), but no calls to
lirc_release_device(), rc_dev_release() or ir_raw_event_free().
With the fix, all three release functions were called five times.

Also tested unbinding with /dev/lirc0 held open and ir-ctl blocked
in read(). The reader was woken with ENODEV, subsequent read() and
ioctl() calls on the stale fd returned ENODEV, and the release
occurred on close. No KASAN reports were observed.

Fixes: 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more than once")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
v2: use the full commit description style for 7e45d660e4d4 (Media CI)
v1: https://lore.kernel.org/linux-media/20261215120845.56327-1-ahmetbilalyazicioglu@gmail.com/

 drivers/media/rc/lirc_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/rc/lirc_dev.c b/drivers/media/rc/lirc_dev.c
index f7b8f1f66d9b..34f0dfec2ae1 100644
--- a/drivers/media/rc/lirc_dev.c
+++ b/drivers/media/rc/lirc_dev.c
@@ -790,6 +790,7 @@ void lirc_unregister(struct rc_dev *dev)
 
 	cdev_device_del(&dev->lirc_cdev, &dev->lirc_dev);
 	ida_free(&lirc_ida, MINOR(dev->lirc_dev.devt));
+	put_device(&dev->lirc_dev);
 }
 
 int __init lirc_dev_init(void)
-- 
2.56.0

