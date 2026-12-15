Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372458;
	b=hpmVXmveCbmMEHw2XsSQhfts0BYzbWpL5CHDdo2jfrZ2pRWmSS9N23ooZ3PnTtjjRUR7
	 Aeevd2rUM5TRMhqcZYg6vAa3mnSQUf/l9nj7b+Sc2aQXc6VGSNsVqabcfrsD6e1bv+ENn
	 3EgqZaIFo3iObpGn9S3vWLguN4l5124eY2M1ObkJ8CfQiJwvQrwhdGb0q6xTTRjmKW3M6
	 MxvI34Xj8SHvteSU/9GISb0jaW/bKQQwdqG7PUtTij+mTLzUpBK2L0m7KOmPlYyKydKts
	 o4ZnmTVKbmsWa+Ew1nWfNJRUDLpL1mDBQaqWRUzZSKpiBqLcXrlCXe2PGvfXs0ShEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Bx2d4SO+X2/3sZoeNTwk15COb6+ES1yRjc0J/Wgrwmc=;
	b=4pwzOPf5Ba6oDlYHBv0ZpO6ATnJfOWPywsdi5urHht/nSE3mM7indW4XaNWOZHAZJhOP
	 XbuMxpK8DzjNe4Tnaq1o/EP0A6UlDyw13LeZ0zDHtW1XYjtk2WnR/gpTbQad71A0Srol5
	 6S/sH0IDoI6d1UGOUp6F6mA368WhkYxcR1hp2gzxUWCNdX+xVaRI69CswSFOLU9DJHIug
	 fhBQvE1J7xrSbMGqI9ICIpDyb+9EobCwzJ3cOgRJRPYNIGWcHoVXDJMG+OGti9lp1pAen
	 nfltV2qDKcpvwz3O2jBpSdikDxKCuZAm9G4eVQvwrm5z9kgQvbPSkZ+QBXgZ16AZZfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMURUCyx;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77523606A32D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77523606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMURUCyx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797372458; x=1828908458;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Bx2d4SO+X2/3sZoeNTwk15COb6+ES1yRjc0J/Wgrwmc=;
  b=SMURUCyxQW/TPsZGGJLdMpwACRhINXQVDNsTuJGVqRS2gPnYph9576vc
   osc2MS67kqHpak5HLXw4TF4PVzR8htb+mKyuZbG8qHLwvPEenf1ZN80ty
   iM2IPOakYyknxUXHb3kVtDkLAV75kwjx3Rl5EBAaxGK8ys7sqtEBDbX0V
   yEbVenf3jVspmcCugrDXgy1zX8zk8aUlybSn9bPdrf//B+N/JSAlMHPkf
   KxKAbCEyKtAuvN9uGlmXBJS67mbTdNOPx8c88YqXbebkNi4p6CByIBmfK
   u9/WscmERNAC5ZjggoCKyFcFxa9pcgzyZhsvk0vR0qYMmDcA2za+2QD7M
   A==;
X-CSE-ConnectionGUID: kCdHM04STVGsyKkYQhDiwg==
X-CSE-MsgGUID: Y26treXbQkWZzEzZ5c1HuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6351285"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6351285"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:07:36 -0800
X-CSE-ConnectionGUID: lS7sZh7OTSetNCqlItc/vg==
X-CSE-MsgGUID: xvCO84ZmTiaYjDFwEWeiSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16940239"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.185])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:07:33 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id F03D4120EC9;
	Wed, 16 Dec 2026 00:07:29 +0200 (EET)
Date: Wed, 16 Dec 2026 00:07:29 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	=?iso-8859-1?Q?C=E9dric?= Bellegarde <cedric.bellegarde@adishatz.org>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH v2 4/6] media: v4l2-subdev: Extend
 V4L2_SUBDEV_FL_PM_RUNTIME flag to cover VCMs
Message-ID: <ayG6IQBWg4LG8oBd@kekkonen.localdomain>
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
 <20261214224030.5039-5-johannes.goede@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214224030.5039-5-johannes.goede@oss.qualcomm.com>

Hi Hans,

Thanks for the set.

On Mon, Dec 14, 2026 at 11:40:28PM +0100, Hans de Goede wrote:
> Currently VCM drivers power-up the VCM as soon as the VCM's /dev node
> is opened and through the runtime-pm device-link to the sensor on x86_64
> this also powers up the sensor.
> 
> Powering both up at the same time often is necessary because in practice
> the two are tightly coupled, sharing the same I2C bus, regulators, power-
> down GPIO, etc. Not powering up both together can lead to issues because of
> e.g. the unpowered one pulling the I2C lanes low.
> 
> Powering up the VCM and sensor when the /dev node is opened is undesirable,
> without a VCM sensors delay powering up until streaming is started. This
> allows querying / negotiating capabilities without powering things up.
> 
> Sometimes a long running daemon like pipewire may keep the /dev node open
> all the time. The kernel should still be able to powerdown the VCM + sensor
> in this scenario.
> 
> This commit extends the V4L2_SUBDEV_FL_PM_RUNTIME flag to cover VCMs,
> allowing VCM drivers who opt-in to this to instead have the VCM powered-up
> at the same time as the sensor when streaming on the sensor the VCM is
> associated with starts. This is much better than keeping the VCM on all
> the time when its /dev node is open.
> 
> The new sd.vcm and sd.sensor links are managed by the v4l2-async code and
> are protected against races by the v4l2-async list_lock.
> 
> Note that there is no protection against the theoretical case of a subdev
> being unregistered while streaming. This is a generic pre-existing / known
> problem with the media-controller / async framework.

Right now we cannot safely remove entities from the media graph nor
unregister sub-devices, but work on this will continue once the Media
device refcounting series is merged. So I think we should avoid add any
roadblocks that make fixing this harder.

What I think is problematic here is having references both ways. That means
you cannot meaningfully remove either device (sensor nor VCM) as something
would be always holding that a reference whatever would be about to be
removed.

It should be also documented under which conditions the vcm and sensor
sub-device fields can be accessed.

> 
> Cc: "Cédric Bellegarde" <cedric.bellegarde@adishatz.org>
> Cc: kieran bingham <kieran.bingham@ideasonboard.com>
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> ---
> Changes in v2:
> - Change clearing of sd.vcm pointer on unregister to use a back-pointer
>   to the sensor to avoid needing to call media_device_for_each_entity()
>   which causes a bunch of locking problems
> - Clear sd.vcm (and the new sd.sensor) on media_create_ancillary_link()
>   errors
> ---
>  drivers/media/v4l2-core/v4l2-async.c  | 26 ++++++++++++++++++++++----
>  drivers/media/v4l2-core/v4l2-subdev.c | 22 ++++++++++++++++++++++
>  include/media/v4l2-subdev.h           |  4 ++++
>  3 files changed, 48 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
> index d58e8203f49f..e9655c7f3a60 100644
> --- a/drivers/media/v4l2-core/v4l2-async.c
> +++ b/drivers/media/v4l2-core/v4l2-async.c
> @@ -316,6 +316,8 @@ v4l2_async_nf_try_all_subdevs(struct v4l2_async_notifier *notifier);
>  static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  					     struct v4l2_subdev *sd)
>  {
> +	lockdep_assert_held(&list_lock);
> +
>  #if IS_ENABLED(CONFIG_MEDIA_CONTROLLER)
>  	struct media_link *link;
>  
> @@ -330,16 +332,32 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  		return 0;
>  	}
>  
> -	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
> +	if (sd->entity.function == MEDIA_ENT_F_LENS) {
> +		dev_dbg(n->sd->dev, "Using %s VCM\n", dev_name(sd->dev));
> +		n->sd->vcm = sd;
> +		sd->sensor = n->sd;
> +	}
>  
> -	return IS_ERR(link) ? PTR_ERR(link) : 0;
> -#else
> -	return 0;
> +	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
> +	if (IS_ERR(link)) {
> +		sd->sensor = NULL;
> +		n->sd->vcm = NULL;
> +		return PTR_ERR(link);
> +	}
>  #endif
> +	return 0;
>  }
>  
>  static void v4l2_async_device_unregister_subdev(struct v4l2_subdev *sd)
>  {
> +	lockdep_assert_held(&list_lock);
> +
> +	if (sd->sensor)
> +		sd->sensor->vcm = NULL;
> +
> +	if (sd->vcm)
> +		sd->vcm->sensor = NULL;
> +
>  	v4l2_subdev_put_privacy_led(sd);
>  	v4l2_device_unregister_subdev(sd);
>  }
> diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
> index 9e911174e2ef..c5bfd025b318 100644
> --- a/drivers/media/v4l2-core/v4l2-subdev.c
> +++ b/drivers/media/v4l2-core/v4l2-subdev.c
> @@ -175,12 +175,32 @@ static int v4l2_subdev_pre_stream_on(struct v4l2_subdev *sd)
>  {
>  	int ret;
>  
> +	/*
> +	 * Power on the sensor first. This assumes that any I2C transfers for
> +	 * the sensor are done from its enable_streams() op while for the VCM
> +	 * the power-on will also involve I2C transfers for initialization and
> +	 * restoring the last written focus control value.
> +	 *
> +	 * The sensor and VCM are often thightly coupled, sharing the I2C bus,
> +	 * regulators, power-down GPIO, etc. and I2C transfers to the VCM might
> +	 * fail because of the sensor pulling the I2C lanes down when off.
> +	 */
>  	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME) {
>  		ret = pm_runtime_resume_and_get(sd->dev);
>  		if (ret)
>  			return ret;
>  	}
>  
> +	if (sd->vcm && (sd->vcm->flags & V4L2_SUBDEV_FL_PM_RUNTIME)) {
> +		ret = pm_runtime_resume_and_get(sd->vcm->dev);
> +		if (ret) {
> +			if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME)
> +				pm_runtime_put(sd->dev);
> +
> +			return ret;
> +		}
> +	}
> +
>  #if IS_REACHABLE(CONFIG_LEDS_CLASS)
>  	if (!IS_ERR_OR_NULL(sd->privacy_led))
>  		led_set_brightness(sd->privacy_led,
> @@ -196,6 +216,8 @@ static void v4l2_subdev_post_stream_off(struct v4l2_subdev *sd)
>  	if (!IS_ERR_OR_NULL(sd->privacy_led))
>  		led_set_brightness(sd->privacy_led, 0);
>  #endif
> +	if (sd->vcm && (sd->vcm->flags & V4L2_SUBDEV_FL_PM_RUNTIME))
> +		pm_runtime_put_autosuspend(sd->vcm->dev);
>  
>  	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME)
>  		pm_runtime_put_autosuspend(sd->dev);
> diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
> index 75fcddecf503..bbdc4f170424 100644
> --- a/include/media/v4l2-subdev.h
> +++ b/include/media/v4l2-subdev.h
> @@ -1061,6 +1061,8 @@ struct v4l2_subdev_platform_data {
>   *		driver. This is	optional. If NULL, each state instance will get
>   *		a lock of its own.
>   * @privacy_led: Optional pointer to a LED classdev for the privacy LED for sensors.
> + * @vcm: Optional pointer to vcm associated with a sensor subdev.
> + * @sensor: Optional pointer to sensor associated with a vcm subdev.
>   * @active_state: Active state for the subdev (NULL for subdevs tracking the
>   *		  state internally). Initialized by calling
>   *		  v4l2_subdev_init_finalize().
> @@ -1108,6 +1110,8 @@ struct v4l2_subdev {
>  	 */
>  
>  	struct led_classdev *privacy_led;
> +	struct v4l2_subdev *vcm;
> +	struct v4l2_subdev *sensor;
>  
>  	/*
>  	 * TODO: active_state should most likely be changed from a pointer to an

-- 
Kind regards,

Sakari Ailus
