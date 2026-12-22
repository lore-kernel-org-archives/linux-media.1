Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942411;
	b=QgvoWnQPB48k/8ryL1uZT6Sb9gjzPiLte3TZko8um7pHIfLS/RfRKfepks/T8Oa72WNm
	 ZpQHJDpFHMQvHfy1E9rQCgMJoTwSaRZJ2q50xhn3KW5ZWXzmirS1BNlWZACKmaFlAszXA
	 5cukddU9PkZgZ0WY4MBQLagmx20igvYmeiXhednIubJh1SMPAStXT8fKIxdRILQ7OjXQ0
	 niO/YOIpJfef75RYOPnfSbWnk4ZlNSSpk9MjnSkIkCzPKDzdjTRMfCXIs6p1AypzA+I2a
	 eKrPjyXKSc3O/x5ws+e51ohzQv8KxyYwRkylCMi7sz9rt/fX/NOFqRrdxhc4FtTJISg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
	b=Nl+cOCiKzEE3fequ9ns4tKzURmFiG+3WMb9bYf3eUM7STRuaLZ0snnlQSD0GY2cARcwk
	 eme/KPqcgI+MGc0jdp64Io8iJ7kl5Me2eT4FtGtCQnHK+m/WI1rpU0vbcdp1QOyyEB4Px
	 NpvlbFSbwi6dygSK89vNA2x8gRmDf+RlL+wtsxnmSOxR7S5hf/E0qfPkHBGUPaHC+Keml
	 Wmk8hur88FON8rvDmYuXOKt9YEH314JW9/r/gQQidvQG+vEDsxhyXmABQxTisMay4xY/V
	 am6xx9OZ75Cr1kcf7B04lT4Ko3lCt7v7DbNKoaP3WfPH/YOYp4H3E7xhFoKtgipgVjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7920C606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7920C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so137043f8f.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942409; cv=none;
        d=google.com; s=arc-20260327;
        b=eMNdh80at2proVZBDwJdTskLmdoksjR1TJen3xAgqvEnHjL33O2w4pLnKsvNFM54ad
         THNl5iQKHmzqZ4w8s1FnTqnLojoWZLiV8JSerYS6WW452Yr9jBJ8Q05BAm1rRfKBF4he
         ij4+7CpVv7NDI8AR7ZkXVumb1oWRQqucp0z1NAbcWf8zwIqxeXXvEmtUm2oBGDqNKcRC
         kMKPkgF0mxIfGXsRVCAu4cWcR0rJmdLXM+jCpZxHTOFa5BR4uhuyB/qM3UwCCTuMl9bI
         LCLRXkxVHMtIkv3bYSh0UPnRd6NQyhTRRSS+7AlLOtEHrms360phyjOSabenSwUO7kXz
         B2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        fh=voZ90a/ShEO03ucY+gGYgdAGwnVpxfYgzekxyfSxIjM=;
        b=izw6Q/s9Co+TP+qy95fOWS2oyb9Tfa2V0Jo7n6gULSC8cJ8Ts/avmI6y4bEpscNzFv
         EcYCxd9ftzwRfP2ipdCePT0teLBohR/YdZ0BpQUdjcp/5PJrRvIr3Jnz0Eg67T1oEZQf
         4xD3/DOKl2lD0A6dBMOmpU3BoqPHL/IjnUGGMpp6Y1a8nHym+ltTvgeWqxvH6l2V3FhX
         BDYidUThHC1BJHU8jdeVbe/5hOlzUVFjZZUIVHZCPM01YMr4GVwwL2cqdmYfMpamzhYK
         t0/EXi0iLDNBNR4BItiDhPA5BQ9ZrSU6thrdouZZ+urTNOqgEAT9b3eMpqaHfoug1A1k
         Z7jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942409; x=1798547209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=usNDcIQxLHZo+Nm2xFoguS+1Ebt15RAKVnEfSp9tkMKcyO9DSQsM9oXWERHwVPkw3O
         zwdih+TtrdtDzEJX3RZchqbBs5QixUVY3kNFn7sFpJkwTfy5jHu7YKsnj6EDaAOn28nn
         9TYFVax6kFB0YMXDM9IDeIB869LG+jp9FQtzFQZmcSifeIYQBSUsrc9LuTJTMWIjks0d
         o2cDQ7fNqCogqA+/W+uutEUm+wXU6ugH7B/osi4k/vPoyc0xf2w/SC7f2noFqhQkyMMc
         7z3t5qTfMw9KKYFwSuswQbe6NtbZb2Qxo8brOgM1INXkvh6g5u0i5zEbf0o1w77NicZ1
         R1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942409; x=1798547209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=YflfB8QqaVt5xV50u+NNGjDrI5rFUST4HNdmP9zooDLeUcxR5to5bkQ/TgISJKzTg3
         PpAqJSuRTShahKiO2LD5tKE4aLR5P5w02rxL2BdCkYE2f4ukEfZ8HycgU0stMtx3Z2Gy
         0Co2sdM417IHfHJjVCbYQNg/BJpbp4z/YdNBxNgGtZtgR3e+Q4uITLEjEcrbuljdL1kw
         9Jp5iU3aZC+tyn9myTsf1XyOjSmXmIWvjsnVZGDsJbondHXTz9P4DAeDRfqq9a2nLSMW
         DyugPDczdKaozxoJfxYSDvasSad9+x5QhoFCRnez6DrUwKsGds++G/uSrN4jO6fE7TzY
         Osiw==
X-Forwarded-Encrypted: i=1; AL+hErHxZs7a48Sf7LRzwkloFtK+L8OqsZHWGUt71fttcxjU6Cb9HA/Ml+D433fBAN8HAttncd//u0LK3qLKNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkABxKmsR3FTDfzQWriPF4r1kDsGeC1lvCWyRfjc5XG0L9JCZ4
	yACaWIG3CjCbEfKZLJEb+HV6wn7SU/XjjiFTQVsTXqFw2Con8TQgtMvxZV6Za4gXN+Yh1+lZctm
	B0C6Sq5pOevCr06W8FMDWk02xu/NTbp4=
X-Gm-Gg: AZFdTZeiAzuHZxv5ZYcpQE/6/aFfd9ywSS1VA/va6q9cT7MO0Mc8A/nxdnRuzMLHOHy
	VJs6juImPocI22jedPrB4g7BbaMVIvar+kU2885apec3WgfYoL0aDh3LNsyGevbTy7DSbVQohpM
	TsNoc5eEVk8TLN5LSNszIX1DExeswn9pM5BZWCYaTlgNS5wTJwjK6PKJh0uZIfQFvWGUTMKYL9u
	IWjgXaLUkCpPhd1CYmMdg89WfKcNvHPOaiefayNxjgN3uqGMyYoNyVd1h+2rlODXi0ugKp+z8HT
	qtLkH+QtAadxDrsjGEyzEC5XW7qFNUn1jPUTv1Beot4YdU8xjzl7+nIL2Wczq/UU4eeR3TWmBs1
	fGE1uVw0kxRQADGWzfsg6ZeP7OzsIZX7x0t7FI7XeQhkTF63hhEj5oeHxdWDpoXoqe1ZOdsS7T1
	l+YZxbauR9UBKf5XDQ2Yr2oq25h1LeceUwnzYWgUSb4uXbzS7sKngW5JbLiklRwpUcbzQlXMKrw
	mhd4fSZqw==
X-Received: by 2002:a05:6000:45ca:b0:4ef:bb72:d9ca with SMTP id
 ffacd0b85a97d-4effbcbb84cmr2665816f8f.13.1797942408600; Tue, 22 Dec 2026
 04:26:48 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:26:22 +0000
X-Gm-Features: Aa3M54ryrDzMFH8UxqkU5kEDyOrP4UhoGb4MwLfzS0V37CoRqUsBp0GrljSvV94
Message-ID: <CA+V-a8s0OhU8YJy_bPEc2Opoq_trFNhhBdLms9pWR94nD6thwA@mail.gmail.com>
Subject: Re: [PATCH 4/7] media: rzg2l-cru: csi-2: Reorder struct
 rzg2l_csi2_info to avoid holes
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

On Wed, Dec 16, 2026 at 11:42=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Move the bool in struct rzg2l_csi2_info to the end of the struct to
> avoid holes. Move the assignment of the bool in the instances of the
> struct for consistency.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index ffa2f138cbac..59bd0faea8c4 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,11 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> -       bool has_system_clk;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
> +       bool has_system_clk;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -441,11 +441,11 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> -       .has_system_clk =3D true,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
> +       .has_system_clk =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -569,11 +569,11 @@ static int rzv2h_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzv2h_csi2_info =3D {
>         .dphy_enable =3D rzv2h_csi2_dphy_enable,
>         .dphy_disable =3D rzv2h_csi2_dphy_disable,
> -       .has_system_clk =3D false,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 4096,
>         .max_height =3D 4096,
> +       .has_system_clk =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
