Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555051;
	b=vQIgRzj9xKRPMid1/H0bfnWFYmxf9O53HHLuQexc+yPeR9CJjzh1pgK0nOvKXiW70GWx
	 0zQWnXTgJx8akDJlLxrGRS7gbPAR5b5SmIvTL3JW8qDn6pjF9Y4GFi/TX2PvLvTlhQjSN
	 XzFICINdi668hzGdumunROaD0osJCJNlATgo8dVpDFxzUVagGISYt4slDhNCRMgoKwtfH
	 /QpTid3UN4OujOP/BU8zj26Hn3/Pumw6xNEzLnEGzn3+yhQVuKLAMxI2Ndja+sSGsxL2U
	 ZDA3AKE2zRBmzJ32ahmGM8mH/srNGql1Sx0LlG1EKUMwL1wZQ61EeXTBYwELsbwdsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
	b=flj7Ki1gHLtrlYmWkR5r9kV9BBmCUemmBK2J+LkJ34dCz2AbYMDIWWPFpLOs2xH2dIE9
	 UDZ/gmx5Eh6tRfTTbe4mxcvoaqd5a8PU1CoeEQe0kJzD9Fm24t/6/pDG92cEZ3N+ApLJJ
	 kqZft7QvEoq8YSnx5gvQLow7oAKAu41UIPbPkux6lBpeLsFWicjrF9xOyRF81ez+kd5Vy
	 2EWdk7v5YKg+lJO3WIjuIokZbr54kAQGrR28qW48nJqIw37NMkbjweNwX4sV3PU51qI2p
	 o2laFGEQTYc8rTUfSpb9WANA3Qu/Uiikx/QS3aP4xV0o8xeYrUUd6C16LmdBJnSCCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBjwjZCj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4F1606A684
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4F1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBjwjZCj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3493541eec.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555050; x=1798159850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
        b=tBjwjZCjfmD+8Wd7XesBdFsCIstj1ubjMmQ+zgbTfvj7dDal87XtEwtt95VbL97Mc9
         arIYiH1lOfP+3lfARVCE+waXbLykLN//6t5cKP0knBC8si0mZfcG61JAfCYa/oQFRWgw
         6xs7oA32+MYl94X3LKvAfxi9TQFw0rJn481nD3kXZb87g3fr1pSz837az4+MNwcu4LDV
         FUsD6rLDNy1brjoSRuNAvqBar6Vx14pcpzCxuEnbGahG86Q/OoALuCTnLbcg0t5TrSJC
         nDxm8EppcXd6kBtyafth2s6y9pGPkXZc6crjZAf+zfrUuPEFJUWtKldxlQ8cGaIHjCYx
         NjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555050; x=1798159850;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
        b=tKXLmuIi88XyEvoCy11SIERFRDkp5SYQV5GM41a+G4TQpxYXK5/0OaGXws3ioQ5NXS
         80E3zhZf7iXtf4adNKPe4xfjxNa8VaH3tIZjwqPgaB+hVP2O/1dSHN60NpUwhWsOb+w6
         qrTcRqgsLfmCkdI5mYWUJiNAIJVsgQnlAnX5HNkjZTwZbcSVDK1pkltb3PGjYaSvHiWb
         T+PgJZ/8jioBCvdV2D0h4pHk+I9jEm7BI1FCH9/VnSJInIvUcHKA7+UO3UgiUlSziCJh
         7deinBbVMacrsiabB4Txlngjh7R7yNnZprxpBUZS4RLw+81dFxekR/i5dpg7yPxLSxsN
         L5Lw==
X-Forwarded-Encrypted: i=1; AL+hErGkLa/7bOKaJG7hkzJgWOBSqFFwTE1x5YEGmA64lLCZyZbTptjKrPi4goraKlVVqA0qaRcdZ8igmbRN3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHp+B3hdljs+2WWB3+jobJbjZa2cqMpprnlhBvG1dJKteSzbj+8
	ryirbkEJfAV1UtieSu5Q64EK06f3sUov6xfFnCboNlJCrycrCKuDrc82
X-Gm-Gg: AZFdTZcssdBeOJBND/HIqfrmtGHTjgXQkNpBD4eI3QudMF1n1CXH1ErTbpyT9SVp+eN
	jc5NsTsAB+chhOtH4xEh92zIjzRytTYCk4ebqPCdUaFiGOEz85TMks86uM3Wu90bRfLPEKuJluM
	tZodRFD6QOI2lIUu3WJQP9TVBJLWYjPL8xUA+EbwhSt3EXQoJHlMC5H+uxdUlnYsgzl7iDnpdnY
	bU3WPCMUjhl89MJbWo3jvVWOOJO1O6qZCdQ6czoM3Xg1BmlA7VTn9Lpw6vPz2yO8ltrlcWxj+Mk
	5pIxLCPdVjFUxf56LRLOVTTlxbVDt4TW3A1fKevSsa3J0f3BNSaR+sqBHO3x4F0hMzcQX4DgE+O
	CZZeKRzvk8Wk3D4cbvOGmlNf0VyQqyylogsD6oBv0Tfw+/TXTPQb/I2Pu//XUUWzXnbAJqBM7hB
	3XQhyH0RwxDP3BlBtaXEtNTuUMENBe67SFCF51y+IW2txI3fAXMeHYaCGtTczWtGH7Er9r8lhde
	SXMpjrTuvZKxOgpruc2+TqTNJosQ/DJtDPdABBio7lcKWKpNGIjjG4DSEq2J2cN9dkBGvuULGXN
	c5Vz+Mh8c7U7koLYOPXLy9zZQ64/tyIJlqJI2eTHBiUuKvetGv4ulMdI1DBPKpPYFWDhy5uJ1ts
	qUbd7dOD0ChqQjfhhWcB4fO3KHX3/aTq6l50XQexSZck5h4e8IWntlPlJWg==
X-Received: by 2002:a05:7301:5f89:b0:389:ef53:aa29 with SMTP id 5a478bee46e88-38a72614622mr5015995eec.22.1797555050095;
        Thu, 17 Dec 2026 16:50:50 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:49 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Fri, 18 Dec 2026 09:49:14 +0900
Message-Id: <20261218004914.72493-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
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
 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index db741d27b844..d5a5790ca1c1 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,19 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, the pairs follow the header in the buffer. */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Bounds check, the pairs follow the header in the buffer. Pairs that
+	 * do not fit are counted but not stored, the caller checks the count.
+	 */
+	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +540,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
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

