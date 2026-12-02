Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209259;
	b=F1nttSe8OE4+iUN92htoyCoI20AKk7zzYi0FXL/7LDTbDU+LKFfJALMV4vUOuUT4nZw5
	 q49/DcfqlZWsd979r69XjAEuJHkVx8o3UjluAn4I20eUsO34AoRv3R3y58f41rch0XaYO
	 9LgELg9pMFBZ4La+cyyweYADyRZDxV7m1LVJHq2Ts5iw+5z5DCuyoD+un13LVdgtXFQeH
	 nm08xp2BhHe4hC173ZTW9Ha1NcaKfMCNg91jlG5L/OorFmEKqysaiG94XI5jW1rr/Q763
	 vKdQWPFCP62Bczsxe6BTgnmdhuUrHhHN6uI0G6bBu08UmeCIggK2sKasDu+oEzmLTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209259;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PWcLG0G4Q5MsBrHlwLtfKRxq8HeWOJ8kUQnvycTxY3s=;
	b=LpndZOmdtL6RVeA3RIFYIQuj346XifbQulzJIoOc+WLlnzWxdHlq8yTiW9fF8JdyZZKx
	 S8kdtIY7I0AIt58R7NWnJFPsTzi3hwjmfWGpCPfrUrWYBQ5v59ZutZFB8koDr2T4JXndN
	 KM+hK0rWgFaUSq9RKtYfglRVenLIvn+u6yAyBQLmpXVFNXI810GQEqkwZBjp/BuXWPqHH
	 2dFDdTTaH2Tzg/REV1+XeI623Siw8KGVp5Hz1ye4BYUeyOw43ypD7fqeoQs18IohljLb8
	 nioquF/w88puNHPcjAa0mO/dh/ZMAKmZRebKkBKqSJDxPb841Hc9/L4YSiRIWxUvUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XKdbmfKD;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC03606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XKdbmfKD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796209258; x=1827745258;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PWcLG0G4Q5MsBrHlwLtfKRxq8HeWOJ8kUQnvycTxY3s=;
  b=XKdbmfKDbu8Mi6SaI4I/UgEhcmehMzSbbLBTXw/qpd4uG1zjwnzkxNYh
   w9qWvNssXgxzMNfIfc2jzMjBGGRqG/Klc15YNgkaF302ttOYuTiQlYIZv
   JDBRZ6LhGTQJ7rhcILhSfaCBTZ1+Jw+U/lF0Jf9ObEmU49wWUa0aR8BnI
   dEZHudOI2whUnPCYNoSSlKSxCWSYdI5m/CwrLp70TP8ZTFoVYpCyTzKvY
   iliHasgbe7s7rCkKz1j2EZV6UM8EmuYReV7XV9TkAy4XTztJZk/TBSed6
   IyQ2FLqdu0cRkSiHId8gbBwS0/qahVSuIiXCDxblUKLYuaMDdcCucRJX7
   g==;
X-CSE-ConnectionGUID: 18jhxlOSQ9+o+kuvc5irLQ==
X-CSE-MsgGUID: YDHahYfxTKqCcoeEO8gajA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5199175"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5199175"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:00:57 -0800
X-CSE-ConnectionGUID: Y7Shfc4DSx+/O2HQ/C8WMg==
X-CSE-MsgGUID: Lu5zb8jMSTSxMGaoK3rWIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13458081"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.138])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:00:57 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 0CF3911F92C;
	Wed, 02 Dec 2026 13:00:54 +0200 (EET)
Date: Wed, 2 Dec 2026 13:00:53 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: vunny.sodhi@intel.com
Cc: linux-media@vger.kernel.org, chang.ching.yew@intel.com,
	kris.pan@intel.com
Subject: Re: [PATCH 0/2] media: i2c: maxim-serdes: fix format and status
 handling
Message-ID: <aw_6ZQexv5fhgGFn@kekkonen.localdomain>
References: <20261202015806.3283319-1-vunny.sodhi@intel.com>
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
In-Reply-To: <20261202015806.3283319-1-vunny.sodhi@intel.com>

Hi Vunny,

On Wed, Dec 02, 2026 at 09:58:03AM +0800, vunny.sodhi@intel.com wrote:
> From: "Sodhi, Vunny" <vunny.sodhi@intel.com>
> 
> This series fixes two issues in the Maxim serializer/deserializer
> drivers:
> 
> - Correct the MAX9296A video pipe status register offset.
> - Resolve V4L2_FIELD_ANY in set_fmt.

Could you resend this, cc'ing Cosmin Tanislav <cosmin.tanislav@analog.com>?

The subject prefix should then begin with "[RESEND PATCH".

-- 
Regards,

Sakari Ailus
