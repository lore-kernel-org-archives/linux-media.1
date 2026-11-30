Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053677;
	b=VEYQ99DHFP4IeBI4gBRGHFw5SmRFT9Imo8hww3/X9GEo/8kJBey/7S8NFQkWWrfRbX63
	 bkiHmY9nu2rLf74JcXEyLV226fzhdI8C89ai1OycuD2aLt1qj2OcEkg/FCFJiwL7Qn+S/
	 AxxfQqdO+j7rTfYEDSCA4YLmhttI1L0QkVnuzEWadU1/VEbaSuhmrOkwz2JCUsVecVORJ
	 TihVzfrMtsNDGnIqo0GVIi3g6adPXRM+mQM9P8Tvsbe9DCBHhykLptoH9yARQPVT8+0gi
	 7g6UKCbxalgXCLSYOC0R75gthCtUOYHESn0PSHBFsvLWzE3D0mCZJu1R/SYCdB71Juw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
	b=Qev9wXZMaA+2rzmpXEhsEXEK3V1oIOONBrGAL18Xhh0X3MHOwnCAuA7Uykoa6ibtt44P
	 4bMU6jyJogt/eIM4NOZBELg7GgK3K2+fzxq7lrxC5N32hTJvdXRwehj0JSWPafKglljkm
	 zvD1D3r7cE/UXKzqj0ieR3FNu0uWsG3PmdO49WEfItfjvYscBPpwGQlenHo4Ywh6QvPNz
	 whmNZPdJRxKLZuxnQlKiVfagZpDNRvTcOHoWwAG4iYHQu89SjyLInPByQpjLEBkWZAbyr
	 14LoPlQUeeW7U8TvW+KJIkn6f86T3Ex8DSYu278mevbsvJCfZ+/tGJMOAA8QaeJf8zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=AoHcl4GR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC31A606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC31A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=AoHcl4GR
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-43bf9548df4so10088640fac.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:47:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053676; cv=none;
        d=google.com; s=arc-20260327;
        b=oG2r+7TeTfe/lSISRJ+ZzV8YfMTvjIiu7aVSn9fcqmaKLpYaRa4y1NOpAJlfXgFcMu
         IPKPUYQ6C6rT2ZG1x3JlEophkW1w6JX1V71RMsi/xRdrkdYE1TWPpk1Szxq7w1RzIysv
         Pp4+QfG6rLPoliXzGzGcUfasS0LT26SK93EeQGQ2Sks0aTpQGYmMlfElBWJSpzQfF1Ua
         7WRN11CIzdKBQEWvK1BxxD1WXq61D1/GQnFwuEb656cSvl28DcVgm34qHXH+wH2GXs7M
         uS0T1dMgVMe0NWsCjYjJ/oOamvN0zD2gkBvx9mJI9h8X+mV+DiPIsqsrZyrQ0GCr4Jwq
         PIYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        fh=JlTl35ukYkz9qCPksikL2U0XVAAWEnf+2ghMFEJG1F8=;
        b=nusmWO20tXYEKq1+zioTC4DNOc99YkEn/82hRW2QF1HeuWlNgF3IPaZ23XumHVWPZy
         wpi1EzSPy4P7dl78mrJgOqJO83OYRwm3xPyU31EA6Nzb0J0mbe4w+yYUQvS1vd8UkQ2T
         ZFRZh9EtMBY+iGF2imbL5lrD2rFoA4fZqPNMEEC1UXHTPjeJ+/nY4CgfYGlBftj/iTcK
         7gf9gIKqyMkX51n1EsWGk+7xhTQMQzbRpZTVsyxxFXKTPLRDFc2JBkezZFaxt6wje4Tp
         V2caP/7lK603SDiQdk3lBZ9er+EufCVoD4Z5YO/rUsB/kcwmyyMECDPxFl0Wn50CUP27
         987w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796053676; x=1796658476; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        b=AoHcl4GRO4DiEXkXI/hbW1AhjAyAYSu9G7CvSjgpJvFXF9ejDCEg2qd1hm7uiwPaQK
         yCvIrCIUfKJ5Pv/4jBXZj3dXlhg3piXmwyMaaBw58eHUXdnRs3tzCaIIQu9VK0MjCHnx
         15YoDxEuHwsYLTqJoYwZ5CqBanp1ldKq6dKPtqyCLUFWrYtMUoOceCSt7Lbs38i+sbPg
         7A7oSQnv0jup8PZUOEC+0c+u5KaWMzpKxkdqdWz5BYxo/cFma8fy35NscuzAs3UMUxN4
         LtmQTdgZ3cItM5Jj/e7l6wsr7O0bhtw7hqNv4Z4Bzt94hR4hJB5rJbn3bew7tqnp2Y9Q
         rq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053676; x=1796658476;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        b=aveXuW871X78ovZuHFo74B5umq9KIYdSjRQY/mUr8H6q0jzPPCHNkP0tg5Job3XuAy
         FKz2HHCZ/9K/v2dEQWsOwYImQxWDR22CdMfek0UdpsHW7NoG49Gdky9tyZy6bIMW4XD0
         tNS/RZNCBz0sD3/5DcZr6b7Gjg8QPLtD1Z9vUePb6mnvaIjVx0fwbSHiQZwtyrNrc4pt
         oYYy0KycKqZhzlm5VSN6dJJkZdTF4KQQ3xBZkUWum29gG76R8xn7H1CmzD775jlXnOZW
         9AweCdtUQlEV3j7dd8TCYKQurCjTWo5/vcvFxPKTUgnEAtx5IwKyJJxt03JjU05L+aTX
         R21g==
X-Forwarded-Encrypted: i=1; AL+hErFsZho9Bt9i0CAEDTmnqeK9K5OQoTo6qvTXcdPcEt5n0eIfjV26GDwjuKBq5ocCjGvd0hK1KnD8zkOXbg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8glY+FG4+gfVQBKcOe2+JzpI/Le+FyIzMjxdzvGNXzUfaTVJbV
	MR5KkEAACg4cd7Uhdr/BR+SxaqFJfZohTiDo8cmfAUhtDokmgbJM8E26y1GEePWZeFvPVDjBwb4
	i+VK4oatoiz5eepMMAHypXoPLRxf7ofEp+9LfDqi5pg==
X-Gm-Gg: AZFdTZdiC/R7RTk37nkx4I4ddx8YwigVkfwquqEHhiu4xhBN6CEGNCoGFQ4+rUIoTIh
	P+LeoRneedGcVq4LHqKQ2ng+D/GjMqd4mDRtKx15YOccQg0JQhynmEuKxTIPBWE/nj88dgBkrVV
	lvkR1lNNqA7bLej92M1sIiOixFL2GbkW6NaMzTb6Fny02aZVCR2SeQV3dYv6Pnq5Uxk8EYsb7dS
	ZhJaOODdJPlOnsXthuQ3N1aXwLfyMVIgKYLTZX3Myz/8zHWnxBO11VCaEC1OUY6dIg5dHSO+cOn
	zESadWeYHCJ/o/htwltNkoHsazy9AmuR78d6StiotkQUesfyGZ5999dgaRaiz1DsbuQMDii76t2
	DwFqAD9XSmea27m86RPBOmQmXmNrvJfuxrvQc0xMG8RgJ5poV8NP95ebzuLJF4TptykHW+Dq7Zp
	on3/xYxt8XrYPM0hTu98o/gcy0DSoyKapNnHlArrGQGEeDYTigoq23jFRWWZP2
X-Received: by 2002:a05:6870:32ce:b0:4ad:6718:e6ed with SMTP id
 586e51a60fabf-4bc829917d1mr31624295fac.16.1796053675841; Mon, 30 Nov 2026
 07:47:55 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-3-b33a1332fdfc@raspberrypi.com> <20261130024638.GD4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130024638.GD4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 15:47:39 +0000
X-Gm-Features: Aa3M54pz6mV5dRA8E_nIXf0tWpDGAZkxe8Y095FASPYbNtN75RwJNF3L8KZYesY
Message-ID: <CAPY8ntAED+U0R4pJ-QEV7XpvTEQrQe46wfXWXk=jE1=Eu_0SVQ@mail.gmail.com>
Subject: Re: [PATCH v7 03/18] media: sony-starvis2: Always program the sensor
 in window mode
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 02:46, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:24PM +0000, Dave Stevenson wrote:
> > If the requested region matched the defined active area then
> > the driver switched to all-pixel mode. This left the possibility
> > that the active area was incorrect and not reading out the area
> > expected.
>
> That would be a bug in the driver that should be fixed, wouldn't it ?

If you can find documentation from Sony for all these sensors that
says exactly which pixels their "All-pixel" mode reads out, then
you're a better man than me.
It was partly self-preservation having got it wrong for imx675 at one
point resulting in weird images, and not wanting to go down the same
path with the others.

> > Switch to always requesting window mode to avoid this potential
> > mismatch.
>
> This simplifies the code and (hopefully) has no negative side effect, so
> no objection.

No negative side effects that I've found documentation for.

  Dave

> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 4 +---
> >  1 file changed, 1 insertion(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index 134fececac5c..31aa1ec6ba40 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -923,9 +923,7 @@ static int starvis2_program_window(struct starvis2 *starvis2,
> >       int ret = 0;
> >
> >       cci_write(starvis2->cci, STARVIS2_REG_ADDMODE, 0x00, &ret);
> > -     cci_write(starvis2->cci, STARVIS2_REG_WINMODE,
> > -               v4l2_rect_equal(crop, &imx678_active_area) ? 0x00 : 0x04,
> > -               &ret);
> > +     cci_write(starvis2->cci, STARVIS2_REG_WINMODE, 0x04, &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_PIX_HST,
> >                 crop->left - imx678_active_area.left, &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_PIX_HWIDTH, crop->width, &ret);
>
> --
> Regards,
>
> Laurent Pinchart
