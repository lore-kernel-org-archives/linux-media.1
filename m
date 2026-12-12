Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089108;
	b=zvzK/PhWaEk3i5KRlhtcfK2MvLg6q9bYMSAC4qMXOQN/8uT1ThnHPFTUFiKFpciN28AJ
	 5M5bpdrMSxRQZ4ZDfsM3in52TPqNI4yLI2QPKbnz9phIz8h8Y6QSYK+og2c+Jzv7aGcfD
	 70bgPg+gt0VuvmQHYfXMDl3Bk1ClqB0oKLkZEe9J7u6QtFDsVWlZg4Y8E0qRjsn2wL9/G
	 1tZ/JnAFbfZiDR7OnPTredQAdtCPaI+cQ6qbNMBAmO3SjgLQPU1R7QgYXjMoSuaW5ei7o
	 oeWMhmo9J76ZdNm0VLXMDfj6vtlfRvW51rs6nLXkw28f3x2r/MrGD75f4P3o43TP0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089108;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vadijxX+G76yJrNnggIgL6jIC5Up0RAjT+D2i3RjwYc=;
	b=cc1+WKE3a8mKnRXfFGdWnOSJ9PmjipkEb6GptxGeFi+0V8cGqBcU1US6Xo1+ZhiGDszf
	 5K/+146tWnp/y5Kg8W3Mx2/5x+Vj4THaXALwYeFVWrQ7wR8F1qAwTYvku4Y49F2FnFN4k
	 NfINuZicwUlXxsflSXFLhiJJbVYz7kLm/Ptc81+7cKUQpGuvCbOuJ2lO0LESJO8+NSKM9
	 mia7erAk3Gq0T1qL6zGWMPRWOYeYHnNXrQYNYFsb1Wxd3M/bY2YphabY+/jWHeU2E71WH
	 Dqm0YPgG3IGuSL8yBQE7EI+TmZ3Nl8jAzNNnpb8SjPomdtlsJsNHvskoQDz9AfaeL3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=GIwHAuDX;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463B9606A330
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=GIwHAuDX
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 9958753401FE;
	Sat, 12 Dec 2026 16:25:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797089104;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=vadijxX+G76yJrNnggIgL6jIC5Up0RAjT+D2i3RjwYc=;
	b=GIwHAuDXZI59ETlutqCCI0x+pP8Lr2g8ebZ6gUm6nCRLwX46usTNLRrY/E1uhIap0Ed54w
	l/Bn9sJTO2fjCmgN9yrLxK8+S/TbiN+cd1z7X9z4IFPKk3FCaS8EEHrrAXWmCwd2KSC709
	Yn3zytWabRNU0HYS3yOYLzRunJTLz8U=
Message-ID: <53de0ea9-1c91-4cb0-afaf-d4149cbc3f8c@ixit.cz>
Date: Sat, 12 Dec 2026 16:25:04 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] media: v4l2-subdev: Add core runtime-pm support for
 sensors and VCM
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>,
 Kieran Bingham <kieran.bingham@ideasonboard.com>,
 Naushir Patuck <naush@raspberrypi.com>
Cc: linux-media@vger.kernel.org
References: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 08/12/2026 20:34, Hans de Goede wrote:
> Hi All,
> 
> This series tries to solve the VCM power-management problem by moving
> the runtime-pm get() and sync() calls for VCMs into the v4l2-core, as
> discussed here:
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
> Regards,
> 
> Hans
> 
> 
> Hans de Goede (5):
>    media: v4l2-subdev: Turn on privacy LED _before_ stream on
>    media: v4l2-subdev: Add V4L2_SUBDEV_FL_PM_RUNTIME flag
>    media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover
>      VCMs
>    media: ov02c10: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
>    media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
> 
>   drivers/media/i2c/dw9719.c            | 21 +------
>   drivers/media/i2c/ov02c10.c           | 22 ++-----
>   drivers/media/v4l2-core/v4l2-async.c  | 20 +++++++
>   drivers/media/v4l2-core/v4l2-subdev.c | 85 +++++++++++++++++++--------
>   include/media/v4l2-subdev.h           |  8 +++
>   5 files changed, 97 insertions(+), 59 deletions(-)
> 
> 
> base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606

Thank you for working on this.

I did tested this series on Pixel 3 (lc898219) and OnePlus 6 (lc898217), same 
driver lc89821x (soon-to-be-upstreamed) [1].

In general it worked, but Gemini found some issues (cannot verify, below the 
line for anyone interested).

One issue is likely caused by our downstream imx363 driver, but I'm keeping it 
here for your consideration.

David

P.S. feel free to Cc me, if there will be followup series :)

[1] 
https://gitlab.com/gnumdk/linux/-/commit/a9604c56787749ec40df58f050b072f9b53eb365

--- review skills report ---
   1. 756c3ee2fde9a (media: v4l2-subdev: Turn on privacy LED _before_ stream on) 
+ 73b7b8e00607c / 4f79c3706f621
   (V4L2_SUBDEV_FL_PM_RUNTIME) — Pixel 3 pm_runtime leak (+1 per imx363 stream, 
rear_cam_avdd stuck ON forever):
       • Before 756c3ee2fde9a, v4l2_subdev_disable_streams() called 
v4l2_subdev_set_streams_enabled(..., false) before checking if
       (!v4l2_subdev_is_streaming(sd)).
       • 756c3ee2fde9a moved the if (!v4l2_subdev_is_streaming(sd)) 
v4l2_subdev_post_stream_off(sd); check above
       v4l2_subdev_set_streams_enabled(..., false) 
(drivers/media/v4l2-core/v4l2-subdev.c:2572-2589), so v4l2_subdev_post_stream_off()
       is never called in v4l2_subdev_disable_streams().
       • When 73b7b8e00607c and 4f79c3706f621 added refcounted 
pm_runtime_resume_and_get() / pm_runtime_put_autosuspend() to
       pre_stream_on/post_stream_off, any sensor using 
.enable_streams/.disable_streams (including imx363 on Pixel 3 via
       v4l2_subdev_s_stream_helper, and ov02c10 in patch 4 d284885488920) 
immediately leaks usage_count on every stream:
           • Via s_stream_helper (Pixel 3 imx363): pre_stream_on runs twice 
(call_s_stream + v4l2_subdev_enable_streams),
           post_stream_off runs once → leaks +1 every stream.
           • Via direct v4l2_subdev_enable_streams/disable_streams: 
pre_stream_on runs once, post_stream_off runs zero times → also
           leaks +1 every stream.

   2. 4f79c3706f621 (media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag 
to cover VCMs) — v4l2_async_unregister_subdev() OOB cast
   & sensor/VCM ordering:
       • Directly added the media_device_for_each_entity() loop in 
drivers/media/v4l2-core/v4l2-async.c:895-908 that casts non-subdev
       entities (video_device nodes) with media_entity_to_v4l2_subdev() without 
checking is_media_entity_v4l2_subdev(entity) and
       without locking mdev->graph_mutex.
       • Also directly relies on sensors adopting V4L2_SUBDEV_FL_PM_RUNTIME for 
the sensor-before-VCM power-on order
       (drivers/media/v4l2-core/v4l2-subdev.c:178-202); unconverted sensors 
(imx519, imx376, imx363) currently power on after the VCM.
   3. 6b50aafa9380a (media: lc89821x: Switch to V4L2_SUBDEV_FL_PM_RUNTIME 
power-management) — all three lc89821x regressions:
       • Boot/rebind unbalanced disables WARNING & false RPM_ACTIVE (-ENXIO): 
Directly introduced by adding pm_runtime_set_active() +
       pm_runtime_get_noresume() + pm_runtime_put_autosuspend() in 
drivers/media/i2c/lc89821x.c:315-338 when lc89821x_power_on() is
       skipped under CONFIG_PM=y.
       • Dropped focus writes during 1000ms autosuspend grace window + fast 
restart: Directly introduced by switching
       lc89821x_set_ctrl() to pm_runtime_get_if_in_use() 
(drivers/media/i2c/lc89821x.c:208-221) (note:
       drivers/media/i2c/dw9719.c:241-253 has the same pattern, which becomes 
much easier to hit now that dw9719 suspends on stream-off
       instead of close()).
       • RPM_RESUMING stale-focus race (12/12 on OnePlus 6): Directly introduced 
by replacing v4l2_ctrl_handler_setup() in
       lc89821x_runtime_resume() with an unlocked read of 
lc89821x->ctrls.focus->val before lc89821x_power_on()
       (drivers/media/i2c/lc89821x.c:183-199) (same pattern as 
drivers/media/i2c/dw9719.c:281-300).


