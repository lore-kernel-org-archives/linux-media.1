Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239917;
	b=HomadMo8xBKqG7NtQpBR/jhqgzZyr4yHI8o/WNvZDxDjH39ZHLr6gr+vCyY/ab4Lmp1j
	 gYcH/iOtWvJx50K2pESMrQo99h9MumMui70ZFTd9mbXI/2FT2jpblIt/fW1FTsptj3jnH
	 NaTyxSjEktrQ3DFjM03ho0pnKzceUjh7ljRhpKxt5rWgYm8kmApzsC+4Yaofk/M67oDR0
	 ov8Ps0VKwMrwLypkf4TWXZkzf7MMbaC0PaUepwiOkv9LwNo+rbdaM59F0gCPz68P1lyHI
	 jg7ZkF+RTb74RNzK8rw1q/l0Ju4JIEKasXdczpWXb/lMJR/cyrPFlfpHcWosqvFozcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
	b=jIyPKHr2/6SSIxy/qwXx5u9UO560dYcMEW/vFbUDBSSjP7dBvGh6z3RK972rvZPsA5jA
	 yR3bwvUgAWLLGEnydt0DgeXjMH4ypOrcD5JMjXFciWvJBTldqJyGL2niDgVQsxs73Z/D+
	 ExwTpC39/J+NMv/texaT9LXFAtMMKg7DppHhQUFuzsyQMKVDgcZs5ZfR2+K9zuEBgg934
	 Mn/sM/gpn/Bhnee0E9phZ5VbuAbTpC0mv+jNKyESc8yjQDVpXdR65RmOFLftBOAPUhQaI
	 XdWB1PMHTnX6xRuvhtejwMR5hrT7WzQSUuMQN8jkMHjnXyKvN2sxdjjpikPu0vZfhow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2UjK0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA269606BF4A
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA269606BF4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2UjK0D
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a574bffso504906866b.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 01:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239915; cv=none;
        d=google.com; s=arc-20260327;
        b=Or5ZRxpaWOYxXobcpqoUUA7+vXcT2hkYKqglLEdezJQF53/dHmkEfYyZlpCIi8jH6C
         nQK0rlScx2Wv/eW2hevknf4C96DXGhmDbkTacSYtlOr5/CgX3xR/TpEA4hTGCqF0D83p
         1wCoOUkg/ZtWFwe3F7qCl9cHC2JSk6O/IcgYzC3fbOyf5vEusb5bpWZYxVxTydlHCd2O
         P4l4IhcMNw2oHlMg7i10CHpvwl/fCBjMVsfHDGzfX20Cnyv1cql3TL8mDbwTy39/YSnD
         gUprPQAmOCAmTXEpVs6zLaNcDe19HAlENlqVMK02mMZZZlB+n5ArPlNihxEGuIC8H+ho
         gOIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        fh=dZjAaDy0+VicpbhtOyadrYCPmzxSxkrX/b64XU390hk=;
        b=goR1W/0CoVkvJpRa24lSlf8ocE/oQ6eOd71fhFps3pB1yboFqqEYJu8+nBd6jv2jCs
         eeW/X3Lfx64jKhKJ2+1U+57GmC7mT/aN/R7DBwQzFhdL3LWHHxEBKTj6s86kXyRU+8h2
         8Koz5vXPrv5utXAvW5gNSE1tDPuV8TkB3dxjp0GkqPK9AvZFE1HVThrTaG04AinbT5hg
         UUAxlwx4qKz0bu2V81zOfjIbvPMTjxYVJoNq8PU3YkZgNw7JOt2mmAdCUZrFdDr3KvL4
         RD3uh+fL38SMtkoh+sjduTgYFDpmU3fF6PeP5D/wSCQPlrS++XOP4626zd83YygKw118
         bLeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239915; x=1797844715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        b=Vg2UjK0DJzakKYWzSJPt1PSVNzCeG58lzDsHDtrk02VSiMe/J7thBUXCgBQKJt5TjY
         OWYDEZ+RB8jH+fjEkq24PBY7kjuE3uuPVjAAmDl9WbOuNuvActOukyLX38im6WDWeT60
         ztdDTkhNInIAEvo6lZXz+svwGu+yqxpy/1qKaxKYn2AyU6miVBEYpe6LQy3kspPdWA6m
         gdaWoJLjjYrZoltIz4ZSYcg6aWk3+GrgL+XIbdZhC3zufA0wL8xrUe8fK6aJznPP2jkY
         sjyqKp1czCEYQlu1qa7u7jUKOJvvqhOzYbSF8WG4/8MMv7mS5EvRTGtDy7mDb3v4uyLO
         8hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239915; x=1797844715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        b=vb6hd1FrcRxr0W06M4FI45KLndgu4ohDnoTZtX97o6aGPXtHrcxXcPN0s6lhYViq7L
         6dEeh3z1TEOkRjStvKRg8sPuPzTq7IfuyTtdC/+tJpTFJ0e96CAZdWY6Vqw8Rns0zLY2
         Yfm+TsplDvO1A1Au+AYp8apkGBczeaHoO0vAdZUjPpyiPNQryTSqadVImkVi2mFjQgf6
         SXKhbfRgnRO/5ZYBraOG+FoYk9EFUsIp2plRjUWq457GszKr17FTNdiDc1rj5gLs0cZy
         bbYWB5IiPtPt8QENwervbCGcz60HiIaJSv7wvDoXN8GWKMfA869KsQClQ1CWdEMeKrYm
         X1zw==
X-Forwarded-Encrypted: i=1; AL+hErEwt6CM3f1SwY7TVGkEBsNjQtL+XBeA6C+mzh+FGGUHwNXwbXBSw5/JS1DFTZ7Ba4J3L+TrqQAt/QqMgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/F1J2i4P5cyn0DvXYpnE98W8OAlxqA/yVyKEQ2ZaGh/fXaQJW5
	n5IJ8AP3wsbBb6gfPkmMYXO3IPO3wrW9x62Rd8afwkq+Yf4BqSnyXl8d5uP+lvbzs1Kd+LTt4Rw
	dsA73oDP3IjDdD9AIFPutX4hQMWSlPv4=
X-Gm-Gg: AZFdTZd3O9XDxoaBXnjIDB+H6sM477AkVimi+/gti92y8M+hgVqbY3vLvrLASu1Aqf8
	wxCQma2fyDHGcy0P2JjNsfEWS2odqpsHexMfzuWYB/88U/s25oe15AllZS2+0iriZ9cnN+N8Qtu
	72Bp5yLx9cjAPgqfU71gGeV8Kln03uNmicZkT5obajGBeudH34ZmO/uDTJzyHjK823b8VnbdgaV
	ivuIpFjCr/LOhHxMRGKI2UOrvx3xZDrQs0P39QQDGcMMgSs5aTBR++3lVR7dkWdKgfgSYEKxWrO
	ZrgxgGZtzp0jQ3QW2VAnHw6D9sibyPeTWhsMeKHotwtsj3d0GgkfU5j79ORcrsSrA4uxmTYH13j
	/UzqyC3F+zQxIpuM/r+Ede/1YpwZuAPFiDurnubJwfDC4W2Sgvp2b4wHYN43/2nKSKusvQ4IYjo
	UByJhAJeNsDlqZBBVvIzoHAATyFrzE38UaDuLjFY+QMDMt53O15GaOjhq6deyk22m6Kn5RXLkkD
	+enH4QAsBuXN8uSnPcK
X-Received: by 2002:a17:906:d54c:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c55f39db750mr308877866b.45.1797239915007; Mon, 14 Dec 2026
 01:18:35 -0800 (PST)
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
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
 <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
 <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com> <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
In-Reply-To: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 14 Dec 2026 09:18:08 +0000
X-Gm-Features: Aa3M54ryjxAZgSDOSqfozVPKrVRL5oWN2PyXiMRUZcTNmVKdW94t9ZRM_UmjHks
Message-ID: <CA+V-a8tVJsGXF2B0Ggb6VhSSKKS6JYiJU-2_9oNp-m2SswPifw@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>, 
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

On Fri, Dec 11, 2026 at 2:27=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:39=E2=80=AFPM Lad, Prabhakar
> <prabhakar.csengg@gmail.com> wrote:
> > On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.or=
g> wrote:
> > >
> > > On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> > > <prabhakar.csengg@gmail.com> wrote:
> > > > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kerne=
l.org> wrote:
> > > > >
> > > > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > > > interface. Describe it with a SoC-specific compatible followed by=
 the
> > > > > RZ/G3E fallback.
> > > > >
> > > > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > > > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be=
 an
> > > > input to CRU1 (and CRU2 can be an input to CRU3); this configuratio=
n
> > > > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > > > redesigned. This work is in the queue and should be posted soon. If
> > > > you have bandwidth for this work please let me know.
> > >
> > > This sounds like I should rewrite the patch such that RZ/G3E
> > > is not a fallback, simply?
> > >
> > The media pipeline for V2H(P) will also change. Since CRUx can be an
> > input to another CRUy all the CRUs need to be in a single media
> > pipeline. So this would mean we also need to update the driver.
>
> There is no reason to keep bindings and driver changes together.
> Bindings are in all essence a separate project.
>
> The only reason to keep it together is if the driver illustrates major
> changes to the binding (such as for new bindings).
>
> Do you need massive binding updates for the RZ/V2H support or
> is it fine with just fixing up the compatible to be unique? In that
> case we can just do that.
>
Based on the previous discussion with Laurent, since a CRU instance
can be an input to another CRUx the media pipeline should either have
all the four instances in a single pipeline or at least two in a
single pipeline so we can connect them. If we update the binding
accordingly, I have no objection.

Cheers,
Prabhakar
