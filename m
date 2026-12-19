Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706208;
	b=Kt7qNG7O4SfPlByMPLQpAiJ/fiJnLBBy9d3EFCUzxxF+/Zr+jkVMz4Nvs2zSkJxPw1Cf
	 RPilAfzJ4IZCFwbONZgcwx2fTEYzRrk/QbRjtuuUic23rJKnvyUiPzULn+dsoCuapg1A6
	 83GYaftAEc1VJKylEheJ4O/nQGWXGGENtHNb+OVhZUOxPQrMeDnBWtKxhqt5WzNjpa+7f
	 TuWDzdWDesGC+2bw7rYVF89Yva1SvkF/MzCnPwOReRweKQ6XGobxn4FowzPHiTywYE7DD
	 xiNscrKw0aO9N67rHUKm1H9jhAv8ZE+9lxW/I/3kl9yJ5pZ3YvGdIRmOOz2oKiuFaxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
	b=yoZE3opMESpQG8LJA4JU+z53jM2bjidtLgQVretLQgMOKr9GLK547Qzs41qgr/0ReejL
	 D4Z9XhDcNL4q4vwjC9+kNdfVkytRNP1nKTa56eoXeWIFnAi2RJtlpKCBniQrJ5ycToZZa
	 cqoDvpJjpQVv64DnBXuXHOjKEizLwQZ5hpdG9b8VdTtuapuFCrZTdJaaFRicVzSqrTZmc
	 qqz66ceeBvK0AHbugMQfylW2iKC/qa1jU/ULJ+/i0JCwn07Wi7KLxZWHMQG3wWVg6egB/
	 lqewM+eBaYKuObeUcE/FJHf6XP+roBMZCYmi2kz6tL/7mpkSYyQ1PuIGeCWUQAlMmGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA968606A336
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 18:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA968606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1399461b3a.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 10:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706207; x=1798311007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=MH4dg1+KRiC/yMgrXg2TOF2ONff9o7BgSjP//hIRB8gB55nizw9g4NsdbDweALPATV
         V3pWPxokv/EjLn+IaNoSwwfTZebJKfLfDZsS1P/cMH/zxH2HhdosUAO/c5W+ltuZZ1By
         u9e9r02lDS73tRX453VFSuUKHs1FN+twqPY/TrOlwl9sFv9FdnxfCmDf13X2/nRuXlhO
         4rS0Yy5u615OR1lIHxRQdvLuH9etZTjHJYTfCEN7scJNfUUM2ZCCOuBrqn5qP1Pfzcve
         ELThy9YwRAieoChFdXoGyW9IF9xGErDcWpPSJKl+ToD6QSSJo8NPNuAa8JoFMOw6qXMF
         sriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706207; x=1798311007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=CGnL9rjsGg/w26wSrvWBiNmD+eP53QEfdd7kOBZFVjdM+x6qB7Wl+I51geUlPvh9TL
         AaPSw4pczExcEXOfnELbDfGBKChTSV4lMpQGDeeVqxWh20MqmuRpoF0LaCmtDrlkueY0
         xUauNdy7j+BOhaqZuUYu87dF0DsIX303kFRq8s9tPFsYrXQik4HFsgh5q1XrTBBFqcup
         rEbZxoPKxTpVvcmXroAgtXUz16FjDqwSSP7SvfE63KBLjgKBdazpDSQ9PhKBp1o74FZ/
         SQSIJ7XoW3BmrjVFtAOBTSx8fi5MXTtcLMx/3Kyc/d1hSJ5Mc/FEEnjsDtkCMbffMCDg
         41Pg==
X-Forwarded-Encrypted: i=1; AL+hErFNuzRNbS7+TyD5vELtIaXwbbH6eXiGy98MIciN7QV4aY9bw7x7ojpi9xGUKoAEdeR5Enmr6kTvagYqyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEs0nnnC8xiM7Xv2ryuIhtpc4tfqvMMJWNs7y2er/K5kz67Xd4O
	2mYBy2O6ctAaepM8qIrd9v2k1RP+yhwouIDaC8RMO1Z63DJmNqSQin46VXGnSg==
X-Gm-Gg: AZFdTZf+2dxxwshJWsl6WZCq4fPq3swZ9lXl/06tLU6bydOeBQtfPsiMprt1mhJUvpA
	a0T/WtpuvFGg5v8yzfXCVhukotQf/4yNDaxYHAJ2+GSZobZ+/Y7r0gSaVINpBP039bEPzLZ2Gze
	OpUrHL/qKPPdSPtxDFeguEUPnaa47NIAFyNIgUMCXhgjAI6K015ptf3FMCqSqO6AlBhcQhnKRIS
	g3xI3n/erLvl1xgHCStiixKxzyP3FhVX+gep/jaVV2/SMNzMLBhuJ+rMbA4wGSv9Ci5G1v9cVvj
	9rNzGx8HtroQL9/E0y38HcJcpa57GUyfA2PjXDs6x9MTfC+I/qp1iveET4lroeIK/lsfej8Jb5L
	mGn4lDWDNyTq2kYWhmLM/NnC5uixvetHo+7c6+u49P8vNfr/M+04CT9iklDqf5Ek1e4rmA9G7n8
	NRygk7jbBY0XxMsY+EyMkgiPsq+40QooX0wzYJJV+avk9GQaNpJAxFeHXlxZBDyb4aG4ZQ/K8Cb
	oe7i2T0uv/dJ+yRdFiOTzLBo9qvWtkr3178wuq+Cq0QhXYjqdmozfHlYTl7lkythHu7oq1AHD2q
	iCY+M+Fh9JBYHL6ig4PK47LPsQ06X3Xe2PgziyF2NKQedfdgKnUG2T6XK9ZX0kp+a/Sa/omNmEk
	qx9AgyNR+vViFhNhdFKKJMAOPTWO0JA==
X-Received: by 2002:a17:90b:4d0f:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b9b6900146mr1716989a91.10.1797706207169;
        Sat, 19 Dec 2026 10:50:07 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:06 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Sun, 20 Dec 2026 03:49:48 +0900
Message-Id: <20261219184950.913310-2-hyeonjunhong330@gmail.com>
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
Content-Transfer-Encoding: 8bit

risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
address/value pairs starting 8 bytes into the buffer, the first 8 bytes
being reserved for the header. The bounds check in
risp_conf_dma_prepare() compares the size of the pairs alone against
RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
last accepted pair is written to bytes 16384..16391 of the 16384 byte
buffer.

The number of pairs is controlled by the parameters buffer queued by
userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
the same type and a header-only block still results in register writes.
For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
produce more than the 2047 pairs that fit.

Add defines for the header size and for the number of pairs that fit
after it, and use the latter in the check. Also correct the comment
that says the buffer holds 2048 pairs.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c   |  4 ++--
 drivers/media/platform/renesas/rcar-isp/risp-core.h | 12 ++++++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..611dfbea52ad 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check */
+	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
 		return -ENOMEM;
 
 	(*desc->buf++) = desc->base | offset;
diff --git a/drivers/media/platform/renesas/rcar-isp/risp-core.h b/drivers/media/platform/renesas/rcar-isp/risp-core.h
index 627a762d6b19..5f9364297393 100644
--- a/drivers/media/platform/renesas/rcar-isp/risp-core.h
+++ b/drivers/media/platform/renesas/rcar-isp/risp-core.h
@@ -23,8 +23,16 @@
 #include <media/rppx1.h>
 #include <media/vsp1.h>
 
-/* Max 2048 address + value pairs in one VSPX buffer, increase if needed. */
-#define RISP_IO_PARAMS_BUF_SIZE	16384
+/*
+ * One VSPX buffer holds an 8 byte header followed by address + value pairs
+ * of 8 bytes each, max 2047 pairs. Increase the buffer size if needed.
+ */
+#define RISP_IO_PARAMS_BUF_SIZE		16384
+#define RISP_IO_PARAMS_HEADER_SIZE	8
+#define RISP_IO_PARAMS_PAIR_SIZE	8
+#define RISP_IO_PARAMS_MAX_PAIRS \
+	((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / \
+	 RISP_IO_PARAMS_PAIR_SIZE)
 
 struct rcar_isp_core;
 
-- 
2.34.1

