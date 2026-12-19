Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706215;
	b=lrNDx8aTr8USDG0B4/B2KwbqsAWEF8foq2ucm38VxiYVEoOb8pzxnohDsatTHoj91euq
	 4i8VOZL2wpvTuy1hpY6x1auMvr5Nl+tvwRRkKCbd+WR3VG4JIx8l/ujw0IiAPMP3hx3eM
	 JEHGpJgS2xhW8bnQWgl8jSJSsGktjiJ/mRrgqcTG/0umH0P39VVieL35hTmbeJr822meq
	 jH0pboaVswXTV9Vsm04ILK6lY4YRRvHKYIHYnZLr4n8VdesErk/Ou99vqeFbNve9QyW2V
	 gIRESOMWNJCmKd5Ss60tkBNkZRECx1R8lE3xpuyCEW6kM4t0WVQHnE7vSMb4BgRiKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
	b=S7YdsBpSK6ZePVkLMF3LA5TO40dVREQrhxEmCVZN8nwgQaIDciNDJiE0pCvzLHOZZgJZ
	 2SQLmzhM7vXPKLUmqU7ax7qbsA7u/Z4hWCUuMxmqav5kwKpj3NpUhvMJyqBKtfKqSDTMh
	 Y+1YtE+dkx63+ZL2dZOGYTEN8UQIDEvXhAnEpL94D8W0vDmoAzsCJNsElOIqd43wyVABU
	 euE4b1if3PN5LGojrANwFai0rLd4Y5BUYkLvjZiXe4lhWzT5/fN2AW946NFaV3iItFe4O
	 D1hZuzPykUVpR5D2j7eTYI/J12k2MI89DWcWdxlgEvc7qAanojpv9PjsMWUqpH7OswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8FC606A339
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 18:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8FC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1284463b3a.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 10:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706214; x=1798311014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=eIPzhTzVQedcmLLCld7FerTqtp2yVz6QLI/T1VmotIUQH0KaaJr3KEFnmkvxj6yD9D
         1CccPruU2NHzziBMXlx3MGBmd8n76r2hBAliMkuv0UQvs4DtOGHdOktKoE8u4RQKnhCl
         tRFbJIwaIN4wZt4L50nvOKIeCJ/5K/e+cY1iFsVlqHIOjk6moSBLHdVqL4DmLGpidaQw
         CsjZs7iSlv5nrcFYk2bWqttVkqZaxc2VkkN/AvUy6LQetxohJ9ozP2AewOpM0IxrCd9l
         3o5aTXOJjGnxd8aGK/BMHBLBqd1KZLcm+3t7NH8DGFjczgkr265Q8uQFDEiktHsg+2H5
         DgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706214; x=1798311014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=UzTBGa1jvd4/rHXVrI9s+Woihz08RNOzVFq+9ujXl2/+2CCXgCJ/Md0jIvWbKh35vE
         YQevaaFUsoY2XU4RH1QzpGn0M9yiWMcARUdL/G+eZou15fxQAXqbj0kGLUorKZVrDs/1
         9pLPBA7l4CvaPbYp0QRIrCxUsH5DWyAt2eXrSSNkha8oaKVetNhf+Ua5M2IJ+kBMQdnS
         Slryc6xuNPAZC3J7Df/H65bbnrcYEdyysdUzLy2xTjkRg/+tQUqqZWw4eLmXKaB73zKt
         L8ERw2PGTUtO4fWUWmXaFi5QDB2pyU31zvNF0h9DeZ3oxG87ebwHTqlL+kjvqqZw6dc5
         dsZA==
X-Forwarded-Encrypted: i=1; AL+hErG4F1F4ghRjiXoiczHNKik2I8F7hTDci4EP+qVBZB2y+reGjRjDi4Jt4ib4HyzmYvfw7x6kzFqOBD1W8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbpEFW12syurt1jrEsU90Pe3KEfR8VuoSg9UUM5sCzXKGlSmiR
	xSm0REN0cjrBig7bHkPoWdppLEwenYqHgGBrrgm6fAKR+r6AFh/NdtzJ
X-Gm-Gg: AZFdTZctkGngkL8Xu1W33rPig0QrsrJuUL5CMpvpk1/fNAciJQxR/jEoQsQvZxoaYJL
	1mKl50pXvKF95nQcufIxxH/Ec+98QHNeJz5eAouPBUQdwwQstkiYtnWN8juFRrCNYXvrswBW3a1
	IZ87jREwXGw0pqtksfDj7Ae1axz1VNlEyrbKiO5Vee04PU3R0mAcqMBVviuRK1GA2HKjN6Yio9k
	w3gzmDI9MHE4dXrHObLtP979YXv3fvjgFcPmMnsVaE0URoi0hul9Gsr/KnWaDkuSNuR+w2WPWkD
	kcn8/gTi2UuU/tmtx5pzUFmM3APWSJWgCwgK1ScSRubAndj0Fq3z4ovaHpTpg8eudhVBphqleFe
	H4yqfvNmml1b8ygqpriNXj3IxlxHyeTYzqdOCQAiPjRpJxMyAHG5IYGKpHk43mjeTx7Sx6VTYG1
	zpuBBNAefL9hBUfQqgNpdCk3PN3W6Rc9auKzIXns9h9OGxwItULwB+A0sq2rnduADnCdO0xjwMO
	ILLq2DZ7R0mKO2aCWh/u2seDpGj13ne1UIUnrpZ5P+/1MfAGd4SUY8tn+5MKS3UK0xBWIwKxXD6
	GpY8DOGAB04+8dOLeNFO/JnLPxv9jS4gmLs5yQpVoG+kMQK3Tj0ySb+3WG0fR8GXsg+BUyAzap9
	mNeZX3zXuQ9k3Xg6CqxjHW9fmtdsx
X-Received: by 2002:a17:90b:2e51:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b9b34872bemr2079884a91.3.1797706214548;
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Sun, 20 Dec 2026 03:49:50 +0900
Message-Id: <20261219184950.913310-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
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

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but none of the rppx1 block handlers that call it checks the
result of the write callback. rppx1_params() then returns 0, the
remaining register writes are dropped without notice and the truncated
configuration is queued.

Keep counting the pairs in the writer once the buffer is full, without
storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
the count is above the number of pairs that fit.

As the result of the write callback is not used by any caller, change
rppx1_reg_write to return void to make that clear. The rcar-isp writer
is its only implementation.

Not tested on hardware. Build tested for arm64 with W=1, and the writer
and the prepare path were checked in a userspace model built with
AddressSanitizer.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 611dfbea52ad..1385d070f88e 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,21 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Increment the number of pairs but ignore the write if it would
+	 * overflow the buffer. The count is checked before the buffer is
+	 * used to detect the overflow.
+	 */
+	desc->count++;
+	if (desc->count > RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +542,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The writer can not fail, check that all pairs fit in the buffer. */
+	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db38..0ea4c7e41265 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
 
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
-typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
+typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		 rppx1_reg_write write, void *priv);
 
-- 
2.34.1

