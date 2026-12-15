Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341929;
	b=Xkjgu/cFhdskfochHou1iVDMUntcCvT/zI2EMn25FUEZFfKgCEsvL04UVyJnJPHGv3z/
	 UG5xZWPAtK7NqvGJGYf1eJwEKVMWa3/1rd8Ut6u9OL2+lO3ZSs97uwwE/FZGMijS9C1Mn
	 0j5d8onI5uX9sMEyWhQjD8ZQeB28/L3sRRKMFfXJEb3mIlQBJ1zh9FQBNnPydcy/3TIC/
	 oIXRQr/KE5Yky758Srt8SICf7vwvOvDTgHahDj9/c7bVRA+ROSPBqEPXgNk6IOBQlO9zo
	 F1AF0P7sDoRCCgBvXQSKmvfb2NC26dwFhdFg9DE5r/CIhHaUGsgQerMF/O1N7wfGa2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341929;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QVr1UEfi0LsKM1nhwlDgemXhJfRbGEAQhgqWZ8BjYuM=;
	b=uaOMgjn75GNz/57Dt8JAQrC0ATfE75/W5ilNcyWZVpuahN4SUJtfaTGEvSksvmLIlh4M
	 uMhb48HD+xQafrc7ihHW4u5oXMgDgRYD9r+bPQ2ZtZjL4aLyUJRiQPTGg/zGUjoT3SBbD
	 94WbmppiyPmvKEjq+/AjnlORz7hBALslrj0GmqsnYb01GeRmvkJY4yMS0cm0Ffiw69Mey
	 sWqaXveahNEWMHWhOTRGNBF3ICqipDmaczh+ACdTagJFBHKr5Ua9K1YulqFjnFmtMiKWt
	 VL9TWsvoIJ1V47qx7LLR3jhScqyNRI4MKc21Sh6f1sKkElxwUV6L+fUhSyw/7vfn4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDsK4PnP;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18ED606A31F;
	Tue, 15 Dec 2026 13:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDsK4PnP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341929; x=1828877929;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QVr1UEfi0LsKM1nhwlDgemXhJfRbGEAQhgqWZ8BjYuM=;
  b=PDsK4PnPSwNcoT+r0y3B3pMGt/AtWxXmlLIaPKVR7UEBYAISPNE7Y3wK
   k0ehszeCmJG6WEmAfytqdz7cRS6Kg9h6025Idm6xLkH8mj8HEngAaIVYG
   Wwf4rvjUMMNrFmiXWpczA0qMoub+9Y0CAeKXyhUnL2ST1Wdmk0wjDVkRb
   oEKPTWRu7TiC7SQb5C4CY3xtx+IGW4H5GLKru7UZgB8Zw+glznUDzVvqF
   bWgdSg4AZYbslcKfeRC5NTCvNEsS+iqlw4qle3tJHQIGU4k6ZgNGq6z3D
   ivZtH5605KG+3aMu+sihLazswrsoAZ/Z9ns2d8dKKEvua53h+j45LAoNc
   Q==;
X-CSE-ConnectionGUID: JXdiL/VbTdGFqs+HRS+Phw==
X-CSE-MsgGUID: CR4qkNH5QqqIq4rCHo0kUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6326212"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6326212"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:38:49 -0800
X-CSE-ConnectionGUID: EXp67ICNT8C2wmPj8Ip1gQ==
X-CSE-MsgGUID: iINPhjxvRfyH+p8ewzLjUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16848874"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:38:46 -0800
Date: Tue, 15 Dec 2026 15:38:44 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ashutosh Yadav <yadavxashutosh@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matt Wardle <matt@mattwardle.net>, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: media: atomisp: put trailing statements on next
 line
Message-ID: <ayFC5I2SSex-Tl9p@ashevche-desk.local>
References: <20261215124644.41395-1-yadavxashutosh@gmail.com>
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
In-Reply-To: <20261215124644.41395-1-yadavxashutosh@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 06:16:37PM +0530, Ashutosh Yadav wrote:
> Move trailing return statements after if conditions onto their own
> indented lines to comply with kernel coding style.

Is it the only issue of a kind?

Also, read linux-media@ mailing list archives to see what's more important for
this driver.

-- 
With Best Regards,
Andy Shevchenko


