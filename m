Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845771;
	b=SlFL/sunu2P0Zf5iJJmHFrOGMTOBbG8jeam34W3ht9kgJ2CLhahKQWOrsvMLYxPIqaD4
	 rV/WGbBCKY62TDa8foNkWMTbxra3lRJPyTryJwKm6rrBKXpXLLz6+t7yKtUqnJDfEKunK
	 Xz/I8QHJ8dsp6lY+8r7lasFMy6Bc1JzXRjmM8i2soBzlY3sIhYpd0CTqTRjaOXFUSZlee
	 liL7cMr6LlSMmPw6hZBd4LTnEXz28WxqB9wExVpAYLd3pVoyycpgEa//BlM9R4qHO0F40
	 uhW/2HsdegjqrPTPPViKJJhoxlRCeZ7rPO+m+2kfmX1QNb22nh5stAxiBtNnG81pNzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
	b=3ds+HEMcQnEpbMlfmgETZMQ3oAvM5Mhv5zoJniDjNOTbhek8EkVTJLIrHmgp+kyWlCCu
	 OccS/K6jEBZ822M1MjcmFyOZ8HsNpwz9lG0rffTP3j4qVmeRjpVwm2eRd1MqEflWQl/N4
	 osY+/orT5PLkZayPGgWXHBB50ukQZLjfIhenwTQbTTLyg7bcBGqyal6/m/CEQ6oOCtsQO
	 raXV3HB9aSOFldUkaL+rhioNzUi8VixXTvpuv0T5YGlaIgnIy6wXEV+9z4pBFGLnneQs0
	 DoRtKNmY/KJqBrzYBlUs4p3vbMp+VeaVeTtLJ/gLbySD/UuUMqfaXdd/+VZCqEmchTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUnGz9LO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A61606A336
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 09:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A61606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUnGz9LO
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso350094285a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845769; cv=none;
        d=google.com; s=arc-20260327;
        b=kH2dR4BSz8V72zFXtkdZnRxrZeVD4R/31vxAwTeHUy1lRMg0+blSnljLEHUGnUCPcJ
         A6i0tSVvW63DQzvFuJs5WjYHeVY4kxI5OIzS3IxWQgaHPzltjFvcOxqfxSfA8bgi+CMN
         bUXHd3N1InT67R1eVGwJzxxhxPQ6gmV19XJaiQBXnncG3a+YwtsSJpYXVHKdlz31kX77
         g/eFWFGJoBy7tVgXuI0jo1hze64jK8itqDFwkLoHt8x2rUHkQIc3TD6cw4xpu31Eqskw
         CtWDk14DqHnMGWcvay2Ekoutx7U/oMeUZQmZA6dn4Bi5sVSyAR0e7eodBb+9mJJlL12H
         ZyYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        fh=YC7CRXVbEYha52GCQxv8vlwUQ4jPAfZWzlSHrEWKlKg=;
        b=ji+xshs1PlhRp6vrCtFZGchyYNutbEQ/n/CJMZiUF3nHSKUDp9DjoHlmgfzqLY0QQM
         oUypVb5jmfx/VGtdAqdP35Zp9eBTe2cIym8fhhwBVKaWcN4yG/UUSHQGNY1Y/EVrCJo0
         kb78gC+wtM583RSeyFRHnFNNgUY6TDTy+E3Uz9REuKfh0exjU3lA4A7gpLWsAyb7guA7
         jdsdPKJxk5sL+0a1pgEyNb7Jc1k50zX5QPET3wpn4ma+zu7sUBWc+uGTYhhfZclonb95
         kZTRCJFiSdvQydt/rCotE8mgA0Cku/jAGfBEeDOLezZ8ciNRQJJE/M7uu17Fz6lSX1r+
         fiCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845769; x=1798450569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        b=FUnGz9LOJ2wRi1j8pIIb8JjQYpgxPmhwKr89QKWZ8sM93eZDnaQ/ZEulV5aGZv/ugc
         YB3v1jr6LNGSayDq055AvZrdlvx3s6eAjapkxNLgkfmsGad2U4q5aQY/w8YVAiWEbxaP
         FEimeUXUNFte8Aswr47VO/szioGtDbjofKr3kvWE/oTyjeNPf5n+18BRk/O3w468BCIe
         hOBvDqoHURPsne0RWjK27Rn6vKroW72rpSLgx+GR9hjBI35okRoLX/afYuCLDBwefVx3
         D14FMef2/zD9jxh038tIjDtnl+QJ6ULTAOKZEdUZABCeJLsvK8+q1PSo9mFp70WmXNLn
         tq5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845769; x=1798450569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        b=buOhEVc0MPxiO/f5Do58gL8GKJkEod+72LaJDZJ+Ou9yJRx2IuuNvg+OUbhnE7Slz0
         oB6ZZYSIjyrEnnjXlc05fBVGUolC6UNIpDv//9RYZiQrfbQCYFoaL1P/mbo1ro0otOQV
         soKGkt9J14yu4obrVfqxJuuzPJwQYwovZrPpqOuo1Z4TgwjVkdiYGl5RsLV/pUUOQuGA
         t9kCUqqftfkKv3MMo1gyFotj0wAaNvSMzGzAOEWwQQ0wGDab9lgeVK92gyNI8SXyiH9w
         V91PJNW5unziliBZQ7KNzGWHJWyIFMMjiXfUwTourQgFSuAUcYHUIDCYMl+xqmJLE5rq
         HM0g==
X-Forwarded-Encrypted: i=1; AL+hErEkDM9cupsj/7g3FCo1DZNYu+b7xxfA94li79U8nJ38lhe0wNQQf52BBqRoBLsR/X5UArLU+HM71mJ3Zg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEDTzb9umfLxE9JrH04FbE/pZ4x0bWh68MwjkJEgVsvP1PhG0N
	TOQHhgxICga7rJ6X9GDMLkGG7IQ2K76fYW6M0Tb/rJst1ywe5cjh08T3YF2UpPb/Y0UR9DTPZEd
	4jUcfoDmHxkcRm+2AAH6m4Jn56q1+oRQ=
X-Gm-Gg: AZFdTZcPoAO7cJl633PAvzqOazUIJKw6Kw0Jbzv8Y1/q3xo50Psm41La7wrl9sRhAT0
	MQW5zJoI85IVEjlm4ZGQiULOeTXdajgiMtYL5Jo53DkjDseUy+IbKLtkRIvrWwQHvwLyomfOI1s
	fYGK5Dnqx4+DjZyDIa9sJPW++oteGc72U7KUsfiW02TeidOVGENPDRTEw59jRgI50edAVDHE9Tk
	8g06WUHr+SgtArRhxUJ5e1ZrDYHQcmfhisUsqKA5lyjQ9cPJVdGRag+4M5AshanAtGfizmPVVWm
	OJH6TsTzbpVh9tGhW/1P/wI+T/46jR0f8mqQjOx1gnrChuVeKvvM6iLcCpjKHpTeTlRt2P0r2MP
	39wavo2eOBdYeXjvqITVjvt/vR4PE2y82timQm9HoHaFxa24d4qHoSqo2FY0fJxyplMZ3YBHtI3
	sWPAJp3YY0cWuW
X-Received: by 2002:a05:620a:390a:b0:94e:22b9:10d8 with SMTP id
 af79cd13be357-951dfbf0296mr1223151885a.38.1797845769531; Mon, 21 Dec 2026
 01:36:09 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh> <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
In-Reply-To: <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 10:35:57 +0100
X-Gm-Features: Aa3M54qHp9CRTS1OQF01dSUm15rm9k_9mdjv6fN_02rLOhMXNAJIZQr7GjUOyzI
Message-ID: <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Sorry, I checked sh_css_frac.h again after replying:
there is a signed counterpart sDIGIT_FITTING() right above it, so the
"u_" prefix actually distinguishes the unsigned version.

For better readability, I'd actually prefer to rename them to
unsigned_digit_fitting() and signed_digit_fitting() (or just keep
u_digit_fitting() if you prefer a shorter name)
.
What do you think?

On Mon, 21 Dec 2026 at 10:14, Jessica H. <thedirtypanda001@gmail.com> wrote:
>
> On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > Why is "u_" still needed?
>
> Good point! I'll rename it to digit_fitting() in v2. Thanks!
