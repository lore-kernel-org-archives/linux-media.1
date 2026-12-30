Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613084;
	b=0MIgxur9izZQWyaKyJHW522Cpr//zwmGPkOUlC2DvaG4G9ZAqZBZh9xgTvI6o3ynZM9x
	 aiHSiIlfZjoA/kma/PO0bOeMY5CFu/OQyMw7RvKesFDn4X/B8/J0lJzT8zjNTBkwTiTiw
	 3BCN3JI8oWwdfvJpwP+Le3SXWoG3xKB37RCPBZBRVkmnjdAkG3OsQg9UWTcii8QTtA7vD
	 BbWCtU6C0Ofwqw6b1tvbL1turP00AIqisXI5hNAuexVhzBBSu8mUX6GuJn3ywGTjYvU4C
	 XtR+Pps+tTVA4/oub6bKIYAMYZPdw+locVC+WSxcuvAt/crkz6Lx+Z36181wC2QVmUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xOf3dIf/F/IiApOR8TC+TkmP0EkQD025fUUiHS463Zk=;
	b=GWjT3oOrLjE+autlHvFl5/z2jXvb8l02cqIMsEfbabDUMcH3NVylS8TN2JizI7W3aKIQ
	 YkBCMaZdKBZsOypja2ULxoInNg3/HoY+9qjfjaAgPeCWPw3iQESvyj9iYo6OW9RGOt8ig
	 wM1kbIzxaXplLHcP0gKdMyoBM3+AygNz9jo9vGfwvSx2He9taTzw6p4Gvo+fxSCJfzH7/
	 cEIqQMX4mB18Ai7rUKURrU5V13Zuqvg6xLpKAXy448bhQkakeM9FxReH7q4La1wAzmXat
	 3izSKmSBO9Ug2g6XNQ841aTuMdGoQZnC3F7Vortl6eSPp32BLRWXPLuT7ONF2wHwQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGzAqnt2;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7F9606A687
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7F9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGzAqnt2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2785059a91.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613082; x=1799217882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOf3dIf/F/IiApOR8TC+TkmP0EkQD025fUUiHS463Zk=;
        b=wGzAqnt2QK/B5DRNU0GjWrQYcQHtl9Im1TRLkUdkm1xflfJLAaDUwwlx8wAF5GRgok
         7mVXj8G49Ndf6Sa96bMl/DF+CYjjFyZHn38joz+041XshKiCJkzsLcY8QQIChtCSb/8b
         rlsO5EiefXB14rVqZcNIkDxsNf5zNuzqSabrRoYe2otbRk7dQZtf40mf/ZR6C2802gEC
         fQJxcUN7xebWyZ4ekrGLBnaRJ+hS4VJf5Kri5HejaByBpdRop+/NGJW9uiOYbzxWqwBm
         1n0VvFDWS5uxX6EB1NuUhLTaZIOdchbMC+MRyR24YJTregqWFoIjO6J8yyxd7tpkZmSt
         xWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613082; x=1799217882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOf3dIf/F/IiApOR8TC+TkmP0EkQD025fUUiHS463Zk=;
        b=kpj3vvcJNDr8+sFgTBQxfImoBmgz0PRql5aKJQJxzgaTmpJkd7QfNRCPVZg1QuhYug
         3vtdaj2eXtPYsTqWIcRP2Nrp3306JIWaNKInnYjxQ6sxmj8eAI3tTDHuc11lq2JPbom3
         4sgrbwXKugmu/4dqI+FzKryELXH6TJmxi1yC7rAbGg4ss8hxjaGWuYQNa7E5F9WDjjkd
         wYeNnNe5s8J9yVVA+b/jLcR7q64XsTsPNH06hn3RQ7uQVwjN2HNrf+5efHMjEYe54q+o
         SFT5yCWPZ8cvfm7S46n8pQ7Wc2jpnyKdl/QC/SIPCiCG/CbwVQ37tb2kCEuLKNgk4ZjC
         D8Hg==
X-Gm-Message-State: AB4q+uF8HUFsF3saIhSnfBk6F14u5E2KAhDBn4OkA7cRMXPzrLLmvBOW
	zZqN6FLtljbRK1A8wBlZtZDiQ21lHBkJwGOhIRZ2zXbkixF+MDrrLM6W
X-Gm-Gg: AZFdTZdxupTidEOSoy5Tx3EtKAPWabmQmH34jEyQ27MXXXTMaGMKthMxRgOAHqnbQOG
	76xhmnspmyLGxy/M4y/T5sDlxEq/1WXKXCThOEVarGgmZpBbOc/7x2Uj0yTn4zgdBLG0z2C3GpQ
	/pnE1XaXxvoqRs3X7LjBaptvXpE6330lMp2tOrFLj/KtdTfvkJbRPl5QJ1fr+/g7l6FnRtZr8CB
	tNF67SYK0ayCRuphbyvV87wutsYjaLpecjr3opv5vFnAF69H9C6lVFM6EzH7yghnMglnwLY1vvO
	mmAkjNQ0+ubyaBy0baeyQgNg6ZMxRvLSAes+uuUZc5K8fcXv7JRg0sDjDA+wDrdbMv8WXpYjd4U
	U3IkQiDgTsyzM5iJ4Cwa4KPihhhzpWUvA1ikRL4cAn745tHtATP6+pMJFKGuZ/TWbz8we4g3CHi
	dSoyFmIoHSE5GCfEgetZPMcHSKcaquaAbpr75+RRSK0HKv65PwL+1Xe0ZcrksvDSfF2y5k2SDft
	XW6sJrcEVBa3jlIWyOd0+OR2rP/8ERaNH0vC5tvxynYXKJg/m18dY+uEqUxMWK9FUhqotr5EEVE
	erimnEBdZx71ORguXJhc6WsNvWKA8js0lzwt
X-Received: by 2002:a17:90b:1c11:b0:3bc:188f:d86f with SMTP id 98e67ed59e1d1-3bc188fdbfcmr14447111a91.9.1798613082192;
        Tue, 29 Dec 2026 22:44:42 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm26931860a91.0.2026.12.29.22.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:41 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: sti: hva: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 14:44:37 +0800
Message-ID: <20261230064437.1395899-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev), and hva_open() initializes its m2m
context without serializing against teardown. A concurrent open() can
enter hva_open() and pass the freed m2m_dev to v4l2_m2m_ctx_init(),
causing a use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before tearing down hva->m2m_dev, detach and
clear hva->m2m_dev under hva->lock, and hold hva->lock across
v4l2_m2m_ctx_init() in hva_open() while checking video_is_registered()
and hva->m2m_dev so in-flight open() calls past v4l2_open() cannot bind
to a released m2m_dev.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
hva_dev) still require converting driver state to a reference-counted
V4L2 release callback.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Detach and clear hva->m2m_dev under hva->lock in
  hva_unregister_device(), and check video_is_registered() and
  hva->m2m_dev under hva->lock across v4l2_m2m_ctx_init() in hva_open()
  to close the race with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044919.2618443-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/hva/hva-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module with mocked MMIO, and
  verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 22 ++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0..38e5f4e 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1186,9 +1186,17 @@ static int hva_open(struct file *file)
 
 	mutex_init(&ctx->lock);
 
+	mutex_lock(&hva->lock);
+	if (!video_is_registered(video_devdata(file)) || !hva->m2m_dev) {
+		mutex_unlock(&hva->lock);
+		ret = -ENODEV;
+		goto err_ctrls;
+	}
+
 	ctx->fh.m2m_ctx = v4l2_m2m_ctx_init(hva->m2m_dev, ctx,
 					    &hva_queue_init);
 	if (IS_ERR(ctx->fh.m2m_ctx)) {
+		mutex_unlock(&hva->lock);
 		ret = PTR_ERR(ctx->fh.m2m_ctx);
 		dev_err(dev, "%s failed to initialize m2m context (%d)\n",
 			HVA_PREFIX, ret);
@@ -1197,7 +1205,6 @@ static int hva_open(struct file *file)
 	}
 
 	/* set the instance name */
-	mutex_lock(&hva->lock);
 	hva->instance_id++;
 	snprintf(ctx->name, sizeof(ctx->name), "[%3d:----]",
 		 hva->instance_id);
@@ -1333,13 +1340,20 @@ err:
 
 static void hva_unregister_device(struct hva_dev *hva)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!hva)
 		return;
 
-	if (hva->m2m_dev)
-		v4l2_m2m_release(hva->m2m_dev);
-
 	video_unregister_device(hva->vdev);
+
+	mutex_lock(&hva->lock);
+	m2m_dev = hva->m2m_dev;
+	hva->m2m_dev = NULL;
+	mutex_unlock(&hva->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int hva_probe(struct platform_device *pdev)
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

