Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848651;
	b=BfQbSXpbnfcXje6GoBEsgc1rKOcIsNRW39fcJ6nw8VDJvmClXvYQ4ylrFY9R6jrqvdNV
	 TKUFYKVYHyYn2zV8LPYGD1UcOym7l5m11BH//UkH0yBlsLIN8b7CMoxetqRwjMup1whU+
	 zL9Cy8qYQW1XQpnI24CmHBVsD54b+A3Y9WOluGPrWYQcPSxfSeMWDMdVZEHMuzTpbBCov
	 D8cxfbabEcJHwW72yCW45vGKm9Qnzk5kpVeApzlLYPVQHHTs3Hi346500MZrh0KD+X9Dn
	 nMlxAkmMT0Krp1fXZiwnJT8B6naLZYITK7ic83L7laJxWQnO5fkc7KZk27Tw+Mw/mwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
	b=eFEcflrxB9+XPb+U2eIw/c6p6tnf2yIIew+P1KLBaF8J2emXYyhdbaSmBWH4aVQceTGl
	 ZxRqYnWX7a2spGuIwYDqZjSej1/8wOHsfnL25M0+e1EZvzkicGEls73VzvokT25M67cDM
	 o1OmK/gmDz5E2FC+H+9UF/QDCMhy/nKO0IgBC2zptB5hRFCG9cUCswbDsPSngjDNnH9oo
	 snGKr6LAiE4uweHe8SdnOdE/DJ3CcXtIaXRf2pYqSbGppA9ZcHyF90pEkLlJGN3aGlqeg
	 zssLwPHv4Bmn8ypxGkFxqwC929R4QRIxMSP136Auq60xvQDS0xggIn5qEAtoPUV9kjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbwS5Hof;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DDB606A334
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DDB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbwS5Hof
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680a8ef2164so4095948d50.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848650; cv=none;
        d=google.com; s=arc-20260327;
        b=HEGzWWAaqK+tWYhXoN8rsHzcQ6zpOHku5HXTBGdDbDGhwoe6hzvlh6Bj6jC85mxBOh
         2Qu7Ff0ZrIzgRK44PCCMV1QJBL6RmgbKItnvNmcIBqGYRUWyN6d+jfN9f15NA0OzoiYC
         uNsM1EbPza+7MKIB4odf2qFiGSI60+h232jnr7poGmxPoB3QGr0KOKCIT5WGSOi+fHbJ
         kioyLdPz63qZVzEw8pGs5HLd8m7YCpoSf/RZ1Ru1CNCk7NdwceOmjSF/ZCT/Pnkb9CYj
         UK83ypDNYNSUB31IdWAME2sAelCYBumFhqDdHHcbD4LHiWW6NczIbE8H+VHY4q2WW3ao
         mhNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        fh=oxbnTkUrQfyWD5+fw9tV0shW0Xz3PNn/dCb8e8t1SGc=;
        b=B57PzAUEk2JT0bNvlOlB1lANBcx/L1JEYJ7+FdUpM09UIv9YtuFUqam39+ZgQ916VL
         CpgE/W3IszgdmZqutQ1/4HgfrjFlqaKK4X7+CbPBOF0OvApES5hh91qJy7BrXyXdgmyh
         O9eJWR1W/A87l8DzWRh7sQ/sTgPpL9DOf+AopMOO7sEC8AwC5jEbGxZ3qz6H6Cdql404
         9zk6KNhO3A8zAe/Oi/MACMI4M8w7S2/TpaNeVY50iLx/pGfcMZlrP8NZx0gOQprcQ4zN
         7rp+brP3q4UFVpQP4beZ0juR5bsi4qzIO/LrqLSua2ncZ8axXmlHL9rIu2yT5gc5wwUO
         XXrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848650; x=1798453450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        b=IbwS5HofRl8piob9Zg6HoEDcg9tGiS9jTue0zenv96t0JdZfkuBiSTjUEJZbaZDeuz
         aZxvrYnkJfB3Av4m0GU5LsLOUxJPElTy2/Nm5Be50Pq02REb1y9sT31Qm/KdBSD6aQd6
         VNyyv4A040nGdu2XtO9jLHg/L/S5jEMdfH7Ne10ZqfgeGPACwPIuGZw7Q9m+qb4eCkCr
         spOLncHLMxl2Bq49Pe2v98CcnMeeuxp5tYAbmJGYgBoMV40MFAMbhl2sFePRdxkS2zFH
         nr2q5Q+zhCjtl6y9KMnwkHY+Tz2DlJU925QEqgz1ZiF0+Q5f9bQgQ1p4SrgyODu5b1sy
         56iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848650; x=1798453450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        b=NUPSsJAFwDWfCWjA8HTcxS/4fKqLbR3LkkMn93fNgG0ysr4SFztjCyu2D4mDXl7X6L
         +guwlYKAVoGezCwIiz2SqxqC5+UKSs/rqlX5HZQ2GNf18/jZTPZtyRC4z/g6R/fR4V41
         1p9FpPCPassHlrgT1Qvoy5apGVXDrFOB7Mk9oVJWsuiadUVVkij54ZM7K84s5U0+JRGi
         +l7ARC64/GOCKwlqJMZ13+FrmQiIWffEO8WQqOOddA9oi8NQAeQV35pQTuNDNaOaN5RC
         JtumLLnXYYQ1Ryqpn6x92KvgKYCAKDVUU2HZKd2bWYrzKJcZ7MrHnAH2DJLhkCt/Hut7
         iLCg==
X-Forwarded-Encrypted: i=1; AL+hErHUi/c0A2KExcjD9FQ63RVKnVFin1w48IMlDXmYGXKhu2QUs4SFSx4cbJSVcC6U8fYje3Xu861AKWGDww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIpZ8bzFGvKDx9Y0Kt7T8O5tjtA5qt7Tr0gOLxh0kCv/5KyEmy
	jTIMpDSK//Gcu6wWQsHzKjRC9eeZ2YmB/Ic76R8SGmzAiW9Q3iqqt7KEzpUoaLy2Waqv0gdZ9NS
	MhJ1nKxbKJMmiTXlWCC44uLG1l2Un1V4=
X-Gm-Gg: AZFdTZftOwujVcz3/w2ng123DIMIWq4+n+wQm7dhjoWLg0G8/q8s2z+6gZdkaP9aqbr
	rxPjwhal20OPjHTxqtkgh9C3ZXHj5zJS+lvHn8kNUZZcBqz0X9MY7oTv0vGPdPfodKgG3Kqdokk
	bV7FbtdkLqIYO/sa2tqF+WkugMBjEfkr/cdv+rlygFiFUFZ4/5Eb+hfsbTuSs+BV7XQkQMGvTXL
	xC5Ri0jsAbfmysBaKLcOFG6zZartB2kWZmofudpzbYtdJgOLZING/PwbgvQ5/Q3JcGU+iTgMumK
	uXt59yrVeoGNUt771YltNuaRTRR7yG0KumwLwOTvs9Geh4NkTyWFJ1l8an2Fbll1tUmc7Cx/awv
	vr8IL4USKWE6914uX2sXyUy7E1+7N7MIyHFfkOSosOcoUhxM4800wOJF3tfTGVYPcYYj5b8J0AD
	Xx8iMMXNfonofU7q0BIq+AEs2FCboN31EVIKkB5SWaMPJE2rXYCTpb/G9iUrbGdyXki5sXntjCq
	8oLfAnDf5eVFJiK00SPoNatYVe2vkBQfaSri3x46Pyi4rTyO2dd10vJ3vSJejhjNkBDU8Y/OwUw
	IIQQ/g8=
X-Received: by 2002:a05:690e:1090:10b0:680:c3a1:37c4 with SMTP id
 956f58d0204a3-681da787c20mr1549498d50.30.1797848650452; Mon, 21 Dec 2026
 02:24:10 -0800 (PST)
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
 <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
In-Reply-To: <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:23:34 +0200
X-Gm-Features: Aa3M54oOjP_-E9o7mFaR5rt7VhfN9shTKALvzd78v5uiRHm5ja5p1-kiH5jMaYs
Message-ID: <CAHp75VduJDpiC=Z91gJGpypoE0dpCwxOg2h+3a-1Sm--7PLyZA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: "Jessica H." <thedirtypanda001@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:36=E2=80=AFAM Jessica H. <thedirtypanda001@gmail=
.com> wrote:
>
> Sorry, I checked sh_css_frac.h again after replying:
> there is a signed counterpart sDIGIT_FITTING() right above it, so the
> "u_" prefix actually distinguishes the unsigned version.
>
> For better readability, I'd actually prefer to rename them to
> unsigned_digit_fitting() and signed_digit_fitting() (or just keep
> u_digit_fitting() if you prefer a shorter name)
> .
> What do you think?

I think that even if you go for this, do it consistently. There are
other macros named in this style nearby. But note, this is not what
the driver really needs right now. See what others sent recently (last
half a year) against this driver and what was accepted or at least
reviewed and hence confirmed the wish to have that contribution in the
tree. This one is quite a low priority, I wouldn't spend my time on it
at all.

> On Mon, 21 Dec 2026 at 10:14, Jessica H. <thedirtypanda001@gmail.com> wro=
te:
> > On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > Why is "u_" still needed?
> >
> > Good point! I'll rename it to digit_fitting() in v2. Thanks!



--=20
With Best Regards,
Andy Shevchenko
