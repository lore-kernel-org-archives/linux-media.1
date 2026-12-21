Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847595;
	b=sQCiBa8frpnTp5aCIyhE0GRypDIJtm20c+s9OYjlc1ExVwGGnj2wZmWJowjv0pVe8Wx9
	 x8JHokB9QiEKrXElCZoktxLmuLkGy34Qy75MAnUW6LmXigzSA2ai97C9zsDX1k0xGvHnF
	 DaMHDGayqUoJPnFAm36CsKORTRmKVRIpke3bCRiBw7kaGdSCrpL86v6Eaw5pQl4UxVyzl
	 M4Yp+xuRZxYDZMypxKbJN6IVnFSFEx+YY0Gn+kjJkWLXMxwO5B6Ka4pQqrfXUPp+cU2Lu
	 qYRpuGZhslq2psch2aH39Yveu/dKL8j5k1EmdJynj/DWVMI0/Ll7s+2DszDi1zpcf6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
	b=VPb2bSLtyGZUf5aRMzDh4KBuZsdzHWkU+jnsPCSqQZ3sLiHJVs8vmOxRCKklewXhxXHC
	 ZeWd5D38yitEITg8iTJLLDOdemGBZj1KbM/f5qwEVSPdMSzOZOoolrfuB0PerubklBZ7W
	 wWwRnUHO93/hpqoAQDRGvPKXjdsY2ckDCNnXbkF/mJv1Zl/Urnb+c/VJfLVvLEmlTgZPO
	 kXYMia5oFKYh+qVvHzwTcdXG1fMXEAFbjVCxcl48iSaDXCLbYRjR1zBPvAiZ4xnv8jRIM
	 69Fhe1WQI4hcqcG3kMg4djV6ZXMcPci7XIrHgPlUHryY09DY9+Q7qLA3HZG63tdoHcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5PzAcIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5FF606A335
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5PzAcIQ
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4efdc8c20so28452487b3.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:06:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847594; cv=none;
        d=google.com; s=arc-20260327;
        b=md85+njnNUdfr9zn/fGH1Yo8VDWER0nadgZy+MxvpS8TY+Lnqv0pem3WUwcldWFqEC
         143kkKpG6me/GGWc7FRagODOeFVdpIop3yp+dlfU3e+IZKRXDyHHLiuAFbgWkn7aOWfR
         I24zugjwxvjTPwwX7t8teKp3/elYpguk1PLTug9/nkYCljgFIIuDpVRlsOypEhrgK1if
         Zgd1pYQdxo9CN0Bhst6Y7EjZHxQddeszIfqIzNqgr3y3ce9izXaytk9FRazkoenhR8fT
         v31oKHoqyRlK+pGzHGsj1RWRRx3JFDAknVqZb06Jd/M2s8SQ94ReUmz8+i20+vtBn7n7
         SKhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
        fh=RnwolX8RGhfRvQtl+H1fxMP0e03BHn3/N2tXrEsS3XY=;
        b=AMmcYs1wOSkvEwDiyuCeV2p5fe/ga+FAJmfgHHMzCqM/4QtI+aJ3k6ReYBQq/T9502
         bVNC8e1NwEaXMgTWQ2aI7UtHdg8IS/aKKpDC6dC8jCgGqBAAg7yPC0oh6kGHnvrx4KTV
         1hficvktqYHVVFM2ezz77+odrneFYLE7N6C/K/FVQJPwF1E2S/8WHTcg7k8l04TvGnd1
         arH1FDAqhPOSgC8DjhPTZUx36FdxwcNE6yk+0900mPsgLT57/E/LCvKUFsm+toLyC+uZ
         oMl+1LhuUjdDq7ONlkNJQJt4sRST3KsYF/N/VA1JzT9+uKZSO30c+ZlARuKdx8ztfzu8
         vRVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847594; x=1798452394; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
        b=t5PzAcIQ2WRt8Io4JD0ADFvPEw4pbO4zgwPjCWCu+C2+7Grp/4myjsUG37Q83QUnfc
         4expgulikhQpmdne13KKurLMCHON6ap0sIufm1yVE/29y8RojrBgsvYm7nOGh7dLA8Cn
         2igilaih70IxjBvvFwY0o4zJYz9QqQ51om3/xy2cESg3Sjm2TUOZ+sEBy9MGAnFc3sKZ
         620YDwKQhejrlr1GBjDHEoedAyU2fqcspPv5IzZ76QA8rIuwjQV3o4ENR04dUMaAQSsH
         gWdphQftUXrWDlK2CeeRamR4nO4216Y7nhGZXJtTd14600DrZHx0/3apcev1B2cgGDzK
         mF7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847594; x=1798452394;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
        b=jonGaJ2kaUjW0xUxx9rp2Kpr5tP4TGOGPyIwThqG+3LBoTZegSuhtx9il4N7IM3s42
         oTE7rj8QU1DDD8qfPSg1jBXxTv9sa92o3fr4myyz4s89Hu5f2r2ulCfZMQHLk8F0pZVe
         gqPfdlvzbwP0lOAaQqtrgeodRS9eYhlUq8nonbfl0bus6I8UYYgfdoM0N/TjfUkLKr/I
         jI2/cYHWnJuwJP9yoQ41Qvqffku9yNnqd73KWU3M6YtTA6eDYR/TGYGjOgWR2RMxkoLP
         Zf2j1ogPtoLwVw+g/LZr44DD0YdF+1MYtz0ZGA9HXB0KqoPMW7eO2/EM8oVN0uSKwJ5J
         2SLw==
X-Forwarded-Encrypted: i=1; AL+hErFAagH4TngO5lHHpqm0uasmwNSarYAaxM7LDjnkC9E39TO1kGMDr7jH1jU/9NQ8gwgONpqKEkD2CbA3Lw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5eN1Te70L/BltqDojw89dBb0vEz6fHxpVbB01RAOe7RZVYBx2
	u0w8rmVE1LuxC8xL1ZVzMjc/4koduV26WumcLMQ3WhG5jK3Q12NVK0S7Bq57uLt7/EZxp9u5Rz9
	PmA0B4XTZZD0SmyJTIP123RHBFtXtfdQ=
X-Gm-Gg: AZFdTZcUNZLMB4MLe9Kaac/7Nh/iE4M43RRnAot1tmLruGrQ5ieM+a3uoYna9kw6s1N
	vTaEIdTUrfxF9cqeDM4bWvfwGE7hn+nhYlytrcmdpdNrlvJx62/mnSp42L9ety0EiCVAOnfBGzS
	oVqVA+K7S7AY+gtS7gF61UDzP8ekatyk+LEIrGHLjVMdL+KlfU4icPpto/uDxl/J90TlRM4zwkT
	Qh7vW6bSNTMWk6EH4Ewp3VQTicAKknLTCiwhYyUCtM2wxYAU32z7iHy7ydoNtUqRa4QLzuTSV99
	v4OJYemqiOFlGYWCA22Ng+7yzu1I82L5kuNca1JYeVbelzVBLEFHdQdFr5rD6HBotjiXGqeM85p
	V5tqbU3p5ygD5L4XC2z/atIMbsXNimnbgY4xdJCb0f41MwQIREd7pUtzsCSM=
X-Received: by 2002:a05:690c:683:b0:8b4:cd7c:fac9 with SMTP id
 00721157ae682-8b8e33e74ffmr24234777b3.54.1797847594337; Mon, 21 Dec 2026
 02:06:34 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215153440.82301-1-shuailiu.dev@gmail.com> <343e8f3d-3cf4-40ed-865c-7d74bb12af76@web.de>
In-Reply-To: <343e8f3d-3cf4-40ed-865c-7d74bb12af76@web.de>
From: Shuai Liu <shuailiu.dev@gmail.com>
Date: Mon, 21 Dec 2026 18:06:22 +0800
X-Gm-Features: Aa3M54rEcgAHi_vdHbmtXpKNjdZzeWjsB-QM-4XJr91Gc8bGORgCLzty_cO2XHU
Message-ID: <CAAB_XtExvqnVru1_WyCkVHJ2-f237PwG9GH1go4YLoyjZosjMQ@mail.gmail.com>
Subject: Re: [PATCH] media: mc/v4l2-ctrls: serialize request unbind with
 handler teardown
To: Markus Elfring <Markus.Elfring@web.de>, linux-media@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, 
	syzbot+df088ca5706662932a26@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 06:51:15PM +0100, Markus Elfring wrote:
> Under which circumstances would you become interested to apply a macro call
> like "scoped_guard(spinlock_irqsave, &req->lock)"?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/cleanup.h#L325-L328

Hi Markus,

Thanks for the suggestion. Since this is a bug fix targeting stable
backports, and the rest of mc-request.c uses explicit
spin_lock_irqsave()/spin_unlock_irqrestore() (with no early exits in
this critical section), I'd prefer to keep it consistent with the
surrounding code.

Also, with the holidays coming up, there is no rush at all -- whenever
the maintainers have a moment to take a look at this patch, any feedback
would be much appreciated. Happy holidays!

Best regards,
Shuai Liu
