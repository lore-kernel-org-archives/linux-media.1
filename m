Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691446;
	b=BsirK2eZRAcK62DdWs54O7m4lgytPPFI6ljgfQ9o2uGbM8DRBDF/dTlRcPOsvTgkSw1L
	 3x/plXUraHagBGdJ2SB5oUgA7xPhOF0MkECWBCr7SJLZNESeTTrXoZ3bAbIv2YuINI3iO
	 h40d9GjHuhDKJndqdu84+r+BNrUDJ/jU+0FLoXCEheeT7/2Y2XMvdnlwU2PWrvdO+GvHL
	 V/RKAuIVoptx7xXX9FzGelC/Hv7pQjon7tdhFzi9gjXmf25d2LJ58mvTxj7qGDCPFfBY+
	 R/qd1z/IE3/Z1+ggB8ZRdEdMrNaLVL8kwz5SDFfRdngdYoQD8+7U5aT07vuoAqQFNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lB1zVMgz6nOsOZgV1Ot1GRU4L7LnyxAikb1HvZpuG+Q=;
	b=xEUeS46JwYMI1CUpkhDfXXYDg6IfjD0FNavLrBaBTdf2LQGZOiTYcvsTakOTDMDDttle
	 5MX8LWtLhYAh/EckYBqCoULJ0UnU/ULTLoOdQ+q0UN1m2E1oxjzLv4aSwx5mYa8o7vtOi
	 Fl9XSxsqwDBc+ocvx1XyAOdXluY5DPnNDp5tcFDme+p5mmLmTyiGtYERueqm9VLBVE4A9
	 SfKluGqoxiui6NY3VkUnwtBKqvwyw188ff8p8sYUkg36dO8+4REebNdlQrQ0nw/aJj06B
	 6uAfgNaJOVj3lznS5sC5O3C3k1cKtlrQ+NnauUK1N4touDKIk8zeO8PxIRj/fWifpgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1iYXBUo;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BAE606A334
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 14:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BAE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1iYXBUo
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1089561f8f.3
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 06:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691444; x=1798296244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lB1zVMgz6nOsOZgV1Ot1GRU4L7LnyxAikb1HvZpuG+Q=;
        b=T1iYXBUolnNoxXATtv22CDbwTEoI3mKLBBgdAFIq6b8nXx7epOHpQQxPwXrkutZ/41
         435gfUDt1aDNNXazMma3rX/65l1Ahpz4u9iqjMlpqw2bGlem3r2c3X1CfETgM/THetzr
         8WqQW2Y/Ux8aIt2XSXpX6Hejy25bfTPWQk0lwmUpRzQhysbkxiXzXUG4P+9Yw8nK42hP
         jG3m+S77ieVpnFcVHf5ajFhPh2A+DYdsZbnntCqCTR+jVTshy9H7EcJWSMz65/5OR1uN
         wLMsCuvdB7/kgAZ/WFK6QBqHFbpxpvL2qhc8n/LycVpZkFoxTa5ouPGQgvP1RlfrnxIa
         4l2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691444; x=1798296244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lB1zVMgz6nOsOZgV1Ot1GRU4L7LnyxAikb1HvZpuG+Q=;
        b=Q2vjmoB8uQR1rt0ZJU1jAU4SVI/KvwGEOP/EZShUNwaDJKx1neIzlzATFp/kQLAaFx
         o7oKYb98LD8rwjsuN548KpUu3ZR/zgBRADf+B9gbwb9JDibcX9k75KEP18EwlcLWHd7F
         7drmHOEbSWsns/AtIXefSl1+1VB9iX/r7t0Kk0AFrhvIDCRbjhgSbYc0lEKLfBF+5k1M
         98VxSi7umQv8ETtI2U9fNh3TUEXC9BzZVhSAWhakT4y36Yo8UXJLt3DSvunJARbcHSXa
         LHr3TyFSI+Um2SyJ43a5rd0IQLN3NVLmjRePmW3tAdTQDO3X7ozQxDTOppku9lBc0RlC
         doZA==
X-Forwarded-Encrypted: i=1; AL+hErG21MlZ+GMOCwTkLlK7ETKQeiXkrhWE1WgQtfpo1otYfVUXfaNTOXMjJf+rpthg/vTu/fgDaLW9zQRkBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwHkxPY6RxHYQRJWuoB2IZfbOnibsnGjUNwjsdRKGLDby6GVPy
	9wgBO4Fe/seJ6dmyfKU+7f/V5DAhDupz7PiL8TW0ZhNie02X7jymMPhG
X-Gm-Gg: AZFdTZdsrfeMP8RwMyRl6QhOkx+v00aavnV24zLAQ54aar5tLsOupDUrMasKcBB8S+u
	DMx2J5+ZbGifeCMUle0CjNox6pebF4WdD1pWyYAIsSyS2Vc81uDpLN81FgeVNUi1K2gNgMvbu7/
	YmRednF2GhNCMr5C3O8WzYya8j0IuVjVk/0VsOWGURuLzzdXKUzlWS4skWSkpvotby8GETrZfC6
	NCFxxDOLm1ubs6jeZhaiqbco3TdPHaQVnmxZ6I9uGntjO6NcxackuSmJ8OGfw4S3okrzgxIi2un
	jz+LQap3qNxltx+ms4GPSA9tyIbBS8Osk0bV9XSWdQZCPJD+MxBLn8Cy8odS4N3p3OYBr6RuMHo
	GhTjhuz1JDcdkHtnxiUwKt33LIVkW0OeZkTR0BaY+P19rXH5VxeI69M4HpZmYbP2srAOzC8eyLi
	EEKBydwUZA4EZ8gklEfqW0BaidQrvZq0JRtx3H0hJAdTjUD0agKX+0HprMTa3ONBEr16AGT4ZVf
	SDkAGIeR0rIg6u6rAcXoNvgvUiFIBEhbux0WLnbRV0N2R9dkYfK3s9Qtn5wcHGGZCtnYTDVGFnM
	GD3kFjtRJm8tigR3ec5RKGatom7+oLUsP4gSboQK3QOr/d8eeSqi6G49KSqb452oYTWsAy1aitO
	irkXEuhzggCJgCIETJ3dbt8plnoQVGdYbfUu3mXA4CrtUb+9Jp55R6uQCVG0XblgWs4AGHNPXgJ
	VLgHgKfFUuNq4VG4QtW1vIVCwXVJ8jg9jM/w==
X-Received: by 2002:a05:600c:4e15:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdb257c95dmr31482915e9.35.1797691443876;
        Sat, 19 Dec 2026 06:44:03 -0800 (PST)
Received: from PC-Marco.lan ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm43731715e9.12.2026.12.19.06.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:44:03 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] media: i2c: ov5693: Keep the Bayer order when flipping at full resolution
Date: Sat, 19 Dec 2026 15:44:00 +0100
Message-ID: <20261219144400.71270-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f9140df7-0fba-4461-81da-205a79fa5aa7@oss.qualcomm.com>
References: <f9140df7-0fba-4461-81da-205a79fa5aa7@oss.qualcomm.com>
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

Hi Hans,

On Mon, 7 Dec 2026 at 21:02, Hans de Goede wrote:
> The proper fix is to x-shift by 1 for h-flipping and
> y-shift by one for y-flipping.

I checked this on the Surface Pro 5, as the green-diagonal test I used
before can't tell BGGR from RGGB. The front camera faced a screen
filled with pure red, then pure blue. I captured raw 2592x1944 frames
at the four flip settings and compared the means of the four 2x2
sub-planes. The plane for the colour on screen was 6-8 times brighter
than the opposite one.

                    unpatched              with the series
  flip (h/v)     red at  blue at         red at  blue at
  0/0            (1,1)   (0,0)  BGGR     (1,1)   (0,0)  BGGR
  0/1            (1,0)   (0,1)  GBRG     (1,1)   (0,0)  BGGR
  1/0            (1,0)   (0,1)  GBRG     (1,1)   (0,0)  BGGR
  1/1            (1,1)   (0,0)  BGGR     (1,1)   (0,0)  BGGR

(row, column), with the flip state read back from 0x3820/0x3821
during each stream.

So on the ov5693 the vertical flip keeps the row phase: red stays on
the second row, and only the column phase moves, the same as with the
horizontal flip. That is why both flips together give BGGR again, and
why the one-column shift is enough. I'll add this to the commit message
in v4, as the current one claims BGGR from a test that couldn't tell it
from RGGB.

The test was scripted with an AI coding assistant, which also drafted
this reply; I ran it on my Surface Pro 5 and checked the results.

Regards,
Marco
