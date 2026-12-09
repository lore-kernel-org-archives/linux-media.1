Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796820049;
	b=llqQ6dRyaxNAtH7Xmd9tqDV0InDvtb2uhvaAIpCZkC5jvAo4uGNjlhObBaowq/M9AJHN
	 t/5Ir0L89jEBUHowTgMZ/W84Ibf1StxQncn6rB5PqJKZ6FZgdjqcapyGeTU9OEEkW61GB
	 n8HhVVk2GDezV8QoYIX7MRhbRj8tTN+fghtJSYt28/3azOOp+R/UgkqPhjEdT4/22wHT2
	 0Hzz7AT4FwLrUW4kZxo78oWCpx8etkVrapXiqefyi1WA/KIlYBcfCIL2nwFb/YWiauCD+
	 ST4DtLB6ZlG596Izs+EXPlnYBUhdNrdKduvhM+Cc5ePZR3VjKtq42stMqeDcKncMEXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
	b=2HvXpF26jM7OiW6TR5BwCIjNLZl6FnqVo4vRnqG1erBxFoftYzYV+BTdfqNOaUWzhe8j
	 COiqiXCVfaL3qolEAiOVU4W6q9ESh9WtW31kUZ+mMbuj1oWENlEm6MARnQRedvG/V0AIm
	 uesExyFpqdha4kIVM53jC9sWQ/W8Tv8er15e4mMWdenGjESi+gbmECRec0Ng44bIMJG3V
	 ckLHQITx7sh+kbaUeJ2e7ue5BhVMKd5H1AeP1RPuosx6GIV2/pmFwVwy+uRMrJ0TpOOS8
	 zOPenGz3GZf96n35tuNaeNs68yiPSUFR5yJxyvkVIoCDgRO7VtWCBcWoQfQFc42gk8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uu3sqRz7;
	arc=fail smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C10606A330
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 12:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uu3sqRz7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a9be758734so751933f8f.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 04:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820048; cv=none;
        d=google.com; s=arc-20260327;
        b=W/0WDUSKWVRDdIpyfPloybvz5z08j0JuGKYndCMCTxBUlPpb1lE/huXJauqg9q0rnS
         hD+oiD2J4WPDaEEo3cB7CYGGU1fmyLBFMVSLwaT4TIdvArMInYIXjAHhSesm4kut9Av8
         SMIH385AdfPch3QBOY1wGSziDhXZ3iz0IsILHQRctQ1PGB9i8mW6xd1HUWTyf/f1zzR9
         ZgCH5MZSiKHUDZgqfwBsp1HtKdd25pZVx0qu8AOT9GxHartYqShrl2rH8STD37EAhhOy
         lUsLYu6UDw4YqKV0fdwnH9bSOptXe90qo5IJHLDOsNnNIi77s6RNr2Q9TQbpL1Kwccb3
         oUxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
        fh=ch8PRY3canW2aUNMSFVJAI/T8H7r+5LILxFfWg2ulo8=;
        b=Yh6zbkcYoNCBpfzGzNjlu2vRlKQEnwmKarvaGE1+BXKJVzIy1BJovUDnrnFBwSzITQ
         RvhICZuv4LCcG5I4zME0MCo4DA0AInXawfLh/nT8HcvMC/82Cqy7n53LnDKHe5pV5J1B
         Qww/KxyPKQDNHFsXTSTz0UX9qYTWZ+Cred3sroBrKEZpxZOtxvr4TeLU3WzRRjTW7ejk
         V51jOKL3BxT2sffyZgkbc9agVyhWSnOOPGQJ5tvAZ3HOgQ9cnu2OcsOjvBkIZnVuBVLe
         2n5ncgUme/t4/xf83WZXEemq2yLNDlLAS5CuoFxSLx41UdAgbxvkmDENdJj8alJFBvp5
         hA8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820048; x=1797424848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
        b=uu3sqRz7JseniYSgvIKxogSoXWCLNTiCdC4i0k43t7LWmjUQi3JUmzKqaX7TeAGrhg
         LEJMFMQKwafGOG9q8OpmNje2MekPisfymkql9yTnblBkjEXUYggg+lOQZfXqfdSPXFxG
         vEEzYCdU7fF+cj86x4jshrdfyGxDImtBIT+EO/xo7O5cit2jbdvf1G/0R7dqpO4yDX68
         32d8F0upjnmXKZkOeYa4FTHe26OOthZ2q3HuqpTuWhs7I2zmZXMjPqfHQz8SnTvnVCiD
         Pfy2wi//teTEEwGpz4e+e3F+ny9M7a5jnUAw2pL8hX4CaP8/tHnyq8t4YGAZFycAYyDN
         IL8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820048; x=1797424848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
        b=ljfhZPgMlmLkxup7oXSLI8XolNKJ124DTr22rCC6s08Zml9sko3TncfgzJkCYYZU2r
         8O9f/27mX7vmg8L1tcWScPngrNi4g8MSElXhl3KtlpyuWAydTeDvsDh3sDfWke+8wPR6
         alzUJZjOmEZ9gpMqC0l7hn9a+iv02EbwPQdyAX22qSDGTCOriRnplpDGV4dYp0LfZnv+
         xIvH+dyYFXbXX4ADBJzqqwXMzrN4BQ4NfEuy2sLSfhCjLJ6iUbZPq/eKCX/8wbUiSUE5
         ic564OQNfpVkXetcvEGIHwj9qsaU48FvtyHA9h75Y72TF0icFmN6J0zLbqxNNiT7vR8A
         2WRw==
X-Forwarded-Encrypted: i=1; AL+hErGganJHjbuXw/fN3w1TRdzaue6CduaWnw9an2QQlDPdsV6qb/rG9pT9/P/5pAaZ/t0IZsdP4CCjDqJdGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGskEdabmBfqcD91uNbFQAY7AZrz2FRhVuA2ilU2ooKoHHbIcZE
	+1JF6KgWvpVpQLvywIaRaoGfrYp2UU2frU3CbcMRW+V9m36SXgfiyxi7/BNP+UX2zc4Dl3+lpSm
	ropWXb+Lv5ape2uMzRfGGVT4cfO4YpS2S5okvZYg=
X-Gm-Gg: AZFdTZewQcKR7k1ug+VkcQj/yQUaj3XWf1necp05rha6LnloF5bNPVbaMYwnT3awAew
	L5doAzQKr/OU5nj9sCbYpmAjK7hgbdnP0qVgk53G8em2Ra55XZ9OpSiqFOlz6bZBEKFWgOUBOPF
	6tPfZ+ayNo7k2IfLoEY5cGlmtKmLbBkJjoOczvdRlYyGYveLiWh8ogcJ8/5K8ZVvpsk+lXitZro
	dygMXRwh27oRRTaCEZENDLnMMhWDYxG/risGvd2pdJEnPYOt63bVyKYydAwqAJx2ihPuakLO4+t
	8090GVNNDZK9KQtPAPGTqQ/jvQZiVr97gGjmEVCJPoWCDk2YKST5v3TlYMXxrqUOyfyJAKZKY1x
	FzZLhsTr9LUaIt4F1tV4Z4M0Wsk6RBJOgYKT/yt6olNa8SOOei/d6+qyWSGCcZtjD2fqW6iCBz6
	3+T4fZx/L+ea9Hl72LCijFmsWTzq9MYxYmjHKs+AX2TykliMbztYDeurTdV9TtFUrSaIQPrbe1C
	2zLjt4wbHFfp7UpGaoZ
X-Received: by 2002:a05:6000:268a:b0:495:5c83:51b9 with SMTP id
 ffacd0b85a97d-4e047fecfa9mr4797332f8f.50.1796820047604; Wed, 09 Dec 2026
 04:40:47 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 12:40:21 +0000
X-Gm-Features: Aa3M54rpk6isI0A9h6rlw4OS47nTWqfm4I1MFiHJQkYTY4vu98hC1ThFcysFo_Y
Message-ID: <CA+V-a8s1rSH4SUgrP-v+apFN-v72pWhom6Q5J0nVwwc+pTrZ8Q@mail.gmail.com>
Subject: Re: [PATCH] media: rzg2l-cru: csi-2: Update RZ/G2L CSI-2 D-PHY timings
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:08=E2=80=AFPM Diogo Ivo <diogo.ivo.sx@renesas.com=
> wrote:
>
> The latest version of the hardware manual for RZ/G2L (Rev 1.50),
> RZ/V2L (Rev 1.50) and RZ/G2UL (Rev 1.40) all specify the same updated
> values in Table 35.7 of Section 35.1.6.10 for the D-PHY Timing values.
> Update the code accordingly.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 69 +++++++++++++++-=
------
>  1 file changed, 48 insertions(+), 21 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
#On SMARC RZ/G2L

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 64650dafb22a..ffa2f138cbac 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -172,49 +172,76 @@ static const struct rzv2h_csi2_s_hssettlectl rzv2h_=
s_hssettlectl[] =3D {
>
>  static const struct rzg2l_csi2_timings rzg2l_csi2_global_timings[] =3D {
>         {
> -               .max_hsfreq =3D 80,
> +               .max_hsfreq =3D 100,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
> -               .tclk_settle =3D 23,
> -               .ths_settle =3D 31,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 19,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 19,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 18,
>         },
>         {
> -               .max_hsfreq =3D 125,
> +               .max_hsfreq =3D 130,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
> -               .tclk_settle =3D 23,
> -               .ths_settle =3D 28,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 19,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 17,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 16,
>         },
>         {
> -               .max_hsfreq =3D 250,
> +               .max_hsfreq =3D 200,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
> -               .tclk_settle =3D 23,
> -               .ths_settle =3D 22,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 16,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 16,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 14,
>         },
>         {
> -               .max_hsfreq =3D 360,
> +               .max_hsfreq =3D 300,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
>                 .tclk_settle =3D 18,
> -               .ths_settle =3D 19,
> -               .tclk_prepare =3D 10,
> +               .ths_settle =3D 15,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 12,
> +       },
> +       {
> +               .max_hsfreq =3D 400,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 11,
> +       },
> +       {
> +               .max_hsfreq =3D 700,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
>                 .ths_prepare =3D 10,
>         },
> +       {
> +               .max_hsfreq =3D 1100,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 13,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
> +       },
>         {
>                 .max_hsfreq =3D 1500,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
>                 .tclk_settle =3D 18,
> -               .ths_settle =3D 18,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 10,
> +               .ths_settle =3D 12,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
>         },
>  };
>
>
> ---
> base-commit: aad93774f39bea4ee00b68b379249152f24c3f85
> change-id: 20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-160df8815887
>
> Best regards,
> --
> Diogo Ivo <diogo.ivo.sx@renesas.com>
>
>
