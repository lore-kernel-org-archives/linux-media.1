Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519783;
	b=efY9krot5xsRwTPZkD1DBuzjTiVapR8C93gFkc1eBFHpscDQs4Tx5Kca+7KonwkUy6Yj
	 H3g4gkAJAbo+MQ8gPWaCL4GKcAtBG/CRUvUnli96IiDbpROdCf1EmN53710ao8ztm4giv
	 fO4CXI0WRCQpQRAJ2fp9gi4IqrW7J6l/VZVnqJLz+Ij9HPkwW1giM5dkBIvve22rJ3Xq7
	 s2ERWhsNuYtZ1mNht3vI6DX+7HpbnlYq8ogx39h63jDst3iXZePlQOMF6aVLZ2Km0F+ye
	 rFBgIFYpiJi7YjRnKreqlnOAI3t3rymtWG4/0vwim+qSoPvoGMp7lqwMTUGicGJfTUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
	b=Cd2lQOlw7N9bNpRqU4dRlwqWFmelYAtaFAnU42Uweve8B4CBPBmDraqKFdlgJYhaKUOa
	 NdqwaGvash195pSU3Yi+gMuLbTnrnI1eDWsyIaA0tlWPNLpdWanPeA6nPo/nvVwZxwfEP
	 rT4JpuHRDr7OPnT+vODZ0egUWYPTjxY+7Bn+3ymHOPgh6lnoi8EUG0P4+/sKRwng1jfDI
	 ARhEuVkSAnUFSiXI1CcBBpnR8hKhWONH6G1kUsV1ZXnWYg8+KbgGwFtXP7kEzOAMwxMwW
	 dGMaSnFxq3AqxPRU4l/sgDKKW/CXU0y45iN9NO9+1XRqTgbPJk2Eqmr4yCTNUk0d26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZHrlSD9;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C481606A335
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 04:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C481606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZHrlSD9
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f5a104417eso47462395ad.0
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519782; x=1799124582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
        b=NZHrlSD92V1q6xOb7Z/SSrc0EPlAOB5no3Sl0XkqTxEKDmMarp2+oh0TDFspNhm1KO
         5ZJG6lslocXEZcUr75tWw7UJP9rgNJlmjMz/Bk5HWsEQBNotITz4KPi653FDV/wlC3mp
         giRthQDDFQEyDRqogS0EZ8CXh1ewV8/AWfXBb0irOxYAvQyMhdSwmNxx4nMNFuEfQd9z
         QFATNaGzuU4Udjysib0tsXdZQfm5nDISdWFS7U9CI3/K9neQ9fXx8cGPKugGM3B9NSPK
         rJLN628bGQKED9Luad56crR1mVwfKPD20NCPAWddwWU0H9Rg+LS2TbNcG315c2ONe+y3
         fEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519782; x=1799124582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
        b=xNNcxlWl4E6V0P7aWfd6Xs6BjJ/U9sDqjbGy+oiERrTXliKS59rSLtNsaofz1+95OV
         mtpevRVBnCd11Oyl74+Qdn5mNLObkN12g0f4H4U+lOUo3sIPi/UHNrIWXCmRhsnVM2WH
         5wVyBVje2LfXMslJmR75+lqd8LyJxxHCC5fvBBJJoe7jKxRjW5b3W0TImas5x7WxNZKd
         la9/Le8SxwnXkJy6rAsDG1Aqef5rvt+XGmkKJsweI9riMC8XIHVPHxg/Pt2hlr9nEnCa
         kh/JJmhFQCa9IAbWdF8QzWZKJmBjlH9+aUCnps1M6ukyLvcAaHWxjXdXpZAjlWKJtdkt
         oJJQ==
X-Gm-Message-State: AB4q+uFP5234JIbB784B3M6V9B9rKF1VwYGOdvMfU62BiwVhLEdnm2lG
	PuXQPs/5OcfP69VhQcWXqx1iw8lwkA3JAhFbFoypqcnp5wjJKkxj/uEf
X-Gm-Gg: AZFdTZdpxraHABzCU2PkQIGOngEaIsQz5edOvPvl3huxOzAvP0Q2ofXhNLC4mWje+EM
	fUFNIbN3oq0OJwtTXBov7B19n+HTrPZDfeaO2tEJRZoQjzWlQqpSeez2K9i5EPepZ3DsZf7stSc
	TnGKxjSpIpm4/zQFs8D9c7slRolE6e6pWpY+vFEQEzdrtBtQ5hhIOH6inpxjJ3ZcCsxZ0RqwloK
	BtUMTiE4be2Lgh/nHoJiOfG7pqa+NMgSQQiXAR1Ox3GpjFiG1LRbMVd603b8wf+lh1isCz9ulRp
	hck2Md6BqDJnmeusIaUGFsgq53rPKzAOntEd4lMlrS+wnaX75NXdI9BRKeS5/NRJY4yisDEEMYN
	8gtFOLCDwA+2p9ROhQvSXDsvKfrPlD68zyeU8Ors4nweXj/W2kqSxaGsPmwkS/MO5jwko2bSLke
	V3AnexX0qR+FyirUkvYoGnkFQVtOMUgbVlGbd6lMlQi7O6DOf8SyJOxRyBCp5MfjO1N3KiKIFyi
	1FKSCqMkY+5rGdNvyDl5CJmOyg8OgA8yuFM2dASDTPJCGdcyfWWw0UTeDhOAUix1wIU1seXVf06
	ownYZ2RjVUgvuyD8H2XLjU39N70l+3RAHMZ7LPHtH60sjvQPnC6PE6xlEk98nx6iz9MWQEo0FQ=
	=
X-Received: by 2002:a17:902:fc8f:b0:2f7:13f7:52ae with SMTP id d9443c01a7336-2f7659985eemr123419595ad.14.1798519781859;
        Mon, 28 Dec 2026 20:49:41 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm198340405ad.19.2026.12.28.20.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:41 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sti: delta: unregister video device before releasing m2m_dev
Date: Tue, 29 Dec 2026 12:49:34 +0800
Message-ID: <20261229044934.2618673-1-0xbeac@gmail.com>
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev). Because the video device node
remains registered in between, a concurrent open() can enter delta_open()
and store the freed m2m_dev via v4l2_m2m_ctx_init(), causing a
use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before releasing delta->m2m_dev to block new
open() calls from racing with v4l2_m2m_release().

Note that this minimal fix does not cover file descriptors that were
already open prior to remove/unbind and closed afterwards; handling that
case requires converting the devm-allocated delta_dev and its resources
to a reference-counted V4L2 device release lifetime.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/delta/delta-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module, and verified 10/10 iterations
  reject post-release opens cleanly with this patch applied. Not tested on
  physical STi hardware.

 drivers/media/platform/st/sti/delta/delta-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6fb..bff21ad8e 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1799,10 +1799,10 @@ static void delta_unregister_device(struct delta_dev *delta)
 	if (!delta)
 		return;
 
+	video_unregister_device(delta->vdev);
+
 	if (delta->m2m_dev)
 		v4l2_m2m_release(delta->m2m_dev);
-
-	video_unregister_device(delta->vdev);
 }
 
 static int delta_probe(struct platform_device *pdev)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

