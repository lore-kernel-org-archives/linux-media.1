Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418164;
	b=QElUnZ4Vzc9Yej/F0A5ChArTbtdYfqOocYPAhoObDeBOuaZn2IXWHy3Q75tJwG04RpiY
	 w0lmd5FHZj+PPLlUEF8LvlpbzqA3Lnai2IFphY6Ft/G8p4YAlWOpF3Ks1YxMkwrPex+GV
	 Z/G315Oaql25LK4jw7HPe+ZvkAAwcvwO/HYxIfspebdEjq5k2UENNI2iDVy0rJcYPC+kG
	 erm5NYEM6939TG/4uKAdz6vnbYyeLyLH15niEjLKPGEnX+BmMq+oqQIYh8sLhW+1CrsyU
	 32zgTRUPhaX8n+zDIfN/n1uEESLXdhoUIFWiPJzE3MMjUaG7PgSzYGqtOmmeI0PhzVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
	b=acgLwg3ZEebsyRocLAq3hVPtgSXhQK6xS8/lCaLiZK4ju6LC1CtbJa9RMBd/3DU01kPF
	 JebDLGROJMDyWLCJlAbIopB0ffBFLycecNFYFcrr33VMukQ+VUVzF1ljCdAwVy4QpFwQP
	 8jdOWtreJgYmtT3eB/cZrH8fRsSPK7zTCJgbNqYW4hfGvz/tfa/2vl3MGMCca7jnuljj4
	 BHDvRyWA4QQ9EOFLrRC4Wbt0wtLNJMj1ZeI9AfnYtdn5hFjy2fJZizjgHxpDncYb3c+6p
	 AHogx1IutDVrSxOZLI6exgx2+MVKP+bmRaAYB+hnc6wLqiLiek1OiOmfPpl6fcPJ8eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpyHYL+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C8A606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpyHYL+1
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2713735eec.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 02:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418163; cv=none;
        d=google.com; s=arc-20260327;
        b=jj/+nO4n7/9FEOZChYgFOocW0r/MmXr/ux8heoKrs3CgkHml3hHn/bfz0ryzp8SNFW
         i5xTLzXNyCM+1jseMl9ffMsWYHcsyl0bO7H8byqmcKApKeckZjApGSDdKUIMucIGy6Lb
         3wXygmLWIxgMa2LipULqPYs6FMoxYnXthnNOO/dI9GwwPrOEk0NjEb3f5JwRjebDOJS/
         /rPmjHLZncwdS3PMqG6bQczZj+OF0eMEXFZ5n4JkCw/Ye/aME2Dcm8S/03TPW+ugGW7z
         B9vx7RIWzoYbJpYYOi2/AtfmsB0gUrGrzBLi+QwmjV080MYMqwk0TyPDg8rWfKIzLi+9
         oA5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        fh=QfrMGK4fjHz4raiGFRIyY7yN6j1wfSiPpHM6eBTJpA0=;
        b=LmoGGKz9FMSi/qc7kWQmd1ofWzxkQpU+kFyvDunWtPdIMygrcW04V72DW7t31BeFRF
         wifJy6wiLDEtUFDn2Zki1sU86QfQ4wzcXCUXU8Lv31R9eJltOhEMIpn77FtYiAwaII6j
         2zqhbQpJkEkK2Z82rdJ1XyGDrc/HrMJRvVZ0AayL4SIzzkzJCX2uUun2ZcgukIFghsSu
         sz+AwJ9Rm+8M8GwnYO79d8b/8HVFiUbC2tJwKXuRArUgdEijqrNqbSK5YXx+qYcWsRDA
         lK2pRIadMNTvX0RAVWxDEWIBITOOlehF9GppeVtsfT7p7Sfj0cQyoPv4Ywuxm1sjxqdL
         vD+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418163; x=1798022963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        b=NpyHYL+1fe3xOyySLgS/n+20N4Uz1bU7Rxd4Ps8icA6L/1ftdj9h2FLQ/eCFQRJ1Mc
         BHkVBw8R/wU0lFN5kKEO3aFIoPNTWwIXEHLGser6CkKDBAVw2pmf/1lfNqk2eJ2RHSXE
         xB9OVtAeEDa1PA4dcmRxsIXFVBk+4xRX/mqEGcIU+uuYDaJoUMkuUrk+4186+PUD1AjF
         x+1xE5RiBKxFLqrpJte0ouEch/LGCn4VqO59z64mIGb4uB0e4Fq6Fd6TtC6oGjuI1YkH
         9agS5JTOZ/2jHpiTU0fczBIlHEPbi+VQ8BuoVO5gjEHda34k7Jogh2jwqSiW7u2vPGmQ
         rB7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418163; x=1798022963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        b=e046SHqUsTk7PSWolGyRZs2cpeRFuw1qiiRdickxCXehn9SzsilhCasTsmf5HPnUBL
         N3HHlD3KA4KlJp3BkpylQ1x8CW8NOegNwKApSx418MvkA8tpsme/XdS1WbjFsMXDuX1n
         FE8DMtjWiKkmxC0yRZ1bTJvIlJf8x+AcKIi8f/vBtDuZPyukNMzap10LRrAtxJeQoNsi
         yRn7UmHaHkLI1B03IHDqQiPoL3ahra7zz988hkTdultKLB/akWNmgNUr0OMyM3BRNSsb
         yHlwOEikNBMfYzjmCfOzxUN/3PyVOqF5SiExZjsCkX466byHvvKBr/0sevBShUXvfVvl
         m+HA==
X-Gm-Message-State: AB4q+uHsi1PRkM5hx16AMt5F3j/Zw7a3l2elv+hKwQO23hUDMa3SR3f0
	c8nHOGjSUmycLcMtV5wFl7eA5oCIyyb7lOntblcgct7ojS5Fk99iV1SYDX+f6aQJQ6CAMEnk/GQ
	z4WMKrM8UxOTdAggTdsKO51KZYVj7JbQ=
X-Gm-Gg: AZFdTZdl28RipzQ3N82AzA/DWn6hSBAQtK7rvmYyWOia62F9r8ddQUkfGZfemb/iURG
	+ONXT65kih85kFbRpOJnRDuwyXAOUKJUacFhItq4RQf7r45dmch0K3DpRBIhVI1xceZc9VZpHRK
	Dfu7Duym9NwNXgVfi9u0r5X/hgWiZIRQZQtucTgxG4IE3CaQzMMDjsu3D9RhYDhsR4dpZ3QufX7
	9XrlekCKciCEEHza+TGbM0LsRBFTEOmdL3QWpIUfv65HuhtuxX+Ud0RUUffG/5J2T92Uq2lwzVC
	jrk+/TeFQOWIBpvXo82GvbJ18bhmXOanJnIdeG5sf1/s4vF6uqA1MhhGuzaJJmaLk6Ayl/u/NgR
	yVnc3QKR0OJpcPFTSiLyux+an58qbdsvxMFPVsWKGejs5bTmhSkagputtHWY/qZIAZMB8YVjRUD
	2OeeEtz/KwfEUZVNPkRDCICLq34KmXX1nljwEIFkRSu6DcG32ELWI=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id
 5a478bee46e88-38a575fcd99mr1684247eec.10.1797418162630; Wed, 16 Dec 2026
 02:49:22 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216093133.148097-1-clamor95@gmail.com>
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:49:11 +0200
X-Gm-Features: Aa3M54ohbnN0cQp9t2fhtcsVNcGSYV3Bm6MMmjCEKWAyws89UplrcCw1fKaF4To
Message-ID: <CAPVz0n3LE7KobfiGKUn-9YkNu8J532eFffu1XbRyEgasPqJ0Bw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] staging: media: tegra-video: vi: fixes before
 moving to /media
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Hao-Qun Huang <alvinhuang0603@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 16 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 11:3=
1 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Sashiko reported possible preexisting issues in my patchset that
> converts Tegra Video from video-centric to media-centric. This
> patchset fixes them before migration to media subsystem.
>
> ---
> Changes in v2:
> - added Fixes: tags
> - added vb2_is_streaming() check into tegra_channel_queue_setup()
> - added commit, fixing tegra_channel_setup_ctrl_handler() calls
> - removed video_register_device() comment
> ---
>
> Svyatoslav Ryhel (3):
>   staging: media: tegra-video: vi: Run channel_queue_setup() when
>     *nplanes is non-zero
>   staging: media: tegra-video: vi: Setup controls before registering
>     video device
>   staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
>     queue is busy
>
>  drivers/staging/media/tegra-video/vi.c | 49 +++++++++++++-------------
>  1 file changed, 25 insertions(+), 24 deletions(-)
>
> --
> 2.53.0
>

Hello media subsystem maintainers!
From Sashiko report, issues with commits 2 and 3 can be resolved only
with removing VI controls consolidation, so commits 2 and 3 will be
moved to this patchset[1]. Commit 1 can be applied as is if you see
fit, or moved to aforementioned patchset as well, if you would like
to.

[1] https://lore.kernel.org/lkml/20261208190645.69219-1-clamor95@gmail.com/
