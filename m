Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854059;
	b=NHLgap/TC1b/LpfJo6KiNbcAsN3XMfojndLnm6Wd2gYUhB8aLGEOEiMYTQ14M2BXiVcm
	 pvmOfTyQoP6vsGNa9LLGrllNtnrSaNVTx9cE7ojunU8A+FCp6QV56TBxkykXMwdyWdl6G
	 4DvcQ43HL9hBZoO0YS0Zg23kWHydocIO0KPqd2r8vWtHoeDkXLLBUarE5glnw/kX+EVAQ
	 5qRtIGkO2MiPVVCOMWX1i0n4HKqkgB2YHNBbQJ5ljv1Hoz5fh3mkVxl2a0S5k/0ggZrOZ
	 fHnafkX8atwFykWaeHGQ7zB116LZ03EqrP53gyG2/T3Ed9tzFvoQRBgvFBXCTdxJATg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
	b=epFMP9OM+ZPk9UCQQ3jftGos1b792cgNj66hoKxdX/SUrlmpbd4HKcr1acP9FHsyIaX7
	 947UfPwdxgEGgZUXuBO6IhbPuI4SWjaGV3i/qcLNg/3e3Y5BnIyCDTnKtAXtxLVdyIvMg
	 heQM82YnUCg8wjCjy7b5zZ5tykoqkemfsvz/HW0SZh4FSAjRhosfmmvj8jRjaUREe7y4g
	 JItxDpVoNhTslNyL+iIg7Vrr1yhQ8f54LztSgue3tvuCPslbwb/Osj+BFyl2p14o9w0ws
	 VATcv1QbKxybbH9VyySUbi/TbQ08O+/uOx8fiYmyXekWWcEK1DlapXxGzOeUG7640Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=gR2edybm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F54606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 11:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F54606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=gR2edybm
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866709790c8so266376a34.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 03:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854057; cv=none;
        d=google.com; s=arc-20260327;
        b=TvWh68HuKVxhZsCwtSUf0k4ZBZkWBxCbIH/3x4YH4sj27YPswFPZyqe8LBz7xYgnoP
         jwRNls/Jl3t++crQCjIeGgcrDC/M6gbCbcpjjOaVKTewShGoQ1xgcLjIg29XoUD0Jb+n
         ce6dJNhtH1xwp9IQhGIdISSDuBfmwQhFslTHc2EyMjj2rP4vE8eI/ai8uFBFPQzCZCTt
         xzAVQcNF1+1f1aJyDTa/emixpESv19KE+qnbhcfXoVwxmTqXZxe9uldFOvyiysJNM9HV
         SjY0BremyeZ+tYoRZ9CQgPF+Fdrzc9G1RDW7zKgbCxUf2qHos2kjRyrX1A3e9v+A1dgR
         mvLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
        fh=lpJVTQC7RO2eJCpzotIDoIp/+4Occ8btTF7x1/y5seE=;
        b=lBUzEq2X9C8x6NrO2Y+u1IpZy7SM0mCsJrNAdygEczvcrYYdUESTFvwJWQpubfNT9p
         YSu25wr/2U9+ElFBjU0/BOjBKCxbbR+jG47msAKtNsnrUFsTZhLR9Hv+X25iicVMIrvW
         dey/xcPpXUFOfm5RTJUEMGKEY7V16NxO23fHmHUBhyqv3vkQsSNPtMfhemYMKOPJ7XoX
         jT4G85MV3UrvvW3RNguLDe++nO2FVmkClBfZrE9hueAXKMDoLWjKOnDQnvI+PnRV9VFi
         umk32fOufV32luw+AD7LBOCiEdBvVx0X6g0kMNOr2QK8aamszsYDzE43Gwm9Hq0NxtzL
         GrDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797854057; x=1798458857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
        b=gR2edybmY5i6cZVOzq4sq6eQjL7g58nc8GdI08H1GMapT4zW6m1KNfffV7DIEq1uJn
         sw0XHMXMDX2JReE4GulZ8ck8WVXVX+Ivfo9raxFGMKKXeFYbXy0B8Jq2t0VJbAS+iI1B
         QkbUYLZeRad92JyL95WTZIIhxLexnbEey5rCz4wXI92sAdZ9Z6tJHJftREfmlsMDZWgm
         JLhKJQYxCH5Nubp/vHDUiHOElb4wiDVK9DKmeeN51jsJMIWnLJuwujhfNDt0pU2G46um
         /4RtoIPnzt/0sM5KBRLS8Q6PseuCYqOptMthua3xpEleWX9EKdFckV/8dlzkCAP8gALT
         HePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854057; x=1798458857;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vrC+mUmoRRaecvi1lzTO4BWTEWEK1UMsC9SCbhasTI=;
        b=NXR8u0Zmyv7/tFUVAkresvz6uR5mpYK/lPC+cDf5pwkChXRgOQQ+uqCGae/kUTLzTe
         0pU/aS8BM3goYULWSFZAIy/rDSNrVu8juzNDpGI+svdUeK39S4j0yHuhSstwN1BAawVx
         E3+zb78dABNt7tVVrBDeYPPVDImQlA3IeAc1UIJ4eiyJ8LGzS5zC0BUEaytrPqsIl8og
         d1LtBJX0KMX3j/B9bQxDslI1PnBZdYvkLnFW6KEJN5fPnJTk3/+g9fqXShjhthWqT//3
         MiAs9BuKb5OlzJzB0rlwwRBTXJET0FkYVmUjwvvOlOgOAhUwSuJJX8D1VD6lejDh8vlp
         ebyw==
X-Forwarded-Encrypted: i=1; AL+hErFkDHvMqjuvWtYRsM2ZGiPKZx9/KKDG6d2XUk6IzNGxh21xTUclmX3A2FtOnu+afKdOU2zjvSn+u2nEgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLDtzksn/4VtGoHPy4rSIOgjz68EFjz6q1rX7mTngBlcYn2S15
	Q2OGu0PX1Fw4UFZaunoEESBZ/B7aTgwbFzlwIqvZvUh7/QFqv1tUWT1VKbXUQdp1HCoqcTgLyt6
	rDRQwpAuuukxNgNGszyfiWeCGEY9en2y7z2aCGW3TSw==
X-Gm-Gg: AZFdTZfIY9y7mYulg+cuxSkoAZxsSkeqGgGq3nOA6ydztAf1JYC5OWgSo9Hi1CbWHXQ
	JsNz9imJWCxXa9+n9G1clnmfA2xE+3eOS2caCB/vKHVVyZDJPE5Wo40SgKuuuJRsySU8VNmcGxG
	b9jlhEx7yGHoQXo+mEOHRNhdi86uwZJuXt4OdKmfqaokmrLZsXxVVgbZP07XKZV19oBjJZrenUD
	D+SnB5HXY90/Jjz3zcc96eF7y6w+hL4tzOvdw3+VqvqB8XSQAQNxIKfOWUGZCykZ1Rf0mOKUC8B
	OkbWN59VLgMd3VCYfxWc2uFmaZaejPZp58R3O3vLHXA0KME6dK10ikkvydJOaNMmIsN84YoCs8X
	VV8jDbzVOtCAoZiw12ZMEbwQv23K8TX97rSd1mM0FkIa0HFuJwbFPd0TiG3x9z25w8TWjxH9JD+
	lzdPyfixdnnywq1C0ROcdtPv0DWS55HZyEfl88a+utv8bOatL6fzYauvp7rtZbsvQI1BlULJps6
	Rg=
X-Received: by 2002:a05:6808:130a:b0:582:4f94:d9ce with SMTP id
 5614622812f47-585429fae7amr6280899b6e.35.1797854057440; Mon, 21 Dec 2026
 03:54:17 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
 <20261219-imx258-add-reset-gpio-patch-v3-2-73b646022b18@mainlining.org>
 <fvtqq2rn7wj3xwftlfutxnmc2gjf7oepshhoolxbxpa6yrmuj3@yzz4pp3w6cev> <b55961ed-6f45-4ebe-b2eb-90b704f231e5@mainlining.org>
In-Reply-To: <b55961ed-6f45-4ebe-b2eb-90b704f231e5@mainlining.org>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 21 Dec 2026 11:54:00 +0000
X-Gm-Features: Aa3M54oxEHyqZhpFn5X1HFnXizrzdALXeNI-jL9pL7yQHhXyhBwNjaMxAxUBMkk
Message-ID: <CAPY8ntBi4QshGfigjtTf1B4tMyWKbrvprk3xtXJU5A9xES8vOg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] media: i2c: imx258: Add reset-gpio support
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, phone-devel@vger.kernel.org, 
	Rudraksha Gupta <guptarud@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muzaffer

On Sun, 20 Dec 2026 at 15:48, Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi,
>
> Thanks for review.
>
> On Sun, 20 Dec 2026 15:32:59 +0100, Ond=C5=99ej Jirman wrote:
> > Hello,
> >
> > On Sat, Dec 19, 2026 at 07:52:35PM +0300, Muzaffer Kadir via B4 Relay w=
rote:
> >> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> >>
> >> reset-gpio is already documented in dt-bindings but not implemented
> >> in the driver.
> >>
> >> Tested-by: Rudraksha Gupta <guptarud@gmail.com>
> >> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> >> ---
> >>  drivers/media/i2c/imx258.c | 24 +++++++++++++++++++++++-
> >>  1 file changed, 23 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
> >> index 81b1e14320e7..aeeba41c35e6 100644
> >> --- a/drivers/media/i2c/imx258.c
> >> +++ b/drivers/media/i2c/imx258.c
> >> @@ -9,6 +9,7 @@
> >>  #include <linux/pm_runtime.h>
> >>  #include <linux/regulator/consumer.h>
> >>  #include <linux/unaligned.h>
> >> +#include <linux/gpio/consumer.h>
> >>
> >>  #include <media/v4l2-cci.h>
> >>  #include <media/v4l2-ctrls.h>
> >> @@ -681,6 +682,7 @@ struct imx258 {
> >>
> >>      struct clk *clk;
> >>      struct regulator_bulk_data supplies[IMX258_NUM_SUPPLIES];
> >> +    struct gpio_desc *reset_gpio;
> >>  };
> >>
> >>  static inline struct imx258 *to_imx258(struct v4l2_subdev *_sd)
> >> @@ -1129,10 +1131,23 @@ static int imx258_power_on(struct device *dev)
> >>      ret =3D clk_prepare_enable(imx258->clk);
> >>      if (ret) {
> >>              dev_err(dev, "failed to enable clock\n");
> >> -            regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->suppl=
ies);
> >> +            goto err_disable_regulators;
> >> +    }
> >> +
> >> +    ret =3D gpiod_set_value_cansleep(imx258->reset_gpio, 0);
> >> +    if (ret) {
> >> +            dev_err(dev, "failed to deassert reset\n");
> >> +            goto err_disable_clk;
> >>      }
> >>      fsleep(400);
> >>
> >> +    return ret;
> >> +
> >> +err_disable_clk:
> >> +    clk_disable_unprepare(imx258->clk);
> >> +err_disable_regulators:
> >> +    regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
> >> +
> >>      return ret;
> >>  }
> >>
> >> @@ -1141,6 +1156,7 @@ static int imx258_power_off(struct device *dev)
> >>      struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
> >>      struct imx258 *imx258 =3D to_imx258(sd);
> >>
> >> +    gpiod_set_value_cansleep(imx258->reset_gpio, 1);
> >>      clk_disable_unprepare(imx258->clk);
> >
> > According to diagram in "6.2. Power down sequence" the clock should per=
haps stop
> > first:
> >
> >   https://xff.cz/dl/tmp/d5d548ce86a57104.png
>
> I will fix the order by sending v4.
>
> If I am correctly understanding this, there should be a wait before
> disabling regulators.
> Could you share T1 time too? Or is it not needed?

According to my datasheet (V1.0.3 2018/02/19)
T1  XCLR Neg-edge - VANA (VDIG or VIF) fall  - 0 =CE=BCs

So not needed.

  Dave

> Best regards,
> Muzaffer Kadir
>
> >
> > Regards,
> >       o.
> >
> >>      regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
> >>
> >> @@ -1385,6 +1401,12 @@ static int imx258_probe(struct i2c_client *clie=
nt)
> >>              return ret;
> >>      }
> >>
> >> +    imx258->reset_gpio =3D devm_gpiod_get_optional(imx258->dev, "rese=
t",
> >> +                                                 GPIOD_OUT_HIGH);
> >> +    if (IS_ERR(imx258->reset_gpio))
> >> +            return dev_err_probe(imx258->dev, PTR_ERR(imx258->reset_g=
pio),
> >> +                                 "Failed to get reset-gpios\n");
> >> +
> >>      ret =3D imx258_get_regulators(imx258);
> >>      if (ret)
> >>              return dev_err_probe(imx258->dev, ret,
> >>
> >> --
> >> 2.56.1
> >>
> >>
>
>
