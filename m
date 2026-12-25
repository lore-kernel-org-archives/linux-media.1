Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171488;
	b=axqwRtIxJEytHkn2ICPV27RtGG9xGe0U5pADAxe495Xe0ar7E7QW781wI1emFMfdOKvQ
	 kJdrwRZO7SRg7Njj1aZgcouOvutljScRsOejj6OZ+wSnlM2wRASTCln8lSSGLUCSDgnXz
	 fMMQlrURIsqqniWNH4qFX0aN7pgwahxXItv3UoMC2dqpQlwaU/HyY0iXAxEncpfa35CrT
	 gU5LTs3rP3nogqXzQeGm8m9iBrGGA3fuQJzyPrCCjFGuXuugRXDRgu1a47rJ0lynVIwUC
	 VN+B5EedkGAYsN321nU6W+u9QXYy2L4FrFAr1aNmE09S22ktsocsm9pviV4oAS9kboA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
	b=5oPrS2+ZZdO6gqOMQ1p0KPKFE0F/BiaDZ9IpMzasddgQCOFsJZ8EBpNxeUNB3Vj2Sb22
	 +atGFSzuHvTkvAqQyIpz6cDp1oqSBYKNrghrpjrNkuf3dQqgKDNsmA6a9d20YtLn6EGzc
	 ymBFXwXgzQynbnBjHItjBkheHrM84X7lPbXKIBF6klUrnVdevAGzN5PEi3kISdKvZPfe7
	 6jUX1AQIamXZ58yAzEzVFs3LebuqsTiYM6OdPPuQ8hzHn/5AzCwyHmow7UUcUcQrxaEDc
	 mQ7lj1t4WtHYfYCPIBXhIbd2N97RRWF3KFKBMNy84mCpHeZf0Wrty0xXdxkZubqX33Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkfLgOOC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEE3606A320
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 04:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEE3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkfLgOOC
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681fc996204so2819873d50.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 20:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171486; cv=none;
        d=google.com; s=arc-20260327;
        b=UVgqt0qgNr+TdLQUDCFBtsTEYjXvhrv2wgmkn5ZZYj32gMfSVjiOB1RyQuvHt69uxM
         E/8ONBOQ9o0jXZIFVbajQoPL9xhjopXWrfcNv5Dy3FOVp8RWitflD//94tFHExZdvP5l
         HJrJ8w27jIXszksljEhgRFZ8pmfqgUENCdV4FzDaSeORtWEMo2y5srV2alZjxnLLa0Z/
         XzRc9VN2uUxcXewR/HSZ+fDcSpWebxSbhMuL3ta5k3HNhcEavmY5zKajcngWehbUdDhK
         4Ab5lXHsLDTsIH8tKITB2U8Mc4sB80upugheGl/N4bh7AuAMO3cneL+LP/0kGAhewGEB
         OpRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        fh=av5cpu2wK3ADJJP7UQkQ1bhueDPlog17TWqCXOLRMSQ=;
        b=PkClqFnrpyjIInoJ6iZJuYAXeJlVlh89ux3Yz5X23yXlZjqm8ie80O+i4uMp8LQgpR
         xAP7AlGR5yOWSm2D5BG+wdSehGOGRjVRGvteiS0S9cBCKaBL+fnHNk8FloK7c0zy52+t
         ps/sMEOJ69E1JLZbyRgUAsKHfEJZLSz+HkQClFZUO2TuGLoWg92GayEe0UNkdtVKDaLa
         HLAMoOOyDInI71YUOG777E5uxEHngGmVFgEcO2ThxQiZxEXgq4ghQI7LXonqDoXD7bOw
         f9dqx8Wwk80DOzJ3TTKDiL0g/JNCoz8G53q3CRBqQVOT5+mwtNHTjD419yln6oEBGyZI
         myoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171486; x=1798776286; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        b=nkfLgOOCNo/CXWR5hMvDit0D6XawFMZpKivzxbNQoXFP3yrOg2ocblpM2HsylxoIlQ
         tdvC3EX/+sTvoIpXDRxFw9YkDQmb6L3fmuC/9Yy2u0WqXajvNzqIlKUIbqKmgnbwy5ZT
         9dPQ7PjUxQru2zy/LbgjuquUQFL9i86TFsbqiFNppha6arbzZ72vdCz1GJRwZUQmfyuy
         xZXyMUl0gt3nkR0sZL5Mek99+kLMVSJC2U3v+5lowhgE+6qckNUUSJ/b6hMJu4DR9Fyh
         YWNr6kYW/dYm8LPg+76YwZo9jpMmzoxYjivCkVbIQopVVRAvxd6uMWQfpU8/BMZeCjCx
         MNCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171486; x=1798776286;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        b=2LYUjuSo/+YRlGvMe7QP3yWMb0f4YQEFh18YLhngrJy7I4h/vQOETermhxNgCpjkoj
         ThbzOzYzvdIXDvDLr94pRfUkAr8W8ZGbsDhn8LPo2W59wt9ijPK2brXa96o6rleVJ0Ot
         K+Nr5vSP4/EiW3t7JNE/iUdSjCMqXyvl5dNnjcaZ6DoEAy/lDU3NOxSevs6sAvUSQQ73
         toajJCwDd+NkAPmkfAS9TcCVLHAho64csRLHPuduM7CkTDxIUiiTIMcQMeX76eVrTKIl
         sSTI6F7IkcDdzRl/nFiZs/50euobmJMDbYj9DDivxXaMurSbbpjYtnXN3tsQlkzbZSZC
         zHXA==
X-Forwarded-Encrypted: i=1; AL+hErHp31TRu7p3LhO+0DRZG6QpClU+YxOMenR9Xoy0Nbwlbc70tJxMo2tHGxkpjHrYBYZArn/FJvq5DoD8pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrwZkvPjLDQkiDUwaD0pxC9BvYoxtNa3YCslga0MHIBgQQb6xR
	4Id/tCVDKpUJGMMhkQbiG/W//UQijAXSxPwxBdgMepZDj3wyVtZv7D68yZl4xI7Bl+ALa9Jtnn6
	H0vsoKFNQ7WLg1Qv68ZBHv1ApUWAMxxs=
X-Gm-Gg: AZFdTZeaMF0EdyC2ojO7QTtI2WKAAahVcZMJAOPdALg9qZix4X4PJs5qNNp4OdUxR/J
	nfU7T8+XkjXhKWeEW9/RNCxcpIMLwkHT3h6gKcgIJrEjOfg3kENPCjA2Tq3lNBlytRjw4+ecZGY
	QdrOdccycmCBsGflC1zbjrSrpPb5DjcOXe/sIWhTfbsEWyo/bJtZKxX61FkwOsb2tSuBCgMeByL
	66Ozp2V149BKBJ2LnN+sr7lWcdabOj8TKxbFfmH/qZKDzvsr/9oVW/qwcQPk1OY7KPrVOQcKelP
	tPqnMReWGPI4gPH3v4NKS6HRdJLHeFghBJANL5wCWc1FmQGL9Tl5TijoBcDAEFeEJUzP+ZABNm/
	DeLEFNv1ELuw05wuXMGjadtsxFjmdrnQglTnilkd+eKYKDWPQbpLYLro98f7zlmuI365j3eSNfb
	toX2H6kRY+hadJO79I
X-Received: by 2002:a05:690e:1209:b0:680:b486:e980 with SMTP id
 956f58d0204a3-6820eb52172mr3481280d50.74.1798171486619; Thu, 24 Dec 2026
 20:04:46 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:04:36 -0500
X-Gm-Features: Aa3M54qLscPMEvpfqtpgodUK-gTz0S2psHS0XKLlhngTdQ8VMra39F_YD0Qzs0Q
Message-ID: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>
Subject: [REGRESSION] media: adv7180: progressive mode no longer programmed in
 6.1.y, 6.6.y and 6.12.y
To: stable@vger.kernel.org
Cc: regressions@lists.linux.dev, linux-media@vger.kernel.org, 
	sashal@kernel.org, gregkh@linuxfoundation.org, 
	niklas.soderlund+renesas@ragnatech.se, hverkuil+cisco@kernel.org, 
	laurent.pinchart+renesas@ideasonboard.com, lars@metafoo.de, 
	mchehab@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

In 6.1.y, 6.6.y and 6.12.y, setting the adv7180 subdev field to
V4L2_FIELD_NONE no longer switches an I2P-capable chip (ADV7280,
ADV7282 and their -M variants) to progressive output. The driver
reports progressive, but the chip keeps sending interlaced video until
the next suspend/resume. Mainline and 6.18.y are not affected.

Cause: the backport of 46c1e7814d1c ("media: adv7180: Do not write
format to device in set_fmt"). It removes the register write from
.set_fmt because ".s_stream callback already calls
adv7180_set_field_mode()". That is true in mainline, where
f55cd3798af8 ("media: adv7180: Power down decoder when configuring the
device") and the patches around it come first. They were not
backported, so in these branches .s_stream only sets a flag.

91c5d7c84927 ("media: adv7180: Only validate format in querystd") has
the same problem: after VIDIOC_SUBDEV_QUERYSTD the chip stays in
autodetect, because nothing programs the selected standard again at
stream start.

              set_fmt     querystd    first release
  6.1.y    b24f9769693d  a19feb139702  v6.1.159
  6.6.y    20e3fe278b2f  98dfcb4c287b  v6.6.117
  6.12.y   115a068cd28c  f6405d5ea261  v6.12.58

I do not have the hardware. I reproduced this in QEMU with the real
driver bound to i2c-stub, reading back the registers it wrote. So this
shows what the driver writes, not what a real chip outputs. ADV7282-M,
VPP registers 0x55/0x5b/0xa3 after S_FMT with field=none, then stream
on:

  v6.1.196, v6.6.166, v6.12.123        00 80 70  (interlaced)
  the same with both commits reverted  80 00 00  (progressive)
  mainline a79543c10b20                80 00 00  (progressive)

VID_SEL (0x02) after QUERYSTD, then stream on: 0x04 (autodetect) on
the three releases, 0x54 (NTSC, as selected) with the reverts and on
mainline.

Reverting both commits, querystd first, is clean on all three releases
and builds without warnings. The alternative is to backport the
patches that 46c1e7814d1c relies on, which is a larger change. I can
send the reverts or the test setup if that helps.

#regzbot introduced: 20e3fe278b2f

I found this while working on a tool that merges stable updates into
vendor kernels. Claude Opus 5.6 (an AI model) assisted with finding
and testing it.

If this leads to a fix, I would appreciate being credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
