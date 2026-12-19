Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693375;
	b=F39qsU4Sv6UrstMKB02jd9qTbfJ6O7LlkW6eaEV8XxdtP+SHa2WLUyGrGn75MLd2xIlW
	 Rqt+yGjQKNfKZzP/Qsaf8zedn0oczmEFyB95O/G1bQiPdHSubdrPQfPC/kqJFIxL/uInq
	 QFiKVOb8BL+Sv9jZytdz2LPQmQunIbfTr1EYLWLzzfWFhoIInV8u6KvfjZsdDu4y/sjsU
	 zJSCEB+fSyNYqNMth5JJZ1QLby7v/JwY+fW+k5NwtdemRg7fwzPfk/LyWD8SwXjrkvHN5
	 U6V7aQT/ajwuojOGE+5eeyzgG5naIPhWGiDoZ4Jia6iihjlwm0Utk3ofEi+YsFYRzkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=wN5eIp2tqwJQ3oxe6yRugS8Wi/9x6sBF5UPqaaIx0ys=;
	b=kNbpImT4nD8q3lL9SoSv0u7LmG18P8DCuu5MiAPUCvBUqdHhEoTW2b4ca8H1fezRfasm
	 633iEjTDKMnLUUWeVBKiKDHhbKdNycGpDmNiGudWANpovE56l5xn+WzzR4KWEEPAr6sdM
	 nYYkLzslLG8qfa/NJ7y4BnwTpijcmVlKtBQpoIxF7dLDv24W9222vV+iPyL7rHaLHG8aA
	 g0Tu1Tka2ynE4nRJSzbNY7nhnwXmftGjLDYPC2mm93/V5jSc/PoQpP6tjrE7JnG1upzkR
	 UxrGAhkSdhCBoRQZ+AgLOOWaFVypRhcA+owk13wj3Jms9PvNB6BppRc3Ud3XEenuogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMBP+BqJ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A0E60A2607
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 15:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A0E60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMBP+BqJ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so23308845e9.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693372; x=1798298172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wN5eIp2tqwJQ3oxe6yRugS8Wi/9x6sBF5UPqaaIx0ys=;
        b=DMBP+BqJ2T7IDHoXZimzKxgW4KwudlOL4P3mqqctuvxO/q+kpyw8puSfpM1+ZyiPBS
         DH+mH6KGc7NElhyOIHHCxI3D7zenLS/3wwQCJGwMGT2Si95cQdvsHgeYEE2SrFn+aq1+
         kAV8iV8V2u1yJbI2RZepcwjyDN/wpPdr5UO07/ciGr2XXKJX5G9O74Ot0Gzoe7qyQGO7
         um2P1fMPp/XMZQIoWKNWEnYsVrXKXE4Fvcqxeo5nKnwvreIz8KJ56XqXQo9TEM3dnLLS
         l+vfen6LCsPOPw9HIJHLAGSeL9Qqq/Y64FSM+0BYN7K22CEnEjcr9K0pMKBO0QlX4XHx
         +8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693372; x=1798298172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wN5eIp2tqwJQ3oxe6yRugS8Wi/9x6sBF5UPqaaIx0ys=;
        b=RynEhKUrCeCHLlsXYxX2t8sBm3ZKQUi98PAHGQNmq1DKNg4BROjF1AuQ5Z9IB1LI4/
         DIISSt8HHq88YopylTAjYU/drQZzdVp7HwCsRSQIrTce6dihqnKjCHAUCXJM0n0YW4na
         /5DTgPRL6mgpcGb14AXYYcEhF1wfZhdEwmmh4mSts6I53lP3Bxww27JafSj/RrwXH8T4
         VzzNx0k4VN5ZHdnyNQycUfvVszplSydTlmsTjcRnIkma94s0qETSifLp0aR0AE2Xi1ji
         cc9dm2utKlGsoJo75N5YHlBpYODgMFJlnR0e9PZYHU7FvwlC2/hQ2xoXjH4LQJDqMy2S
         2UEA==
X-Gm-Message-State: AB4q+uFcZV9V1d43FBcz/DFMmxeoLNDxqV2Zj7AWYMNBRMMb+LeLlK2X
	OxoWSQdjtn6dA0Vq02Pt55jd687+r580PBjhqXfetteF9c141xnH/ZSzYHzuq1/b
X-Gm-Gg: AZFdTZcBDO1s9cA9iXe3uM4DDeu7tiz8dPqBH61JnUExmWq8GOxwIaPpIhnTbhdwfaT
	VpsyDpLxVJNk6US6Af2RAj/Iia4SCHiZuFdA+z5wvHyW4u1pSPsv3zALPT/fM5TQVXHe2jPAcTH
	WoKwMMrzXx9lbtawYd8eb1yziRhSJFFelqAHYJ6u1/Jff++mEwtqwFAKlEgiSmz4yMKBaOau9FY
	Qe+iwpc/Uf3ZTDOAOx14nau1yhZpNgZ3nVjlA0PUgLczJw3eYsok9oVSjMV3jDKkPbRZvs5Hj2K
	VCZw4udFnV8pPj3N5JcxwgIHbJpIObzyVNNWV33tk30WTw/By9DpDRs5/AjyU+LdL3DudEopJ2p
	W6Pc6RFpoLPquuMF6t1HwtYwS2hzb4Nj/n8fPXd1WOYtSiaFhzfLgI7SfCJkdNbBVLhwYwYow6+
	O7CvZXT18/O2Us57uhCLKy5sFsoX6WeBM3D5WusHenjzENbTO8rWtxkAiDkeqoulA9A1H4dQWOj
	AuUe9IdBkvjqrnDs+toF6+rVtwpeefXgYKTLPtmkakO2kCjrESivaH70hmGjPgfE5AfAZUQNRrM
	Melt/QKhdY/S5QH2DsBQcWG+Tv3OASne+X0v7sTQGdFisNzKl4GwRtiSxwZsVAsGf7p/UQtDGIe
	70pFBGOTusRGowSFzy4NVRHogFUG7BkSSMLnQzqn34b/BmlUx9PqwHojf6iwGxEaycDBnPww=
X-Received: by 2002:a05:600c:1d27:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdb2576469mr27968455e9.31.1797693372326;
        Sat, 19 Dec 2026 07:16:12 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:11 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:59 +0100
Subject: [PATCH v4 5/5] media: i2c: ov5693: Use autosuspend when stopping
 the stream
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
Message-Id: <20261219-ov5693-fixes-v4-5-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=1702;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=/Q/DCsu0aK/SaLfBrBfFzTW8eH3+1yJ3G1gf+3gL0Yo=;
 b=8hJWWHiQ+LxkLDdgwcW0IRH5PcbpQPRW2qq3JeOrrY3R4WquPwGhIvr4Q9MLqFmu1+6pAeCLf
 KctrAH72nfRAVsL/PwLxyefurAcLroLMPi5x+qjDC2VUjMl5t0cBJwe
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

The driver enables runtime PM autosuspend with a 1 second delay at
probe, but drops the usage count at stream stop with pm_runtime_put(),
which doesn't update the device's last busy time. The autosuspend
delay is then counted from the runtime resume at stream start rather
than from stream stop, so after any stream longer than the delay the
sensor is powered off right away.

Use pm_runtime_put_autosuspend(), which marks the device busy, so that
the delay counts from stream stop as intended, and a following stream
started within it doesn't power the sensor up from scratch again. Now
that the mode is programmed at every stream start, keeping the sensor
powered between streams no longer leaves it in a stale mode.

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Reported-by: D. Manresa <dmanresa@gmail.com>
Closes: https://github.com/linux-surface/kernel/pull/181#issuecomment-6436016335
Reviewed-by: Daniel Scally <dan.scally@ideasonboard.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Tested-by: Chris Simpson <chris@nilk.net>
Tested-by: Tony Garcia <tony@loafecho.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 0124bb20e..27ba1db1e 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -1043,7 +1043,7 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 		goto err_power_down;
 
 	if (!enable)
-		pm_runtime_put(ov5693->dev);
+		pm_runtime_put_autosuspend(ov5693->dev);
 
 	return 0;
 err_unlock:

-- 
2.56.1

