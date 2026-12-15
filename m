Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336315;
	b=WzPSt/m4uFueVR0WvRgDgGhX9SaQe1z7OIjjKPktiR6HBcMmhdjop8DvNPD4rsUSPWth
	 6pQiMBBPKEiIKAg2E5XwzNuBf+KH0K7vlroYk2jvRuJf6PVsW9n3KaxY3/bcpM1CL5rZ9
	 tPBzEKm3Wm6eJvK8O3k/gRuEgTUDVs3+av6LY3PUQ73lMFlphWWTwifMS8ylFkldlwrUd
	 Q4BtRJVOO4hQJ7AZIbKB2dVJ5uesmrtBYCEb/+Zyw/2u8Zkr41jqs4o5nSJvnVeFll5V6
	 1EWvvY1vwFkb6MHdt63OYeuEwfNxGf/dSfQ0msZvvQkIff9/8uXm+mxU6ByZx879L2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336315;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Bc2tLV6OGJcwV3qhbGrigYeBIa8jo2baagZA370Ehzk=;
	b=mGJE1LnD8e+mhywXflQXyjxsB50Gve722ZruKLhzWZWbfc5g1Qz9zfXGrD8Eqt9KsmFw
	 XLEl1S/IDURNa1KI3s1aP3JV5/2WtSYiiDSpDd/XLAbocnBYCvAvmH5fxB+ysjsy1DzTT
	 fNKn0usxv0kWfyvJVKPVyl1vADgee5JiGVmTah6MbdxMJodJQx04JfmKd6PvG4kOXoNgJ
	 zPhJxHNA88Fos2BpXCw4qnncnrW3RWFekJNTN2rrOgBJGnKLxzyzBvn4l1eXliQsrTP1J
	 0VNKGjzzOHmGLYQKry10DLLxGTJdUWJNYfa/llez56KaaxZrWiOAWlvcWwQTb80EmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oD0HVXj2;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE34C606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 12:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE34C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oD0HVXj2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797336315; x=1828872315;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Bc2tLV6OGJcwV3qhbGrigYeBIa8jo2baagZA370Ehzk=;
  b=oD0HVXj2yCIdCuI37BWAtOdtLnLCCwMuRM6+hyseB/XdHLrhsRmceeQr
   aIm/2PO1xqRv8XBMxr0Mt/uo2H46HUf7gYvZDHQOatUgO06DzZ0Vz6b74
   Th+HSJXkJwOrfBcj+sdWUcugGrJo4sO/LYZL8P0S2IFFDet4RJinfat+w
   r4mKyqPdLmgr64EZYJgiX4tB3y0isBD3e7vlpClX6NvCtu4yqiKazgTCu
   ninnz/sHv92l3DLqQ+czU5iWcmmyQ/p3J8DVLdjnzm8E7qpKyWzEtSEPM
   tnFTEX+ROu0hVX1+1PSQpZakEwTSJ06G6IEChxsWuDlhtUn0Xm/fO7CFE
   Q==;
X-CSE-ConnectionGUID: /yEOeU5CSSSYmVbRDhYkCw==
X-CSE-MsgGUID: wDQthn0GQKugVBPK7cEx/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6385132"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6385132"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:05:14 -0800
X-CSE-ConnectionGUID: 2F2W3Hv/Rn6mrjW5ddfnCA==
X-CSE-MsgGUID: 2Kwy+v+JR/COLwl06SFWEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16933309"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.76])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:05:13 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 457B411F828;
	Tue, 15 Dec 2026 14:05:09 +0200 (EET)
Date: Tue, 15 Dec 2026 14:05:09 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	=?iso-8859-1?Q?C=E9dric?= Bellegarde <cedric.bellegarde@adishatz.org>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH v2 1/6] media: v4l2-async: Always put the privacy-LED
 before subdev unregister
Message-ID: <ayEs9Q53u5IAAlIZ@kekkonen.localdomain>
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
 <20261214224030.5039-2-johannes.goede@oss.qualcomm.com>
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
In-Reply-To: <20261214224030.5039-2-johannes.goede@oss.qualcomm.com>

Hi Hans,

Thanks for the set.

On Mon, Dec 14, 2026 at 11:40:25PM +0100, Hans de Goede wrote:
> The v4l2-async call v4l2_device_unregister_subdev() outside of
> v4l2_async_unregister_subdev() in some error conditions and when
> v4l2_async_nf_unregister() gets called.
> 
> Wrap v4l2_device_unregister_subdev() in a v4l2_async_unregister_subdev()
> helper and move the v4l2_subdev_put_privacy_led(sd) call there to make
> sure that the privacy-LED is always put.
> 
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> ---
> Changes in v2:
> - This is a new patch in v2 of this patch-set
> ---
>  drivers/media/v4l2-core/v4l2-async.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
> index 460bf3dbbb88..d58e8203f49f 100644
> --- a/drivers/media/v4l2-core/v4l2-async.c
> +++ b/drivers/media/v4l2-core/v4l2-async.c
> @@ -338,6 +338,12 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  #endif
>  }
>  
> +static void v4l2_async_device_unregister_subdev(struct v4l2_subdev *sd)
> +{
> +	v4l2_subdev_put_privacy_led(sd);

As it seems v4l2_subdev_put_privacy_led() might be called from multiple
locations for the same sub-device due to being called from the same
locations as v4l2_async_device_unregister_subdev() is, could you make it
safe to call it multiple times as well by setting sd->privacy_led to NULL
in v4l2_subdev_put_privacy_led()? On V4L2 side, I don't think there's more
than one led_get() on a given privacy led in V4L2.

> +	v4l2_device_unregister_subdev(sd);
> +}
> +
>  static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
>  				   struct v4l2_device *v4l2_dev,
>  				   struct v4l2_subdev *sd,
> @@ -395,7 +401,7 @@ static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
>  
>  err_unregister_subdev:
>  	if (registered)
> -		v4l2_device_unregister_subdev(sd);
> +		v4l2_async_device_unregister_subdev(sd);
>  
>  	return ret;
>  }
> @@ -474,7 +480,7 @@ static void v4l2_async_unbind_subdev_one(struct v4l2_async_notifier *notifier,
>  	list_move_tail(&asc->asc_entry, &notifier->waiting_list);
>  	if (list_is_singular(&asc->asc_subdev_entry)) {
>  		v4l2_async_nf_call_unbind(notifier, asc->sd, asc);
> -		v4l2_device_unregister_subdev(asc->sd);
> +		v4l2_async_device_unregister_subdev(asc->sd);
>  		asc->sd = NULL;
>  	}
>  	list_del(&asc->asc_subdev_entry);
> @@ -887,8 +893,6 @@ void v4l2_async_unregister_subdev(struct v4l2_subdev *sd)
>  	if (!sd->async_list.next)
>  		return;
>  
> -	v4l2_subdev_put_privacy_led(sd);
> -
>  	mutex_lock(&list_lock);
>  
>  	__v4l2_async_nf_unregister(sd->subdev_notifier);
> @@ -904,7 +908,7 @@ void v4l2_async_unregister_subdev(struct v4l2_subdev *sd)
>  			 * the sub-device may still well be registered.
>  			 * Unregister it now.
>  			 */
> -			v4l2_device_unregister_subdev(sd);
> +			v4l2_async_device_unregister_subdev(sd);
>  		} else {
>  			list_for_each_entry_safe(asc, asc_tmp, &sd->asc_list,
>  						 asc_subdev_entry)

-- 
Regards,

Sakari Ailus
