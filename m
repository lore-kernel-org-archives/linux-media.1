Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487123;
	b=HKrJXYBhIhdNeVwVpugrPUo5vMibDAlAGdlrXXrdf8izUr3olbNVfc7f3sDfspgOKh8R
	 kQYSmRERvEuucLpi7+ONRKDZFRCtpWGyh0lWbM1v3ykomQ9ZMn3YMaV+qNI2E9hc/01HJ
	 fIV0ivVAfMWftO3kBwnzIDN0MAc2QOfws2RKN04aMolTORFvOQ0ghqs2Ptauegdx+J67i
	 4Vo2uPcHleiUmgbBCSakxmYmYEpfECszUdQgz2ZSFwzfVVdhs9qHMvUWU5qlEB/ZDKIW9
	 Hk4Hhh1o88NOVhjO1ZU8aHgbMoYnnJssHAS1mx6t9nN00gWPzTLxlLxXUlNMsPzx79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eTVOOZ1jda8DyqeDw1MO4+JonnqMDs6apN93XejM62A=;
	b=1yVwB7lsmnd1K6hajGNbHXEwg1iBB46BrjxzcCkXhJkgTEgHaPXTYLkYTwwmbl6VUjEI
	 KhYrWsUImJNAr+4u7AcNQ/TEUVwNseUFLjN+KL/9v4PlBk0dEY673KbkXqsOjluldGo0E
	 kd07bucfjDRbYzKR/yZY7JDTQ++md9iISLT3fBKHgNaiObc0JFqi328xDb6JRyvgc3r8t
	 YI3eT+AfFpxrPp/TN0LydUCu86AFbnaz7TEvETauPVGBn80mYa4fzfkRjs5snaGScc3Ox
	 U+Iu/nXsH1BZULG1wQzlnVwmk+c5zAARgKZ8vx6sZGMeF1IaC74Bj8pd6yoGWXlmbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASsoo0Sy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5B2606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASsoo0Sy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso300245e9.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487122; x=1798091922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTVOOZ1jda8DyqeDw1MO4+JonnqMDs6apN93XejM62A=;
        b=ASsoo0SyaC7xPLa4W6LNNObMxid+C7dirM8KE+KqV57A8OCwIeBVbFjJTT5NDAxm4Y
         Sr/+nfo9V5eebmiBHXwjI+IKaEwLmBubBVPE5yIR0OjbBVnGKyQhvobwIce9PGmfXRAC
         XgIZ3fvvRwEIjFumxotjuqZWagkGvcHMs1tZcYZhD/XiQy+Cu/+e2P1IQNkKnSS0U9vN
         ghSz4m4ET2UHV87OESLetujJFLpayxgKyVR9/1c5FJGKEe4o1c3OnEG4c3crUQY0BMhg
         /E8tclTf0X7xrTjwtgzzQt1Jt1tRsBSOXeIjSZ22670fHMDmCx78g5VF2QdRbI0K+7Qm
         Teug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487122; x=1798091922;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eTVOOZ1jda8DyqeDw1MO4+JonnqMDs6apN93XejM62A=;
        b=J1beBYHjHYf7AcG2ILwIEjpEkLZ7ahkGdIhydtzzvTAoP8Kzzjk8wH5DHv73qO34v2
         locpon0gx9vECmkqnMMxMHFC3d53Le+sWZ/Bxar3gk6kVOKSKVH9yKwRtEK2pIyN9GKl
         /zZF7NMRlgLMIet8hyNAKnrixesMCh6oble2+U/vk8A1qA5rjzqmEdu9zHC2KTJ81qg8
         aE08pPrnf2byZjSWvXNAsnm5ZQoQZr9/sNED418EiduMJhS44sAsbvxBYAkUZ3qGzXD3
         G04YIZ4MgjNy5CN47TxvCPIeoLbSJzhdfpFs8LZjHly2vgkfmlOZJSC1O8xfE62NR119
         rlZw==
X-Gm-Message-State: AB4q+uHCygLbH5yP+u65EXdcm57nU09gxf78aYC4lPDQ+woQv+fZRVQV
	lnojn0pPgVR6rg15cyUHfrqI7Bd4Ja4eYliUOmFg2wjlyyKtYQePzZ6DYPbZVgdiLU8=
X-Gm-Gg: AZFdTZe0onFy55SEVuWYl9priZgO0oanIClvk4/cQrj9UX+zK2hpIAQZQA2HFuUxyDr
	hTkeW6kNqcmM3rd/cJyC2dARRVTpy4pvn8TR07B17h08m2cFiVdnKv1rWMqTcvdVz/vFGIM4cOZ
	uRcVoazFncBhesyUHyVBRdManIWPlhJWDY/Ju+2BeeAOc5wTDblH8XGmb7XvUfyqrZehAj9EYPR
	L5GeY0BuUFdAD7eYdwwR/VtHKwfJyFVgrXSz8vfOAPtE3jFqFBw/bW5k/TBhISDAovrYLn//v+p
	WUXvw9hFx0akeuqk7m8QD4ZwZ2Oo7GeixzzVJF2YqwF5UxakGjwMjF8DBZAgF16fvmDZzCgvjbl
	XuY1udxzUzyR0DqbtvPyqUMyFz8maT2Vg/cRMCs8yxa5j0vDWS36oyuSwJR4OaeYew8EZRoJfyL
	en5/U9zPC1GJcJFhKBBUlWwbea6MOFsHDNI0wnR4bPAOk0QxAwJ35MTOgiEoFI0KcB+Ip1zIg8B
	gAHZJ0tQX5j8cpCdjc6O//Yfl44LIeJYwjCvEpRq/GxtTaRy/jEf/WODHVjMPHSDJ3pmcgxFXTs
	4xVn1idLNJrcj3Ve1OOn5/Cz8mY8OpvT0HxpmzUAr5pddn8RO+VFUptxC2gzGW2n5FEATKBjeIp
	KHFuiu9IpzBZHEwrfu9jKnnVfwlb3UjrFig==
X-Received: by 2002:a05:600c:a309:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bd9dee8f85mr8969855e9.0.1797487121712;
        Wed, 16 Dec 2026 21:58:41 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm42811725e9.4.2026.12.16.21.58.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 21:58:41 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Antti Palosaari <crope@iki.fi>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] media: rtl2832_sdr: fix buffer validation in queue_setup
Date: Thu, 17 Dec 2026 08:58:35 +0300
Message-ID: <20261217055835.91945-1-ahmetbilalyazicioglu@gmail.com>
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

rtl2832_sdr_queue_setup() overwrites sizes[0] without checking the
requested size when called for VIDIOC_CREATE_BUFS. This accepts too
small size requests instead of rejecting them. It also increases the
requested buffer count to ensure at least eight buffers, although
CREATE_BUFS should preserve the requested count.

Validate the supplied plane size and return -EINVAL if it is too small.
Otherwise, leave the supplied values unchanged. Move the eight-buffer
minimum to min_reqbufs_allocation so that it applies to VIDIOC_REQBUFS
and read() I/O, but not to VIDIOC_CREATE_BUFS.

v4l2-compliance -s on an RTL2832U stick:
  Before: 59 tests, 55 succeeded, 4 failed (CREATE_BUFS)
  After:  59 tests, 59 succeeded

Tested on an RTL2832U stick: v4l2-compliance, MMAP streaming and read()
I/O, with KASAN enabled. Claude Code helped with scripting the tests.

Fixes: 771138920eaf ("[media] rtl2832_sdr: Realtek RTL2832 SDR driver module")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/dvb-frontends/rtl2832_sdr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/dvb-frontends/rtl2832_sdr.c b/drivers/media/dvb-frontends/rtl2832_sdr.c
index 0330e7f0881a..1e46d658ea8e 100644
--- a/drivers/media/dvb-frontends/rtl2832_sdr.c
+++ b/drivers/media/dvb-frontends/rtl2832_sdr.c
@@ -440,13 +440,12 @@ static int rtl2832_sdr_queue_setup(struct vb2_queue *vq,
 {
 	struct rtl2832_sdr_dev *dev = vb2_get_drv_priv(vq);
 	struct platform_device *pdev = dev->pdev;
-	unsigned int q_num_bufs = vb2_get_num_buffers(vq);
+
+	if (*nplanes)
+		return sizes[0] < PAGE_ALIGN(dev->buffersize) ? -EINVAL : 0;
 
 	dev_dbg(&pdev->dev, "nbuffers=%d\n", *nbuffers);
 
-	/* Need at least 8 buffers */
-	if (q_num_bufs + *nbuffers < 8)
-		*nbuffers = 8 - q_num_bufs;
 	*nplanes = 1;
 	sizes[0] = PAGE_ALIGN(dev->buffersize);
 	dev_dbg(&pdev->dev, "nbuffers=%d sizes[0]=%d\n", *nbuffers, sizes[0]);
@@ -1376,6 +1375,7 @@ static int rtl2832_sdr_probe(struct platform_device *pdev)
 	dev->vb_queue.mem_ops = &vb2_vmalloc_memops;
 	dev->vb_queue.timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
 	dev->vb_queue.lock = &dev->vb_queue_lock;
+	dev->vb_queue.min_reqbufs_allocation = 8;
 	ret = vb2_queue_init(&dev->vb_queue);
 	if (ret) {
 		dev_err(&pdev->dev, "Could not initialize vb2 queue\n");
-- 
2.56.0

