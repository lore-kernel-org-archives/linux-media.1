Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326160;
	b=2nk+ItX0XQxZsMemyn0vnCC3M6UPESiHHGIRfRxfcJ4kosJTOfWJydg5IcZlerVxT95u
	 yroy+K+OHhr3j2zr5dyqJqwbPYMJnjONvP5xQb+TNAfOzIpBQMd2PB4KW/fi6mRjQyqeB
	 mzI2WVjnZjX67F9Eucck6fRBJQLHOeUostN5PkugvHWVzrhrp+KMbGPYr+KazIiqnW3oU
	 1MD8gLfxZ95el1H2Dgh096gZAJWzEUBci3jVDoGfUAk5LKxyaqccigYKivT4diy8XM2CK
	 rmJn7Dru9NhJpMpaEmj9ZHCD4C47UgzSuvM4/xIJNADbUCRzsPpQFx20JZ8YT7Eyc1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VhmseQOenwEpJzGBUILFuoZAgLOkA8h7K6ygyYonWzM=;
	b=I5NMwIaJibXDyNrmcu+ejL3kTIjtkJvJOxT40A7VU0eiafqQEEbM4ZECl8B2U9/xDrO5
	 lsxOl1nJuAlUMm2am9BmBwoo1vzM4SaaP2PP3Va9CVDg0Wz7i6ue26wPWR6O5oehXV50S
	 egr4SLTlClMuDR/LeEsEeTd7n1Gghvsvmbrko/gOsGxSGWXuFe0XaAuYAjtpdZSLyZXTj
	 mamDoLUoYN7iYnBumRY38mccpDa+9TSwmpZPLl86CS3yYwKNt9YQSdVZ7o9nBVdropYE5
	 vPPHuQOmfwfGADUPke8Y3yhZzPRCtujeotI2u9U3GuMBRuiFXfs6cRheedRynE5YO2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=M4z9Is7Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2359F606A33D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2359F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=M4z9Is7Z
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2f53aa93eso15821137.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 01:15:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797326155; cv=none;
        d=google.com; s=arc-20260327;
        b=NX+loJYguSaezjZBA4vBmvy/TMVmbFdUTDJ6TwN++dxmHIoq19UzwxdZZeYM5dA+U8
         lpi3ikkpRxiINCuhvZCwaOpylRri/0tvGBDTiW6ADmM6l611HpTLhleg6R7JxuEQEpXe
         1A6uIR1H9W0TSqLfmMigPzc8v08wxRRBZCDiGROSkWToVKMsOtarS81YZNr/ANAmnLiY
         wNTllpN4J6jEOpWmnuBTM911owt8iln9PJ5vwFc3eQHeDRqTOG82qPTBodCH6aRo8tXC
         crOQmlRBxAQUAKXcTtN0308lH4qaMUQnCF+DwHy7scmylgiNmci7k2qvc217HWST2WbL
         plfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VhmseQOenwEpJzGBUILFuoZAgLOkA8h7K6ygyYonWzM=;
        fh=f0vTnn/1pfIYzKvkqSm73odVIN+vUAbHaq/taG6m97c=;
        b=Vl7hSL1ql7FOLGSmlDm/ONBr11RpR3thA9HXWuFr12Tpf11QLdVJ43jyE29SxOnod1
         VazCRmGHZk3qvH6a81tomy6a2kWNZH7xpFYAAn6RNdzX0/GbP9liqD7dyHVDFOoj6ksm
         4tHrKdWVhi6LanxMW3+st75GetTEK/W0fWYpXuhIxhO15wtud/WMipGWU9i4AWgS/jCY
         MwayAZXWDMw0oWujgDQIghdAMAcYPtTWKnKYY0ytxjtEwF8iUEPKG2GInsrf24ey27Rg
         tytaI8dEI4KG3pBzuAElBKvVKm1q3biZ678bPbbJsOrDXveF7S8F9e/s4Z2xlr2eTQGv
         KMLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797326155; x=1797930955; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VhmseQOenwEpJzGBUILFuoZAgLOkA8h7K6ygyYonWzM=;
        b=M4z9Is7Z1PBoBzts9y+/lSZBjlIkcCm67GTaVoduhbr5cb697cLzkF3vb3nM0WIoXi
         ASnvr/IT0McpsQEGPPXd9c6kf5hQM0pQ1EMa2RERwpIS6i8KR85WO8VC54P45Tmpl9wT
         upU5iSIqe1N8jG8i05C4YNw5TDiDDHW+0YdiqG8mY68rxn8R57y7HDyoPfHwKZ7mvpWC
         fnQCEJgkJY+k/VNHJiTueZRaYXA8aBjO0oxs6Ty/O6Gka8PEMfyAQEvfp5DOF/WsR0l4
         CXGXkDi5nfuc25GGOWQFcHnGL3C2RTTscWZAqU8LtYa4Xir0gwl0sIonngXIKCOCxVuk
         RsiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326155; x=1797930955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VhmseQOenwEpJzGBUILFuoZAgLOkA8h7K6ygyYonWzM=;
        b=R/aoSpijHlajfhc6PytDpJx57ku7zh8AEi2BeeOF0qzClyT1y/druc7RWbFsfRkSoV
         Rng9aRabE1d1MPT2mWtBGEPpTJy7m6HLPppPiypIZHayzhSnvAYvrYiZUtruG+wvC8NP
         LEKV8EIgA6fOMBejAL4ydw4x3noMF9xFiYVW3fI0GAZA/r5vXOIUMcYj227VY4RKWlFr
         5QREGSzlqUSJyp2rt+a9NJ2eapG8ATKsEFYFsh2uYKkq9yhW2Jv1VMvGu5/NAcHw1ydC
         EHu+r1x4fqeBYlHF8zCVoOr8zdbReDftxGgzsJUzypSjpvgQYOvcg0+9zQs3Wwq231pk
         8RrQ==
X-Forwarded-Encrypted: i=1; AL+hErEMsux0OnNhO0dLWj7StR1uN8O/BYTiC3cAOiESi56uTq82KRkpDqkQUgwPiYOFUtzq8eaEHTTC3gOuAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4xSLtM2en0NSMIjNIOu/kfEVhNW2+4tOvXqAMNefMkb2+W1X9
	7zJ3UQUve/Ht0g+K+0fGDSV+JNNTuvTxzD553rEFykbNJdxLHbCWuqCtqiNtM+/67TKT1JhRDbU
	0SuFu1VGckAV0v+4ieh/MyeeCSkJX4GuzIpFB/c571A==
X-Gm-Gg: AZFdTZclqYtG+EFLx+zPrHaHQrAkPQX/vd5hfDV4oeO77lv6f15oKSsm4D0+U/RCqlw
	yApuTYI895VMWS4rsau0SA1VX1CZ7eTSgZWqLbG+LdKVmqT1l5K7tetsaosT3IIo3bm3+l+lpAz
	gn4Y5ByDtw1OYAS1MXqk5FPaOT7HCksO8iieuE6/EPLyyknUk5IKxxNRb9Mooil93Xmic8ixjqJ
	mwQFPQQpEv4stz4ktbi8aiGCtA3IngxHEKVWU+cXfiEd3RTeaqPwS9wDuklRjtBrFRl8waO9yJV
	jYL7drXm0L88kbnGSPwWVLpinUHv9Oc2HV1bOWmOWVoTAsp12NXFvLjCcXYL7UblGU1C8Put+Os
	Bbd+lQOn7JJeoxVE4dTO8n4lNLAMLJvue6CSjSsH3Ba/H0EBQjzM0o8ac/MkNSPBYsBDyvol+d7
	/Fl6J7QZsAHGg+KMk/+Zv3mjnU/X4bJWiuI1Mrg5A2uE7BzyXp2VZadr7SF9/cMHYDG6X5kQN9B
	KodahixqSm/OyFXKcTTpl2MuJRx4FZRVlU/cJQYRGJSiP3bZk/wTNfyHQKmOphUUI3v2hqXdZOT
	Fp9mdy72BDOME/kcS1pOWjoFJqS2PfLSvGIeI5gogloLBfIN
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id
 ada2fe7eead31-7dbbf2e1b4bmr296706137.2.1797326154847; Tue, 15 Dec 2026
 01:15:54 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
In-Reply-To: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
From: Naushir Patuck <naush@raspberrypi.com>
Date: Tue, 15 Dec 2026 09:15:18 +0000
X-Gm-Features: Aa3M54rMW6oq4LnbC0nJdQwi-62aYtekZWzYjb_h0wVQIbTOc3NMR3VdEB8MWC8
Message-ID: <CAEmqJPp2ozeP1Q7BT12RaZNpfXfC8-kWE6aquEh0_90xN0Bwcg@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] media: v4l2-subdev: Add core runtime-pm support
 for sensors and VCM
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, Joonhoe Kim <26rote@gmail.com>, 
	David Heidelberg <david@ixit.cz>, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

 Hi Hans,

Thank you for this patch series!

On Mon, 14 Dec 2026 at 22:40, Hans de Goede
<johannes.goede@oss.qualcomm.com> wrote:
>
> Hi All,
>
> Here is v2 of my series tries to solve the VCM power-management problem by
> moving the runtime-pm get() and sync() calls for VCMs into the v4l2-core,
> as discussed here:
>
> https://lore.kernel.org/linux-media/22ff0499-1427-4d2e-8326-4d30262773d4@oss.qualcomm.com/
>
> For consistency this also adds runtime-pm management for sensors to
> the v4l2-core. This is not strictly necessary but this makes the whole
> runtime-pm story/experience a lot more consistent. This allows removing
> a bunch of boiler-plate code from the sensor drivers and makes
> the stream-start error-handling in sensor drivers more straight forward
> since they no longer need to undo the runtime_pm_get() on stream start
> errors.
>
> This has been tested on a Acer Iconia W4-820 tablet with an ov5693 sensor
> and an ad5823 VCM. I've included the conversion of another sensor + VCM
> driver as examples in this set because converting the ov5693 driver is
> non-trivial and the ad5823 VCM driver is not upstream yet.
>
> Note it is not necessary for the sensor driver to be converted for this
> to work, just converting the VCM driver is enough. On x86 the runtime-pm
> link from VCM to sensor will then automatically turn on the sensor before
> the VCM just before the sensor's s_stream() op is called. On non x86
> the VCM will get turned on first (for unconverted sensor drivers) unless
> such a runtime-pm link is added there too.
>
> We could also move the adding of the runtime-pm link from VCM to sensor
> currently done on x86 to the v4l2-core to have this done automatically
> everywhere.
>
> Changes in v2:
> - New patch:
>   media: v4l2-async: Always put the privacy-LED before subdev unregister
> - Fix pre_stream_on() / post_stream_off() getting called twice when
>   sd->ops->video->s_stream == v4l2_subdev_s_stream_helper
> - Fix post_stream_off() not getting called from v4l2_subdev_disable_streams()
>   because of calling v4l2_subdev_is_streaming() before
>   v4l2_subdev_set_streams_enabled(..., false)
> - Change clearing of sd.vcm pointer on unregister to use a back-pointer
>   to the sensor to avoid needing to call media_device_for_each_entity()
>   which causes a bunch of locking problems
> - Clear sd.vcm (and the new sd.sensor) on media_create_ancillary_link()
>   errors
> - Switch dw9719_set_ctrl() to pm_runtime_get_if_active()
>
> Regards,
>
> Hans
>

As mentioned on the libcamera mailing list, I ran into this exact
problem with the Raspberry Pi Camera v3 module (IMX708 + DW9807 vcm)
where the lens actuator remained powered on when nothing was using the
device.  This patch series, along with a change to the dw9807 driver
inline with this  series fixes it for me, so

Tested-by: Naushir Patuck <naush@raspberrypi.com>

Would you like me to add the dw9807 vcm driver patch to this series?

Regards,
Naush

>
> Hans de Goede (6):
>   media: v4l2-async: Always put the privacy-LED before subdev unregister
>   media: v4l2-subdev: Turn on privacy LED _before_ stream on
>   media: v4l2-subdev: Add V4L2_SUBDEV_FL_PM_RUNTIME flag
>   media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover
>     VCMs
>   media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
>   media: ov02c10: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
>
>  drivers/media/i2c/dw9719.c            | 23 +-------
>  drivers/media/i2c/ov02c10.c           | 22 ++-----
>  drivers/media/v4l2-core/v4l2-async.c  | 40 ++++++++++---
>  drivers/media/v4l2-core/v4l2-subdev.c | 85 ++++++++++++++++++++-------
>  include/media/v4l2-subdev.h           | 11 ++++
>  5 files changed, 116 insertions(+), 65 deletions(-)
>
>
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> --
> 2.56.1
>
