Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505742;
	b=TZD/pFN4eOccGhdtziL7l5XikvikkyOzDokJEHxR3s0VYzc2zn75eT9o1SPG7//xfO9f
	 NjEJJJMJGnj74TaUBdzG3NoaFI8wyJlmA6vWEHPs8lWVwPwzvEmze7ehUSLCbvNDajt+k
	 rUpqJdMJAcvvC+dpY4FpsNiXZvLeUaYmx1QNl0cM2kIrplQUjaA1PJ+8cXRXxzHZFOSQN
	 KN/IZdfwD/3gUGRo8fKBTjuQ89SEIihiS7qZJ755uh/jMlDJV/8ac4/0QIr6XGqE1ACjL
	 oBSJSjeFpSU0vH51WK3NCN9gJwliCmp9wk9RxicaR+GaHJZwqjjvCPwd+RaH/6c8Vgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
	b=zTNCcWfKfupQZVHjLL/90TUNjEKBOr96ba6LS2RFBG2ZqZ6mEGWRhB//CFthgqz3zJ8T
	 QkS8xthi0XkAa4uwTs1oBixk9zZxfYFt6oApOWpTSI1vWyIjFusJycZ4BfbOyTnX3rMke
	 DGo4Up5ZaOBqKN2ALn/cdk7MbK30Jl35SH8XViqJZfv0nLHhSCLVG+8O6GHDav/JYHwet
	 Do+8rG6dt1eJlyUO4FWA64129ZzRKE5JwropjIcXM8+W7OUbF1S1Nic2TY7LKjyxLGVnZ
	 vpsc6e8E/wU1aehh1En4NFEZxP1SCNRIReYOoqqUXxhaQn/s1TMkSg4u5Vo2siV2rMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=I385RlBq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50D5606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=I385RlBq
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-722d0f567c5so354064eaf.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 03:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505741; cv=none;
        d=google.com; s=arc-20260327;
        b=qp94f+aVPNt8U+0N3Z0K2kNQUKb7PeMEjrJqaFwSz5C+drwDTn5fIe/yQYSo2+8age
         ynPjYPZnJBDy2tZ/J78GcZONDR+MNldahKH0x5TlCTq8vlnMAgA6vOyNRRKyb3uRK2Yv
         ElmiN6N1MzS5bj/cOR9k84XvfSJ+u27xc7j4MJjz0LTRN3H7YPNb1GVIN2CsKxVA+iCN
         zf/tk67tiC4cVhARnWMRbwO3zTTWYt8ZuWoM2+5Qgj8ofUddAVMAh5m8XeE7AXPl89Z2
         4QSlMD1W/25OVpdqoaLAi6QvJT1Guqbwzreepl90cbY40pHoJRz9TUtSApyDsTeplMYK
         eXAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        fh=yQ4fygL/ADbEx/jgDTGT/iMK3pNXUqDhvhWZ/TaxOys=;
        b=dYcu2qF06yu5gaVfgSAUfZMSn5UucjTiahBTRj4jdKGISFfFwKfhmdIDTZ+7W/Esxn
         FqIHw6EkkW4o0OpuvNtfT+hLR5e9pocOJ0pNJo2Ihazn+ufQ2kNyF/zoyRDkOwoJbLQf
         f0VeEudirkxMKMYKA/h7qy3JrZn6odNr3uPJ1fLmrfYKScUVhkYJ9evaa6TZsI0l5jTZ
         2SOEUI9AoTrYJaAJnhWZYQELr8TgfdPZIZ0Puq5PXRXPYk8HUOPxK56k3YbGb41F8Js9
         TrwCpwjxE4p83ayiH5L0h0mQFx2hZxknHPoIcQofBj/X1LJQIhc10ea9PKkrAi3kcqch
         qx7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797505741; x=1798110541; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        b=I385RlBqR/Trgp7twqYgzLBM1z9dXrdrv64GMhX/FFniHJ2wIApTVaREY9yyT5e3e3
         vsUsLcnzcEvCjlWZsNdfA2hTqjJTQfRVoXSmEUzhS/Ov58bbzfTmHGA5fAVAtUM3rRKE
         Z+gznUEVHEKPWJLqMBIDlPZmi0+awiR4BXafcYE1AIBR5yPHBVutOc6B87cFwVhTZE2M
         bDQUjV8nWOxALQtFPDlbYnTr3AIlfFz6oUoebJdjweCndE8MkOTicWMkRpSX7Jd6cAk4
         XxVLoifA4Skh54lA0MlpcTEJCTAHUYeK418b/4y1awQ6Zhu6s89VNSxItVpDXlJsg4TK
         PrNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505741; x=1798110541;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        b=w8QlHUL3BxHvs08TfTRanZjqmSHwOfN3OphDZZqCdLX6Y55W2386d8lPEWRtL+z3sK
         gwkEFcgymjm9D/pwzKEmfIfCXg4sLrEGLhQ3eJ5aeZyR0zL86gwEyfEWWGKK7MKSCA7v
         oD5f/K63lID736ZpVz3jr0LhULZsuMcGbbfqvx2ZuE5YLvJEubwxSwmI3NpiGnJqImai
         eLTf8A0KH8q3y3rASwDRG8YfOwY0dct/vmx7m4mvLV1jXbwYXZtlcDm6V96BODV2Y8uJ
         sAtYo3rEWgUJNrKz3oFOzFTYHR4VeEpvj+50LnqTc/ShqVTHAhY5tBOJR5QLr5MRk46q
         ihsg==
X-Forwarded-Encrypted: i=1; AL+hErELEYkmpKlbsktYY+qxAxQj1i8pEdMVKMSUxfaDSdYiz7X54YZoQjQqzIIP0aXCBaLYo7OphmSCBafNLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgQYDWg6A0XYWKcm4vAB5LUGe+uhE1m9ISziIw9BpoIzMDgKIO
	mmtMeR72lpExaueig8Nus0lnm6IsqMpbXx33uX1IjNFOlnC64DdFdKRTro4Na7GKJkh+LssIvpf
	9cB76x81voNoztJQXdSOgD9kDoInV36Ry6sGGpnLA0g==
X-Gm-Gg: AZFdTZc5Y12UGZq/m2BaMXAFzfEt37z8iFhP4sbqz2cy+9ipwywKDEs3uCP4Jy+fUML
	cSHZ6yF33baFTvV9x3HvCzntiFX50M/WlFMq5beicSP+Hke/jDrebePSLSSM2C0ZkO1TR/RQMfA
	IVJIvjRx1+uUiOeN7qdDh4PXP7tdNCZVW48cjABr3WAiXHMh57H6qVP6+y46EacQTp4WRUx/PKr
	0aZ81cF6aNrNB0NI1zENa4SmgMWgIK6IzA/Os7VYgSa22GnpxGnQhpA8YAf9ynrWZ4M+0ROLeBq
	+YD0AX/OKNC6Snu7GkEkTudW0sJKUevTFjQe17jOxlIVssT4gZ3AQSlPWugYByE51n042NDPjQV
	HGB/ycADN8bYHn1AO6HJVy/yql762Z4LGSYHuZ6Pw2hQrPn4ITJYRCEt4H1sjbW20gZ9ee1NJ1d
	Hc/+f+DWEs6i7fRHTfyop4wAFIr+WNnzkzEyX7c0R3z0fVj15Wtv9klVSahncFwiOv+3hompdzp
	A==
X-Received: by 2002:a05:6820:c5d4:20b0:71d:fd5d:2a6b with SMTP id
 006d021491bc7-725e1d8ff95mr601990eaf.72.1797505740610; Thu, 17 Dec 2026
 03:09:00 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
In-Reply-To: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 11:08:44 +0000
X-Gm-Features: Aa3M54okxQZQm6wSdkO9Rwo_9dCWA1ms0UNu4w0TvUdCcTgQ9pZZYiSRFOM3rnU
Message-ID: <CAPY8ntBRbxbGEZiyF53tF2dQ329yw6P=Bp_ri_Pbq5Z+M7ET_g@mail.gmail.com>
Subject: Re: [PATCH] media: raspberrypi: cfe: Fix the compression control
 register value
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Naushir Patuck <naush@raspberrypi.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Alen Karnil <alen.karnil@ideasonboard.com>, 
	linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 10:06, Tomi Valkeinen
<tomi.valkeinen@ideasonboard.com> wrote:
>
> Capturing compressed frames from the CSI nodes (i.e. not via FE) does
> not work, and the frames are received uncompressed.
>
> The issue is in csi2_set_compression(), where the driver writes to the
> register with the aid of set_field(), but has the value and mask
> parameters swapped.
>
> Pass the arguments in the right order.
>
> Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

Reviewed-by: Dave Stevenson <dave.stevenson@raspberrypi.com>

> ---
>  drivers/media/platform/raspberrypi/rp1-cfe/csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> index 66d0dde6d840..9138a5769fb9 100644
> --- a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> +++ b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> @@ -304,9 +304,9 @@ void csi2_set_compression(struct csi2_device *csi2, unsigned int channel,
>  {
>         u32 compression = 0;
>
> -       set_field(&compression, CSI2_CH_COMP_CTRL_OFFSET_MASK, offset);
> -       set_field(&compression, CSI2_CH_COMP_CTRL_SHIFT_MASK, shift);
> -       set_field(&compression, CSI2_CH_COMP_CTRL_MODE_MASK, mode);
> +       set_field(&compression, offset, CSI2_CH_COMP_CTRL_OFFSET_MASK);
> +       set_field(&compression, shift, CSI2_CH_COMP_CTRL_SHIFT_MASK);
> +       set_field(&compression, mode, CSI2_CH_COMP_CTRL_MODE_MASK);
>         csi2_reg_write(csi2, CSI2_CH_COMP_CTRL(channel), compression);
>  }
>
>
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261210-rpi-cfe-fix-comp-5ea40ad362c3
>
> Best regards,
> --
> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
>
