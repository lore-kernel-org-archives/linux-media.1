Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668432;
	b=xGlUheHlR0ZJVGWvGu/6g+TF/n22cJRYOpPRZIMP4eEYftWXzwr5gSy8SKXlvm3kYIpM
	 x5HVc3g4QlMD5TJTap70dtZnJzVSY8nqxc0wuEcvzsZ285p+7JqR1h8AnF6fbaH1OTpNY
	 lHDHXVJw9mWHWYsT3T5ifgbZBIPsmYfBVCM+Num2o7wU/FbFmvtXOnKD/qvlu2OyZdx6y
	 GXWc+lxVLuz6UfW/MDhI8Pn7f3chgyPj96/r2VKA+eM798tLodGdRr3/CVFEGAsDL6m9W
	 20lWcEPsMjGzD1sL/kzHfgMXOAeBva/c/Hhl2MN78c8mDV0nuKDnwPWdLk8nL3HFF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668432;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wGeBSvu7MrYg7ZJHC8Aurg2ccfRBUkr0YA5+dHwQYVE=;
	b=lvqV56IhF+KbEx+cKyqwpekXJ2tC9iiBdQ4vTl9BkJ1i0HQAiI6d1ZE2aiPmyOhf2FML
	 xl3vbwXE+nBVXmllvL90GqA5kArlK3+Ae5FyyUYSS/zFN8KNbDFzhNKtBDkfWaN6j+Z23
	 rRdRVypjJMSTA7mhdcpNIfM8br0xqicg36JYoe6iqyCM/XNOqqc5t5IlOvu7OhlTDVlC0
	 zSFTgPC/7rl0Z12OhPBcZSkXnfbQ7UvsZiD0DJOMtatkbrJMUZk61xGBzq2WjxjkYZ6Yo
	 IoaqccqGzUwqFe1oaAqk9TsYKB+kMDFBgzCLtlS4iJFF5SVitcUEGBcU5Zsvtu4eQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gmNegW35;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4903606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 18:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4903606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gmNegW35
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796668432; x=1828204432;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wGeBSvu7MrYg7ZJHC8Aurg2ccfRBUkr0YA5+dHwQYVE=;
  b=gmNegW35DZwxOA7ocy3ytgYnhU9YYxz+RFcV/qszDSuRvwPifDrsyB9V
   UxYvaXqIkDNdzQy2accD9jNoCQv6aiCnVCKivBFnoEiLWVTaodgPmKH96
   0+6LcE8Z0oad3GTa7Gf/86VO3ssexbborsYVWOL2fOoeUjcpRYW9ViGf5
   uFOqpQ6smgAka3g/PreOmTKAPdUzAlbsZoWTl8hyS+2/hugp3ZMoBnJLJ
   5gMfEXh9/EHWwUspcOTV+tH6VOjWghghUMOOlJRQit810rt8CKhn5hA2U
   wIFugBqowy+gnPJAQ1224tfMaguvEo7t8zWzr07SXz50Cu4R1vdR6wzR0
   g==;
X-CSE-ConnectionGUID: LOobB184Q3eMiXQ1dwWS2w==
X-CSE-MsgGUID: dAh84AZpR/ae68BtSZc3/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5454974"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5454974"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:33:51 -0800
X-CSE-ConnectionGUID: oWKRaU2hRfiaKsTxYABbDA==
X-CSE-MsgGUID: FhFHpQlVT4WnMdChoAxGZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14694921"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 07 Dec 2026 10:33:49 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 01D1598; Mon, 07 Dec 2026 19:33:47 +0100 (CET)
Date: Mon, 7 Dec 2026 19:33:47 +0100
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: vunny.sodhi@intel.com
Cc: linux-media@vger.kernel.org, Cosmin Tanislav <demonsingur@gmail.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	sakari.ailus@linux.intel.com, chang.ching.yew@intel.com,
	kris.pan@intel.com
Subject: Re: [RESEND PATCH 2/2] media: i2c: maxim-serdes: resolve
 V4L2_FIELD_ANY in set_fmt
Message-ID: <axb8C_sPRZEBtUw_@black.igk.intel.com>
References: <20261204033050.1188750-1-vunny.sodhi@intel.com>
 <20261204033050.1188750-3-vunny.sodhi@intel.com>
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
In-Reply-To: <20261204033050.1188750-3-vunny.sodhi@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

On Fri, Dec 04, 2026 at 11:30:50AM +0800, vunny.sodhi@intel.com wrote:
> 
> V4L2_FIELD_ANY (0) is the value applications use to tell the driver that
> any field order is acceptable, and it is also what a zero-initialized
> struct v4l2_mbus_framefmt carries when userspace does not care about the
> field. Per Documentation/userspace-api/media/v4l/field-order.rst, the
> driver must then pick a field order supported by the hardware, and
> "Drivers must never return V4L2_FIELD_ANY".
> 
> max_ser_set_fmt() and max_des_set_fmt() instead copy the requested format
> into the pad state unchanged. V4L2_FIELD_ANY is thus stored as the active
> format and returned to userspace, violating the API. It also breaks
> pipeline validation, since the upstream sensor correctly reports a
> concrete field (V4L2_FIELD_NONE):
> 
>   v4l2_subdev_link_validate_default: field does not match (source 1, sink 0)
> 
> and VIDIOC_STREAMON fails with -EPIPE.
> 
> Resolve V4L2_FIELD_ANY to V4L2_FIELD_NONE, matching the default format
> the drivers already use. Other field values are left untouched.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


