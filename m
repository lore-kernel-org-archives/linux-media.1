Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659173;
	b=j87eO5yj6FxZ27EDOI3Q+7Zhg6VBlm2p6u+QA9PS2cGbh0bXYz+hxLEJ2WfxAFt4OLy2
	 cqQinP604ZUev65NXhn0TYuJgHIso4OPLgi9vbupHg7YxxGOrXwvGVeQvT9EQzChawKTo
	 IBJYhoVucFo57EnhiZQq8Ghd1+RiZmUHqRPqQYprG9mFJUUf1mJQIfFR+VNBz0sg9hJWz
	 UqAlSPPb1e7O0k4DzxiZntlb/oh6f5hKEAyebMYeyn1GYAe0dHojKLdBcWa3E97cxQjYX
	 u3doM5ASn8xzo+DvVQDpX0eOATWozsmX16vOYc3mcpdNrfyMmzmxe8nLsCLfVDyfToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V9xsQKF1ZQk6Seke1Wtf4mBkX5lRzNbd/0LokfFzfP4=;
	b=gNoO132nXyw3/rCtR9VPoYOoy7BKmfZmLu6iUKX9hI/WBXeV8wRcoxU6P1aJ4wPgLmYV
	 VvfkyZ3Z0MpDpqvVz/NizUbptDrjz5ydrSQ3ZWWNnuLR21BW/OTN/+s8uwLk5VoefW/LK
	 EBXI072bMKv10nCtemia9bgIvIIkyfAjrEuDOryL3SCC6sHjkDDgapjqy18gnpU4m+dtQ
	 PwU2HdQgQGysfXV8fSwhN5ntaLXkKABdlj9r4wguz+UOpsXLLITsVPNvMIoZYPplmICvK
	 7raGCKAf0ATQpDfXivfJz9BaTf8/YrIecFnpW8q6M+xOuk4YiLp+NehePY3+s44A/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8A2VpN7;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8907F606A698
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 19:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8907F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8A2VpN7
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f59f770a06so42570175ad.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659172; x=1799263972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9xsQKF1ZQk6Seke1Wtf4mBkX5lRzNbd/0LokfFzfP4=;
        b=g8A2VpN7gOlQVRbsffF7InGuSWVQrLnZAoUbtFYERv31ZYVGR7b2zNIvhLHC3qEuql
         +j4MFHaw5MyGkcIju6wbPB6mQ6PwCHB0XKPtx9X3Bh1a7Urg3bbzNj0TEb5gq0My02uc
         lNPQS5fPPdXbrxsZffBXWoi4XgddKd+YqgJ1gNiSQlq47UVUokJvf8HZYxd9yI671qzf
         iu3Gjg4BYcgDKz8RG34WCCXRuoF0hIsCQ818MVdRncBgAgCOjFE92NYs5KSryImzNmrA
         G4Yx5u1kkB2jIrbL0zdVHRRHzQ7T/CQ0JX8u+20+xX0CGuByKIaS4q8jSGdXa9VAlp5n
         m//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659172; x=1799263972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9xsQKF1ZQk6Seke1Wtf4mBkX5lRzNbd/0LokfFzfP4=;
        b=c0iskGXiiMGPdjdu/k+X3DTmw1bwT0iC9B+hAmQgwTB0e04oHueOIUkMTr/zjYGZ2D
         nW3DERDf5f08dO8Izpu9gaIoDAuxfxNrB/OxK3QFGx4LFMGaxER7MFPL26vbgKQg3txQ
         UUy/C7IdsHrruaOE/4Ro/bj3W942hrVqKKsvPFkxttOs2jFpnaiNUM/0flzd32qx42Ld
         oOTVaN/rJ+8OfnPrLpMm3x8FPgYrjSDPmcg3Jvn1/Vf8wHk2r+8lAbAqI5lATdMJ51VD
         bB1JjKRz28qNBCgiPm+pTwyZR4quD+aF4lomiuYlmcnb7mAeFJ4fAr+JeXbaNCZ4qcxF
         x5qA==
X-Gm-Message-State: AB4q+uHetjY9fEKZAbzSay7t8BIAnfwkG0Er1Ajo0xcs4mNWYuJZ3/3b
	H4uTtISCK0jpltdI1IJ7FnYgFkRSTeU9J5qtA9u7iyRPUM+pI4kgOpCwWUfGT7NG
X-Gm-Gg: AZFdTZf4hPczTY/YaMBWd18pPaUrRbrdlFhT0lNGBi5JU8gtEOLvqIGboH9Xp7IYjnV
	iwZNAU6ATjnZ/YHUQkGyVP9kTPsChJyylHIGbTu3T6CHquvL/k1zfCe24bq1P+gThA6tqdxpp86
	naPeEXDA0wZ6LE23mQHFqX4V2QuBekvY3kWbTh5UqDvofL8nhItDigYFdKWVaLm+gCpFjdunZsa
	JlXdH7iBZ/34lW4+dp3Yrla8aJLhCf250SZvp2tX7e/XSKBmB3VGLXe5W1vwnAuVyXmpvZQhSYm
	lMJtEKLekmnKfdlsfD66YtxP8YRN+AIfZR9E8gAfEtM8wvE+5G5n3AaKf0ctpCCwvRNDW6JPqQG
	22xB6S3m7nG5vxKoaaB7Xle7wGyH/x5B3tHxPfvQA/SvWhMzeD+ipyz0Oo4xlhFYg2iT/Hs+3eb
	UggCtqlQZz9Xz719AsmI/RApLiugtHUhEERsLz4OtVQxC+RobTGB3haQO/m0alOcFatvUc3fR8q
	ohcOtDGhKJm3UDWaB2ZuszXYSCjolGkYcXxGXkTN/BGLMlrrer7vMiXRUo/D8U+UlnjudE7nfHq
	jrhiDdJtVMZKwa+5BmAfNG4phLWfPI3SRa/pfB8bW4Arb9noFiE/IhPk2g==
X-Received: by 2002:a17:903:2284:b0:2f0:53cd:8789 with SMTP id d9443c01a7336-2f7721104d4mr195388575ad.21.1798659171809;
        Wed, 30 Dec 2026 11:32:51 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:51 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/4] media: cx25840: Preserve CX23888 luma detail at native width
Date: Wed, 30 Dec 2026 13:32:20 -0600
Message-ID: <20261230193221.23758-4-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

At 720x480 on NTSC-M S-Video, vertical bars have soft edges even
without horizontal scaling. Clearing bit 24 of register 0x434 alone
sharpened the edges without increasing overshoot.

Keep the existing bit setting for horizontal downscaling.

ChatGPT and Codex helped analyze the edges and draft the code,
tests and changelog.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
At 720x480 on NTSC-M S-Video the mean 10-90% luma edge width fell
from 1.843 to 1.422 samples and mean overshoot from 8.12% to 6.14%.

At widths 720, 640, 360 and 720 the observed writes to 0x434 were
0, 0x01020000, 0x01100000 and 0. The isolated edge comparison was
at 720 on NTSC-M S-Video. I have no matched aliasing or ringing
comparison for reduced widths, composite or PAL-B.

 drivers/media/i2c/cx25840/cx25840-core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 8010235f3083..86c4d5cabb01 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -1956,7 +1956,10 @@ static int cx25840_set_fmt(struct v4l2_subdev *sd,
 
 	/* HSCALE=hsc */
 	if (is_cx23888(state)) {
-		cx25840_write4(client, 0x434, hsc | (1 << 24));
+		/* Bit 24 attenuates fine luma detail at unity scale. */
+		if (hsc)
+			hsc |= BIT(24);
+		cx25840_write4(client, 0x434, hsc);
 		/* VSCALE=vsc VS_INTRLACE=1 VFILT=filter */
 		cx25840_write4(client, 0x438, vsc | (1 << 19) | (filter << 16));
 	} else {
