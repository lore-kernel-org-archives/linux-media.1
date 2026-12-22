Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942997;
	b=HrLFLfhdJhaNtahVLbGvNk8ey0Fx0Ou+IyOgpgG0Jh8mDHdVZRMwd1h2+FSz9BzUmOqz
	 iHFRcF7K7Azx9tlIOBCzFVRFoAo9qw0TmCviw4zRFKjQiR528L4lBKem/VfyOaXPjtztc
	 /zODyUEVryHNh09j3YXCfi8qjnhCS19qD93eA4p7bUcNyDMqivXxUskFGLfcbzuVW62IH
	 4/oMShJ4gT63r5yk8Gn848xbMnf2HF9uW8rrQlGq7Pvk6O4mHdeJ6vnGPwTD461Mogcmv
	 p3r6+pP89Jr+ZWnP28V9RdsxAHZgMeGpzunD/6ZpXTZuUqdHmo1gU3JRp1lZBWMzkGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
	b=wAQ9UKYEgfP68qoVyMWf4iD0gicHZcoWd6o/NXhIwHm4f8R/7W7XFaRu3HM12dA8by1e
	 jr50yFSVEheIHFRTqzXQfS7TrLWVpsiXVvFiQgjgqbL+PiOLZ7KJu4ALh4nvFeS32MSMh
	 5h6uJWRFSb1viEqGATQv74mzLbSIa9PqHdyqQHLMaIi2iABdib59k48HGUHyzA/7Lttlo
	 d03Gq74IIN1GHRStv0oqq7ZsMZqPcjEBjlfOe4zVSJ6Ei1ROFdK8fkRg/L8BjZLpe02Ti
	 lB7tUoCJPBLTTZkq31qX/x8DhehGJL47pq0lDby7rwcCyNa/wE0zxo+QcEB3z4yv0yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33830606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33830606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso428633f8f.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942994; cv=none;
        d=google.com; s=arc-20260327;
        b=XvsXjxQDsbJjzAfkgY7f6RS9WYR/IOFUQxSHnydm5wlwH2QdFF0jGR2j7s8p9z/XXP
         Ax8jVuEwFN+TvpCyUmykaYx5YB0gKSnpAuNfod/Bq7jhKVAla30WPiiAy0uikaLB5xaZ
         jtd7bHZgP5IaRmnvGXjRGFlyfoU1zI+BQJq13r4r+/WFvCDWjIZIToaYHnI+W699/k9J
         H8sEV9WuQZ/0XrgTJWUF0SuCQ+sgZ+/Zw4930mfI0wpG7dF651Z/5uSLL9aOvxLjVsaH
         fbMbvXfWILDizfN6AiBxyEFM89/EFayoXZAi27AzF/Nx1FEwU4XkxyK3INhZ6kFGkXk1
         8fwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        fh=24WeaLkF7AgyPrzugF8rn0ZJJn5egqSXzhQjC48ssbE=;
        b=ZfA0Hsy2NVLrJKotZcY057gxMxdzzGGZmTYDM5We1Z4MwcfVTFc8zyOdFbn0/Hja6H
         9vtgQ7bcdsD33RMyT9w0iouX4YmAt6U/m4brBGjEx+AFJolmrbC7z91QzDpJsmpo4VL8
         Y5B+hdtG0ua5pRgPWC6ce2StrObTv4WFAwj5m6kVVkh/3VmsIsBsD2FIK26hWUvX30IH
         W6GJbJzN9JwxJ4KrWFdLGTz6o1uiEW8GoRQ0A0V21NZa0iF14fWqd3rwxUoCDJ/qLmdf
         4yDcTtcQ8qaqF2J7lY/jquOS4wgKhO1+TuXI356Dwd5UuZ0wChpTmgIvx/NFrETXtkF3
         QuyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942994; x=1798547794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=GBHTaCb99COT/VkR37L2Fl3WPB2NY5tZRIX6WFF1wlhL0OTGZnCuF7GwWjmifZWuZa
         OKWqtUyF1EU23Ce9JeWGg7PJDbpF/DWlAkss/ybkaxxRRrm4qK3PYKN48qdRvanhLo8Y
         saweclkNrAeLYa4e82cZRe5xwwusYqwSFy7OuMunsT2wZmvrNgQ8wu6uLEYnhShNiOQU
         RgP379hWFjIOZVVXB2v73/Mc6l0AwPG0ozXF+yQMz3b7iFwPPZQIfndPfGicC3YMEuzG
         +Owi3D/4CzD87rDDhNVDLJ8JdDOPL+fptERFFrlMYGLBx7wPBcvdZava4scNCeAk8veZ
         EUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942994; x=1798547794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=ZVfyWuD8mW/ozwloX4HbdsSNx62/Y80jtueXfxfffMUyWq1/5+tIaUk1QDHFlrV/5F
         wa2qG46MuNftYoYDWQfeC+rJ6PQOWtQHPb5iGRpRGVG/lA31PosX9aCOhUJLqudYfpDJ
         BlRA3Kl9s8FF+vpK1mHYXH1sLVpGQGGT8VHPxkP42uK9FMmDeyPhQQnD6xE3k03w0p36
         NT7rhwb2QwaKXZdtdt9WERfWDKFcUMB6k7uDUlrmuGzx6YLipaIxKLjsTfXdCut1eip5
         74nrm+8EM1S+tenXX/XMmk/sXWFosD3TVOoHI0esw6e1Geb7z7VB+fBsWYBWviForlTH
         HoIg==
X-Forwarded-Encrypted: i=1; AL+hErGWF7w/Tq/oTZIxuHfYF1cQq2ATo7nCmkYOPaZUecdtNBQH1TU1btzIC8Cmp9zxuyQe4NuQLGRVHKLhyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMAK8ZGc6j1YFoHTgW3WsmFHqHnxfhuXecOwmgkVQgNJuj7YsD
	qzyIhFmXGax2iRNw45TFeASL+Zpht9ia0xD0ebd9lswZaubM36TuQ9L9mtiT9rc5ZO+jGMc2Nq6
	RInmArZs46cmqqmD2WpPUDVaE3NYx9As=
X-Gm-Gg: AZFdTZd6h6v686ImyRZ2znx+/0I7CMCKxoRxAtJkZdHzduun1OGoFY9gAB15IimGZ8R
	MfiGpjnFN8brTQ0lvJaJ4JD3YOWktGZeO1WxiliElFt3ynuyn2pkrG+ZAuEL1D1CazJpbQ/NBLX
	9711m8TIM85cIZo+bWpl+Ikf9s9GhuZC41Rkdb+m+ds2RZZ7bnW9d5DoyK0BjDdRGbIFl8WNTKi
	9bb9nkxHc+4IGxLNFdor4Q1pJmkjcSAJYlOn6hTQqsMh8IFuyPltLZ2Y9c2FIayAvLJzm/M+pi1
	kcE8q4CzDxhnRut86UldgfTtAcPCasuocars+leRscbykUy00wiKlAbOj+sTKxOjymwWs4PsGMi
	A5tuIPMUZ5ET91vxWqw96czPUYsvuefMYrPb7NUkoq5UEyV+1dIxHWvAiPm0xo//+PoRItMD9oA
	wTMX18iZr2cdwBQMOCd4sikGnv1Pea+e0gBzmIrONw/WUKALPFYp7HCevYE5kYYYtzSYKq0ZA4t
	EGi0V3uRQ==
X-Received: by 2002:adf:ef8a:0:b0:4ef:3c12:8837 with SMTP id
 ffacd0b85a97d-4f00e1d8e68mr2628134f8f.49.1797942994555; Tue, 22 Dec 2026
 04:36:34 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:36:08 +0000
X-Gm-Features: Aa3M54onF_y_EIO2RBRHjuAhJdcp4EhE7ALKl8Sn2My2GR15yEHtSzsOdtARc3o
Message-ID: <CA+V-a8tNF+Ezem_KTh6W2OxD3EJCWvm09Xmry1ZANuBksm-vWA@mail.gmail.com>
Subject: Re: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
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
> Add support for the RZ/G3L SoC to the CSI-2 driver. The CSI-2 IP block
> on the RZ/G3L is similar to the one found in RZ/G2L platforms but
> differs in the CSI-2 D-PHY timing values, maximum picture width and
> height supported and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 92 ++++++++++++++++=
++++++
>  1 file changed, 92 insertions(+)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 8f6f5cad0764..5fee793607bc 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -248,6 +248,81 @@ static const struct rzg2l_csi2_timings rzg2l_csi2_gl=
obal_timings[] =3D {
>         },
>  };
>
> +static const struct rzg2l_csi2_timings rzg3l_csi2_global_timings[] =3D {
> +       {
> +               .max_hsfreq =3D 100,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 20,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 19,
> +       },
> +       {
> +               .max_hsfreq =3D 130,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 17,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 17,
> +       },
> +       {
> +               .max_hsfreq =3D 200,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 16,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 15,
> +       },
> +       {
> +               .max_hsfreq =3D 300,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 15,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 13,
> +       },
> +       {
> +               .max_hsfreq =3D 400,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 12,
> +       },
> +       {
> +               .max_hsfreq =3D 700,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 12,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 11,
> +       },
> +       {
> +               .max_hsfreq =3D 1000,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 11,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 10,
> +       },
> +       {
> +               .max_hsfreq =3D 1500,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 9,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
> +       },
> +};
> +
>  struct rzg2l_csi2_format {
>         u32 code;
>         unsigned int bpp;
> @@ -455,6 +530,19 @@ static const struct rzg2l_csi2_info rzg2l_csi2_info =
=3D {
>         .has_skew_reg =3D true,
>  };
>
> +static const struct rzg2l_csi2_info rzg3l_csi2_info =3D {
> +       .dphy_enable =3D rzg2l_csi2_dphy_enable,
> +       .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg3l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg3l_csi2_global_timings),
> +       .min_width =3D 320,
> +       .min_height =3D 240,
> +       .max_width =3D 4096,
> +       .max_height =3D 4096,
> +       .has_system_clk =3D true,
> +       .has_skew_reg =3D false,
> +};
> +
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
>  {
>         struct rzg2l_csi2 *csi2 =3D sd_to_csi2(sd);
> @@ -1067,6 +1155,10 @@ static const struct dev_pm_ops rzg2l_csi2_pm_ops =
=3D {
>  };
>
>  static const struct of_device_id rzg2l_csi2_of_table[] =3D {
> +       {
> +               .compatible =3D "renesas,r9a08g046-csi2",
> +               .data =3D &rzg3l_csi2_info,
> +       },
>         {
>                 .compatible =3D "renesas,r9a09g057-csi2",
>                 .data =3D &rzv2h_csi2_info,
>
> --
> 2.56.1
>
>
