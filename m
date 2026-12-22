Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941255;
	b=pAO6BuStwvSkcnuWu+cMmWphfjHGsILfVlRwVkZLA/ODmA9zpDadIshNK24/iudh8YRb
	 36Y+Baz/fnHMSY1I8Af+0ARjnv+ja19x3Cc/AQQgYFASwPrzoSSgR6OB6NpaI+SiQIjMT
	 ypFxd/OGoqxEBfZA1YKBisONOn7i3n2M3p+Q3tF7dAHqsa8yksXWw2SgFTrucMMjTw0TI
	 m4+Zh49TDm089x+nuAB6x3y3u/Tj+INf/9teww4y+T46N2WAtneGO6OdbMYSQCW+PJXqu
	 U3ri4R6EWrmUneky0sNZSPK1EWLdP8FUGcv6fyyRthWk/FMeSFnKt81ju7UGaC3hTGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
	b=iqFSpfZxlpw+rPA1td9MCpTxhM9zAaPFBXLWKY3OCJkXGHA8maCMOJaD0KRipY8yudw8
	 W7eQB96CPjLX023MWr8xCO3Mp8fvomEPSF5MI+XFkzXuu65V8vcnTaNgOsqY317xfEZ/L
	 VlB57uDisQ8kNZkRFObbsLNPLJvnCuEGpBT9B5nUFl7n+QHdjuTD0z7DUgOyGpVk8tJkS
	 nWCupswsy3UMozd52cDMIkPZSRGAMmFAPpDSHUYb8zydFxIo21riMVDe+5SD7DNs7Wvhe
	 MVdoctIQIlBy0FawEA6r/3Jj55oWQaU5cWW5EkMJDpI9PdgBylofdFq241EbN8nTyRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779E9606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso472266f8f.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:07:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941254; cv=none;
        d=google.com; s=arc-20260327;
        b=B84vyAzyMfK9nCQDtKyQvmFh3VuOenLsAwS+WlDeVd+Nd2eg4V7AnZ567Vt+w000mK
         tvglrhsQcf+BrUYvdsSOk5NyLM9ErTXR96PysYJFxkC5mWENPcc1hDyP9L5U6UxiXlN9
         kfBXfQSELWbvVI6jx7gFez+Ks1oAi0IFbLJqcX4I1HihRAYHa7rm9WVCMDW51QaK/FCN
         i3nWv0zC/xGINB9DEU0XGGPb3YX9exMPHX2wz0FvKonrrUXt8FGGNvC0fnNMR53M13LP
         Fzo/blibyghz2yAFBPetx9RSvUixdvZHwa4AWYR4YR7aIlS1AKyyKcqCRjc9S4rOy7ui
         vhyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        fh=X2UMg4jqZ6kJM/vyLbAbAAC+DEjpZUjWDMj4u+4jxQM=;
        b=Jrs/0DTQXOOlQTUex92DZQ+vfPvS5NqMC7qBZiSzSW7UIHVR6x2g3WgeO0DPSkC+Bw
         XrFXnISJU5eq4m1LyUFRqNcaYfyy34YKVj7NxO8z8fH54venbaUFpNjDGHHt6G448LtD
         Tsd32XQo4A0KTYffzHAC7Gai5odlhVf0Fh5syE8H/uKPtBZkI8ZhtF7S4KTn1xCE0EJM
         UE62M1T1DXBkhos8Wg8boEvHZX0UiZvG2sX3yCl31MnaCiNceZxR+5X+v3kFWDJDjB1N
         BgQi0wOmvwXxCf8pM2csVEKoILmF0CU66Q/FpFdkvvUz0oxEHCp040/zoM7g/8CtpDXh
         7rTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941254; x=1798546054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=ZDc02ifs3MxuqIVhyKC0/hO+jKXchueS3DYoymphoR8nyZ6Bi3F/7kE3+tP11Wbvdk
         FVd+tSsXDcBEoO1QkL5/DbKRJuW5hASVgyG7W2gZsxhVrHNg+I1eUZlm8q9h+O/f9yQh
         vLs5lwOoynYOcefKJEkyBM1/2lek9AapsGfv/Nn3OdeaaczT556bzPzwR7g55Adu/NJQ
         T2RNElWae4WYWgtNYi+X6VhDyUgLbKUCXpqZxXv2oghox330FAB+Kgdji9pm9iY0DQAS
         qju33AFSvVZRfJTFsQ5jbsCZIKQUG78btnEfR+5+O9oZ9E7guO/pWCxLUnLtgjU6YbJo
         aAvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941254; x=1798546054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=pLJp4qG/LO0aE2QMdBbdCK+j20b4/OUadpSwBMTHMOPXJVEEqX584dl+LhxQxIpX2r
         t4QJ/mBK0DUU3R+5Buk/Ri3yAejZTrwTZmbNqGAdEib81YGreQBeGg3M4NVYc8oeL9j+
         UL678vWMbqhb38UwmUFB7orvYNPZZH2uvrUB08bvXfHpzCCcJCxYmaszVrSu4C0ZbWz+
         P+zYB+Pbjxj8ker1Cvd4tRyRn8Pd9C4RKx9V4hlwGH/m8WqDiEZvfVQh3S5+FcfLWilO
         1UUiqePrcbcMjMZxLWd4UtHnPo3PKWigrnnHJgpfqseYfQx0JiNXbrJJrzWPg5+RpJAl
         lCRw==
X-Forwarded-Encrypted: i=1; AL+hErFZRJ9uzZM6vPXGShxLdDtg51j1HR6KTCoYJK02cLIxeenySvKoOGz363D1Uiyq5sAgsMpae1cK/COEoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmTh7L8Blr7xFSRPlobtpr/HIHEpHZwUuRI5FZb9ydK2mbcU+V
	27cuCCjhSlU+L/YSw9qLo6Nny72frw6mVS7bwett41uxrz47osqM6jTy1C39hwFIn6l24a00fvl
	uOsr0LbZSLsoyU5Utv5ixCOre6TXPw6M=
X-Gm-Gg: AZFdTZc/9sEygUP6sC35upMIZCoGCkvkWnwskiKhQBDZfeGsxDutSRYx5WYiEU283Ri
	g0WjUXfTFF669XRojyGWpYwEWju8znumBbEIawqqpxMm9dkyNVnu/yykqyfY2SgrVYooYXOEs17
	uSBKJBHwiDd19qBhbaUfaTpus27Uru0sgJoy8/AYHFshBZc8V5K/Bi+44SDWLMKjVY/Tx3ofJQj
	p+j+ws9HDX74StBY3HJayMeOBhbVgfUK5J9PZ1e7xioFrYy6SDiWcQ0X/WLH1mmMrD2jAGWFRo1
	AOczlk1x0xwt3VRehiWk1ZWF+vnNxM3RO/3Q1dilG0F8deeQu3CdK7liV6O/3Ku0jysJEc6p2r6
	IdXUmpjSY1/dLQgVd+11rryLSe5dH2C9MDmZGC4QPV5XwYU8YHXmOztFIPwes/FcIaUZmw6xg84
	YvEfHFjJCsl0/gwTDGFWVSoM9tXKTJA74QUt5QTy25KV30ksblntp1W90Do2WXb9x0KbNcLNhXG
	gas9B4M5g==
X-Received: by 2002:a5d:6f0d:0:b0:4ef:8e1d:4cec with SMTP id
 ffacd0b85a97d-4f00e1d9389mr2699166f8f.54.1797941253812; Tue, 22 Dec 2026
 04:07:33 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:07:07 +0000
X-Gm-Features: Aa3M54rnEZiTiIPeCjf434EA48NmQrUJY2PwZgibMMOFzP9JRfkR5vO4SM7fmlw
Message-ID: <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>, Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Diogo,

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CRU IP found in Renesas RZ/G3L SoC.
>
> The CRU block found on the Renesas RZ/G3L is compatible with the one foun=
d
> on the RZ/G3E.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..8ad70cceb261 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -24,6 +24,9 @@ properties:
>                - renesas,r9a07g044-cru       # RZ/G2{L,LC}
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
> +      - items:
> +          - const: renesas,r9a08g046-cru    # RZ/G3L
> +          - const: renesas,r9a09g047-cru
On the G3L there is an extra bit CRUm_ICnDTVP[420UVIS] which is not
present in G3E. This is fine as long as that is handled appropriately.

Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar


>        - const: renesas,r9a09g047-cru        # RZ/G3E
>
>    reg:
>
> --
> 2.56.1
>
>
