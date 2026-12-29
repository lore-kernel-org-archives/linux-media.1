Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557565;
	b=DI0IiZQjxjOEyrF12EQEPsvg9+nDZ4povlHwPLWjC6Y6NfnoCkht5ko1aYU3Wx/NShUk
	 ilaqeC1/xTsAsvVGshdfE8oXve9oovABv7kGBq3wBr66cXqSEvXVt2fZv5FxBIHkOlj6P
	 wOe/+HWMQyLn7MUuYj17+mKAKzOXwRhDpOxJ7smn6q0oyz7aDbJQvTU7hZt9yXVpVjbOT
	 C+sq6iBtXVJaJJ11R42x4ZvtW+t6pdo7vFDf8rbpomPJWxBkjxOF47IZ1g26KKYrQLgwP
	 i/yT4t2TGIGwt1wTXP0Psk84ZiVpvlqfzA1TJ0/eGi7sDfOq9DhPTd29dtvDcnyPiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F4pyE9bZpcJNM0LDmbyH0T/v9S1MvLAAsvy/Oz5Ttyg=;
	b=yGgbdMys5jeyVKxHnVB2ZUMFk+Js4z20ID3FG8WcPd23swf2pIATRql4s/WB99dMOD73
	 WG7QqKHUvTy/Bh40AU1jC9+rXOVK/fHc2LWGQBLMisymX5woqQe/Q2VmSGlOLJmUD3OIo
	 jAp0A/PSbRKLqjsLvS/yzUoLoiFkB9GmY+gA8fMqKh9syytHdECsCRevppSvrVc9JCKV+
	 uRpuTjusQQ56Q6scd0RG2WJclwcRASkqRvO0aKJiQKOGKxa5VE7TKnI7aZCF71gVuUYmH
	 zUBqt9zUZXC+Nt+ZMcFuXQKOYLCkCo3glrj3BP3Y7YlgDSVRucBqWlc15AaoR3IJrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYaV8xhW;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9790606A335
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 15:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9790606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYaV8xhW
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f712c0186cso36846185ad.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 07:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557564; x=1799162364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4pyE9bZpcJNM0LDmbyH0T/v9S1MvLAAsvy/Oz5Ttyg=;
        b=PYaV8xhWSfrLXmAYGxAMAbFCiDVnIy1IlbovTeRj+PWToh+b1DqVZo5BsdBViG7pAa
         fspkaO48dRrphwaZzFY4jfYi8iJ7vbLNUSOMHxq03ef0jByhi/ve8t1IdKaPXOQHSboR
         qoGneTebRaCKBMjtwShguAM2CvnceADtI+ZFrnv8GxdEk9tF4+PY53wNh9FM6mSG5S3E
         lolNhaniHEO5dOB0Il0w5PAQkevhY5Njhuq39MshbRIKODBxBvS/cRtmdbgp0Ja6KDmT
         xoUjudRL6xaBt2AgrgYllgGU27U9oIZ3rRLjh3DSe4KS9oB/Ja3rXKW2PsqPFl5t047S
         nUeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557564; x=1799162364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4pyE9bZpcJNM0LDmbyH0T/v9S1MvLAAsvy/Oz5Ttyg=;
        b=rbHNxxhMcMusRoByYgGlyuVXnalj2CFAZ1ERieLkqVcF4rVLhockslGDQPpJXtNZ/R
         mnihG/lOhJImocyDbe7LZAy2kBZvmarN4CObzxI4rJ/A4SLQjIdzejG7xUGhInMZd/nu
         fGpEfgo3QNKDj9dkZ3QyCWxi13G3cs/7cGcVG9qd1YNfIhS9hHh/YbRaHmkBk9EiwQR6
         csjj7TL1nux6Eusj+cnbOLfe4zGZjHw8mmnRd+L9/q6H6bms4NSehCRnXcdLNa/AsvOC
         8kuQyatFJlxa0C5zVsvXVbgnvRhwrDzP1RXkTj1O+QUESIiuAnWVvglQWy4A71uy09wZ
         fcaw==
X-Gm-Message-State: AB4q+uEl+dia1t5+esKHjbgvzCk50wrwwympfuCXJR74vZ+5bZ9HhbMs
	5G9pwQHFl86DA7e/g7E7TfFQI7AaSP9PRHEOSQ3dJTasZfDCN/o1N7CneeWooA==
X-Gm-Gg: AZFdTZdwNXtxG5U9E+V+V2aGvV000BfWOAfOVlhkWQg9sNIR7sl+uxWSPmJiIURU13n
	qymKmD+1YuM0BIO8k3nEApc0C+cjVmuMcHO2WZgGshSAGh8gHuKXlpa+/glRQNys7DmHfOCJe3A
	c6KJsnSKs3axtgZ+bFY9zHxNCnnJA6xQITP61WBqA3d/OaqcaT8iT6p8K2ClxrQeL2PeqF5jHPQ
	Ach/bnScM0hNZTT5iftWtHaUW0G+WVZUvuZ1Pz1IB4Xw7SbX3HBMYBQCRVAEGZKUDgIIf9+Vyno
	qjlFGXLJXaLf7HddyWiXHG11ut8fj1vzcINq+ljW9mp/OJVJz90+pd9LKHXjeTIFRlEugfLUa1K
	V8HDtfg46X/S9ZuOKZYK7EaafR8IvGt07+RwMCRobcLWDeRZ6bihdKevAMqManN257T77AGabJo
	XS/qs32wJRFgfOC07GgS7Rqu0mPkyambZ4yX6Y2OiG8UEJ3oV42+BLXV8xbIdH+qMhjwuHFiEge
	uPHstnvKiF0TyKEoFu8Yfab7mcRIf7NNYlJT0wT4gt+ZbLcUvfKktT5LpGM2AdcV5Wtffll5S39
	jylA+qTIcPlTpWY4GgxwY3x7fxEkIn0+wEYsR3LFRJRXZw==
X-Received: by 2002:a17:903:284:b0:2f7:458b:f3b0 with SMTP id d9443c01a7336-2f77230ef68mr201891265ad.59.1798557564207;
        Tue, 29 Dec 2026 07:19:24 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm75968145ad.23.2026.12.29.07.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:19:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: microchip-isc: fix error path on v4l2_device_register() failure
Date: Tue, 29 Dec 2026 22:19:18 +0700
Message-Id: <20261229151918.1552988-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

In microchip_isc_probe(), when v4l2_device_register() fails, the error
path jumps to unprepare_clk instead of unprepare_hclk. At that point,
ispck has not been enabled, runtime PM has not been enabled, the media
controller and subdevs have not been initialized, and v4l2_dev has not
been registered.

Jump to unprepare_hclk instead so only hclock and the ISC clock setup
are undone.

Fixes: 91b4e487b0c6 ("media: microchip: add ISC driver as Microchip ISC")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/microchip/microchip-sama5d2-isc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
index 5e41eee45dbd..dfd53a158beb 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -520,7 +520,7 @@ static int microchip_isc_probe(struct platform_device *pdev)
 	ret = v4l2_device_register(dev, &isc->v4l2_dev);
 	if (ret) {
 		dev_err(dev, "unable to register v4l2 device.\n");
-		goto unprepare_clk;
+		goto unprepare_hclk;
 	}
 
 	ret = isc_parse_dt(dev, isc);
-- 
2.25.1

