Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999249;
	b=eLtiHRbGzZ2A6f4Ld4yx1D05fDuOTnDuPmvQkaPHH6riFLquZZjJzaacAa1T9BSdIe3s
	 b5Jl2xLmESq9TZcREczwgDMnPZG1TyKoX1vb0JTwIL+Gz3xkzeAx3f38zMomRA6udkf+e
	 9x/xCWvpnqAIxfANrAviC5Cw/THh2U1RgeouFBF9IlkGjsWajmQZarmkqxDjK+0g7eq1g
	 XlewXGyZEhMA6ku60ZuwDbUQhi9+mtm743X5pcq8sySGTt4rMIfdxxSD1KSSYIwc4TMPg
	 OrGKL/rLfFLdj4TLc1+yFubE1GzWBFfrH9AtIKTp6fGvYj01TiS/qJR/bY4szPN/aAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999249;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rVYw15nrYDJoMQE9MXdzjCUhipN1XVb2J/BEXv7+7Xs=;
	b=GXMPAc43Ivo1GtcFJYnh8hq0azdigOcBru7sET0G6GKpAVa0znD8w7nPK86g03rGn88+
	 QRKNlr/ZcdzYxKeEFh+PdlG/pHNfcS2TWtAyJX2N1bKRLBxHefa3dUiig8UomF2j4Z363
	 +QXn11R0tT0ffo3D5pKle48Gwdg06ynFRjWF6gFV6ktGJI8wz+Rd9cd5IsAdDulayzB+8
	 eA6cKopukFLgf+YSLu/8taTqzAHsHjEktCMfXFlreaYCo6LH9vNGnNPKi2FGWgtzpV/jn
	 e7P3c2trgPVOd+UUV7KieBYeT9uN7z5AmhxdVqHKXh7CyRsulfkGuC4mjMO9QmA2aog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHHY+WsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A9A606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 14:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHHY+WsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355341F0156A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 14:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999249;
	bh=rVYw15nrYDJoMQE9MXdzjCUhipN1XVb2J/BEXv7+7Xs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DHHY+WsERz4gkPOnYv10n6yA1v+AW44HabWwB6QUIvBiOGUxLaffZlKMYk8QG+0+M
	 KmzHvwwGx/xBvijmVbPD7b/7pfDwQL16efKngKy/hQ7Ve4FbW/ic6vG46Zd5WdHgzt
	 4HdLXF5Yhc8WOoP7psGedTKPJ7pPjhfpW5pU9yADI9Kqo1Yj9aItgRjoZndt5mJaXT
	 2WVt8r7+KBJOcXVoNtynAWTxAw6zMl3iIh33i0VeFz+jAXjd+jO+lmcbpQ3hma+c8C
	 WkmnyGliTZYMJMbA6CGMx74tA+7KEFt27THa8XTaDobUWxg8os5pEQEQKu+On6XsSa
	 mfEFgbHbPy5CQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1155620e87.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 06:27:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQSYk6QVcL0B7iCsuxeHIAGJBBX9CdMR/lnJooiZ2in3ZQSasWBEsuONCfojn8nJP87Ireba7Q7W/cbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1KJ+qdwvau6T0nZIKhvFnp1ScCqONtbe1N+Z8SRCbJallvH8j
	st6VXLKNcxeBhyPQ+diVzpwwnbzb6uRKczrIfWuCps/twteq8QOeCwzSaLtPy7N71MBfxh4YwwT
	lA9D3DYhUgiDDcXr9JAr1i8b9hMG4TEM=
X-Received: by 2002:a05:6512:b8b:b0:5bf:dc0f:5f07 with SMTP id
 2adb3069b0e04-5c5054e5c5cmr690755e87.20.1796999248010; Fri, 11 Dec 2026
 06:27:28 -0800 (PST)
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
 <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com> <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
In-Reply-To: <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:27:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
X-Gm-Features: Aa3M54rJMNcVJCGpTH9x6NyaqcUz9C4skZnh1A_BIbRhYBI2LZF4XFNA9gYvKb0
Message-ID: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:39=E2=80=AFPM Lad, Prabhakar
<prabhakar.csengg@gmail.com> wrote:
> On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> >
> > On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> > <prabhakar.csengg@gmail.com> wrote:
> > > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.=
org> wrote:
> > > >
> > > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > > interface. Describe it with a SoC-specific compatible followed by t=
he
> > > > RZ/G3E fallback.
> > > >
> > > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be a=
n
> > > input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> > > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > > redesigned. This work is in the queue and should be posted soon. If
> > > you have bandwidth for this work please let me know.
> >
> > This sounds like I should rewrite the patch such that RZ/G3E
> > is not a fallback, simply?
> >
> The media pipeline for V2H(P) will also change. Since CRUx can be an
> input to another CRUy all the CRUs need to be in a single media
> pipeline. So this would mean we also need to update the driver.

There is no reason to keep bindings and driver changes together.
Bindings are in all essence a separate project.

The only reason to keep it together is if the driver illustrates major
changes to the binding (such as for new bindings).

Do you need massive binding updates for the RZ/V2H support or
is it fine with just fixing up the compatible to be unique? In that
case we can just do that.

Yours,
Linus Walleij
