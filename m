Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469116;
	b=QVGOMMtTOh4ufIGxEce0vZJ497MiCDR7/FHAUlgGG/wO33ZDTPXojTHlxfplnt0B5pMX
	 QIVcbND7mdhQuXqFFBpN1vfMe3Qfu+ShuNrEr81iXm221RGv8N0AEMMhL4+RjyaodZt4A
	 d88EWGvGx9NQ13zjP22nh7fH9sYNr+G1tkLTm321Otn4EZIfdPv+YAagLD2PYBC/BWo5R
	 kfq4e7v2mu0PEg4DvDzUf1R6qMP17I1km2RWt8i9nw1OnxtvOhwyHpGINs7iOOtIpJCQ9
	 bHbNg95HaCUKox5idnJ2V3K3MUtAQZvMU6A3vdO+ePR8IcFwLrZyh8sJj+zH6uZSWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TVTwRciOS1D9LeDf9AHjRc9XBLNIn88yQbLT62yQVxA=;
	b=ALii7kKDI73bxKFKTzw1boJTtsOkTDx87UpM0L7SxVGX4E3bxWiM4OyPl3Rkiy73FQ98
	 MRzcdse3mQVUFO6FS7oW0QaBhxxv77HRiDMEdKruqIy5RMKK4ZaiC9AhbwElAZfn9do8w
	 xwdjiCGqKyIq0VH9kfAMeje9r7FbwhPWDn+sbpRuI81KuMXYnuQ3K5tE+Lt13dOcvLmFr
	 wjwlE+o7bPuosKdiJZIpdYFA1e2qxq4ecfnsh6mKvIO69SqvbOgrXwdZbssocHhL/njdj
	 cnAO65dwbBf6GKbw55MaPNv88XK3VOsgIoXIuDEhjoERkCX1fvdgkS7/2t8jQ5elMpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKn9ZMUg;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9444F606A322;
	Sat,  5 Dec 2026 11:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9444F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKn9ZMUg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796469116; x=1828005116;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TVTwRciOS1D9LeDf9AHjRc9XBLNIn88yQbLT62yQVxA=;
  b=NKn9ZMUgfLSZNCvctF/+wESN5FBjeiWAKz/Wv4EKfK4U5FPKOOeaszjA
   nhlj+uDfqbrgqhtcO6oTJreNrkO/hH8o+563JNIAsBlL9QiAcrbTpoeIU
   3Qp27Rqt47KebZ/4vAPTtjqQnVQT0ejKHeHQnBtVxVSAVDpOYwmvdIcfo
   NoyFYDpAYur6IQZG4FTNwBkY4rTzcrio9e6iqtcgJSlvx95nVTR9PG5sY
   PHFQrcz014tmnbNoyp3oHcjEZLtq6E1rXmX/4B/1k3xSzmZlY4sPn4g+U
   sltfkXZhGVkl8rCYZQmJf6LWBDHHyAXJMumiwM48ezt+B84vDfnv9aysF
   A==;
X-CSE-ConnectionGUID: 6t50/svTSuGRv/VLRFldoQ==
X-CSE-MsgGUID: HLvRVLpTQSKnBtq54X+fhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5363045"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5363045"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:11:56 -0800
X-CSE-ConnectionGUID: UxSGeMceTfy2+Xv+1FMxJw==
X-CSE-MsgGUID: 4sdPI6ULSzas05BE2GyXsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14766942"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:11:52 -0800
Date: Sat, 5 Dec 2026 13:11:49 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: robertijtsma@gmail.com
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>,
	Daniel Scally <djrscally@gmail.com>,
	Antoine Pichot <antoine.pichot@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
Subject: Re: [PATCH v3 1/4] media: i2c: ov7251: wait for software reset
 before global init
Message-ID: <axPxdWhgsGDd8PH3@ashevche-desk.local>
References: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
 <20261130-ov7251-strobe-ncont-v3-1-cc706dd0e716@gmail.com>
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
In-Reply-To: <20261130-ov7251-strobe-ncont-v3-1-cc706dd0e716@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 09:10:33PM +0100, Robert Ijtsma via B4 Relay wrote:
> 
> ov7251_set_power_on() writes software reset (0x0103 = 0x01) as the first
> entry of ov7251_global_init_setting[] and immediately follows it with
> the remaining common initialization registers.
> 
> Issue OV7251_SC_SOFTWARE_RESET explicitly and wait 5-10 ms for the
> sensor to finish resetting before writing ov7251_global_init_setting[]
> so subsequent I2C writes are not NACKed or lost during reset.

...

>  	usleep_range(wait_us, wait_us + 1000);

(*yes, I see the original code uses that, which might be worth to revisit)

>  
> +	ret = ov7251_write_reg(ov7251, OV7251_SC_SOFTWARE_RESET,
> +			       OV7251_SC_SOFTWARE_RESET_ASSERT);
> +	if (ret < 0)
> +		goto err_power_off;

> +	usleep_range(5000, 10000);

fsleep(5 * USEC_PER_MSEC) ?

-- 
With Best Regards,
Andy Shevchenko


