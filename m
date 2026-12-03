Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320512;
	b=Zo3+7E/BPFGRNglFwjKJBP55cgFvPu1vujBTA3+Q9yaYrYBE1Vp04R7cvINliKB9xCkV
	 7f5jDHF6GMLQbV+5AV/VFlIjB2m9rWU9FfRMhjinqpgpHAzlqUpt3SnJexJFB9cYDx40z
	 Eofg7XLP64bPVcgF6C4x4JHd+VVSBk9HkYlX/Z6qLfWEAHcDcD/KhEwlT+lCdxCyAN5VV
	 ki1+nAWhIXy+oK658IwiZrHPHS2wyocogH+XnYXy+71aE6A2k/JU5cufbynm78JH500Qz
	 QRZ+iFeOL2AqE0pGoUB18uybZVcrf/ARO0UOYICikgRlxWyzoxyRmzaJMOjVTB/Jn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SHKaT111RctPqI4/Dg6vgIr3PjfUw4DdIvl8o44p78Y=;
	b=37f1XBqJdIrqoJXK1xPL3Q5RxuucJ1C3y6TpXcpB5u4aPI7B+GbkTghtihbkch+I/0N4
	 /Xdox+RXkIb9hePBIyzIIFgM/+Ud0PsYfoN3wuqvAkA7a/R4rnooN8a+KEQfGmGSNrNXN
	 DHERxmwD4d/8PTwe2aEaesMyV3phQDy8425LqeIgk6peQBSZQxxmmZ/HVVbSbCL5PG6+T
	 ryro+0as5EWQo9wuF+UmAv22pSUtoUwAJ7zA2ycaqKVRz20VrJLZZ+/QWDqw3P65flcWn
	 yuPYxBHnTqFAacK52ZVT/evNiNZVPcrcRnVnRRN8QLTTA0wnR9AUgfjBGW2wfG0R1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmREMoTL;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF05606A693
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF05606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmREMoTL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so201215e9.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320510; x=1796925310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHKaT111RctPqI4/Dg6vgIr3PjfUw4DdIvl8o44p78Y=;
        b=lmREMoTLL/SEztyJqMoCPqLYg0F9/2V8nNPYhPxzZdTHpnsgHS7o9+d0wHWdkDZT3h
         u6Qq8R362K06mB7QjhPGz1nV54FdmH6s0ZL1gFw9FMGKBi7ifmFrnbh9OeQ6AfqM/cC8
         JtHREbrcRpUeWExhCfOj/MZG18hrgBbHLuZNwCpoqEv/ttV5mufj6PyAeQmz0lApnTVq
         bDo9dx8JK9j2nCFB7Jie+Ka2jqsmKvp+gwKI65orJhd3umLnwEpV2iqhAdpbyUy3gfVr
         5dZSp32VECnn4EVqaxbK65uq4PMKUBDBU/BPipl3FEaiw1NG/ZSW0Tpg4fk0vH2/QpoD
         fCzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320510; x=1796925310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHKaT111RctPqI4/Dg6vgIr3PjfUw4DdIvl8o44p78Y=;
        b=fba1ezjeV1Ft+K+Y5HYGrZwXO4jeDq54xrWqREhx/DvRFIFjpTRVshjSdlF9Hlnv8a
         eBCY8k3E7GeBUt9hgSib6Wg9bbCS7QfdEDDncPFd1WvwEGDVP1MH9HU0zliqcf5UJdu0
         ntrlhciVx5MTk5eJZoS0CCnLK0uqD7PwMec0X/y277//5QjCVK1sAA5Q9Cs9lMR6tMGu
         RiZrc+wzj+gNVXP/QcqBymKZ/M/aT/v1hgkeAykSuuIySR00TS1cphxyRZnVFI80motq
         SWM34QahXc6CXyF9CkLYyDUMw26SvAhBWd827zHpHei6M4BkD0+U75tv94KKI9GLf46m
         gArw==
X-Forwarded-Encrypted: i=1; AL+hErH7f9IiPB1uw5rN0cDGQH1AClTQFjI/gwUtS61rnH4gHvecltJLB1u8tdboQp7WFo6UYktw9IHIAGpHlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/BURpyuP0Gxr+fp/020tjYTKsULdmawIw1YBf6pkR+2nVCWhPo
	myN1MwKv4l+Z6rRFbqXNU6vAYVbL4gKX6AxzRw7mGeoSMMHE03u7zg2i4ZzF7bxT
X-Gm-Gg: AZFdTZfrCyBiVkTB4pBH9sB3kknslEutWu2z636S5bDd5JMuk5YSac7y/uzjwZD8EmM
	7w29g1saPxpB94UeudbPSfJNsy9Aj+yBkuXc4VXkqryhtbDtFqEbCNVFOscNzhpGymaB6em+N3h
	y5Vg2iqOzDGi/lweWXuK8/m8pYQ8Objm9v3c+j0e5P3uc5RsEZ+fi6A7HA/55ttrQ5xIk9FU+9E
	2QLNKtNSLwHddMCDagtXr8h7mC8UuiPKSfCXxWvVkg9QFnTRbivcdi3J3mow4wn4wJ09UohyN+y
	oaCm/Su3R/cJzYDD3zamuYPxm+NDS/BIEa67Vq8ZaSBKIWIfwrTNVjgT6DE6XGwnZfRR19/uG6d
	xnZFmMc4opW4h6i19hi1ATo1/PoHU+YWEe7ZLB1ouEiyVJibODltmlbZ3FHQnY2gzKJRWcBLO8M
	LgWJZylfOkuPuyoAubXOn8o6vsvYKCjugie/KE0Ep4w5zTAQbJCQsASzAL3YrmseClf1LmlCVAm
	Pj4egW7D/meVmxf2UcujHnUDCsXEVhOBZrk1OU8aFisVCpzKBgjrzJKJ8MhegU+8MVk0XdGOaH9
	8xXOxmCBcQ/N3a/YzvggOlqv5EjWQys56YETv2r6JKXnPM5dmierHfy0PSNY4xZutuEHlwp297S
	wx+B9ly3oPCPZfT6zzdlB3332Gbs92DX4v9ISUEzul8EuhaXHVf86ZibojyglejteSEfm
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bb888169d0mr949566935e9.20.1796320510246;
        Thu, 03 Dec 2026 09:55:10 -0800 (PST)
Received: from PC-Marco.local ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm486985f8f.53.2026.12.03.09.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:55:09 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Thu, 03 Dec 2026 18:55:00 +0100
Subject: [PATCH 2/3] media: i2c: ov8865: Reset VBLANK on mode change
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-ov8865-fixes-v1-2-2bedf7e05579@gmail.com>
References: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
In-Reply-To: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320506; l=1728;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=8iVAVbrRv6sqvYhyRGo8NKqfco+4l8/0sJoN83uElyY=;
 b=uitMlIy5onEwLsfHDQTvvEj40EtbP5UMZhSCn1XjPc5kbvAYTAN996IgHS7sln6xYT3hCxKEL
 HWAL+Q90mcdC/4msbxHulj/ytNNXQYxUIPIT5RHKBCPLzWKKBT1FwdW
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

set_fmt() updates the VBLANK range and default for the new mode but
keeps the current value when it is still in range. A value left over
from the previous mode then keeps that mode's frame length: after the
full-size mode (VBLANK 22) the 800x600 mode runs faster than its nominal
90 fps, and the VTS a previous user set stays on the sensor for users
that never set VBLANK themselves. On a Surface Book 2, after one run of
libcamera master, which sets VBLANK, a libcamera 0.7.2 run kept that
frame length and ran at 18.8 fps instead of 91 fps.

Set VBLANK to the mode default on every format change on the active
state, as other sensor drivers do.

Fixes: 9293aafe3745 ("media: i2c: Add vblank control to ov8865")
Link: https://github.com/linux-surface/kernel/pull/181#issuecomment-7234331346
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov8865.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/i2c/ov8865.c b/drivers/media/i2c/ov8865.c
index 855da1d04..e85e4c974 100644
--- a/drivers/media/i2c/ov8865.c
+++ b/drivers/media/i2c/ov8865.c
@@ -2756,6 +2756,14 @@ static int ov8865_set_fmt(struct v4l2_subdev *subdev,
 				 OV8865_TIMING_MAX_VTS - mode->output_size_y,
 				 1, mode->vts - mode->output_size_y);
 
+	/*
+	 * Start every mode from its default frame length: a VBLANK value left
+	 * over from the previous mode would keep that mode's timing.
+	 */
+	if (format->which == V4L2_SUBDEV_FORMAT_ACTIVE)
+		__v4l2_ctrl_s_ctrl(sensor->ctrls.vblank,
+				   mode->vts - mode->output_size_y);
+
 	hblank = mode->hts - mode->output_size_x;
 	__v4l2_ctrl_modify_range(sensor->ctrls.hblank, hblank, hblank, 1,
 				 hblank);

-- 
2.56.1

