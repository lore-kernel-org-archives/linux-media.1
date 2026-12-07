Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626858;
	b=Y4tExHMJ+gGTiwXkrumJtfYkNQy9ovEkbLgt06v22tOGfGqgQx4bd+3+R5Xxt2hsDDGO
	 rw3yT6txFqZvMm7s5E7F09jTa53TN9xFX1Nwj1Uy3KF6Ye+X91VYFK8OkZ8PX5HZxzxim
	 OhUgh53X7yGeo+JVwYek92ro57VxIlvGwcz8NWKkTZpeLLi1E/LS96tkSkyK2jx7NL85O
	 708V+EWktcUKC4NCeXHAJnYU0OQHVN5GoMdCbMarIXFxt3MwrjdJv15JZ7QgiTEhAtPfK
	 Dzg6Cagp42UryUmwe5HdcMId3+i+GDJdCFlraOl7FBMMrNTucI8ZcjiSnzgLr+VJ4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScEQc9p/+QdDSTd3apKOh3Gwh/68Bnntb+opuo3ikqE=;
	b=4kxoGotc4jY1bXMmeqjPLnXGLct0PduY2mbKs4bY45Qr+7ARo1R5sUaMxBgzk7dIHqcb
	 qKJ/QJzVpB0zOnWxetMNJeLbt+vHzEzv1QlKCCbP2SFKAlyZ4DPeg5fHVSUoC2FuREunJ
	 hqw7J4ZfGqN+kEt2ZcT+C5h5wBjyLrlU6aK9x7qKcpSXFcCO/9lMu2dBZh8JTZf0qduMx
	 W4+sB+8sUCN8PSuMUFzKCngIqqfSzkpSSIxoamhhmjrK2W8YGbrP1Fxa9MfkE10LX2eGC
	 WUvqhHV8z1zA1+myRgsNnYMWVmm9jCn+3/YGCEpQiy2y/I9/RsO4qA464G6JWHrHBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhSUDZuw;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A62606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhSUDZuw
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1591934a91.2
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626857; x=1797231657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScEQc9p/+QdDSTd3apKOh3Gwh/68Bnntb+opuo3ikqE=;
        b=KhSUDZuwjffUeQb3gtoAuHhgp7+h0UfWstRETXF0BQh6/525P4OBmyXTZ6oz3+dwFK
         plVfagj8jzoPiewiVhNCg83VvYaM8nyFk0TzVwHwttvevsO8NmQ45CG5EnnC49UhO30k
         Nml6S/43WQnZHUUNrtbBfoNqKTEyJr1PvmyR3VDJnLur0pE7raQaO1+WhhQGiSzZtmoZ
         zw6vkkNEkA2onS9DIMBtGY3msJAO2XlrmBA58eMdR9OvTm8+/BTrAVKwpD6Tn1YBvemN
         twGLqMyfuxTFBT5n5QfNJ/4EE5RyZaMNtzvRfLq1HlA77O84H4j6a3OZANpt6xPXtGS/
         Y1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626857; x=1797231657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScEQc9p/+QdDSTd3apKOh3Gwh/68Bnntb+opuo3ikqE=;
        b=ct/t+vkjh7msKlIZFvHFIy6me43N0566JJsSbtfxZS5+YvVYk3eRqTEE9F4fR5YRlj
         tbt60zllu63BSvr622UrYtNV9yvtsTXM7B73MHYk/UpbBOe3GagQuPtP1H1X4yzjc/rC
         GtvI73dTcdqcHJpTsLhFb8Kxho9yryuEor1+gHK+bOdf7mhF9YPvIcRBJONEj9xN3Ivp
         RrbbObVSlus7g/wM1AH6i620qOrqkYgfS52Eo8aBMQrNIDWuswS3pGjjaIDS4Uq7771X
         H7yaxWY4R4zz1zBW5zgGeRIz4TqGBmEFGAScw6FNzpHmOnH2cdDLLoWPiApnr3oSytLt
         4Pfw==
X-Forwarded-Encrypted: i=1; AL+hErHZU0zvu0xxKYKA6RX+ZE2jPbA0z12zBXbZCccBYyhZEoS3NTmgFftkWQhQ5SVOSLcdrVBF73f2UPbKZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcmkLlufC6E6Enu4mmADobAvzt6B+hadkoYBcrs9BEQdKnYZZm
	iXXRT6tS8hRwebwc6eP32NmlJrGK+HY+PGlN7/2FCETl8WPpmv+vtT/o
X-Gm-Gg: AZFdTZcHSPWEx0ptEQ5+5nY3FzCHjy6iIUBAg+x/6lD2VAN2She72F3iPKuseuiy6Ve
	hV/WvID4bkot24RqVVV6ynBfpqdCaOkB00O8sdI8eJG6eHhTNxdDykOU+JbH37vnTAocYgI81WL
	9uV/K5RIXVfONcMtuqY8V2sGPyKoHKpelCUlAXxgv56BeEdzqnNFkpRK6ZpSReqy5nZ1VG7b1lN
	Ofa9r0jeiYpSP8TQKV0hekotS8S6asoO68u1hnC9kK7X0C9cFKUcn4V1jm/D4zvWMWeeBbQh5Nk
	LlUF1B8lje9mpv8kuRw1rMQqjk5O+qxQH6mzZOY8e4XCWL5BmT4b8Cvrl/GAgCw/XJmW0KqSQbL
	ka5gF3bW2CaIQll9ViTwl81XS6xodWYpRD8y9Up3rO3auoyBRmcYfhB5okLhE0yXxn4yBQ6K9Vb
	qfxKkysB3Ptgf2QEJJ65yKQjmKFOBQIqJf54r6OAPPAu969kLbSjOzU+nOEtXtvfSRGJThHHPiF
	1GOA4yBGJu7uoW0nfb6Fq5/OJ8VyxRsyi8d/dsEIwop8XPgAbK5/7LWVY89olFF7RSPTiOPVquB
	1KV75k6te0Mw9MhZx1xz95gmu99X+XqeJcfqEaHE6W3GQ+Pswk92Vxw1EVpGZJXSJA1DE18z8nc
	fKsakq8UEQDMDjLnJH0Dg5fPmheUnSDmBi2I32xntKUFYP6Av47AHewEv0G3negL8OJw=
X-Received: by 2002:a17:90b:2dc3:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b5e0539987mr7273955a91.1.1796626857144;
        Sun, 06 Dec 2026 23:00:57 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b7d30ccec0sm4316085a91.4.2026.12.06.23.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:00:56 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: chips-media: wave5: use uninterruptible lock in release
Date: Mon,  7 Dec 2026 15:00:51 +0800
Message-Id: <20261207070051.2593032-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wave5_vpu_release_device() runs from the VFS .release() callback, where
returning an error is ignored and the call is never retried.  Using
mutex_lock_interruptible(&inst->dev->irq_lock) lets a pending signal
(such as SIGKILL during process exit) bail out with -EINTR before
removing inst from dev->instances and cleaning up the instance, leaking
it and leaving it linked on dev->instances.

Use mutex_lock() instead so a pending signal cannot abort the unlink and
cleanup path.  Other close_func() error paths are left untouched.

Fixes: e66ff2b08e4e ("media: chips-media: wave5: Fix Null reference while testing fluster")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on x86_64 and arm64.  No physical Wave5 hardware
is available; tested in x86_64 QEMU (KASAN + lockdep) by driving
wave5-helper.c against in-kernel videodev/v4l2-mem2mem with stubbed VDI
and sending SIGKILL during /dev/video0 close under irq_lock contention
(unpatched leaks 1 instance on dev->instances; patched cleans up cleanly).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/media/platform/chips-media/wave5/wave5-helper.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-helper.c b/drivers/media/platform/chips-media/wave5/wave5-helper.c
index c3d34be833ff0..035fc04dc0769 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-helper.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-helper.c
@@ -81,9 +81,7 @@ int wave5_vpu_release_device(struct file *filp,
 	 * in the wave5_vpu_dec_finish_decode.
 	 * So the spin lock and mutex were used to protect the list in the release function.
 	 */
-	ret = mutex_lock_interruptible(&inst->dev->irq_lock);
-	if (ret)
-		return ret;
+	mutex_lock(&inst->dev->irq_lock);
 	spin_lock_irqsave(&inst->dev->irq_spinlock, flags);
 	list_del_init(&inst->list);
 	spin_unlock_irqrestore(&inst->dev->irq_spinlock, flags);
-- 
2.34.1

