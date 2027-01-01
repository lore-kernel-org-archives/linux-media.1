Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762810;
	b=QWP+ZyCssPvs18Nxe+igR+DisnnS6xcxOm+0cfTEhr2PhH0XdQEEs1dWOxKTBQtT2O6B
	 EyIu52yCkIz6q4dKvYhoVCRXGP2Nfi99klv3oqxYcitUs+QWFfhhglFhuaq5dkHyAV4rN
	 Op/4e92kSdpMG88DEW0qJeCJzf/dOCWiqsRtwh0idOzyAXUpCIVmOTMXEnIYmjLm/r05m
	 35RkN2EHpO1xNOEmH7KjXXQUBfjaKasSlvNHVSNi9EUZc6+uwJjPhHnV99NN7rilJFamM
	 bEEeZrI1xUP/dRr7JIyhRllRw5Xqpo74bFVONZ/pDqiYjuOcrM1M/EQLt5ynSs6GE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
	b=SrkbWMuXjLkdmMZ0+5Gcpt3jsc3eKp2/QwDUMytsPKH9okk1b9soFpwhnp5ySa5EcZdL
	 5qOoxml//HIJwKPzzmHucvbhHwIsOHurpM2l9BagMWZdsJ3g8FG8phgQTdq9C+6BdbW5Q
	 ewFxTHYgnsfIXxCkkHeGFwYSssP0PGszoySRchwSBYUxJa3kEU4fZysq3c49Ei/r6HdPI
	 w9VJnQSIgC8r0OzQU4lMiOzDjqT++Q+R5ZWQg3CQkf3X/fY9Pz8Yp3XdK/D6d/YqZ1o9r
	 tV8GfhHtUX+tFjY8dpzXb9aEK34WIekYVncOfa7eBPAve6XytUn7hmd9JO2Aw+SurWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZsoaVs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240E8606A69D
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240E8606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZsoaVs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso59541345e9.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762808; x=1799367608; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=UsZsoaVsdMIbIwEA6Kcp71MMRnSwalVLnK1HqPIb/NUuL0jdV9V8ruAZpTJgqqp8Lg
         k3aSUcv4WeEEeQF1eS/HlFxhVDNRcyZs5BFNgh73fmroU5s0MRG9ciVqRi61Isu4OJmF
         u7Dz8frKFLBEQjMNg7rjNHtDK73OuIgHlmG2xLu8+/oexjHDETgLnOFe1M8nDjJ+fAeY
         9Z9CxPf00vmNj+I4KJ3e1UPf3qBM7JXKpczs/Wmk1Sm+eIBuOSQwVIkalPzOJqt4vcEI
         1tKen71ypADoAApxdgobYFO+wTXo0YYVMFEuxLspUw2BHEU8qR8MPrNgz15x71nJvCtN
         tpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762808; x=1799367608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=sK+aBVthGK8VLhbeMp6UqZgXenDW/BI2qW+Agd02P6teLG4oN76X/0RAjvtJvkUOmA
         t2sQGc2c8nsrC4B56XNTdKC4/qKHZZ6FHaVU2ABlzwDtHmunoR+W4iDRef2NBAZ/eUqs
         LXm8LMWaOiJV++r7gyWiXPooR67qGOMFDXBkSpoZ6ECcfQ0DmeyxSUkQJRsNffc8Jf67
         buk+kEBwH13alOBvcFPHli2tg87ydkRCkpVC3TEUWya6ERMIS34dr6W2begg8ZQExiI6
         9peg/TeVgcKfuBNhAlZjFCdIIFqZojSlJ6B8YCKaDvCW+T1Iv4ma9oL7B4kWwRxbGQf9
         +Scg==
X-Forwarded-Encrypted: i=1; AL+hErHVP47dnNWWAaffDl0cpIiTEm+Jq02yoigwSUPZWuCMMLxvQ0YD9i5BRqsAN85LJ3vf6cAAD7gUtAF+eA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8LhzA193x26ftIIG3WoW23d06LY+KhXKPDYpyJiRnfM80jLWG
	OqgWwQsgCIpUJrqOGRBaOBsq0CGC6HRuV77MuzEQU1HaTME76G4p9o/4
X-Gm-Gg: AZFdTZdI7F+/GESSXYWa969J/vZEwGbFYGh0N5IReV5tKmVIILBzjymeEVqfxmAXSSM
	XQYEh3BrVZpzq6H7N9o2QcspeJUPjKf/42iPqHlH1HCQde0LIwG5cE77e/YBsSbDmG0GmlYj3Et
	zenRzBi3QvsppEDsdlJ5kyp8v9gdCtfS90Q5oqD0UhkBcqKGX1tW9hjgVWdaCMb4L0mBW4keb4W
	Br4NAj1JmnoBQfGp7eRsAq2O7B6abzdk/6ZghC0fRm7gbEq0HaXQas1HET8egxpmetWSfVwN5Be
	BRHtFNCVysg3iMPj2Q3IbqzdH1aOeWA2H3zlRqBbD+mDdJIrlR+SiNLJMl2TkFQpNlutGWmcRVl
	frQoY/Uxxl39O/8YkcE22RnF/ryAoyJVVjEstcdBXjU9DB0L4sE0adQbXO2dwlzI6DrORrMwyxV
	OxTYhEBCoFdWxmpc0okmoi2QJGkHyq97/Fx5kMJJy9WnLO+fnheISWFPLc62Q8ixp0azwtT5IUb
	7dCoMPfvuFDsT+Gk1rUbHTL1mIplnPHvJTnemt8Vd66gJDDrp5AE8QVVK7hxdwFr3wIzEXA2iBr
	yDbhX3HGxie+YKGJGD2JT98JFXmFk504AgoKeH6Pf3NIxwv3tMg84ZTShw==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr461579555e9.30.1798762808438;
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:00 +0300
Subject: [PATCH 3/4] media: verisilicon: Reject HEVC pictures larger than
 the decoded format
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-3-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1691;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=NP0XMiqOY4Qlop9mIfPGk3IhahYeo38bvQh+KZAV4+A=;
 b=54BpMJlqW1PF+oPEBG+oYJMogO1+ZqaZMGSonBy3auAbbXxnRIqjA3zBgSl9BQIsPPnW0FFfw
 zkxZWAqUFU2BnmWVZGs5s331/StdGkQC0v0iWVpBqA+3cZeX9fYpnbU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

hantro_hevc_validate_sps() only checks the SPS picture size when the
CAPTURE format is NV12_4L4. For the other formats, NV15_4L4 and the
post-processed NV12 and P010, the picture size is not checked at all,
while the decoder writes the picture and its motion vectors at offsets
computed from the decoded (reference) format. When the post-processor
is used, that buffer is the post-processor's auxiliary buffer, which is
also sized from the decoded format.

Reject an SPS whose picture is wider or taller than the decoded format,
whatever the CAPTURE format is. For NV12_4L4 the existing checks already
imply this.

Fixes: 0d2517b3765a ("media: hantro: Support NV12 on the G2 core")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_hevc.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index 83aece426d..a3d161ae93 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -147,6 +147,15 @@ static int hantro_hevc_validate_sps(struct hantro_ctx *ctx, const struct v4l2_ct
 			return -EINVAL;
 	}
 
+	/*
+	 * The decoder writes the picture into a buffer laid out for the
+	 * decoded format, also when the post-processor is used, so the
+	 * picture has to fit in that format.
+	 */
+	if (sps->pic_width_in_luma_samples > ctx->ref_fmt.width ||
+	    sps->pic_height_in_luma_samples > ctx->ref_fmt.height)
+		return -EINVAL;
+
 	return 0;
 }
 

-- 
2.98.0

