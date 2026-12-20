Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757499;
	b=03bPO/1RyRngrjPJmX64MPZDoG6wVPB2063eEs9JlC+PZYfzmed9xZfsqBlyTcAbOFVp
	 R4jMKvn5BwH5muX+T478jIvHoTJljN6lGF4Qf2UVfMMQO08oa6EUP3OCyK+u+7bLh90cy
	 U/IxZNXEua54ljBGOskemf3ZV3fSRfWfD6cHIx8/H+Ji7bhXbtURkzEHNyR7Km2a6LD60
	 b+LVqYOQxpja8Z81772pZQvaGb7kgDglygND+7akNWC+iN0Mb6BGzOD4YdN32Z5HRBxiF
	 T0oUpDtxJc3e2UG5QMV3vjxsFU7sjuZsPoUZWd6k6kjuUOXI396txbMnZVcC883xhsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
	b=4WF0X1f5KeWbxmZG2WJ3TDnIo7kkV7adCtbhSgnjdlpJBP1QPcI/oocHg5r49q+1e7Wr
	 oJtcautGYymkEja/doEsPxl0p2q7wNpR2zC99ZmbFjWeQgzyqAqKkuOBQdyC5qDYC4sME
	 QidN9s8kwX4NG0pKR33qWrTLTFdvdphmkk/Z4TXFa9C72+F/Fw4oAAYU+uPrcA7l17yop
	 RZ25QhTCMmMengvCuCX4nnwe4o88WEb9bClfToqx/eEcANqUZrb//7IfvMJ/E2i+sSlts
	 kMKb9r1tSYhMn/lAtiXI4FP9Esj2+Y+73ElgSKdXX17WY8ny5+ZplLgj8HlWx8RD2iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqUhLi6L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981CA606A332
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 09:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqUhLi6L
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681d866374cso796766d50.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 01:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757497; cv=none;
        d=google.com; s=arc-20260327;
        b=owouq7a9rApcRaGTeBIj4tC1yEAusEQz9zVTCc66jqkm9+FM2hbdrjEkdsPa1kyniG
         uY8m3kjLTdslB7PF69hk/QpCvxUpPsgx85MtCOCHOXSXge+2fpZuVz+lm8YLJtwDShOP
         9Ig9SY6E2yfD208QG7h1+yJ7yC93qJT29whl4sBj1qjObZ8cFt9AN887OycuMdkdT+JO
         XMl744/HSHkHzmannUnRqK3NZ4TQoKfOpw8ME/3jU008BbJBP3Bl9oDtguO90ooHRsyI
         I/ZuRMrh3XBcpj5mMh7s3GTkIh3Aze3ACsgBlVTnwUbwcuWYRTrD5OQbPtwJwkHNq6x8
         7BEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        fh=X7/HbtqnH0cNwd6bbUpV7lsAMVvwT8djiSobuF3/r5w=;
        b=kiCGDTDS4FLGPp+x+TPykieAxlu2J8vkqhjYdhivg9CN0FyX7kjs3W4HF8rfyyAlg8
         3TQHqTdHovoB3joCl1hewxz+dAjvo8aK4IJcDEvydyXxQHEc4dhOW6eZsxDzctjM/cv7
         8UxggYbR75x+Ofok9yofhINW+xu8BWDQjsXQ58eSTpbJtgSWejmNyaWh7CU7KGkENwMw
         /S0IaYm8tJ5Z0lwFDOnhf7VSmFD8UuJKkO6F+y8rZhOj/2eUDh63rfg7PA7lfnRMdg2b
         cTHTOjMivTm/xZ3u9Bhl5Hu/n6NEqQkZtsJdj3fVW7Hcz0ltr73UbDQFebSQOnBJtLJl
         4Qpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757497; x=1798362297; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=NqUhLi6Li2pD3/Q5zqaKyPFL4MjMktiHeu7u5HLiewfDfS1WVzOsTO/YN5lskgmRre
         J6o9IGW4SLY4gPsd2GsIQyBvAD1KPFXU0daojZ0A6xw5tcE+MjLXzvYtCsk6/kZvfvtg
         58XT6OmEea2my54HROOdmiJ29/X2E5ymjxSYQC5uCiUdv3YXQUuBPO1RRNAgUr04yjOA
         isAkYynM6f6e+9uVljAIcP/wjB4TLkNDEjyK6gXG5Q6eK09qUmPatujyafJNzvIIOqhQ
         xNftSRtBS47Af2URlAcdhyvvg06layMcrdGYVLt9lOsA2CqYxegVM7CFIIsIiLvT+qES
         aoGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757497; x=1798362297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=ZTH+gqlXw9epPtkqq64N0wXS3db5OkDEqUprzDekEDuBU+NrDFV+J24UGi2VPoAd7F
         zNPio1Jutv+pE6XDa39xFtf0A1kMHtSCX6gC87/S2ZSU8e0nBGxgV373Y0xxLV5qvaGI
         zKHS5u4AZ/0PUFqTJmK4vNrY+x2Q39nfqdIH1PUXLzZqByv07pzIa5SOlCmoC0zHsWM2
         2b/l20IaJrLoS71RUJ6A//GXAlIOa5QtKR2lTcgdtCZB5qQR0vlTB2TfV+HTHatZ5x0V
         p8euw0Ei8aIj+1oU7Mc6QDGh2Rx8OBBafBXu4a5j6w6s2l/w7+HFTxJkJ8hq1tBmBrTP
         GZQw==
X-Forwarded-Encrypted: i=1; AL+hErEvnF4v3zqwqai1Y1kGn689i7q9zjN0wMccwNqyCUJo8YKooVQz2t8FjHHcr0DecJWGCuYHSygdVGrEvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcDLf6xcvEN80Rf9rnmJEevafRZoL79WqDMu7WknfJKXR+Owmu
	PZPF+W56+mwLGqCjz96Gn+sjda2AxmvIQ5eNlaO8aSYZUe6AgQfl2ushHF3WaIGmtf6X5s71c5R
	LDXv0aEnFtGqK3TIpaaHL1RAY2HAR5wE=
X-Gm-Gg: AZFdTZfFMV6MaejDkXTpkw7MeSWPxlVig3VBDGQ+nuOAZgcwLf+iCSMG2opXAQOBpYa
	WbztBKp+ZX1eIItY//QUbAWUkaWhf0PuxYHPFrvafyfG1/LkZmHqJONxo5pQnsdT1IUrzMy1ugb
	hUeZHqPwQp7Ifx45XdoUJuk5GWIxaqgFYH1E8Pvw88hdP7HQOthTL2pO+9QhuvGwURFMOHLgsf0
	jrsPSpvenDEMLSorsMHNKz9D85DPB3MotpWPveZHdeYvywtmPFdHovqoKpyZrFNaNa1UCuTp1SL
	bxEG/3cAEZIZDUEw8ObOvEk3lEWwDf+gPGJW59pGoFsbX1GGTgA+5xnyrumvEUmNiiV29fVSl3L
	GuvZWcUldG/qsSZueBqvqleXKBposiJ42+Kw5Sj+0ZKnXGvy5QEjnWe7c
X-Received: by 2002:a05:690e:1181:b0:681:e3ba:e9e2 with SMTP id
 956f58d0204a3-681e3baebf0mr792405d50.51.1797757497308; Sun, 20 Dec 2026
 01:04:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 01:04:56 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dongdong Cao <dongdongcao84@gmail.com>
Date: Sun, 20 Dec 2026 01:04:56 -0800
X-Gm-Features: Aa3M54pULeUvFjrAKKmAwU0t9rhXxNxKM0Fpf-ko_eJlQOKchdJnR5RRiD5qd9Q
Message-ID: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
Subject: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps declaration
To: mripard@kernel.org, paulk@sys-base.io
Cc: mchehab@kernel.org, gregkh@linuxfoundation.org, wens@kernel.org, 
	jernej.skrabec@gmail.com, samuel@sholland.org, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

From: minyu_c <dongdongcao84@gmail.com>

cedrus_write_frame_list() already initializes sps from run->h264.sps.
Reuse that pointer when computing the motion vector buffer size instead
of declaring another sps with the same initializer in the inner block.

This removes the Sparse -Wshadow warning. Rebuilding drivers/staging/
with C=1 CF=-Wshadow on x86-64 confirmed the warning was gone.

OpenAI Codex helped identify the warning, remove the redundant declaration,
run the build checks and draft this commit message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index fc54d99..e3d5b27 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -140,7 +140,6 @@ static int cedrus_write_frame_list(struct cedrus_ctx *ctx,
 	output_buf->codec.h264.position = position;

 	if (!output_buf->codec.h264.mv_col_buf_size) {
-		const struct v4l2_ctrl_h264_sps *sps = run->h264.sps;
 		unsigned int field_size;

 		field_size = DIV_ROUND_UP(ctx->src_fmt.width, 16) *
-- 
2.53.0
