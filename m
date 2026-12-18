Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555044;
	b=bMvIFKSmXiqgZNmb1cj57KBj33i4/0C9W8CrhdXRSgBdpqdGDz6OvC/lYH7uAI2tC7Av
	 9UGjoENe5RmACI5bpWW1i7FcuHSkJP654lczrCKMYOu1BPb0Np4Qdkcd+qD0iUTQbhnmL
	 v1vkxw2CzpdLvN04T6OxMhDXMcQX1K3OnWUPQaP3XYuDgCmQZ9Aj3WrQk6fC/exQZFu50
	 cy6CsfyokoETlI+ExNOgAyJf2N1NimPTqNnBMrm4gaCiU9STuufSidJ5ucC/dDTw79wmt
	 ZOY/lPnx+i2+mJdkg7zRDKa5Na4CLCbanVi10LD0mbLVKuKI063ek4R+eLQHknB1d4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
	b=ZHLulJmhxnzjhxoXM1Ky6KMEbWsDQnkOY2bKjf407vhlkbiLB98+oOTOlFdzWOp4zSMx
	 xv8Za9AjTp/piH7rOSwJDdWCrzkxLTYEr+5UyVyPAOOqKKjRuOpPUVb4+tnCZYbzgQisO
	 2UQfEbap6duxrJIFRQg8JGQiNVHhj4jQYKYn8SQuJbqUAcgIWy2LWZ4kgrgxgYgj3seCp
	 16d8Gx5L7CS/INIQfIn30fpVoGAngbpYf8LhxpskMi2f0Q1jlNl2ReXDn/LX8yjEZCF7g
	 iGBWLzZD+NpbaXO6Ry9y1GRvUfmOA9nLUoZ1Ay8Soy6ypBL0FgTfljFVvg/vD+WeetA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D382F606A31D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D382F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1135014eec.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555043; x=1798159843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=oHFdMwsUukJ7Bq0x9pnlELfGpM0VylEXEJIZbdSMRNPvP51gsX6yXnPKJRfdH6/V6l
         bIB2eCOd2/UUkgP6nOCKyddkN8hsacPbkY+yGmIq/0BBfi6gIRVWLgf96j+BqR5kyxBe
         dpmF5gC9YbQLjwZyeyOOR7D3mDZNrD1Got9Ujg5zsiJNRjo9V2aLZeyLnAHTnPtvKSkZ
         lBiVrS6mFx15D9aPfQFou0mBgBv6l87CsnlL2qZ5eL5jDl7vhkjLB0yMD5/B439LRqhd
         kh3c1TCK74SWqURE3+LgLnAQKZD/1Wzafl2PDPKPte9S//h4u0KiXRCb+ZE0EWnO+LhZ
         3Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555043; x=1798159843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=q5zuXKUNr6ZZLyruN9cqm2aUQ1lXTobX4M3wc3Gj1bvghxHcv+71it1OA0s5icUbhf
         ONsrtKufPGjF0wF3V5R6fXutuRILH9cBEvB1kf3oaqjBFFExD8LPFkEdWfMfA/GlAfX2
         s3PBucnhQTQJJsT5c3rJt28xeB9cpa43RaykstZi7VYwTwdEcMqGrA4Tt+/u+xOwZhzs
         v4OlAmX82ER/4DicDh9T7mD0fSSELHRIVOHRpWDSKovI7Fd8Dvukub2O54xAolRrfvnL
         CqkDpl1bs4NqMI9voLOVPVoXbPwEwBTpIIQi8nW1Gz55lc5AaJcqLIPPNVrLOeRBS3sl
         V1TA==
X-Forwarded-Encrypted: i=1; AL+hErGC/j6UWzDe2snY1HcbWtrod28K2Uo11XlSeoYdI+xthQGcXMaqWl+dbTVxGEz7XayFjcptlPejNL0DcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZRwLAV/Bd7mvw+Lg7BGRx2sSpG6Hb3W6uFZ+oh1zP0ia3XzTS
	8ikBa1/8fGJlIfHuBCEElr5xBgiI/oJmG75v6kGgELVG4+1Om0Dbaxhw
X-Gm-Gg: AZFdTZcUXRIgmVEvL44mBq9apBSeSOVqkpTBwdxUy/anJ+NqNlYuuqIlkxjxFF2N4Pt
	ZfV/OCxtrl9V8/stieHSB6Q96rEdcH24f9PNz3QsDjKAMY0ihN4F1XOR8vK9pgMAOO5cwlNFhLb
	xfGmRRGqlj59v7I60uSsKRi5uO8y2UBrbXFWNOtHnsmNieGt/5Th7O3KKP+y7dKScVPzxG+4mKN
	oLQDnxMeiFk4JSpH4aQtVv+QWvRZP0GC333VQVSCKJQS3TXjiy//2uCOX0SO1k3yCV1aOeIrkLn
	6i0OhLw3XqF5Ob5aU3XXMK77QMElQbRvjXzEPjcvNB6N+MM5M97XGmKGEDdsBAGji7iJ6NaDV8a
	YI3p24XkFNdK9mvZrpf0S3b9iRb6+M4X0kHhYPPK5m5QRV20JF7Nrw84Kk8lxago064ns+NGYB0
	+sTBHClNTi/tqDQSy9y952LxuUnDNWU4Ybn1uqBuUa3wT884dO1rSnxA0H8VJ9J2aAmKcokybg7
	qddK3UMkztU9APqeDLbGmSwCfiKtpn91mdXont6mxo9/wjBdSpMB7kWb8bcyANVil/H3i9pVcOD
	aql809Oy5XxOVwhqc4QBX84wWCDB7l4poIhxPBlVYfGSnCEhnKD6iTzun2sJsrtNyrHEMs7+ct8
	B2CVBix5BSjrb19vhzRuEjq2P0c3duUt23AM+
X-Received: by 2002:a05:701a:8145:20b0:166:b307:5855 with SMTP id a92af1059eb24-1bbffe3335emr3691447c88.0.1797555042937;
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Fri, 18 Dec 2026 09:49:12 +0900
Message-Id: <20261218004914.72493-2-hyeonjunhong330@gmail.com>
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
index b60b91f43d42..db741d27b844 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check, the pairs follow the header in the buffer. */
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

