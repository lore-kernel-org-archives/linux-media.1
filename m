Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942531;
	b=MHzUYNUkhjav6f/q6bQYzNdDbvfdmJQgpbyrS7WmFYVVSOizmZitE9AdHoa46g2rfXMZ
	 r+gdbe1ti3KZsm379EQO7t9wRle4Pnmi6ZwTEHtrmV+/YpD1z6cNbcArKQeiVV+6WK3bz
	 puJCKxJf4fpC9qWUxahp6pJODHbGEzd2tY9n6+I25dHnpl4u1JbiNpzlKk0HUHc4V6+rq
	 SlX8mshdGMGblebLI7a9ngYyJeBjRmJnJEiIt20yfF/RpCM4cqnsa/XZ9KqAI6LiBDt4F
	 iJiSuDgY7lYu0bZ4cCnaoF+MAOWlNyARUayw8GF6tmsz+YeoIkV4gtwFhZhqbT3Pc3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
	b=Vec38y5JI6aVty/CGX+vilFbOYZBanBHpfoJ7Y9+JrN9E/cUsv96ci8GQQuRx2c3h/8U
	 yrwnSdigqPqVajg9qrPum/fWHX3MSUm8m8Z9FAgZb+F5BY0367J3JHqNN+pwi4hg60O0D
	 q1wGCVCUqHWWMtZIsfX18ZHFz2mIxduU0ydt6iPGOtK5gLwzaS21+VlxZo5vjbDr0EpY5
	 8metF1OBmDtTUTcjZRS0TimeanX0G9TuETQkl9iNbygW6j7hWL/FgYRpvmdRYA0QXwNIf
	 9G/Atlszba+sS0ff/C6Roop4HTPqmEW5qEnPEs3+q/HHBy8V0fRF3CYXfGx3J95ETew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F03C606A339
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F03C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso368051f8f.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942530; cv=none;
        d=google.com; s=arc-20260327;
        b=QnWxpkbhQnpV2TykQZ2ql8cvvQ1kajlCnEtb0nZ6bIt0bhoK2Yo4PuOWOsypz0fx3l
         ANZpW+ZD2e3Ix+bhtELuFyzuypels1yG6M6ZLFEL6NEXCbc5H+pguHxpRMZA0l3m05w1
         bMBckmcuP6TvssTJ4OEeLK9WVw0djQLBNiI+4wYWJk/USweKn9L+RUW6oox//ZzVAcyj
         lnF2hdJdQXPfCFKBXFQoFUWd5BQK9hB2U3GEJ13vXBYmIsmBsZ+ze1PlcSKYXuLtfiMd
         i3Y2AdC+5w/aCrSvvUtggOHt9/19f0wn3Ghij14YO4J7kSvqImcQNtzi7piRhnSlfR2g
         EQTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        fh=hRy6PqbW5d4uNBwXsWKezabs0zWPB+ko2MW+fqyi/9U=;
        b=Dvrg9Y1uO/UZp8LzB+emSNKADeAjjZN6Az1PFZQ58bLB7BKJ7Of0G/QvP0hfJtbq86
         3Ocn0iLcFeP5rVq7N9RgpvQ9GnsciSx9I4yVrov0HpI3q4MkDjarDjHO/SCfENjWZIEm
         T8ePFJt1JwqjCLs8sJkhKqCoP95Bpuhdm+/95hoWR4h8TLGUMrZJZnIE0cZuyDkObJkC
         FuNaOHRztBk7qFoZWLNgrauKqNHctHNsgAtkzaeeahRPMIYmyAc3JlIFcdt7RisaUh9Q
         3RF3VbiGy4x7cA4cjOJl47np/t6gClwIJljJIdcMkIt55MLHzoCVqAmh07aO/Ny4V+xU
         8k+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942530; x=1798547330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=lY1AXhqEqDypOXqpieB9CIEu+s/tAWQWBSqfU6mxtntlm4TYnahmj9FegA6STa7oIl
         9/NfHnEfP30kJgE0hnWm4O6EbbLd1TTZybObc5Zp1SS9pEjvFguh/DwZJLOpc5ezSgYk
         7hBleKYusDVVopJDAkkycyB3cVReUuRdSR1r3E6Tpb2sqcfe5wJW3Fta/nDVBcw3egxM
         9OKClTO8Xbnf+RYUjX3QxFL9lZzxyc6FhkuOgXndpdFalVB+BmZNTPp9Q2e2POVxfLf/
         xsHUP7gAE5j5Oqw9UAYZMSDhnHpiDGvJ50jrG34LnJ6dsUSjjZn1KPRmJm2vsOiI6v5G
         M2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942530; x=1798547330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=1nYSg0iTUbR4dzdXGAUxbji4XLmDT6rkZ2qXL3lAhN0KDfMxYsQi6jkzNOyPfUEKjR
         CGVtl5PUYMCLMclV9Cb4lmKQBM3olsiENmHCbpa8vmyqEHzOE8XIQ3BbDQ0lGPjRTC3G
         czmSQTmRigyKYROozyG34HHLy02USspZt/vY6m5+GFOXtrMO2G5X2kHzHRNZ2afFkiAD
         F7Ppy1KBEFkoo4BfuZPVvfwMpExeqjD9JjILla3MSDoS0R/SMqJTOCQR7ZtwEtHi7IZU
         mjmu44GGIWcelQ4ny2KEFMXSjMwnhMrojDVZXvoPMUByZ2YhckNv3Znazkf0zgR850wx
         H39A==
X-Forwarded-Encrypted: i=1; AL+hErHZzDmP1VZRj2fbK4AkUP1x8lK/aQNuRW4mu6jZELaJ1Yniu8Nia3Dx7Mb9nJkJx2YPKuz+A8UaYJ6ZGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwrVAtJ76aJYu0gIM2TMr/YYlWnUJtFrvObUAZGvM1H6Ao/BGd
	GJxq0+Hvu+DhvOco0/ZwbaY5R0aLXipFR+ZUlEMMbXdjEQqTsJggo8agkzbdUaL67yZOMqzsodS
	nsdbhkDn6UYutictJz5fu4SyGZLPLwps=
X-Gm-Gg: AZFdTZffgVIE3hVKKLYTqFmaBOkLwd41slRXTXTVg9hudQ21x9MjFrIbUDdE1LhF8lg
	0zfXY8pbiwxX/a/UvIctAb8aULhtokACE8QBSSyDl5uM+SL3TP1/PuFy0+OaUEYSRVQ9iyJgy14
	aNsatBI/1zlzbWAmZZyvfxtlrSeQE+JM6G0brCuEcpiQeXrQ7YKbQMGpKkn1sLih1jYr53nKvzE
	QYXC89BUS5nGznOP1bDUCykJBKOLEOnuUf2cHKRwzBzVbFxKd9iVNlLYWawDb4gGUmM3EYXPojw
	NhQDt8n6RNyW/38X+TUu1aZCkJcHnr3HuDCyuaNdGrf/USbBqXWT1b5ckBiCsEJHWKhv8HO9pXr
	4UtdVCuhFN+Juw7oF2JJimPvgU33GAtmf1QmbcJZklJaLKAAh+T7QOWvcODzldDN+UXsq4VX+11
	mS+LqpNVl2RBh/JF6yGDqdcQvEMYAmCup1pRoILQOZJ3DgDTPivUdzgVjwhubaw6DNjIz9v9zcH
	wVa1PYaKw==
X-Received: by 2002:a05:6000:3109:b0:4ee:88d2:a572 with SMTP id
 ffacd0b85a97d-4effbcca68emr3262392f8f.44.1797942529656; Tue, 22 Dec 2026
 04:28:49 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:28:23 +0000
X-Gm-Features: Aa3M54qvASiSZomeF-WzTxhF_FoIEyQ-C47ZtCTwyaoYX5PQNgacccf-QGEoetE
Message-ID: <CA+V-a8vPgoFaVt2++iap7EqeV-PixTNwbTGLxEJKXpz9d716Lw@mail.gmail.com>
Subject: Re: [PATCH 5/7] media: rzg2l-cru: csi-2: Prepare driver for more
 generic G2L-like support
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
> Currently, for RZ/G2L-like CSI-2 IP blocks the driver only supports ones
> that are fully compatible with the one found on the RZ/G2L: it hardcodes
> the D-PHY timing table lookup and writes to the CSIDPHYSKW0 register
> unconditionally, which does not exist in the RZ/G3L SoC for example.
>
> Address both of these limitations in preparation for adding RZ/G3L
> support. While at it fix an erroneous comment around the skew register.
>
> No functional changes intended.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 18 +++++++++++++=
-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 59bd0faea8c4..8f6f5cad0764 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,14 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> +       const struct rzg2l_csi2_timings *timings;
> +       unsigned int num_timings;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
>         bool has_system_clk;
> +       bool has_skew_reg;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -393,14 +396,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>         csi2->hsfreq =3D mbps;
>
>         /* Set DPHY timing parameters */
> -       for (i =3D 0; i < ARRAY_SIZE(rzg2l_csi2_global_timings); ++i) {
> -               dphy_timing =3D &rzg2l_csi2_global_timings[i];
> +       for (i =3D 0; i < csi2->info->num_timings; ++i) {
> +               dphy_timing =3D &csi2->info->timings[i];
>
>                 if (csi2->hsfreq <=3D dphy_timing->max_hsfreq)
>                         break;
>         }
>
> -       if (i >=3D ARRAY_SIZE(rzg2l_csi2_global_timings))
> +       if (i >=3D csi2->info->num_timings)
>                 return -EINVAL;
>
>         /* Set D-PHY timing parameters */
> @@ -413,8 +416,9 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *=
csi2)
>         rzg2l_csi2_write(csi2, CSIDPHYTIM0, dphytim0);
>         rzg2l_csi2_write(csi2, CSIDPHYTIM1, dphytim1);
>
> -       /* Enable D-PHY power control 0 */
> -       rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_SKW);
> +       /* Set the default D-PHY skew adjustment. */
> +       if (csi2->info->has_skew_reg)
> +               rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_S=
KW);
>
>         /* Set the EN_BGR bit */
>         rzg2l_csi2_set(csi2, CSIDPHYCTRL0, CSIDPHYCTRL0_EN_BGR);
> @@ -441,11 +445,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg2l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg2l_csi2_global_timings),
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
>         .has_system_clk =3D true,
> +       .has_skew_reg =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -574,6 +581,7 @@ static const struct rzg2l_csi2_info rzv2h_csi2_info =
=3D {
>         .max_width =3D 4096,
>         .max_height =3D 4096,
>         .has_system_clk =3D false,
> +       .has_skew_reg =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
