Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170211;
	b=e/3OAPBOWUgtTzmOJDzItjT/z91hgQS26VlGTOlkfUQVaNWqjjserXLJznIYmTznpRX8
	 7GFzFvRSRMaYpbWOWsHspsMuJbJPNExWWLz11W3txW4GnUmk0aYFrAuGXElXFmhhOX/Qe
	 P8NWsiqs5msEDXueFHUtKGuAsZOTIZQslf98ptSDMU+EgoJ4sWEv1Tf+RF9sdI6HoI26A
	 ew+o4ThwUI8usfzxGZFN04adm2vofa9+AFNGUqIKmdQw6Yz0J/sqMIhmbzJywksiLb9Mt
	 sMngSXym9oZiSfFtCM7c7P7WpEUSAbofmQ2Yp8TcHtCeYsRgvJxsJyhQJjwmflHsrzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wm9tMLkCH6ovy7W+TLfcJ9jQ+ku1aG/z98dfBsC5liw=;
	b=Wy0gng++gucTVMr3B3LsgMfGIwY6HG73rL/uvLhL3byKqXGV7Dy7FwFPKTZNC96P9g7N
	 EvJJV/U9g2EgGHxZjhzAGD4Yjm2c+4f4mWqpmGYIMA3cW1esTbhJoUMYOKsR368x5aTCN
	 WZeW+hyeNIllr2GhhDSkVLZVjwp+fc0jWP/8wJp1V5PXgO1q+JzrpU4xXMf5cET2NUDLO
	 pK7vNkZmTfT95KY+U/abLr06IlfhavOZgVC3vh+ThquIgvTxNlGFb/gciriJoZzNwsQr3
	 TYcoVlXFDVTpDBZwvl42A606SGWSZaUAJWkHTLkCFwZQj3qSY6EAL4iaa4+2pjAVuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dceOTM8c;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B2D606A327;
	Sun, 13 Dec 2026 13:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B2D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dceOTM8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797170211; x=1828706211;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wm9tMLkCH6ovy7W+TLfcJ9jQ+ku1aG/z98dfBsC5liw=;
  b=dceOTM8cLZHJE8yljctyfMRhzdtntbaylBSwjnj1xmLj5unIN49Hso4E
   SF8gIO47mNrdMXSnd7G/mb30EIDa+B51YClgGmxUiyWEHCixlGWZun9lK
   fs/+HtBdtMn4krPWblGJ4/pLKY5COHfOZOC4usSZEm5S0rC7FRCtv75il
   qFeJfXRrisISgahpXjKMihJpMqkffHZifthtxRgdxKZnkOkBGScWgd5cu
   pDj3laFQqfCkedFtPG55qW1EQ2lVkE1QmHz00dhTvnqs4VrHumhJGorOr
   eLu3WvwfywVEiGafq3koWlY1DRfXjzix2DHmCgD99XNr3w7vzgRUKcbLl
   A==;
X-CSE-ConnectionGUID: 1x6dlkNDQkuSGuV4TQF5vw==
X-CSE-MsgGUID: cxRKtyRKQOOzGc5jF8mxPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6319419"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6319419"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:56:50 -0800
X-CSE-ConnectionGUID: kGqzHLqdRe+1q0bFcxMHMQ==
X-CSE-MsgGUID: aLv6Sk81TGeO1ffiE9b0+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="18354869"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:56:47 -0800
Date: Sun, 13 Dec 2026 15:56:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ax6kHUr8x8tZf4Be@ashevche-desk.local>
References: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:29PM +0800, Guanxin Li wrote:
> The single-output scaler descriptor owns five arrays. If an allocation
> fails, the constructor leaks the arrays it has already allocated. After
> successful construction, load_video_binaries() and load_primary_binaries()
> also leak the descriptor's arrays if a scaler allocation or binary lookup
> fails.

How did you found this?

> Destroy the partial descriptor on construction failure and the complete
> descriptor on the affected error paths in both callers. Clear
> num_yuv_scaler when the capture scaler binary array allocation fails so
> that unload_capture_binaries() does not index a NULL array.

...

> Fixes: ad85094b293e ("Revert "media: staging: atomisp: Remove driver"")

Have you read the title of it? Doesn't sound right?

...

>  ERR:

Can you fix the rest of the cases using a common goto label (say ERR for the
consistency) and add free-kind calls there?

-- 
With Best Regards,
Andy Shevchenko


