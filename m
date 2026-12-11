Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996380;
	b=sUdsPs8E8tC1jtLOh/Q87zeXUp2NWSmSAkPrL58hfDNQDfWVPFeCQQapY0GiWs5eUsKO
	 ZbMpp6jnEDqWmAGj1Nsz+egfnHun8i1WhwArbmGztdrNopX32BlceOpESxhwuH5b0fU+0
	 RjkVUtXC/TrZJ/i8tYUIMatWTVyIquzT0/e5b3zfWowSGNWA8g9ZiNDAxFksM2fp5sPap
	 6tJFc6i+xVdMLbBO5yNHLeL5Bq1L0v6cAPFBRRm0Qp7oVngBHQEu54rFjMImC7w67ozC4
	 JRgubXxWqYvEzmtrRqeGiOJ05fe8F3WMEOQlOqdLDsS9UZkPfFwgfqTmMa8KIhRRFAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
	b=1oblWyJFhlthSY34shhSIf3gOpLXJyVSA6oiYtguz3JQNmWq7FCrzKQrN+vENtfNFNOp
	 somtFM78uVty786+ooalEI+UyIIk9rhyevsV6vwhz9ELx0C7UEmSXbY5QUUcZomyrXVFi
	 E0ZiJbOMFH+5fZnWXCbEenOT9KoYA3s4SWPQG3UwJit745ni8bsTUesbqyspW4ui3zMLM
	 JjmBRHFF6vLGKi1X8IujIQmTgFMxw+FgFwWA54BCtBjb2w4wIl2dugn9At/HRXNYR/oLL
	 luEjQlxpReigeHi3/20z8jBCa9WGOpQ4o3WIk84hT3BaQ7yeW1SL0WHhweUYVjBlrIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DHX4xRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D810B606A68A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 13:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D810B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DHX4xRA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso457231f8f.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:39:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996378; cv=none;
        d=google.com; s=arc-20260327;
        b=Q6MFGR7mbKQJaAcHWjPtMumDDkiWHD/24ljt1tftAI7mFWUQXPBFkzugU24eMTkI5Z
         4GV9ygnMt6gqaPKxb03VnzWFFVbAw2zfvpR+Vl1T4xUdJAMMr2kiyEahWhdHpRwGC/RS
         tTUWfWaqFkLKWWtQdPi+Za+Nwxy6WzlTv2zERk6PqndpHmI1n3x9NY9OvsMRAU8+Xyfn
         C7lVbDGkWcSFgWQfaxIUKdvhBJjQjsfd8loPypTRj4qN8SXn1Ridh6MWck6WaGfqqs6z
         XFIomFmET+p7oi3bMuD4OKdaQa8E0vddVBxu+5ty8/B4uXuV21bxkElIB6W51q88eoOa
         Hmbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        fh=5HrEX74CMNp98TBT8COgBp8QtaaQTa/et2l8m0qQOSs=;
        b=j15dPvXP+5w+wTqJ+Rs4mGVRw6zrpK6u5X22ygnVz1Z+o46Cx3gl196P9Nfesjxvop
         jD3WTerKoCmkMi3E8/HQ+ac1ULrhMb/7iG5TUmDkTZR1ciz9YL9JQg4MWPExoLwRnD5+
         jDo+mLhbjv2Jx2iw/7Se7XvJh3vM6Lb44yxXm1VqJVJKBFG3ZrBGQZaiLgeiXMWO81Ni
         lEOm+COo5tpmmKL9vvQkac/53azstTrnRV/s7MAgMbvTFFe6RvRb7axPqY+9WE1jXnRh
         ccwBSk160IkfHgQoaYNNjyRpPd4RbinrxyC7NFZYINxoXgZC5rL3m51rqesDWttEZmVl
         rc+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996378; x=1797601178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        b=0DHX4xRAh+4ZUgy7BnTSIltz5QdADSyqxm6+6NzqBzjYPYONo2hv4AdkWhilI7D4Ji
         pc9qKc/2/Jf7lZ/lJP3KIXD2xbaIh3PvIWBnQa/L7+bSQO89o3Wpa0kiy8f/tm8JoXJD
         ZnpDVSTFuR9ASDqQ7hgZ8z15PhPPjFGDPN9n0UpPF3dxNE+bz1+CM2UEeK6Bor32wbKf
         HlRy9mlwCJGq+Xv4sjdAlePGj/0vC7a6dqlQH9fzqC1nglT3q2H5WeFoGB2PavlTayhW
         OydDiivFqAtMzNZcPsnlxPqf7/87/qQpCrtSDSer9IxSePOTj/v6DvR1n7yUV4sCu7xG
         xg4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996378; x=1797601178;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afeBs5dn+/bBfwMtnDUiFTRwpFKTZGDndUhUFWFw0ZE=;
        b=F1Lot56iM4AMyfpTqjLp8n2T+80ak1txI3D/Z3ut4Qy+T2ZL/I3jMB10Gxe87wOWwr
         6Rpcvr1tmtGkb4WcaAaAQ8XdiWG4PXcKL5tBwMiiExeMJXUvkBnT5TWmSBpdqmjCCeGE
         jnppcZps7Rs1iqRUNrS7E0gNACdOfy8q3mb/Vcei5ZprD4LA02kqOljvJbuexOQdzOan
         egdZWpSvG8I2l3loPt0enP09jvM8a9ZC5/HOXpiRwVPerUuorLMhiwr8DKQmvq3HPlIP
         4OChSK4yxkBFnYYHNI9ulwGn1ixwDBO1Ox2GnLLez60gbuv9NwHW/6jrM3GnUQ9tQV9X
         tZNw==
X-Forwarded-Encrypted: i=1; AL+hErEa3MoJ/MIkQrqczQpD4A8SsKe8f1avxZG0M5zT5oSausaNEgYRWLR0ITrUR/PbPBdIYUhvFtSHmj9EhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3J1FRQxmbL4SIowLv08Ov9HIODPui7k5736camx4DLASUNOwj
	w/Rs9lcZCqBgGKSEqW1Q1/rgqoAa4YZtMR9Fa2+DwXmjZhMuSE0vnfmTDdVqLWbgHCkjSjw3jC0
	W4KXSOgCHbP4e861t1Kz9x4JtLwWXc6A=
X-Gm-Gg: AZFdTZdp4cUIPdMV/DP+v7jjBnzYlWGAnCj6ywoyKBC4uLEe5plMIUTTSB3ZPJBMz17
	Dst6h8XeIpo5mFRyDU9InbjNu3P9jqxMPDW6b+xXv1saJgN+lF4rS836x2KYKEsDO0wgrgmd7En
	2Y7Lbt5o+SHjLqCzX7atjUUDS0HYOVYFINDX6EcMG6CrcjDej9Svajdx9sTeTw+sj1W+OmXYVgv
	LUY4QCGKKf+ity8VBh7LXwO62UGkGv5oUo1tZgOHgnlQwY3MzX8pYaZt27ZZyMTtoVXcEs6nIf7
	hLMiR8oyECgC3m667OAb/5TNvNzqLA0Yr5gt7qrKIDpAiyqvau/ZL5I9ogge9y6I/9J2GWhxFa3
	or5xJOu2iGRWyZ5Fe+J9lZbEkzZk//ZuvDHIbFSDYGbS0QetTW57vu8TiTA85A5SLVIRqXiOmrD
	yeH37iq8KXL1an9mSQGzlfzbaNUxZ+3XIxYWFpd68QaVl9oS0W9vI7aAMUe6rrELGgmm1KDsrHU
	+8EVI9MTA==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4e393813044mr3569928f8f.25.1796996378025; Fri, 11 Dec 2026
 05:39:38 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com> <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
In-Reply-To: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Fri, 11 Dec 2026 13:39:11 +0000
X-Gm-Features: Aa3M54oVaTdmHd5RLq7NiEaLRO-mqPvDZ3QrDLQOc824xm4GYeirIcKixXlvHlY
Message-ID: <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> <prabhakar.csengg@gmail.com> wrote:
> > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> > >
> > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > interface. Describe it with a SoC-specific compatible followed by the
> > > RZ/G3E fallback.
> > >
> > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
> > input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > redesigned. This work is in the queue and should be posted soon. If
> > you have bandwidth for this work please let me know.
>
> This sounds like I should rewrite the patch such that RZ/G3E
> is not a fallback, simply?
>
The media pipeline for V2H(P) will also change. Since CRUx can be an
input to another CRUy all the CRUs need to be in a single media
pipeline. So this would mean we also need to update the driver.

Cheers,
Prabhakar
