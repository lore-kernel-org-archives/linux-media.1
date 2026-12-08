Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723643;
	b=GJVUBT7mno1cbcuYnhlAS4hMZM3S0E22roNO+ANYv3db82Y/6GXC0NZ7jsCNcnZU6Bb6
	 0D4vlmzeR+THdbKJ3EH7jf2y4hoJd2EC6qdbG2LFsEkv9c7v+tiXj6ZH6L0RBOcLDz1xM
	 HxijscBgxTVuaboY+9lYF1QTxZ2naO7QF8sZJ74nSrAbAq3qP+gl5Bn652InL+r0dJS0C
	 npWFaHOm2V9ns3AyGsNuCsWEmH/Mt+WVcHyJ3DvJaiHJggT9cHdiK2PfOcmruvoGNA5fs
	 LXp0zOsmDqsiHHuAjKDW6/hQd8J0AKl2wtUtB4mflT1VIBCJ284aJUY82VffjpX1Kkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
	b=lepHhdHMkFh0QVURO/wYGpaozN6khlwbKUejFsejaMzxUpkB7x/c9XkMi8+zZMkI1rst
	 KoEJKwxnUR8sxT1L7bx5x6TTtRm4kWamWybE2E2yCn/rRUEnUCN9MkhPEow8ufxCYPGZ0
	 y1vaimZ3f4Pe0a4NCRdrFsoRLGjY4KvaXU7PSJCC8mF5Vqz2mAH01gOZA/mtb8uHaLtQJ
	 Vh+BmpoRzWiTQ/hXJNx32QWr9OBpfO3fMpZ2QBsJIsvjNJ0PDH429LwPKh3bI+Pyywq4F
	 kBoghSXraFAYbFCsjyWFNVsyybAKqXl4uu/348x86iEW1QjKv6car8cHsWoYgldX78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yg3vxPux;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E08606A330
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 09:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yg3vxPux
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so37867765e9.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 01:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723642; x=1797328442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=Yg3vxPuxVhBFadY8u002pLmO96YbGzgXuQmaHQbXqMxm3/KSGuOAMiujAY2R45YZdb
         YR2CBWdYx/h43kpT0I89QoFhGuSqiQa2QoKif5UDxBiTr+LX0cnrVEtaGFiAqzvNJGW/
         LdGveh6h1NNlolCTUjnFC6vtFv/pxgEB/IkanRPCgjJ+XDdX/lv9lQXRqij+2JQF8C74
         VLB1GoQHvhOmaJKX2vdLLgH+ESbN95aKAU2Aw342aXqisGd2ADmMC738DaXUuViWZ4Fk
         m1o6s1H1dDO4BJdMoRRJlq/ysCvhpX3Kf9woA1i/6+0X3qlGrcoxeS69ltpGTHVR1toG
         CNBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723642; x=1797328442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=cNktpcDcma9TEYomB2/NNpcsEr6WB2kqniAoEVk+ZYGo66u4Zp9B3iXwFQMxv2IoiU
         fCWd6LxImo/LfmMVEPaLrnYHRKbXfOSnqXtSB3fJ3LL0iv2Tgrk9qkOkCY5z1o9Q8PsE
         A+C5NvYSzX6tojE15xXNIXuf8iSRgmXSdAVE/hHSvJOXuZAoHxExVKeV2zNK4nCzKpjF
         H+1eGSN63aRX8SC1ikRLqQmMHtboSwgRlMphwUcf7wGjtc+HV8tDSV+KsoNOyxjsQYTH
         KIaGDyRzDHeu5wkMdKjQS3YxBqHx0hqsYTspHMpVDjb6imkhSluvla8iEgvmhgHS3Fpq
         CbMQ==
X-Forwarded-Encrypted: i=1; AL+hErGdTjVuzHYZUepXJUm6qBszFT6s0BLsbWK/EHw6Pa2i9tN6Izar1mNvmkj1RW2Zyzy63gMoUXoW9mNyQg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/TKH0IQE9ESo923WAdBYFxQt3jB0IDyryZrqDp3xU4muvYwmf
	4rAJKQm/Wiqy2Ef4FL+NOqoV0s3Xoen6j2qgW7mOTmcUCCpEMLCunwpfOdv/
X-Gm-Gg: AZFdTZfRgp6RUEw8PYIvcux7kti79bcjbv2qoPnymiftrqaTnyzUPoF7yMI1KDXcujD
	IoYi7dE+2cJY5aeZLhF9I06SfJt1DaMR4hADtl16uyRCpEA+kjCjM1tPDwmCI3sK4bhGwtF0yrW
	5T9YQCe8wMdyyOuBmKOIuZkU3S3AQq8tD9OZkH+FtUCgcp2oBiJQ02Sd3kVGkXx6I0U1Fq9VEL1
	5M7kAhJIEulRYxDVk9HQkVe445vDle4efxoFUH/P+iKZN/5Lywii2BzXL8BvzGP2nFZZuJcbf2y
	w5ETFFbvmtc2FXLub8nppBSwK8jAwTY9ocWBiHteLYeQenouBXcPb7uX4GbWx7wqKW05xvOYcLm
	Y2+KoEGFwI8s4OpW0eB86WppEhZtQ8jBfbte3b9BYMQRBjAXVJaFVwGDOkWCnfPGwrOGZXXxk+U
	TzjgP0wKwbQpvZsjdm/txdU1XL4Ixr6r7nUAueJWO/wuU1pU+v/PXVnOITfIme978TYxuHuFlqH
	UNlSw6WU+Tium4K6icT+pHgAWBGnmbFhYqkhIsK23CKFmkMxtB5tc+Ehd2JffTFfTV7aDMYYL06
	NfyN/OKRQFqjebCQUaif+NdyxNFA3UUGtagMz0zDwtEr4AXrI+iKrapHDYV14b74aNqPxflt2hD
	6ILu/0a6/Va3zES3DEeYy1DOHQYerYjpdWjsTBg==
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr288675855e9.8.1796723641830;
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.54.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Tue,  8 Dec 2026 10:53:40 +0100
Message-ID: <20261208095342.67877-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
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

rkvdec_remove() counts on pm_runtime_dont_use_autosuspend() to suspend
the device before runtime PM is disabled. That works only when the
usage count is zero. If something still holds a count, for example
power/control set to "on", the device stays active, the driver core
marks it suspended without calling the callback, and the clocks
enabled in rkvdec_runtime_resume() are never disabled. Each unbind in
that state leaves the enable count of each clock one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active. remove() has already waited for the running job at this
point, and a job drops its usage count before it is marked finished,
so the count overridden here is not one held by a job.

The probe error path is left as it is. It has an older bug: when
media_device_register() fails after adding the media devnode, which
resumes the device, the suspend callback can run after
v4l2_device_unregister() has cleared the driver data.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 81686fe322cc7..9b22dc6a808a3 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1921,7 +1921,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

