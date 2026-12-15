Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354280;
	b=00mxkCuItVMHQoKwPoaY1fnZc2SB3cWAyp2qQMJJ+c12rSft8JrYZYSimcqtk83/g6XP
	 6FMHn4f5A39jYycybTmGXvDpZgVYzmhJi9WxicUEzpJozCooXw3frYtKyIm00g0Nh9zUO
	 l3SDdOQ/fzV36CuDndn4aGuylgLuJ6tHC5YFEfn3l+a/61XOmEJlAJMNXstoC2To/DRad
	 fjHGMwz3e70YuaJGZmZi9PxJ+TaaOl4bAj21BmBaKXg8Xx9mJJkXDdgT6F39nTDuem626
	 OxWAXBkOR2w/eYGvRlSVpfAjervnk/m+FJl42JLMQ8exqDzkUpBLniB15cadHOVJaYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
	b=HMNwQPK0kk01SkCIajOKv2OjWMaoZuSjscd5z8myUsLu2gGjZPeGRbM7S/nu4gC88p6Y
	 pUXQrOKHUCYf59u8eVmWDfhCq9rSoSmyWEVg2AafFdiadHFob1KAeU3sGXlM7fazZq/WD
	 oO3ZZezrRYqzDxmFOBNuqOx+/bJ2acdbQS9qDjGFaWx7YHmWkSyjL/LD4AEFVrc/3FvDJ
	 1+nQJs+d347uaLtNu3U6p/tkNKb+Xdl/Xi9jQGT3rmgBXKy+Mfb+ljW/sImnOUjl51e6b
	 OyGt0YLX2Ry1cfQE8iRMUByCxhVOPk/wDuHiysciLEdBrYf/lJhmjdTCJSgp+q6Nszg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F55B606A322
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F55B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0d126f631so10082317b3.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354278; cv=none;
        d=google.com; s=arc-20260327;
        b=sjh9fLoD66tuNHXMy5DOBIfo3EAm4LzJ795vAr/om+bHnGgmRI5+nyycbOI+StcNl9
         wPFbgguNJvbu2gAHIq7ymVU9RVMDKhsdDNE2g+CD490FDKTrNFA1CGRx6fev7gU7g1xf
         yi3Lm8DaDN66iAIoSkgbkPd7IZtBmeYrYdZkbGkm+lOAi6Yf9g/PFm24iHbifu6ezCin
         mSD7sJlu21xCw4OjlblTvwRKQeKWTg4voN2iSPy9AKhInDg4hIARkGDQktoxpOdHTogg
         9OqAkdh0IG+rp8Ar3yE6+XzLpNchpLrzgLSsGgGxKWGTQoe2aTar7GhCHdEcKx1PtZsS
         V32A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        fh=DK7yTt2kqHzGjGCMx4lK/2zb5ZZCGIF5RqNaZ0PjVJc=;
        b=Al34BgrN9F+o24Sz0Qonsm32/pk//0JrkivSDGaZJvMLvarIS8K6o2Sp5bl3Ga0Lbr
         oN6luuPUk4xJZ3OppS4gqZtXcDo9PxROeSG9+2QL1L5kFFMOa0nflaMnuC5vyGR473+N
         5Zea8KJbcQbGDTbwHXbQo6Mo58miidxijqBMFMDZxtumOZ+8SinwfmMnE5vYEFpf+EjQ
         I9tzTWbdOwejHCR2W/BgufLjEduiAr+IkKMYTkVbVuqyuBr2hieDqbSMBndIgiohp3P0
         oXLseMOVoHIiFsgcjX+mvehgfVWqA6XuQ1QNYHVmcnL/Q9n2UNzZEkoQyVmdQc0I/6En
         sR0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354278; x=1797959078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=sclNsfLTGWcWAzy5On1oUZhSucUaSrd7DEoE/TFXSZTwPqE2dwhz9bvjjKuLeVGAL1
         TPPrl3d1w5B8o0xVxcg90qzE3iDGeH5YtNAFzNO1xv5vQd9WxWTqYipVfzygz48TGE+u
         adY0jfRXf4f+0ZVtAdjIky9j83opudRLJSzquUzh3m/NNjTfcDCHF5Ch9S4PMFq9JTYF
         CEqrV2nOMv81FC5/DLnzt9/6TPo/AZVeojLG58aczOm871j89eltY5ABddt5pF8RVt26
         +JMLdI3QXtxid0+PfO+jzDJkJkcASmAtWVnbQAKC2vn/NyTtjnYMCO/I5RqPynjMrm4u
         Rtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354278; x=1797959078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=LohqAqQf01KA1zhAAaxm+MQilz7Rmf1h8JgEBYHtFA/lyYyyUVggxP7RmkmljGKSrJ
         vLxtXVpeHP9qbOIidjDnbW1c6Ei8woBVX22iw8Hyq3T7TIFea1kLq5YGmdJQtzUkBzjL
         CIAoZPQrv9ILcXJYMxqaXR+YRrcCXVJUS6hPFxpFr0v+5XTVUBaAhHj+Xu5UV1MQe6sN
         XzZ8KFyEMSKR040U7daAyrwJXoCesQ5zsBPw0Ya2rrjrERy6NL9+mClE3t1cfeT66GSO
         wYEN857zIfRqOmXc5QskgAytkccIp5SYk9W83TjWStlgJYW3O59vMPEJDEEyIz1WA/7h
         MLCQ==
X-Forwarded-Encrypted: i=1; AL+hErFa6jyA3nvR6gflzjQJ82zJgVQ95kHBW9TqLpzzp4sT2FH640J5uNfYBrLZ+beZHbObZyRaK6TZS/UHEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVdErQ/BYIwNZExxvc9vNOezD4zz2yV+ia1GB+6eGeZkVP9fFa
	uyUnRjRa/hqtH2ddiOzqzlxO/3dPMWMIlBN3mfwz9BMYshARhUXEdKFnEW4Jto7w56i+AgCz+Su
	zKHShfHbmyv4PPpCN6pc+dluOtpYizs2pxC74iWQ=
X-Gm-Gg: AZFdTZdsHwI3lciWP7QRmrl0q437uidqgPVaV6AJtHHPwILArcdsUAEPR2EFeH0Xu7/
	xPJbF7FBkqJwGkjn+qcd7WfelU4DKZYlJ6QQ4JylP0KzKGwgjJo1Bo9cuv4lDVxykyZWhhIkMEE
	QpOJXvNCYCVnLQQTe+shnv2ki6qhk8jow64ITqAJHJYmI6QWerX84VebfUo8AZ/I/mgU0QFheEc
	GWAtS0v/dn9ViRJa7iL6S5RuV+q1M0g37CqSWa36PdGid+5tjkPLeqlWo+9MO/ZUmxMXBXzT+Aa
	5knkjlwYnvE2VazztW9hjqtqBTZaPWIK9FFfDt0BGWD7Mv7+pfGry1jdDHaoD1LLguDhgPeDOP9
	z9cLzT5BD+kCT35mBoTCcq5o+yHvfh8XyeTOGC0EVcWdV1EGhDORmXyYMLZFwphkoC6e4nzqJTu
	4v
X-Received: by 2002:a05:690c:c511:b0:8b0:aba3:a3e2 with SMTP id
 00721157ae682-8b7778546e7mr48112107b3.37.1797354277871; Tue, 15 Dec 2026
 09:04:37 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 02:04:28 +0900
X-Gm-Features: Aa3M54rk5l6nMOUW4CJ6mig4X6vRR1xDCKpM_QUr0cxnu95fanPyG0kI2o5r1WQ
Message-ID: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
To: venkat.yadlapati@yahoo.com
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Sun, Dec 13, 2026 at 5:39=E2=80=AFPM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
> the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
> flash of the OnePlus Pad. The image signal processor isn't used.
>
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (6):
>       dt-bindings: leds: Add Awinic AW36515
>       leds: flash: Add Awinic AW36515
>       dt-bindings: media: i2c: Add SK Hynix HI1336
>       media: i2c: Add SK Hynix HI1336
>       dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
>       media: mediatek: Add MT6983 raw camera capture
>
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
>  .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
>  .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
>  .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
>  MAINTAINERS                                        |   22 +
>  drivers/leds/flash/Kconfig                         |   14 +
>  drivers/leds/flash/Makefile                        |    1 +
>  drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
>  drivers/media/i2c/Kconfig                          |   11 +
>  drivers/media/i2c/Makefile                         |    1 +
>  drivers/media/i2c/hi1336-regs.h                    | 1026 ++++++++++++++=
+++++
>  drivers/media/i2c/hi1336.c                         |  470 +++++++++
>  drivers/media/platform/mediatek/Kconfig            |    1 +
>  drivers/media/platform/mediatek/Makefile           |    1 +
>  drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
>  drivers/media/platform/mediatek/isp7/Makefile      |    3 +
>  .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++=
++++++
>  .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
>  drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
>  19 files changed, 3706 insertions(+)

There is already ongoing work for MediaTek SENINF and CAMSV support
(targeting ISP 3.0 / MT8365) [1].
Although MT6983 has newer ISP hardware, many parts of that series seem
useful.
Have you had a chance to look at it?

Also, AW36515 and HI1336 patches are not related to MediaTek camsys
so they should be sent in different series.

As someone working on MT6589 mainline, I am happy to see MediaTek
support in mainline kernel being expanded. However, the recent volume
of patch submissions (not only yours) is exceeding the capacity of our
busy maintainers.

[1] https://lore.kernel.org/linux-mediatek/20250122-add-mtk-isp-3-0-support=
-v8-0-a3d3731eef45@baylibre.com/

Best regards,
Akari
