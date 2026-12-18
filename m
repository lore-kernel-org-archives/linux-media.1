Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797629420;
	b=pBdCiCNV9h14CfoOEkdIF91WJbGZxfGSlffpIHWZYoJ04cjL3QQqzYllX6Z/SluFwCft
	 wHwRA9lM1spGAU2pouWQWJG2qDeC8+09kM+69p3/glqZKfWBztaJuCuBtbEdnokBKsS9F
	 M07Fsm7ZNL6DQsRyJ409OxjkFN6BL7IWh/58VM3RwiOwAkdX9De93C8PXUEWRO2QraXVV
	 1mkHI0V+fqbEYMKzX0nTRD7Wfl1RPXnkX6ndp1oJNmShDHqXPdf4jO9IxBA5MzUYjceL6
	 tdbh7MLf2TSh9WUXyFmTk69cmKgawXPWxJ+DeH3o9UFdCfH11DUlCG9XDUm/EbebV5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
	b=lBjNrbBtdrZcIDYfiyosmgdWsRFrCwiv3ogPwOM8WLRvfly8urj8OfBgbYOw9nEqeGJ1
	 nyR9MLpn5Bl8AFl3OpFnPIp6LRS9mTsrEuir8BcijVwnw6/kz8/DTBauPrUikL6UNGITh
	 0aezUZRCqnOrWjB625TJbBlb81yYPHmo0IeMlmiYskj64Z/pxBCNOaVDu+pabNmZOO3Uq
	 ZEdL+aiVpEG1UDDO16r1ZPUk7QZiht7QlPXEVKFHh677nllZcE40Gnwd2e4zwkkocQw0o
	 m5Bzjvp3CCsS1Xggl4tplriX0pl5tvacSnwg3tL+yVDT/KPI0708j2N3F/iW3EXkuhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUqljprM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9F1606A331
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 21:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9F1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUqljprM
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680ce67bfaaso1011557d50.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 13:30:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797629418; cv=none;
        d=google.com; s=arc-20260327;
        b=AKJC+3Onp79VrAQCzj86zY7Cml88whtdvHWWSvB+wj85MsoiaOoEeLM8V7YCxfQy6U
         WTl1hU6Sd6Jk8D0obBzu5f2T4fI79op4cWDHqMEFFQfP2uROGvTS8zBLT2di4P0O+lp0
         3dc1y5uEwXlwhnmoSGwqEQ8O1fhA0yHqX6A/rUIVqvRc/3aEuO58DsLCdlHd2J1tSWYD
         7bjNESNO136V38b4KKbB7ZM2ewpLS6Cdw1Is4NBs8DX/69PtnU/GbtIM5ww6tITrR7VO
         yjvssRpLWOILeQLNQCXoLIE2+aom+ZVX2oOzaTWpsstqfDxEp5SoSPUnIhwg+9s3ikzh
         WNKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
        fh=DSNPxKmf41atiMhD4/L5hwVDtEghMRz+hoksGQX95XE=;
        b=iQNKnk2IhxBcMbxvVc+fpHxi88Cy0MzSLeP/AIcMGWIMSvHaGHVPh2LVPYOhmDu2gP
         RoKTtCoOD6o4YWE/3FYWreZm/oM0gLER/sZmWAx1LWSA45ifocDqnCAFc+IHEayoPze7
         M//0zHFCKkMzEhFMmfkem3Dzg3XqP9McPTVjzKLYh5SCA0Xd7PmFLrQobamOTJORQ7o0
         1WJ2IMXcnETDG46YIGCa6gfX30wsfp0YrwEiDBS2r3H6WOPH8GrkBoGBS3lodld1GeUC
         2ZzZ0eSzwCEYGHOqBRKKEFZnSTFojZBeXPOaqbyZyx+C+4do8CtrIndwp8uujDPAXKMj
         sqCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629418; x=1798234218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
        b=iUqljprMHNFENBFjJV5VytId7RTpJtwkyLKLGpr0kwsHu1+sebkEVNVdiy9/gMo9g7
         eWoXqP5QjFcO+1KMFiN9cxHiH1Er10sZnlN/x6Bg6mCzsDPt0LMrEHM9oK8Kwv4te9HK
         PbY+Rf2nYiBZCEVb8wQuOUzfvoHedBG+/KXMwILUC+b9saeV8aVI00hApiWGBvf8BWmU
         c6I84oWgHYb8WUc2JNPcJ+3cyM4wpRDGXuFPRdXbPy4ZcLh16TB7ouBi/isi1s/jr3+V
         vRigisDNFNR9P3uVhUV8tnIzKP8+UZMg1ZjX/+Lxop0aEb2/wvO0F56mDsxNtQO8vX73
         MuWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629418; x=1798234218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
        b=1UtrAHahKOWxjAbscKSUb6Hkh8EnERQPANm9wayUUJO55djWljK6ze1uBtjTXdWmsV
         mozE9W+95nMXg4QwPp630Tg71k0HDOa8ORbkb8KaWReXk0xd4jBEcQ0IsioPFmZVfeuQ
         pvY8E58EV7tf0svgqJcxP2wrnB/zylD4t48FFhbF2/2+pQvONYHzcc61SEXY2k/5EDLr
         Q1FP/ogVi3MYU6Pr7PEmXCCqgvjZo786TCHlxszWQ7vxQycMD1UZevVoTMaNE/oba7ex
         GeCV8E8RGz+4AWMrL11dtaZ/LxPLZaZmUpzJ7olT+R7tZ+YI9PPQAIzSq0MejLXnPz43
         zxcw==
X-Forwarded-Encrypted: i=1; AL+hErEEEfPbocsJEROR1FUo8N3asc3ABYbhU0YHBChL7L+e1e+mtuU0c2mc+bYgfTP3fpealjKTtbfyVV2WKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+QLpvhUsDK9UXlpjykcbeUaMwXATTqy5ZpZqxrkmfPw1fzAhN
	+5yO2nZBYACIaCAA7nY1jfT33Rx20wFiSy8e4uTzrFtQPoXTMcMSIeDEZaUGty6i4RJJgsiiVHu
	1OjnXgV2izrkJexcAOFY27zszAKSSjHM=
X-Gm-Gg: AZFdTZd3yYWQ0Kzbvbna4cfPmahZfMvQZY+V9lVRmpmvVccC37a2yixhQVkHBUTSHJN
	WsRXfF1zdbBePv5gDc+tyFzBeHxbOK/IA/2lCvj6NqBXCqhvwHBTS1aerwFgARH5YUPqKjz6c4G
	XO5uNSeDD64FUy6TouRNtkoAGW/TG9xAqGrPKC4rZuHROL86QxUaFgRVUCZk8vsNcVSHWYjd5z/
	rejOb4FVjsCrfExyyAzxb8QkAqggkAk8JerJ87WNJIEApDoSLurNDNuaLxrhEPxZX8a4fbkkJQX
	9cox0X8NIYele6x8D+w31+C4jdXL7EyN8bDjJN3r/4UZGf9Bu3rIrYgrXi4Akh5fIzI+GObh2We
	W1nl/mJ5cj+QHHoH+pjO3CQhrKe3LqssG99d8K4q9yDTHnYDVOsjRprt3UyVv7ZPgiPhSn8i61M
	7qG40Wu6eKI1OdxNLjXlBs3TjnxS+bWiarLrqHr6rdm+j41smcvk6jjom7dLDelgRhuqWE5LXUQ
	Sn1nl4y4a/sUpwQjvJtIQws1pyJTG4hE7fqeuPhCGaSFkagIjkEOonKlJOGrrCfbJsgiR5i1Rle
	geBhJas=
X-Received: by 2002:a05:690e:118b:b0:67c:3484:f8e6 with SMTP id
 956f58d0204a3-680bd5c153bmr2887986d50.38.1797629417532; Fri, 18 Dec 2026
 13:30:17 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164814.3544462-1-sashal@kernel.org>
In-Reply-To: <20261218164814.3544462-1-sashal@kernel.org>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 18 Dec 2026 23:29:41 +0200
X-Gm-Features: Aa3M54q_e7Hp08Em_XySQi_p3oEiVvbDrgFe5l2QcDqDxWWKYeaBUpYvNxNLUvg
Message-ID: <CAHp75VcNykwi4vycfyuX=kg5tBbuUB7C3gXXZ=_AqMtfYsByEg@mail.gmail.com>
Subject: Re: [PATCH] media: atomisp: Fix deadlock in mmu_map() error paths
To: Sasha Levin <sashal@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:48=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> mmu_map() holds pt_mutex while mmu_l1_map() and mmu_l2_map() fill in
> the page tables. Their error paths call free_mmu_map(), which calls
> mmu_unmap(), and mmu_unmap() takes pt_mutex again. So when
> alloc_page_table() fails for a new L2 table, the task blocks on its own
> mutex and lockdep reports recursive locking.
>
> Make free_mmu_map() call mmu_l1_unmap() directly, since pt_mutex is
> already held. As that rollback now runs, make it undo only what was
> mapped: return early on an empty range, which mmu_l1_unmap() would still
> act on, and have mmu_l1_map() unmap only up to the start of the failed
> L2 range, as mmu_l2_map() already undid its own part.

Thank you for the fix!
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
