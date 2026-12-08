Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756833;
	b=5hABv33+CYYniyhL8dZZlsJK18w1WJkJxcto5Fx3hH13R9s/HuVRqZ3c/7La12CtfBNl
	 4WpHXbhHqsBehpIxmjOWlKcE59DD0oLZISpamXOkO7FMRKLy9cjwE9hkFFUdz6Q/lCnXj
	 QCPpEQ1O5lgxecvDkH4Q634Q1tnf8RhlJNcWjy0nY9KFsgy6TGPw5+Q9sXzgToEuYMDDk
	 jJJzi+14wjc85qypPdDOXATP6BQ2N3QXg+RDy6r6lQKHEKLN09m+gAwnJP6fRGFsNIA+d
	 bzxIdFaotHnr4mQq9acyWsjt2175Ntiy3yHjorX9D/xmgN6B7lJIRzFubrcWRs4KQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=gIfy5tXKqcgEKycEdP5OOCXEaehhXb/vVKNybk7LzX9MLGIvXKlaDFa56xbymMBPbjez
	 0q3Z4LnWkfmdn/rEdNSMhH9R3DX/CH6lm2rrkEFRdvDrTs1YxN71ZkOmcp7yfPigjp/RB
	 mbppvp+aJrRW+vtaHeYqTidu/b48hCgDHU4S0emBPcctFJOB4bn21rupjSlt9eBhM6k8K
	 yc2uq2IxnPdGxdQ2Nb3NXXazH4RUxyAcC+9wuhcoEUd9YeiUZbS7kQFduVECt6CAW6vKi
	 DrLwzl9qwtdABBYTnXF61bn03DDVeW0EeDtb5okgRPKhAdB5GdJhZywOJwpPX1jY0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzUMxIJN;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E00606A6A1
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E00606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzUMxIJN
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5545be03b2so6735966b.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756831; x=1797361631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=ZzUMxIJN/WdW99rWn1tErmmQ60qyZsHA5TaIFjK3hivY/+LinObVOg0nXMNbX+8Gmk
         gGXXHS/XFFMm5gqFzCD0o6RmP18wq4gMxbE/+Z5hm8A30+aK/sOHiCkBKnKnVzywCTXd
         2a8PCRn7vrmdpedGLlPTMd16x+xQbfnIYuHcXiUgjTmvMFg1s8ipvsJZv8EJ7doHqOtS
         R8Z68cOOd5qG2EydapHGkzpG5fLJ9hC6Ayg9hyOpltZaQDF6To16Df6fA6rUhTrB6Vz4
         cIm10dT61LAzEr91n6gaF1f5RzOnQVZ1Cxe5AwhYxKmVMd4PqG8cxD8ncufdvA0USDTq
         icfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756831; x=1797361631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=qCnSwEuuf+qOPfjSETtBk0QFpoIXgJu7Pm9u0lOZ4+zIMQ/4apqjxOqT2ShUxyeE7x
         WWY02AutrIo/Grno17SQ/m5YOso96283G0nRLZfD9wps0dFP66XEfqGOnoiqly7gSvEw
         x/kKV+ePX9lBqdmu7b58UJ0lR4YtgKCwbFXDhSlQ6aY6Vt6Ld0h55gl1jr58NKzfqVCw
         HbejlWI2Q5WgDAv0SvxejKgn+SJDsmVbaV9jDEEk7KmAP6qOc1kEZ4/ed21pfHsE7ZRt
         4PrUnhpPbtemeU95oAejk5c1KA9ADeYa9b0BUeqyfugVH98JeqG8rRrTsTPQ+AFlua8Q
         7L2w==
X-Forwarded-Encrypted: i=1; AL+hErHOCB80zdg/cpPb7jlLpLMlNlRbt+3HQNPP5RzziAEyefFcq8jbtZpaDfe7tGcM3o/7FhfHYceKWTiGsA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7o5DvZ0NbymeMzFElwK1CGOlBUmJXjynTY/gNnO8ZTyYBajMP
	9k8+0q116zz+bJgxCVcKmnk1xlF8o9LDrOUqqVlc2fGbtShbXpBAaHe5Mut2lQ==
X-Gm-Gg: AZFdTZdn740nSFXzt7Rn7onJ1Wimsy+5Ps1wzLKN5q709w/T320plkvQ2AKV1e2dQDP
	zNF0xm5VIEKqnvAPJTasbbuD0G5T2sPp/cU3OkDUlT82hB9LI6US8qsqHSZwNWn5EG51uI5dfAi
	Xchbj6pa89JPMVX9gLcYKAr6yAvJj2MVv8M2V5nLw1N2/9KCAzdQb9Vpq497Zbx9LLDVVrhkuHZ
	NuJkRMAb5AOK4MLvBGHjdEpNlTg0dFHVyFEhh3E6y/cabGRXcZOpPSo3Ki/dnU8SH4Aqi/Rzsn0
	Qufjxf8bo1vriQ0PSc8iUBjKP/ncWS4v8wA8jV+YgvYKUMeKBudJX5GCQqeRmkjH/2PouqQ/q3r
	GrMnJfLwdP8PU/BvyRKCZeHTSA2SEFleQT96rHxyhTfWxEsL4psRFO5febtYG9X1GEaRc82C7mo
	mVoTxfAQXRjZ9pEpPUxByq2GdQRjUTf0JtwLtR06qVBKAHonzkopRWghtzNC0iYTqdvkfWir87C
	hVkaKF2e6OHjzM/7gJwcfTGX/X0Mu3MbxGOfYXRA3EQRH7I+MYgTRj/QBp8wIzpsfMDon+zU7lN
	kXGNuXPWP9/UCVt9f5nExN6M/OaTANGMO80cYmHoWoM7Ph8+pU1AFKbhgB0G8grkuhXH6EX8U64
	BESYtKCSnrMbaRqXp7ukxw6eD3PNbBQI=
X-Received: by 2002:a17:907:1b22:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55962b1852mr45142066b.43.1796756831424;
        Tue, 08 Dec 2026 11:07:11 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 02/16] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Tue,  8 Dec 2026 21:06:31 +0200
Message-ID: <20261208190645.69219-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Like any video-centric video input pipeline, Tegra VI combines all
controls from linked devices into a /dev/video*. This behavior is no
longer desired, since it causes conflicts when controls are duplicated and
does not allow including controls from auxiliary devices such as a VCM or
flash LEDs. Remove consolidation of all devices in the pipe into the VI
device.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index fa6114f4b9c8b..71921931457be 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -960,9 +960,6 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 #else
-	struct v4l2_subdev *subdev;
-	struct v4l2_ctrl *hflip, *vflip;
-
 	/* custom control */
 	v4l2_ctrl_new_custom(&chan->ctrl_handler, &syncpt_timeout_ctrl, NULL);
 	if (chan->ctrl_handler.error) {
@@ -973,27 +970,10 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
-
-	ret = v4l2_ctrl_add_handler(&chan->ctrl_handler, subdev->ctrl_handler,
-				    NULL, true);
-	if (ret < 0) {
-		dev_err(chan->vi->dev,
-			"failed to add subdev %s ctrl handler: %d\n",
-			subdev->name, ret);
-		v4l2_ctrl_handler_free(&chan->ctrl_handler);
-		return ret;
-	}
-
-	hflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_HFLIP);
-	if (chan->vi->soc->has_h_v_flip && !hflip)
+	if (chan->vi->soc->has_h_v_flip) {
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
-
-	vflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_VFLIP);
-	if (chan->vi->soc->has_h_v_flip && !vflip)
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_VFLIP, 0, 1, 1, 0);
+	}
 #endif
 
 	/* setup the controls */
-- 
2.53.0

