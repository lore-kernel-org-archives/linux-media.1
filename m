Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995317;
	b=ONlYZt96rHj7XUhk3KvrO1a2aWpmLpFQPfp6eCTAQzRYRg+ZuKfnwhZcLqIIE/pzbawz
	 5a7cCVu41dC2laXWghNQyLyiDgiGsdxlZVYBd2wONq7n8jFB3vpXFW1iYtswzzGvAOZrH
	 HRSPeU8PE9BLmiAnOSmCxfzjgQtRjWfsaUg+1btPgb4++8LiS07TJ+30t/UMEF/HxqiJL
	 8RMSf7U1k+SJvBnPB5f1IuIoSrYj0sTM1I5VEAbxXKo7WUK8S8TDb/CWLRmRoBB8VfAa4
	 jGbCG1dwVXtqhJYDIkkQNVOZvIGo/knQEDr79iV7VV897xKZfjmMsCB7EI7ZRso1I5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995317;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dmYJkQlMwKHj2roQIiaT/8hLy4i1Tw+bouE/cK2Av08=;
	b=UcFB2Uo5WgOVqjeUG3/3hNFG+7+9bTaQRFB7lPiTsO9M/WrISdG9rgHeedjQVbsmHZRQ
	 JvSE39z/bw4jD+XOUBtFNG9PR+HN787tr07bXebjCoZSN+qh93U44SM/8h3AY2N71MWwh
	 xGSW6WvBaaQPHBVyMKKo93Hn+SS1/oIilzLBbIUnk3OybRj/JjfBQZ4+UP6qJQDwM+DKX
	 9yVFMXSmWzZPOuJHObdQHGfwqPenjcQ73DPlPraRoVsxRC+AZ6E5hgmDU7yjJiYek8639
	 9pB1wMsAZXLglkgR8wnZgbpGv/0MbiVlnkPWiYy/CSDwJhYx1qNdJ0t/gqFDkfCL15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfIWFgfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BA8606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfIWFgfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD0F1F00A14
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 13:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995317;
	bh=dmYJkQlMwKHj2roQIiaT/8hLy4i1Tw+bouE/cK2Av08=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XfIWFgfFyxjIYapi28LgKihpHNQlR8zE7qq4nfJuN9A9cib6c31EodloxdMs4iIbz
	 FTbZKZi55mW8zJDbfWHWs6Vslf0rH9O/Y6tk7e7Vdc/LMr6ygeZ3/4ZN/r/64mjS0H
	 OiwWEitflCf22Id8Vv0umsC9X712qxtSbBQtnrg1RE8Ukao2NMVu9uoTZO9yxLdelb
	 In0tjD2AcstX/tFb10PFIqVpXHN+TdKmZ56cnH7P3GROyY1OOVGrn7dLPOW2w+4NtM
	 XOgcrH86X/xk4b8W7rCxFf5QY9ScPZ+SfU8oDv+j/ejRJXRujFWmweBiW8X5l1Hso2
	 5jQJvJg0bfxZw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b00573377eso4935561fa.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:21:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFIYhnvtKjD7n2yyZOHjU8kMQRYnUNB52MC3oIg6NMwKty7x3ISDXibO1qKNuu1NJ6j1rLTeeIyj02hhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmAVSXfoFRpaTdZ57HqYWZygSSGqRYiecjgHXKXGXkJDc/M3B2
	gptbiGC1EyAGX4CAcsKAiU+Ep2D+eBJidmxlC6THGmQ8S14fkdVN0Cmvc+tzkyJktR8nRcog6oU
	Xbd+0I+ULRJTZMGKbwoTMGujUgzeia60=
X-Received: by 2002:a05:6512:110f:b0:5c0:465:3fb2 with SMTP id
 2adb3069b0e04-5c505462dadmr633998e87.3.1796995315737; Fri, 11 Dec 2026
 05:21:55 -0800 (PST)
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
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org> <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
In-Reply-To: <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:21:43 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
X-Gm-Features: Aa3M54qRB-nxOFWH5qN3K5rW1T-0wQUQDGqsdsFO5jOUoxqt8dL_JVtxHemLOgI
Message-ID: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
<prabhakar.csengg@gmail.com> wrote:
> On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> >
> > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > interface. Describe it with a SoC-specific compatible followed by the
> > RZ/G3E fallback.
> >
> On the V2H(P) SoC the CRU IP is not identical to the IP found on
> RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
> input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> is not possible on the RZ/G3E SoC. The driver for this needs to be
> redesigned. This work is in the queue and should be posted soon. If
> you have bandwidth for this work please let me know.

This sounds like I should rewrite the patch such that RZ/G3E
is not a fallback, simply?

Yours,
Linus Walleij
