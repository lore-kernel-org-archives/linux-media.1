Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655249;
	b=OOd3y/QMOt6j3+S9+VuJ2qOz57nGOdGs5gezHtFbdwLAeRfiP/iaRq2P22slW4RDeBBl
	 txg5ifetapFJPr+0VMLXCCnJQzR6TiJmbklnE6booCt0Hc6kYl0PBtbfo068Js4VHGqMX
	 g0rZD0yCKnIS5BP17COxCh79GZ8b7eS22r3h6iKpnY/vDTG5NPoQ6QNYmxzOspVJknnIZ
	 CyJ8m8Gk0vOVYFktyoNS7YGhnY+ifFzGi21G5HF+1FqiumjI64UweuedywrFW0skohfGF
	 +5zw99wmtRoggQZ4GZ5zeLI9G/snmptjcKVsCC3n0AkS7bwOBzbGP5r15b1n8qIlEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
	b=5QojQvSzvt05SARhqlWa5OTIfly7C50T0Lk8ZpHtdOVrvWb0STDQfyhOGMMwgzkgRNNe
	 zVXPiFepae6RdZ6VaDOj6r/jeFgG1r+p7gjc56pGRSyF5KYW3yYjPClgUlWO8yp4PYCRu
	 px6zu9Ngo67h+YL7ATPC4KI5Kfobze7oAeICUVmojyXkHRU4pnvWO767W8xYNC1pQXpUl
	 2JVv31Pnyq6rwkPr0825/ulOOYP9fNBQHmu4Nn2FjqWuQLlE6ABQuhCkhxRikXLZBWJ5Y
	 9j1lrdycCoWDSf5f8NBYZXqEvY42w8s1BvYG0ShWG1ZxvddjNWn73KwZKcaQ77ZGH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV8Nv5oL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBB0606A33C
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBB0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV8Nv5oL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0458cc9easo34674185ad.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 06:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655248; x=1797260048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
        b=NV8Nv5oLDKxaODRKzm8yO5yXkPXE5NHr/LvUmBj49bL7UplrFI74TPn7Bc2HkOo8Zj
         d/xdM7I+bqtMYWUeCeuZMXS0Prsuw06D9z7f0U9cUeV/YD1yjK2SdpRR/bA/J+N4PisL
         reIa/68Q2nnDPcmD7M+2tE00lmvZf6a2l6V5uZcpin5YE5Tlsp9KWQa08g3WU3/VjW/A
         5LwccxiwvLtnQEBc6rx/g2wxqNi+kogIzdzV+nBWDNRtnCgLBALWoO8KIaMNHQTP27av
         J2lG+GYVroQxEUUwHq3PXH+pHpjyvHJHKo6GooNIDfrg08xDJv1b4WFRuM+r7g17dY3C
         Ziwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655248; x=1797260048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
        b=0APPQYS2d+tqmPBaKCJzYjwgCYyfWI/NSZxgpHqAt6FIV97IMmmUAARQynt/acbjx0
         9GGv9QZl677HbT2Yl6YK7/w0MFH9PrCNiWoVGNXSLtGP6xMLjYTFmk/vRWp7GIdSNm4h
         dC9mX0lm1Bnq3I09PzLzbBAxRADvbDV2wC/EUTytehE0aZZ7PeAPhiWfE6epIZpWQZO7
         AYTal8pGt/TYFsMvy7OJgG3TyX5vJPlkDp41UXKz7MoOK2jXU1ur27Zpwm6z6dzvaBMM
         bI3p5dfjXDlA/0GPWLT++8p9HYC9ccw8gKJQJONMj6CuPe+pBrr5tUDtG4dsS4owRQCp
         ROAg==
X-Gm-Message-State: AB4q+uHcX/UnVxcZPirgut+kfWdIIqwjYK8OEzmuj32guoV+sYCR8FQU
	utNb2Nh7E/dA5hQ8jLUE0MztorpFx3+IfTsjxJDnsoBrm6cqq4hGvBzm
X-Gm-Gg: AZFdTZdbLX9ZFM6Houhb4pu2Tj8hnwRK4xse5z+XM6gpxixDR7R/KwhMiDFdXbw1692
	e3kfGXhzNZ1DX8cjnSMNvWvNPiv6fsV5fMfZWbKVYDyY/Ul9cWVz6KrVK9fPrQ8yJizsChUKmCw
	/z3PZj6M7gj1lUqkoHkfzYARdlfIuuo2RcfjoV6YGmsO+OwGnvybmYMm4FWVwNqjL+s147I0ArO
	FePBR8fD9j0X7EKaE6VXK/jkkuZ1kLLSen8s00T+00vNNGNGIJAemEqLuuI5e6tT2StRn1FrQDj
	PuVBiyoHIrRSECqeLWIeqGw5Sz+t6qNq20B13u+Q414dKn12RKTviZ5XIKVCm+S8a35xWo3HYCf
	j+YZ53or41B20W9Tuo26Q44vYkC2/fWPhQNLJD/mr/g5IPpfMfD0U+RjEeWQah+/TTWQd70+I1M
	0+ohxVnboe11fsf01n8x9RAC3zty4KCW1nth+9NHEqNpJDlDwC87SGQshg3VVKPQYzQ788OuD/c
	bdSrD0vGvqApDZSFVQjUggrhaWnXbAQThfp5GBlV7G2bVjT8oA8Ib/VQE+XsMkArTGXw0cU6uRk
	PulCLtnZ3KrQP+Y=
X-Received: by 2002:a17:90b:4a8b:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3b5e054f18cmr9454526a91.1.1796655248140;
        Mon, 07 Dec 2026 06:54:08 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm17191353a91.11.2026.12.07.06.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:54:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
	Jacopo Mondi <jacopo@jmondi.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe() and ceu_remove()
Date: Mon,  7 Dec 2026 22:53:48 +0800
Message-ID: <20261207145348.3562640-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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

Hi Biju,

On Mon, 7 Dec 2026 09:19:24 +0000, Biju Das wrote:
> The issue you reported is on probe failure. Is it possible to trigger
> an IRQ in probe() unless the bootloader is configured for enabling ceu.
>
> Is it possible for you detect this in probe() bootloader is configured
> for enabling ceu and adjust the code accordingly?

You're right that on a normal cold boot, CEU won't raise an IRQ during
ceu_probe() unless the bootloader left it enabled (or a spurious IRQ
occurs).

Checking CEU registers in ceu_probe() doesn't look safe here because the
CEU clock/power domain isn't enabled during probe (ceu_runtime_resume()
also dereferences ceudev->sd, which is NULL until ceu_notify_complete()),
and I don't have CEU hardware to test register access in probe.

The underlying bug is the lifetime mismatch between devm_request_irq()
and manually freed ceudev, which also affects ceu_remove() regardless of
the bootloader: video_unregister_device() can free ceudev via
ceu_vdev_release() before devres_release_all() frees the IRQ. Using
request_irq()/free_irq() fixes both paths without touching hardware in
probe.

Also, moving request_irq() after "ceudev->irq_mask = ceu_data->irq_mask;"
(right before v4l2_async_nf_register()) would avoid requesting the IRQ on
most probe error paths and ensure irq_mask is initialized first. Would
you prefer a v2 with that?

Regards,
Yuansheng
