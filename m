Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336531;
	b=bGbfZijkRpBqem3SDWrtmXnet7bDyhehO1OD0rCVNLwDR/UCbu2rHjc9AMPxQwcOkMDK
	 HJAs1dHVCT3eDaNtQDuxUqQAXA4ro+oO8G+lI9LM14gb6UZ+13ATgD4y6ayOsQ+519ZYE
	 WBpSHIMpns0mhW1GbxGGYcuyoQUHcwbGkYUoRbrgFhZO3UkFsWBevRTSnYRMPgH99GjCq
	 xbTcEkaqugHF0PbDLOkRqON+9bWFCDvBZq27KuSaxkbUgK5YcKok0MGQQpxuSm6zYYOyT
	 SYvvZlqnTrYN278mnhmmeINvIWQVtQtAaNeWekETYKan/jJIP92mikbTtSZ4njVBfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
	b=uz+7ny6jMSIj4ZLG1x3ghuTc6sYtluzJ34c8D/mg3sUR5R94s3KqH9Ge2knxTWFUASpy
	 0nGse/JoQkQunvwtolYcqHljh5EZi/8FytAuu0QMTyRvYaEa5V5YiRi6flE23CZB7mDAD
	 YbxK7eE8VvcXGqr82AdD7DC7/nptKdhOzastYvAREHun4qF1pXoXXck03YkJ9OimuF2y6
	 q93PU7PVekryG/ftLdNuLv7qkfmBj0X1bsGhinlXuivtuvCthKEQAAcx4TecJkWFjZRVx
	 WiFmm1KwZP0hdHOMtz2IGClGO/DwQGiXh2RKChFUvSEthODGbjWzuf/cto26z1laWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2RiDa3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8981C606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 12:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8981C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2RiDa3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so54078f8f.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 04:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336530; x=1797941330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
        b=YI2RiDa3WnsISrLpsQGx/fpOt/VaE+id4zKtSI3fPfCihQ9noV7rUDAtB+QrKvDyiU
         fzKe5lCWThTNbUcmUoeZAovsDXdsAJIQXJJ/ExKAb1CDIW6iygD23Ln3H1vogv+sAYJF
         GGTXh44VXYQcJrYnlBybhUyuhoEOwlqy8JOqUgRAXhT1xHHeFo9ZlYh/wFi+rnQuVdER
         666VBymcSkiBazQruh68jjepdhz36MmkcrPlw9Ip71VWwIUMjNwNzEJ4eVaWu7mYhd+p
         WR9RakCGw/3cVJnOv4u8TEK3giH/vb8e9Jkn/5r4iLec2AsbVerOYsmimwXiRRuxQEwa
         sfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336530; x=1797941330;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
        b=13cZJCyNgWYw6OrIT2ZXQb72bSp2cMI49QosFa2Q4ejUx2wt90wIFSJ90ejaosqqcE
         jP2YDf+wk0RqKYtpqCInjlK+EkO5z85Zg1J34E9tPm0G1lZdZpWgDSUhhjBK4sjOZ5Lu
         1+rKZYCuzyHankY8Dni1drYd3/0DLmtND1yXFyriGaXDw1sx02TY4/VvUHLgMAbXJD5q
         ASW8Z+aZaoW9Q/yAAvkAfHbTdAz3BfRy1+7fKk6QesNpsDRr2hwITHwreQ7Ujz6BCLlK
         VfuqXHCgwvYILn1zBXWYKymOv4jxrnYFiY7YXS4oov/6FmfwlDAobmPlKJgoeJnGeS4U
         FTTQ==
X-Forwarded-Encrypted: i=1; AL+hErHY6zU7My7ZcHYC3N3swRP3QU6WqrjhVCvaGddmhtQvVbWJ8XcHmFcvI6NS27ssezYrPHy62CO3tRqvIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/0tWIDnLWC+XVwnwrB8ZYJk8cAuQxuR8oUTwG3sMJ29GU0z+Z
	OvsHVG6BYRHUAp54+EEut4hFSKZni/CQiMNheo7iZUJQ5mOVXQTI+63rY00q8zfG/Mg=
X-Gm-Gg: AZFdTZeHVLyN2icOJua25QUqmi4k7Im3Cwn34gXn2V3fnbSOwY7B1xC4/L9od9KLqb+
	LTwNeIhaJESubhp5emWHRvc/bk/DHygF/vCvfcRjnnoBbl0JB+XkVm4P6fPJbqvdda651lCc6Sk
	lX0LL7AnF08WuBU3kBIhmWcflK9dMuT+Sa7qiuZZ9pmsP4Gfv1S5L9X8TMlMopvPcw49zQinFRQ
	rEbh73s4KSTHG81pPrBunfTRBhx5k4OVI5dptP6TKvfWUp+HMjZiYGB2aTP95hQQZFBE7932b0/
	r+jAh5rhG2uBmnKkvM+UYcyXZcLMygA4SRDOW08tJ3ot4LYmQuDUeCtQE/zG+NBfH5kSxiV9uxf
	JbhYP/kU4TY4FP3p4gcIVYDVa/Oa6v/QxPz+tZSlFk1cZD4Jlti/k9wVu5Wixwk4GlFaDY2PxEl
	62CAJNO1hIlJgM1+6mxQNoawkZ5Fz4AiwEJmQmJXuzhQdy7cymajoT1UqZ2WrlLjU/501q8heRr
	pbLv9//TDuPwx9WySxPxikoEjMah/Gs1lKM9Qr43SFqhoBCmhp7QXHKozcCTppBtPgNtjR7ahqK
	k5ywu3p89VL4wO9WaCpOK89JNYcx8T9iBpXGZph8Rho1iEN/4fUJEqqMy51d1tLCH6B5walWy/K
	m9pM=
X-Received: by 2002:a05:600c:3f14:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bc3acc12c4mr155671235e9.2.1797336529761;
        Tue, 15 Dec 2026 04:08:49 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm59243655e9.1.2026.12.15.04.08.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:08:49 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Sean Young <sean@mess.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: lirc: drop the lirc_dev reference in lirc_unregister()
Date: Tue, 15 Dec 2026 15:08:45 +0300
Message-ID: <20261215120845.56327-1-ahmetbilalyazicioglu@gmail.com>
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

Restore the put_device() after cdev_device_del(), which was removed by
commit 7e45d660e4d4. Open files keep the lirc device alive through the
cdev, and lirc_open() holds a separate reference on dev->dev, so the
device is not released prematurely.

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

