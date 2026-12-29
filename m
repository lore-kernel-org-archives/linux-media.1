Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542196;
	b=A64bNJL+0chbsRnsZp4EgVAYFJTrBejDi9rrBKt+QqfSwJZaqUUeVrbqxJEV+NHnHQQS
	 4keggHCg5hjpsC7PijP9ttncOJeP6NIfil1azGMrAjhqCfy5MKSpjpfRGLrXGi3tU0sH6
	 dzdVkyHswuTjjyNZClJEkeIClQSF4naLzX4KjTwLND+qIx84EwHlF3Q6RzpnydEyfXBBk
	 mvAlo3jAzhBRKV24uOj4n1vH8kptqGGtYy6e0X1rMPlu+xxDZWgjIJYMCiIEL0iPwQkNk
	 HbfA0RW/UWmcdewzV4UJmz84kRF4/xLI/xf3k3SBUrJt/H/ul2Xej6CfhO/yDv2E/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542196;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=0ssD1cjz0ZcE4c1OYmwroX6RyHdhDKBEwefUUB/u9HQ=;
	b=GxW6NOTDcL33SQp6Z5zADi7tl2UabSFXVMVS8OSN1UzB6WJfVXf4qRL745LnwmnjLdXP
	 CWBp/TlTe/NIdFZ7yjYkBHCnkVPLKAZIvBt/XyV0FtorI4FI18PL/WGCzVLPi0Hu6n9DP
	 CXLPEHeuf1aPJ8pBfhu/sCSp9/4cT4qJgK36tuvkE+Xms5akQcx5bR9nuMvMHsSvuVauJ
	 u8qyobDWgFcNAq4ewvnQrGKN9RC5F46oMqHC/sqWiELUAm0sp2SW6IwfDWaWs6m/cr4BP
	 711CxAy/DzXKshlDZXXOZL83B8Ak0ouZ9fkltAtaolruGzx9GhSBQ1wMSNn1O/Hg6Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=NRZh1wJK;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FC2606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=NRZh1wJK
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 87BC6FBE;
	Tue, 29 Dec 2026 12:00:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798542013;
	bh=8sQayhdcgvIXfir8gRk4pXtp6JCcF55lVTdYGi62bMg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NRZh1wJK4e6Aa6fPvHRfK2sI33jzGd8cqw4faLlQKCCwDTKgcnbwhE00rwYekGuVN
	 rzAEaq9mbMgDOTNjQowWC147zcD2mckBEtqKI8faERuhuFNjB8dNool+1MFY9KsuOc
	 Dki9Sy+7dSRC4BLu4Nx01YGVWjtqzwIX5kZ/7iZY=
Date: Tue, 29 Dec 2026 12:03:09 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, 
	=?utf-8?Q?C=C3=A9dric?= Bellegarde <cedric.bellegarde@adishatz.org>, Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Naushir Patuck <naush@raspberrypi.com>, Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>, 
	linux-media@vger.kernel.org
Subject: Re: [PATCH v2 0/6] media: v4l2-subdev: Add core runtime-pm support
 for sensors and VCM
Message-ID: <azONVstLTKajDPlE@zed>
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>

Hi Hans

On Mon, Dec 14, 2026 at 11:40:24PM +0100, Hans de Goede wrote:
> Hi All,
>
> Here is v2 of my series tries to solve the VCM power-management problem by
> moving the runtime-pm get() and sync() calls for VCMs into the v4l2-core,
> as discussed here:
>
> https://lore.kernel.org/linux-media/22ff0499-1427-4d2e-8326-4d30262773d4@oss.qualcomm.com/

Honestly, I would consider using a device_link() with DL_FLAG_PM_RUNTIME
a superior strategy compared to custom handling in v4l2-async.

However, if I got it right this this is problematic, because:

1) we want the sensor to be the consumer: resuming the sensor resumes
the lens first, as the runtime_pm_ calls will only be in the sensor
driver

2) we want the sensor to be the supplier: because we describe power
rails and enable gpios that might be shared between the vcm and the
sensor in the sensor's node and not in VCM

If that's the case, indeed relying on a DL_FLAG_PM_RUNTIME device_link
is not possible.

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

Would this mean the pm_runtime_get() in the sensor's driver effectively
becomes a nop and its enable_streams() is called with the sensor
already powered on (not that I think it's bad, just asking for
confirmations).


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
>
