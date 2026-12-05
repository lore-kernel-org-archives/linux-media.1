Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796431790;
	b=tM+hAscYGeOk1exJeFjWmS4i+NOTjyObsACcjoAbY9PgzsysbLX917FwtzogmxbCMjIq
	 l2HKbt9wbRaBart0qR0A1BTifzVBDjE4E3UVydXLOskwYHbeHNpCTFNM1LGTCQUYdu7VM
	 X7LCcB8BgkJdSgL6KQe7bbR4mUXGyuIJRj3+lbpOcGfbnUI5oypllraFL3fOJpX59Dy0O
	 nFd0PkK73SXSHUPGwwaL2QWaAfOlbvzzm2Zoeq4TUwg/L38Dfq70FqhIwez/P++PuTZTG
	 cCZsO+dr/+JWgTANltbidlXg5hcSF0tKHy/Y7YJ2XljaHZa3rvDqKn7p3GpKLEYXuLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
	b=tIvTt7c9l1sk+8y8qrZKa2hxBRjWXcC34vsuvPxEDLyUdYdLVP71hYttTW0pDLD8JvYM
	 WqjRgH3ciqAU2xG+7PiG59FncpJRRNEgb1FYn4go/KpBVL3TKYOfkrcm11lc/LRU3Vscy
	 GXXmqr+yXVSG+K671sGZNhUIK8pl04Rpq5bSAvSV7K5pDWXs5R5tBk1KVK8ixmg05sD8S
	 ll0pZpAu9RHB2EXeeqZN6hZknJuhf7H0d8xe2dGBfPYL/TaMxhp3XIODcza6oH2dd2qUz
	 u8ZsfL0zunpIOIYVIjHjgEkzGVqYn8qBEjPKZiTa8hp4ROCAs4Etd/Bm09yIe7V6a3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1913606A32D
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 00:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1913606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e297d7a51so11016141cf.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 16:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796431788; cv=none;
        d=google.com; s=arc-20260327;
        b=G5dqccHquH+FNQaVuWOSUFgF9dg8BMZQe16SVTZTITL9YFsyEpr5CdNkEgd6SD5KRp
         OZ5cZGsy1caPNY3u/tmldfYy33jnj9zVKvTDJqfb97r7pFkq2XgDPcsBz9mteHMLwvNs
         RlqfcAneT8k+Yw5l3hqtIPjRITtFzidZBMeZIUPGf0GUDpwUaSZ6Io3QDUER2mef+rlD
         qkKOP8V7WR2G1Df3y6nI1892YH4sjVcdtK1fXNvogOdqXdqwKR/k19RKgKKlEY34UF6i
         lzVD1meFJrXJdNinPdPaoRZoMrpdGKiiUElPz0PNFyK3v3MiS9DCtw+L/9oFFCyjt8P4
         BsQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        fh=53EsbfFwvrf1s44L8DWP8x/+fou2cQnQg7RLM800338=;
        b=G+LGaQsKxSPK71TdvRXpqGuCt4L379knqekGwShbeqkTYTzM1lyx3tGCSDiOwMPSB0
         jafguaBRZPeE0YwlyBptS/1HuyMveg+iO3EilhXj8/ir+Gjimt1Dw3Xsl5lw2Nil6lxn
         4qidCYbuoIgf33A79jv6iS5sQju8GzTmGuHtIS0q/BBOlNRXc2MduBaK3ff5IHwKrkpb
         zNhkoWpa+YvUMkaGLWwFw+nuwEi4CAKs4HbNsGrPMP6t2bpjHSOaj45ub+YobbNe0H3B
         N+v5oCjXe3Dr91QfKvszBxuCphMGzzIU8uTwnOzJaVqFDaumwNvQHDtxGgaJEDkjNN2F
         spcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431788; x=1797036588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=bL1lh9lpc3sDvBe0PZLc2m1oNm7Cz+22SoQrOuHApTGFNNWCYSY4Elxn1wPDgKLvIX
         BYIsvHtd4ItuQS8Qn8z4SZ8lQOZaOp6zOeGcxuSZPjjLS9I//kzyE6gCVOSOD6KTBeCS
         Yt4CIw/hrC6FmxsUJq9s1CORqQ6DHvLz8EbtL6uNZ+sjGGy89N5xarXbRPu42I5TxKvW
         xCawez6ltmnvE51UFKP1f+2zsYGKhMAsHnTib7NTmplwBTmaGea7Bvp25JooYJzqT5NM
         FJBGCMHsKAd3u19mEfDQGOaoFZ3PRYZXqAniBFrz78gp2PCPOOyWk1PDznU8ZtJ9HGRc
         Nt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431788; x=1797036588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=Fb8hSePhq/Zs9ywRrYFkQPWLPaI68XU1mRFh29H+pF2fSGm9FDvOgwQXW3rangFmTm
         /z23ScRn6SqHuPJ1kz+nuV0fIhlrjV5pLnvaaCKUPR+CZHGuFpUYlF4I8b3Hzn/0MMel
         41/WepHuzgkmyzYpaI+UXuxNrgSZiA+LDVCIxRcDxSQfHFBqCM3qix6Ah4r2/Hz4EpEJ
         sdSqSpiZRMdSpx5W1XKiKnefGqG0y34FmSs7Xh5W6uYCPPeYjU5Ev9gm4oVgX92r74Hr
         EQ3x/T3YX0XfIPx9IEJfD9TWLDQdaI31HwPzgvcWTQl40acf+st6QifZRaa3vI3paKEd
         kWSw==
X-Forwarded-Encrypted: i=1; AL+hErFvYubNbYgL/f1W3hXsJvaaTxxJfH3oEUDWT95UZY2mm7ln1aQVwlvXfddCT9ritXyzshbDKBiLaB8Y+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/yklsxYGjQYqea3k0VS0VulI5nC9F4lFGalx7GpkFhAFvMBj4/
	SbMG7onqWYsA8HNpLe7OogRHnJSXLdd9XyKSsne2fafKHILExrwoSQRhXpdqFLjgJGXXy1wl1b/
	Nmye3EjZ+Cb9FIBOFNmBXKyWkbU3CEX4=
X-Gm-Gg: AZFdTZdLc4aS4BXY0aXIk/KTHNzngHycPKxHwn0nYJ3NQ38n5k68bnkIpcxPfLhkA4O
	ZsUZHqaiKqRpif89tBOfVOM3aheUaDTQYR683JefxmYm6zeF+4LXCzb8dJxE+tkt7kEXWKDgDkX
	l8IeosGNbqqMXjycilD/jz5aHVidyLlQydaUzL/PqvpXkPU5Ratmewj3Tgmv2c3bN8xuHV7asOU
	HtjvoSEiihvir9sQheIS/1yp5/Qk/iq5AUgjtQIeIJc6osIIRHw8oK81SU8xdAUI7E/Vq6SXhZN
	UsdA8QIOu0tyTCr/BmmxbNFW2WHLmAQNz790hxR/d2gAGbu8LROMBanIqL6jIdk146oCzc44IGT
	UxPLrUu6RNIPH2K84eyYmBjhHhZhaGSPDSzvoa3kUPKwjC0D84EI0aekDJk/ACjNtlavBvTIPhe
	rKSjR/
X-Received: by 2002:a05:622a:1a89:b0:55c:ec48:1999 with SMTP id
 d75a77b69052e-55e38d72068mr69258111cf.58.1796431788424; Fri, 04 Dec 2026
 16:49:48 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204235141.1264368-1-kelvmod@gmail.com> <p0Y8QxcKC-gxVlneR1jKaKMPDog5OPuZQ2r653WspVHIiwH01XYPNyReG_nC-4u7BLxCC85vUf41d-5UMYdBdg==@protonmail.internalid>
 <20261204235141.1264368-2-kelvmod@gmail.com> <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
In-Reply-To: <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
From: Kel Modderman <kelvmod@gmail.com>
Date: Sat, 5 Dec 2026 10:49:11 +1000
X-Gm-Features: Aa3M54qI-DN8ht7fdNvMwpK28t9RPYGNRUQ4YsvGPLnRb4-k61_I8mlfDzW3Ugw
Message-ID: <CAFcu4Sbys77t8KmKxTiCcF7ziJ7jHFADAV-uvESJRSnOg5OADA@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range
 is already reserved
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Cheers Bryan,

Thank you. I understand your position; and mine is that the upstream
device tree, when configured outside of the manufacturers firmware,
leaves me without a working display for now. I'll try to nudge radxa
on the device tree issue and hope for the best.

Thanks, Kel

On Sat, 5 Dec 2026 at 10:10, Bryan O'Donoghue <bod@kernel.org> wrote:
>
> On 04/12/2026 23:51, Kel Modderman wrote:
> > "iommu-addresses" reserved-memory node, as the firmware device tree of
> > the Radxa Dragon Q6A does.
>
> Not in upstream.
>
> grep iommu-addresses * -r
>
> arch/arm64/boot/dts/exynos/exynos7870-on7xelte.dts:                     i=
ommu-addresses =3D
> <&decon 0x67000000 (1080 * 1920 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-a2corelte.dts:                    i=
ommu-addresses =3D
> <&decon 0x67000000 (540 * 960 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-j6lte.dts:                        i=
ommu-addresses =3D
> <&decon 0x67000000 (720 * 1480 * 4)>;
> drivers/iommu/of_iommu.c:               maps =3D of_get_property(it.node,
> "iommu-addresses", &size);
>
> #( 12/05/26@12:08 )( deckard@sagittarius-a
> ):~/Development/qualcomm/qlt-kernel@linux-7.4-rc1-ife-v2=E2=9C=97=E2=9C=
=97=E2=9C=97
>     git show HEAD~9
> commit fd568e1139cc43b39fad1108463d1f7681d82ce2 (media-committers/next,
> media-committers/HEAD, bod-media-committers/next, bod-media-committers/HE=
AD)
> Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Date:   Thu Dec 3 21:51:50 2026 +0530
>
>      media: qcom: camss: Add Glymur-specific resources
>
> Fix your downstream DTS
>
> ---
> bod
