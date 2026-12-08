Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723641;
	b=FCMFS/+NXV8E8tLambgAufvP89y+mHAvMnuVSBHvtysfWwXuPCeFDiDRionqJ+e8a9X7
	 aan2PzRZ8XmXRGjXC0hjKhIS5M0jkxXioiiGeSHePIbJMbod/TrlmfBU6u7cNhRuCmJvy
	 COZae7o0Ewkqk0PF368cDYqIGB0tkeKuhaqLUDrnP2kOAjyXsklU2W18LjkyiXaQFeu/d
	 cHe4bpBsIB6nhOu6gMPfXjecqPs2ngjtTcQH3d9ENSUXAoOVhwn54CTvokoGbbnaZJGt6
	 1ZR6hKwzev3liteRC46rMRCY03cdodqK+uiLeeagH2cGwgpp6OHLk+oTUSkP89ld3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
	b=eQDCalqqkJRhm/MSb3WholpvCscYTJ9a2TzI3OrlDSmaQtsB2K5PvKxRTo2vA8cekhWi
	 WE8PaaWrLoeEBWWigmYsEZbswnKXMn0Du1L0A316xPHEaCjxlgON7zZVjtPX3i3iSTQrg
	 SyxIjWcvHhOXDhTsWmLXAC42ZzVxQA2ug69H/IMWikKeX4nplwzKshOuoCZzGzS2VMvfv
	 1Y2zatUd+2tTz8JQlhDj/h4zchN/3+Cji0FmYiV9k2dNmflNJOKepDXQxjKbMLcofwKCi
	 BPHA/Xt5gfBxSSL0wcB0wwkvDypTCVct07aWREveq9aRuidHeDd+vdwRE5zaJ9k+iJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ZvwHVJ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CC6606A32F
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ZvwHVJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so33485285e9.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 01:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723639; x=1797328439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=U5ZvwHVJgEb4vYrT6PbTn1WX2KGxxwsTy7WdmAb30rBcD4b7jUIEhUvP8PZMqleU2h
         cmXdAnP2yLBPmCfopURrs9qBsDZABSZbnU/rIujHUBluOmfnDWZ8Z4Lc9VZtZPGy/DrJ
         hQCOEw/+9mSRRu3qgPbCHkj+Y/IShdBcg5AUNU+5S9LTaZYld+q72VhAxUjvOmdmqmcU
         Qel8KO3DXl+nIrKVvGkDQlKTdpQq3ieuKvDtOYASXiTNEPeqw8/Ckae8fsBfdHU1kdhD
         oFhUKpw554mMytv6LEkwE0FdDmrjjvEeySYoKlo8MPi8iXu9yKFpuLNisjAqCEUwX3JO
         012g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723639; x=1797328439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=ujyvmRpA5qFI5aVNA4Wz3rLOx1Xxh38pNYuNYIx261L4JvojiGN1oe+6yd9fQcf08U
         mW+d8rKOjZ7z+3mm8otEg619Ny5RpgrbYlcM4Jsb4+hKqQdBjmpXs8114aOe6Wno0Od6
         9GdpdXvmwEesRpXi5S1fm+ASx4nh/XkO7pjQ2Kvk13xX3voPBifp0zc1jnr2ah7LLg1T
         rJkwSeMdOJndPWSSaD8veZQzwYJjVOzHsyW6cfudtvvGIaHCjQ0tJRFcA8A3ZFX9zscN
         iKpwJj4nW/gHTGHOApfuVPQaZoAHbtC8zmMup1IPb/zQf8vDfPfomGZojc5BRQ7jrblY
         SwsQ==
X-Forwarded-Encrypted: i=1; AL+hErFTbcieP2BjFZskLwJvsMAo0nz0iiZWSEU2Rk8cA+aLvEn+lDe5J60ryxeR3E92swiTUSCAdjYUo9MXng==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QZG9hWShbfue0KPm4K2yFYoXXnuGkia52iKYyBTKUykb8lgc2
	clUV7Jhurm6x1HgnbiZ6Z/ZByLTXiPoZsB9kMdc0IjvQdS9fRC0ky7o=
X-Gm-Gg: AZFdTZcZMcTNidXPzvxb05biZcT39Nl8sF51iFOAw467HCUQDc4OWkNfvxgXWjWtpLy
	BFj0B072/e16cHKU61bQZWI520igjab3OwuAKoXY2yIEU+BylnW3NPD49Hq5xxZsM1K+ZnrMnmv
	kAChINqFagAIMoegNJ0yilEB+XqOVp99gvte0DgYE+lu5+WUXiGyhBbjShjbgiLsA+HK0IxzEbF
	PRp5L2J9sIFeHSaf/I5lhMFlm2CJ2bgw8Zl1TIcRDw9MeoIR4M13aLSDCLBUg46fCxjI2LPeRF/
	LgoGvAJAEByQXn9CaBsscrJTEjdOqoAwUvoic+qvR6zFx1MjBP9Dtw9GhAriA+6kN0OdzDrJDrN
	jq855FDP0UO2IFMny5HlthJWpi92NEIsjAQxNtFzxXQgYqS3RgKqCTE81OBHqR8ebMGvvijmn99
	g9qIi8tuN9ETtA6pmNx58d+B382sZCbLrV0zWPlP2dzGfFgkB3A+yeX61RIf7PKsiN+WeyPY1ss
	uy6Al0P1+9+Iwu1ZdwBxBxQxu8OaSgQGcKQAk73+LF/Qv80T5rHyW2sOojQ3XMZ9/EaTfkQPBRu
	5uJKsIQJ/ycLlmvE+veNEGe8Ldmv10oSEcv/PKMQ51m2vIOp0fhat5GZtw4dekTu1t5nVRV6v/Y
	LY6RQIV462jFgVvU6
X-Received: by 2002:a05:600d:82c1:b0:4bb:eed1:4c49 with SMTP id 5b1f17b1804b1-4bbeed14c66mr272743435e9.15.1796723638793;
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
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
Subject: [PATCH v6 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Tue,  8 Dec 2026 10:53:39 +0100
Message-ID: <20261208095342.67877-3-pavone.lawyer@gmail.com>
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up on an ordinary unbind, also of an idle device.
__device_release_driver() resumes the device with pm_runtime_get_sync(),
which marks it busy, and calls pm_runtime_put_sync() before .remove().
rpm_idle() adds RPM_AUTO on its own, so that put only arms the 100ms
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
on unbind unless something holds a runtime PM usage count.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: left out the move of rkvdec_v4l2_cleanup() to the end of remove(),
 the previous patch splits it into an unregister at the start and a
 release at the end; wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index cf5e34f7d7793..81686fe322cc7 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1916,12 +1916,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 	disable_irq(rkvdec->irq);
 	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

