Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933264;
	b=m8EIMmJMk6XhPQrL1jie5OY5M23P34KSYITxuZPKDbfElwcypkzdksUeyIec1g1AWSo0
	 lbHVLpOPU1c0F2uSV3rvXhw20zHNBWLVfwO165NZHo5EzgIO5PSaakf2bmTgSenKLJ2HC
	 hIIK/PJIX0rqfbeEpc3YWKiEZ6/i+U2c5GITUE3fMNNgnonImOZHnN3RCHylLiON2NzQc
	 S1aJtvhhFurEU4EivD2AEfOr8jDjLEPD9Xbcxk4grch0mX0EUZkwbFBP1zzGSM8Olb8sQ
	 eXQMTk2gfVYF2hY+8D6SxIw/hSkl6lZJ0ZhTl4vpdu4bgTVJWnG7kklw/QBL4Jh4pnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
	b=EXpe8Zs0SrrQeJWKGRqu13i1N6SfOtlThq87BY/xiMs4v+f7aP1GlEa9+r+19SqKVV2m
	 etdVgzOJJbdtn754HlEjSngWk9bX6CDOH1oCjbEDruAHLJMoM4t3CkogVH48M1mUdHDYF
	 eB8UnESa83g+J1X58VQWK+DSxLXvst0Qu9BtFsK9G6c5WjnSj/r2umpy4lxa/f/qwHrfp
	 oJ6esPV89b0T7JR5wKBmWoDAL972Oyl5yjEohB+oB6Z8LCr+ev92XaTI9KEhfLIK5t+P2
	 OZZTVUbqWC8ubSkRTzPufvFA0fTC0Ao8QD93o1UkM3/ciAJ60/2vfjQWfZOn/KXe/5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1804606A337
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1804606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso418196f8f.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 01:54:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933262; cv=none;
        d=google.com; s=arc-20260327;
        b=LlyPpb92fUKVj1w+trtE8o4tbNU+xu00KJJkwVBDbwfJDr+NyMAiyuBt555QYv+F2u
         GGu99l04+FZ/+ymz1n7lF67v8RE2j4wA9PLqqsKXw6ik9LoE2c1rbDjoG7d5IsoqQq85
         3P7m+jPw7/abFSb5kAOtzATKMDNeVAG06nRsRb/z4+KpDFvHi4rqoH7Mt8C186aaJ7Ly
         qPsARWluO957/j+6uZKch5zquTewN4uf5sBHwdcBiUW+AbAvmcEM3IO8qlUzk97XhCgR
         OKPWqcAANN6lxTk4mcO484hDojPImf6T8Fp3nnSxGLcWPx/xj3Qe+KjHFmu+KKhTAM/N
         9Vew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        fh=Rnl92G33OVlOQP73SNMuah8Bf70koboodfXuAFy7WTc=;
        b=lpIyUxiut5MwktRtBeNjhuJ6NtvwRwXDhgE4y5Co4WI7WCGSSZPn4DyKa46dMWpOdd
         USReCHBpDavSSS/H+wQ/JdBrK6pUMzIISgMW4ad8u49C2yrKJu8tr51jIg35YJf8Rzjt
         2bBAtGtnPnNBLQBIJco+QaHT9lONn2o87rLH4p6EB51woHaLyMWtsv0iEDqd+zxxylFb
         JvuKhxW8LAph0Oz+wLdFPkvIcMMQsr5QFWtuEwYkpiftxkTE0tRe2INI4Tnx/bk8fwkn
         VhQqgykIeJi7qu+FSJWzeBcXLBpJsgRi2XeFumecbsw2XOV4i/iyQY0kTTNP/8Y/yar+
         XK1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933262; x=1798538062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=U3x1N1pU2DRoM6S71+L/zdX2JSzevm3mWzQ/LQBiStu8AjkmuzjmA82oRuI/zKLmRl
         tA2NrdHk6/Ysxm6A44L+vcGlxqEWE34ebaV/TRPsntsfCzmAuTgcper1AyYUEF0iVQ6k
         /ld76zq4Vitu2eTm0ZIwzxrHmHOUopkBNZic2ZzTlCLDHyYR+KDbzX4GVROYSlInk8Qn
         RJcDaAHlr9ZvZf1MfM05g9ITqA5tGChq48kITDQIjUOsTFh+dHtDxD1DHQf+St/NjtTb
         93mGaXBu2zA99nZBDU9xGnMDwG5F/CB7RN88QN1CDoPZ95Ue4i1SdSuDnL7FZi58JLHu
         UIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933262; x=1798538062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=gU9sAFreCTGdQjySUecsT88H3/0jpCX3z6dZ3/+roQ9pg0j1LXJ+HuaIHJ9VomGqkD
         OKWRXnFU8xrfBg2AfNf71rYF243DIbygKG6icdozRUWFJdZf/4VaR5+BSK/YLTiKAg5A
         NQA5eepWN8EX8j7zHNoq1O2g2HvpzMrDN9h1Zc2uMzHaI75cbUCbKB6U7iA0svZARWJc
         8jOPh6dlxJkgUfFQdbicaDeJzVM384UebPa4aPSe9mx+Uwd74JRuU/DdnFcvkxCL25tx
         qhZGDRyUFP4w7R+hi2K672i9eEkyU3sVPSK1BBoQYXIjaqO3dVLjxnnHjNM6Nj8ehA5D
         iShQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ3zAYAcVYKAis/2QN2a7a7WvD5bNJhHXkR/k8zFY2IJnHOL1eI2XJv0tYAMpZLUsmcCYtwQ+HuuwqwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtiLMIHF+21TV57CbSud6XCBxeobshdCnEY21H6J/WQBqCuSpz
	WjzhbVjMfnXdHIADoOjgE6C2ye7O5EdUKt2zWHabQQPVyuo2dqYSTLqWQIhXKjuZPagrZ9y8zln
	YUnnA8NEh4oo7TgZDhOL5WHa9YZa32rI=
X-Gm-Gg: AZFdTZd2gNHcuwyeDjHN6xRX9FvI6lCU2buUzAgk5suFQ6E66elgdsQNA8b4eC/rVvU
	huLYFRjkjTIvEm+3Ps17uVMWM4uuCgwIe7CXNgeUoBYTtH7mqF/ALqFqWkFd+MDrE/4ZW+GhiVD
	+XfoRtmY0gP8sRZLuTBo8HfG3x+ciFIoxl15Js/p64W05cJpK58gNdfTUXHpV2wyGASsp+kMFRi
	Vt2gLuNSYDMHFUODdoIYB7zLQRFVwZhSlvzOySIkOvLjKU8Oc7PV8d7ns7IC3MJtnOkMWTS3R6k
	WZY7lmyiC94lZThIrtxd0nMQ386r+idxZ21JpYNqN63wxoqJDNP4ZnnHR3CS/b+8qiQS0U6T3OY
	RTkA+nYBDlIVeIwJOcBLIoL0WvvjrVIx84A/jDcYhRya5JzpdjTwCnHQxTg3mMcx7v1o+elprzJ
	rRj59thDL5oVts7W2hcHud4M0xtIozpQi2+d1K0gI8fR/+ZP4pbG2otFVC+y7BQFwgyVawuE4w2
	Py5NHnH4Q==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id
 ffacd0b85a97d-4f00dbfff8dmr2588581f8f.23.1797933262181; Tue, 22 Dec 2026
 01:54:22 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 09:53:55 +0000
X-Gm-Features: Aa3M54qQh4neDypaemFyaOF62YZx70TfAkdLcNZg9bikIx-tb3tJ7m-IB5mIiSA
Message-ID: <CA+V-a8uQA2BFrW2ftHYQJ3XzO4ymOk3O4REbT3bBWMhuJqgDZg@mail.gmail.com>
Subject: Re: [PATCH 2/7] media: dt-bindings: renesas,rzg2l-csi2: Document
 Renesas RZ/G3L CSI-2 block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CSI-2 IP block found on the RZ/G3L SoC. This block is
> similar to the one found in RZ/G2L platforms but requires a different
> set of timing values for the D-PHY block, supports higher maximum width
> and height in comparison to the RZ/G2L, only supports up to 2 data lanes
> and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../bindings/media/renesas,rzg2l-csi2.yaml         | 23 ++++++++++++++++=
+++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.y=
aml b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> index c5c511c9f0db..ad78b662f9a3 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> @@ -27,7 +27,9 @@ properties:
>        - items:
>            - const: renesas,r9a09g047-csi2 # RZ/G3E
>            - const: renesas,r9a09g057-csi2
> -      - const: renesas,r9a09g057-csi2 # RZ/V2H(P)
> +      - enum:
> +          - renesas,r9a08g046-csi2 # RZ/G3L
> +          - renesas,r9a09g057-csi2 # RZ/V2H(P)
>
>    reg:
>      maxItems: 1
> @@ -133,6 +135,25 @@ allOf:
>          clock-names:
>            minItems: 3
>
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a08g046-csi2
> +    then:
> +      properties:
> +        ports:
> +          properties:
> +            port@0:
> +              properties:
> +                endpoint:
> +                  properties:
> +                    data-lanes:
> +                      maxItems: 2
> +                      items:
> +                        minimum: 1
> +                        maximum: 2
> +
>  additionalProperties: false
>
>  examples:
>
> --
> 2.56.1
>
>
