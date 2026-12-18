Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555048;
	b=KX7YohnwXYJUu2K9VcsTLcV/YgEmKK2L6W9qmprkpZ/yAKmnkZ7MZAQAN+KoVBNdNqr9
	 +0V4sW6GC6Ghx929jsCcPvgSY+0sJAUeN0MVI49FP291jNjCdIo4cJkcdDcaQjDfljzA7
	 C3x0ZwEPOvvQY+fnWwA0qZdzXugNJ8umY+PCvlNklgT3pODqif5fOjfqhm+h9nhh3pdGb
	 pMCp5980vGinjF3pLG9EqmPl9sGSHf2NgrVWr7EDwb/0XWGenuRChUutrb2a2Ot1zRRsG
	 9URKT3OEvl9HKRlSvLSjctfZFccz441dHxS7IWxWEcYzXwsBfoADM8JV9vOX6FELNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
	b=d68szkYCzE/lKo2298pUMp69JrMP0zMdX3AZ0JYJOVp+kZrK8upnQxloG5FfXqocv2sz
	 Saqxagvsgan9/88CQ0I/j3i/K+ULxaiICeQ0ilpLAIMfblR/UnCPK1Lakdv40k9r4MxV8
	 jpWelxBMctXwXvynpwXu1GRwX5jxpuW+dzlo2b3pPr4IS22XVQb9+9BKZo0/rcFITK5ZA
	 kgiGBQADS1J+z2Rm/N1JaTJuejkb0vZRU7tOkxRQWJR/mvXJMR4iLqPyjZVE0SjbR1eQd
	 amuW3gdWGbp3GcVbBiE/kTs+3WqoNMKSWIB0vod5env7vCmfeH94SC3OOsM6Pr3Iv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D99606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1838751c88.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555047; x=1798159847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=D6Qv0ZtWJMR2DmJBiUs3SyEvMeXM5YWJJoJpAAj/teCXJFTTLPm14ioueI042NxQX0
         suVSIWQC4CDZxxK/5mR2X8epu3x1YdOU3o/erNTBZ+SRdesAJjnij4Q1FOguvjjFi4BX
         5l/b7PUcd9nzF+kt+hk0VShChO8UnIvPyq5kqVJAQ/YN1UzxgI4+TA1XDoEtbaTISyTc
         X6xnxSWmOqGFwVr1bPvlJMCgHXRxUhuFAyaZE5/MsMATf0McHfysY+gRcuo97lKYg41e
         RuJnGAvqxqD7B0E8RoqlxoaRxH/SkU6HR6roo1NHG5P5do73COzLBC0CgOrr1Z5SiF7+
         YKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555047; x=1798159847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=phGetS+s3CYNTIkhWrq7CclE8TvxUKTQTPe+dUCSF1zR5N+JjwU3LUDoB+e1kUdOW8
         U5zID3z8y4e+GDbD+UKcIuxnR2IAUdNA6wGqeq0yBanlzxC9DKJ/TuL2r0p10cppUoeY
         o6hKlBBHx5oB5Kw10MmeKtmg6mmVzi1wy0Y9+LFuiaa7ohqcy8PcPo4Wj9kgTzN4NDSD
         W/YAMP3MbebtVelnf+JI6XphtI4BkFuv5z8bAM/524WtbW0WVrstBOVxaq7hqZJxO4g/
         lhR/L7GYM5AT7aojERkOpjAq3mXBSJuE3XG8mnk//JrH1oJub5E4pfbD99ldB4E/faTU
         0j4Q==
X-Forwarded-Encrypted: i=1; AL+hErGNrye2/+aEXr/cs4l+rBhVgKzVlLYCwi7MsJRlPTRgVxGFGjrch6IB1GCmy5kanma+k29W73TgYYzs+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHC0j/r6oC6wYEDJvvwq4vNbhWXRVN/j+dwqvX5E7JAzY7R2X0
	h4qC8F2ftbbLLqkKb1wM2v+uOnr08p/n4lBxU5AzRUnSBeL1LcTWMJ64
X-Gm-Gg: AZFdTZceGpsffD57EFECb9doD1rznXLK3aRFA0X1JEJhHfIeCCNOiTiEx3eUoKb7lRr
	eNEhuN+BoSbpienMAmXwJwDS5ALY41zf3S3IgcsHFn82qJXQ/1yZMWfMpemFsOZI6Jw66iFzrWy
	WZvCPbro3HFy6WfFxqQcPoKWDx6cQy3/I59CNeYb+FCl2TjZnNxJMEgxUUo0BCfvCohuwtk8pIf
	/qHFsaMvEGuFgvPx2ZXg8Pw0PjhJc6wNl0IAjXMJ72+TTiFDOJdLMY96heyrkyIKDNIgnlnM8Lb
	fQq0ro2gYrY200hotkGNnkwCEXt0R681jKcfhqaNq6sORb876NMTVqmICTDvpy1GS+PnK8UeqER
	yBeGRZqOjIA1sEljqZnYoqOlmT9/fyo9AdGnUFTYSthI2SlzPr4uTK5WUGduQ+h/bwL003be9/+
	WaBn4UryyWvzfgSz6KPxB9rikqJLhqsgwSAk/fxHlvKOH17e2cnhYp9h1KreqljzBVQoTXa2tm3
	As+85QDt7zBaX7lhMyfCcnMnehCoIQQ5L6WvnNWwIe2ehfvhOAULK6VFKrzb9yFvbeonKIyN57L
	w6W2tYg+JFruNYBTEIJlXwDQ4jXHO8TMZIhxXZykowt+lt/pnr2IQTeLIil00ihRoWCOYIuHr6y
	v1IejPDmU6uYzcrZFucKInrgY/W2c6YvZQ4ZI
X-Received: by 2002:a05:701a:cbd2:10b0:1b5:1005:682b with SMTP id a92af1059eb24-1be9793839fmr371009c88.7.1797555046948;
        Thu, 17 Dec 2026 16:50:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:45 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Fri, 18 Dec 2026 09:49:13 +0900
Message-Id: <20261218004914.72493-3-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..d62bbbdd8847 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
 			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
 			u32 pairs = params_buf[0];
 
-			/*
-			 * Check config pairs not larger then buffer.
-			 *
-			 * Remove 8 byte header and each pair is 16 bytes.
-			 */
-			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
+			/* Check config pairs not larger then buffer. */
+			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
 				ret = -EINVAL;
 				goto error_return_buffers;
 			}
-- 
2.34.1

