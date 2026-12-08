Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742368;
	b=w1b8TN9V/5YihwFP+9YQmTNteczjyKPyf1byqOekzULHJLDxHDjDEs697riOQ5nye3AK
	 TzxfLyvyRovCgiRTdsl3ZhvvftUfj1cE/aNTQVEk6mP/BboDVbGPa1GOLGyXzGd+qxR2R
	 jil/8r8uQUMF5OcmGxkk7Uc3HbXqJc6OEYs3vUsibpiDt9X2dkBWnwW5V0GP2/ZqkD6Be
	 Bra3+dVoP4HvDQHtiE5MWAMOfuXeLle5ipw/poCsl9Q7Wv06C15nGL83vY+cDIEgTvZrN
	 zI339A6ICN1BMozE2+r32cmKv6OKr/8hWBd3emk4gdoaUKCaNpE5K7yCIsdoR5+uV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=anT5F/e3RcbVQkJxnSs8Pdz3DD5u5KXgbcG78p1Np70=;
	b=vyMu/sP/FfOMvScEnmmwq8aRQVvZ2rDkuQHmtnSYB24Y90g9f/e4ihR9EBAlST1v9UCX
	 GJHI9gCsKieWGiaKwEzdUiGKAV37IpbFNLctVrWevwSxZ7W71yNx2N+azMK6MmRsPC51l
	 HugfSZhTzBpNEat8q3w0iXm5h7gEtj6DtyPwaAzH9UFDFeXRgbmsVQJsPIYcRQbYd3sak
	 rPwjLHB4S6S5dPLa46yve53kzAoZejPrWlu5QWmenYi9PTMMOILJNN0/pUAH7xNRpPPiK
	 HwZgUrEhuImZbQ32L/QEarsbtSpZlAiAj3uJIu8OexJgEn8a1v7lH9HDEvoNzFjJo2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WH20xrOs;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82902606A31D;
	Tue,  8 Dec 2026 15:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82902606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WH20xrOs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796742368; x=1828278368;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=anT5F/e3RcbVQkJxnSs8Pdz3DD5u5KXgbcG78p1Np70=;
  b=WH20xrOscmbz0E4A4j9i8pMp4sOQqI37+KFbIyEGb+sdzhMuMJXYjqwe
   Fjq5bFjKiVcelQz/xIyPJiYVxiSbqs6vOAitIQ6ff65FExMsYDBRIvOdK
   rwKtDQuTMrsXtzDbA57fuvqqyhcE19nb0V7jIxgBPT13JXr1ChWNOjaK3
   WdiWJh5jriW1vtwLBGYw7emVnP9auubvr21s+I/Z80iKK/kE53ReLbXY3
   02lgd7ed+zO9MXexdSomRub1Pba62mPv+F5U7px6SV8tg8l6ugLkG19px
   6+5uloDx8hYBQcjZa3CPWxhhi+6y2jedzZb1WB4oHWTBGvv8dqyRWVXTI
   w==;
X-CSE-ConnectionGUID: N3cU20F5R8W6wv3XidAVSA==
X-CSE-MsgGUID: N2Y05AlVR6St5+twcdgE6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5590852"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5590852"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:06:07 -0800
X-CSE-ConnectionGUID: cerv9xtTSEK9W868sfRjAw==
X-CSE-MsgGUID: a5fOS9doT2Ki5L7AfRLKwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14798791"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO mdjait-mobl) ([10.245.244.210])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:06:04 -0800
Date: Tue, 8 Dec 2026 16:05:57 +0100
From: Mehdi Djait <mehdi.djait@linux.intel.com>
To: Matthew Laux <matthew.laux@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Mehdi Djait <mehdi.djait@bootlin.com>, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	Paul Kocialkowski <paul.kocialkowski@bootlin.com>
Subject: Re: [PATCH v8 01/12] media: tw9900: Disable regulator on runtime
 resume failure
Message-ID: <axgbqPIT46OmZJ6u@mdjait-mobl>
References: <20261125194951.19072-1-matthew.laux@gmail.com>
 <20261125194951.19072-2-matthew.laux@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125194951.19072-2-matthew.laux@gmail.com>

Hello Matthew,

On Wed, Nov 25, 2026 at 01:49:40PM -0600, Matthew Laux wrote:
> If writing the initialization registers fails, put the chip back in reset
> and disable the regulator before returning the error. Fixes this warning:
> 
> WARNING: drivers/regulator/core.c:2657 at regulator_put+0x61/0x70
> RIP: 0010:regulator_put+0x61/0x70
> Call Trace:
>  <TASK>
>  release_nodes+0x46/0xd0
>  devres_release_group+0x11f/0x150
>  i2c_device_remove+0x41/0xb0
>  device_release_driver_internal+0x19c/0x200
>  bus_remove_device+0xca/0x140
>  device_del+0x160/0x3e0
>  device_unregister+0x17/0x70
>  v4l2_device_unregister+0x9c/0xd0 [videodev]
>  usb3hdcap_release+0x26/0x40 [usb3hdcap]
>  v4l2_device_put+0x37/0x60 [videodev]
>  release_card_device+0x51/0x90 [snd]
>  device_release+0x37/0x90
>  kobject_put+0x8e/0x210
>  snd_card_file_remove+0x174/0x190 [snd]
>  snd_ctl_release+0x14d/0x160 [snd]
>  __fput+0xe6/0x2a0
>  __x64_sys_close+0x3d/0x80
>  do_syscall_64+0x120/0x1610
>  ? do_syscall_64+0x15e/0x1610
>  ? irqentry_exit+0x7b/0x590
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> Fixes: 918b14a26b12 ("media: i2c: Introduce a driver for the Techwell TW9900 decoder")
> Cc: Paul Kocialkowski <paul.kocialkowski@bootlin.com>
> Signed-off-by: Matthew Laux <matthew.laux@gmail.com>
> ---
>  drivers/media/i2c/tw9900.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/i2c/tw9900.c b/drivers/media/i2c/tw9900.c
> index 60c102aba750..e07924faa84b 100644
> --- a/drivers/media/i2c/tw9900.c
> +++ b/drivers/media/i2c/tw9900.c
> @@ -624,13 +624,20 @@ static int tw9900_runtime_resume(struct device *dev)

Could you please add a patch to convert this function and others to use
the guard(mutex)() from <linux/cleanup.h> (this driver has some rather
ugly locking patterns)

>  	ret = tw9900_write_array(tw9900->client, tw9900_init_regs,
>  				 ARRAY_SIZE(tw9900_init_regs));
> +	if (ret) {
> +		if (tw9900->reset_gpio)
> +			gpiod_set_value_cansleep(tw9900->reset_gpio, 1);
> +		regulator_disable(tw9900->regulator);
> +		mutex_unlock(&tw9900->mutex);
> +		return ret;
> +	}
>  
>  	mutex_unlock(&tw9900->mutex);
>  
>  	/* This sleep is needed for the Horizontal Sync PLL to lock. */
>  	msleep(300);

Could you please verify if this sleep is really needed.

I clearly remember needing this when upstreaming this driver but it
would be really nice if you confirm it (it may be specific to the hw I
was using at that time)

--
Kind Regards
Mehdi Djait
