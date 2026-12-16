Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416902;
	b=1NUEzCLGWac56juCSNf7lVrbgjvTj7Z9TW/jpMSrSWpyferjqSQyJkYfZUvvlofsG22g
	 PjMlqew6ZsSnBim9weQ/P0sIvZz6As12+4hThQBbql5sUy6Rr7EWQp/wTNXfUpjT+fUCE
	 5oRjZn4qsJ6hx2zvGXa+Zd8mTESN21HCE9VB4MYmVza03lzCmtJ2GEXFBR2Lslk/J4gZc
	 G4dMEU4gyi0eGprGHmCsds/GbYLszyOLMp8Jw073GIQH2oXmS8J9q76OkgYwpd+3vfJOm
	 iAexAXrkCgmRwowQjiwYZGGJHaNQ9l87lB029qqZahGPbVgEiTMAyCb2SwE9Q+MP4Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
	b=njUPcCrq+2XNuyExQIHOIo8HA5RoEZ4F/mHfh7l4Rttea0h44mSMxyH7ux8ZFnaeUNi0
	 uwI1jnNggbyUs6WHd9ZRBhEf3qVBw5HRAeYIrHUolcPnXxXBTOVC/2i6MCWW4EmeFt3/B
	 fCKxMlUtngpqh6+dRnwGqLx3Ct8Blm+jCv6kifHysZ8rXSODr+Ag4URu39TTVUywjXjOX
	 ZN6o4xB5nFmhmFX/Wf1t3VmCIkp+B30u5GietTVOuxO7Ksi6tDN5RfM+JMrtJ1jCXETx+
	 yoXOaHHdGnXgH/TXzmvGx9GYkGgZhVxNlMRZxTCyH197aCYeQGrLpYJabciLXzO7hIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WI2h2Vg6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A136606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A136606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WI2h2Vg6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so4455686eec.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 02:28:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416901; cv=none;
        d=google.com; s=arc-20260327;
        b=dPCmKZ+BHUgjdc6GlVphVe54yYY5MCEl/s/qf92WLww5cAjH1cnl692l52/GEILM8n
         DeeWtTEBBXqa/xokSXCToQjuLvaCSwDcXt3Cnh1TsXNFaW0RmvpWoaRhcjrSvnOoEc8q
         o+AtnZIQgTY/WYJYWiPPxyrL6Sx8/6WRa0KAixRzBhT4v9HPl1tewZR5xKdbEfbK9n+Z
         0t/jowrY4UP4nWZq/wIktHibDgA8cAgxDIB2dDoSl2azy/nTaTrP+4TtlTmaJwzvwVfD
         5sq9JphuFeuDu+98sSn+iu//2cXkf529kfL7fNVbPSDm8xqsjuoD9ATfvAOXdx4MfYhf
         goFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
        fh=8O1ySD96qKQcBFu2J8xAQm30j6ghQezUhR4j5hvy/OU=;
        b=avmM0hVk1oYwaolhi61N4xi6jjODfgjVJSq9seVh+Qz4ls65c/77JIb9ycjSBX75K3
         AvG7pRtO3muYzVySRyK875v4l8lb5GQ4bzqBzxRrULKimjW2Bwb1xg6ME2vaOeiahAqP
         BvG72KYzm30AfA8cJJaOauxxSn1jkDXtE7Xp+jmF6oVLUxWVqegJ/kfBUhyICbpPcdlR
         JDsh3JBL2cMnJBq7mOJ4RIq4akBqD1EmMzdrtbbGlMmmY17NWJ61+5HHMWZ8eAEtjq+6
         FsJfLB0qpFptACXU+6LYE0e1WnZQh8USCLkwawobCd0zy3tHoHSkFHNrjsCHnmtbJIUh
         ZV2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416901; x=1798021701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
        b=WI2h2Vg6sDy6ikANweYxue+3YdMpeFmNIfwI2juXOGk3vcJqM3U93m/WWR95FAejIU
         09KzxlzPyUCYuXGO1iYS+59BcFycLUqXs7xJ85K1DYn1hklCWtxGFvQZKu/ri2kVDJlc
         kYwo2srQn4GqgStPSQNTzyrcLGdL9zQ3ygXAsxf+uBwN+nb1EIDPYTM9i5XedYGiysbK
         +OD5BhN24ASlnvrbrVLwR7fli0vtS3/RCgGoAPiRKdkjtLrsSsq6LtGTte2rRNsle3Xw
         lOknmIQRvqu7rMR3DN3+qHWM3K4q9g6Pbuf1Nl50SnBC6q6NzIcuKC5Xi3MRPETG+W6o
         dX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416901; x=1798021701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
        b=VpJrV+pCU9DMjE1LRxk8qDV7lZ3aXmJWxHluv89uwq/9QGeu7t6cxXkXJMs0k05mgz
         PCCpbGE/raabhG5J2iMMGmON4AWhtnQ50y+6hP0vAUvT+bJcZSXnGafERQYWfl91yQjq
         uqVe+KbZH1T9T7uXBIjz0BecoXPzg5lSjgHh+NzcgYW6AQHKBPLFXKn+gqDiQvVMsEWn
         q2o3snKJYaAJFwRDZ7GHYRgE+3PLrFmDD/dw1kOsP+IlfzSP0Xb1Wa42ymCGPlU1Vfou
         U02I42y0wqHap5jrk7x1tQn8cDfSmmOQJQARnnp5ZpY09+RnGSGddVNNPdekwKyjST5T
         HXIg==
X-Gm-Message-State: AB4q+uHtp2TiH0pZnM8C6szXZNmOB0B4cZn8k5U9nJ/VDmpvNjYswDT3
	+o9FGzrvfZFHQbRGitdD6Gf0L7KIHsGD95bUnuIDC6SU6K003Sc3YGoTRX6kKJmbu5J+MGzDDiA
	e7GQ9t6STGk3WNiRh86hreObAyiCvBPo=
X-Gm-Gg: AZFdTZfl+R+hqB3BXEc3YcIaD/okrsnlTSIFJ9WyJJsFUz3b/QItCGQLfeWN/U+tKZi
	CYwAH7P8waPmjI1/Q8tssGrChfwsbjBk082COFH8MyDc5ockwGDKOm3JXt8WeZyTuwdZLc/pBo1
	27eKltA7nf2Tulx/AZKscypqn8gMliGK0WVMR2ox3y44t7sSP56fzhhHU7SOXk+Aqm9+TkKJ5Ng
	KPI/ksFslwxZlde1Qf2y3d+EFumWdXQ+VP0jNQXViXIlzPu6flxHk2gmWr0QZQsc06fwJsgnySJ
	8mz6V1mq6Q2+ApVTo3z8LlzCEU/tBNBjcsbRTXVSUdygiztqYYPg90eT+KAwUv2c83IxqaNTpqd
	5HE7JpSVOrEMd3IhiFyHgu84TY2Ss15noOdpn2vk7I5rRUTR3EvoPUauAvq1MrAts19NPzeOJy8
	ko7mA0s8wJ4VRIrxFBG+zXifWUJSbKzgFbXz9G7wlrkr0H31yh1uYdDR2LIg/7f7n5GHiam6BL
X-Received: by 2002:a05:7300:3b21:b0:386:b3aa:77f0 with SMTP id
 5a478bee46e88-38a576a133emr2377806eec.18.1797416901310; Wed, 16 Dec 2026
 02:28:21 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211134049.164951-1-clamor95@gmail.com>
In-Reply-To: <20261211134049.164951-1-clamor95@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:28:09 +0200
X-Gm-Features: Aa3M54qHdXa_iujjdxVZY5C5U6erLI1GafFwccTTeCahqal8clGqLS9PAOHGF6s
Message-ID: <CAPVz0n1Ev4vowaM1G1emD9NnUnihp4w2bnZatTULvSzHMzeMOw@mail.gmail.com>
Subject: Re: [PATCH v1 RESEND] media: i2c: ov5693: Implement PLL configuration
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Daniel Scally <dan.scally@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 11 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:4=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Currently, the ov5693 driver hardcodes PLL register values in the global
> register sequence and assumes a fixed 19.2 MHz XVCLK input, resulting in
> hardcoded link frequency (419.2 MHz) and pixel rate (167.68 MHz) values.
>
> Add dynamic PLL configuration support for multiple XVCLK frequencies
> (6 MHz, 13.5 MHz, 19.2 MHz, 24 MHz, and 27 MHz) by:
> - Introducing a PLL configuration table and ov5693_pll_configure() to
>   program PLL1 and PLL2 dividers and multipliers during sensor init.
> - Dynamically deriving the default link frequency and pixel rate from
>   the selected PLL1 clock rate rather than relying on static defines.
> - Updating VTS, frame interval, and V4L2 control initialization to use
>   the calculated pixel rate and link frequency.
> - Fetching XVCLK earlier in probe via devm_v4l2_sensor_clk_get() with a
>   NULL connection ID to support standard DT clock lookups before checking
>   the hardware configuration.
>
> The new 19.2 MHz XVCLK link frequency and pixel rate calculations match
> the original hardcoded values.
>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
> Tested on Nvidia Tegra Note 7 and ASUS Transformer TF701T, Tegra 4 device=
s
> where this sensor is used in the rear position.
> ---
>  drivers/media/i2c/ov5693.c | 194 ++++++++++++++++++++++++++++---------
>  1 file changed, 150 insertions(+), 44 deletions(-)
>

Hello there!

If everyone is fine with this change and have no comments, may it be
applied? Thank you!
