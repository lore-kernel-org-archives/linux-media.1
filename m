Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318859;
	b=l+2MbLIwJKUFIHra3nHAlyM/vDJ0lhlO/CPiqCAQLcTKljxD0vcRpK/V9VuUZVo7aSmB
	 jQRNk/pfdqtwXeGE9MEODHRu+4ZxTacXc0uWXPwyyr8KFKZ9wUKJmli6t2kIsIb7FWPzH
	 bwfuT097ntttZfNtQvVSA6usug0C6BQGijQy+xJ26wUjDwqxs5iM8AjlJX2qpAaGAB1uP
	 S7f8uG30yMNF1YMHaJsCCC99vTnrJTcIIFIbQ5Oa05uJhlB4HNnyS3/8mFwhXD+ciAXO3
	 ypXRS+6WEJf7XaEJw7PNLn6F6mkVfTnfvGu+MUopxPg74sHxcJJ7cs1vKPqJXbUPN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318859;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AkBT1UhHFDd5ZN1Y0icT/6ob4NzZoLYhqmzDxjkQX/E=;
	b=hinuVS2JpHOVigYaispNwfrhFD5Nx5O7tQFxbxeGSIZ6U/h7LxdeoJwLoRyVJYKJzgxI
	 0O+KJJOMJDYezFLEe/J4u709I78VNSDTCtulbPDv+bBcLCb7Nm514c6cUscNGRsXRwqIr
	 KyDzGA0nKVLw9dt7BdTt9CKRlr5NuWqyYYRyG67Ywp3t4czo2mMh9dBH/uKtJGd3DHrOE
	 O8m7IAd53UAB55jbD7x+HnRl+92w9lExmLygiBB0b6vrVorISn2+l0QyBWlwIQMYEB7nn
	 Hf3SD8uhfwWkJLqsR9VwLNvOrxOwDr0hCg32TSvt+gmpdTiV06FDaLwAFATuOxtWBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BbZdwgJr;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C38606A32F;
	Thu,  3 Dec 2026 17:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BbZdwgJr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318859; x=1827854859;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AkBT1UhHFDd5ZN1Y0icT/6ob4NzZoLYhqmzDxjkQX/E=;
  b=BbZdwgJrVe8uSmoH73tZ9ozlQES0Qg9B5PT+p+u/LaSmqMhr9VQkYt56
   zojEvHUIqhNdHTF5QkBiwz706LyKXFHxLB/UwsZYRzGT2b9JpsGkGUuAb
   IzRyS/tdOWWn8wTdkth89NsudZKfCqz1NRuLh/lW5LAbjx2WqSq058nzF
   QkMNEovhbCskfpVko4N+xCgRbsm1UeZPl8stAiYfaiSYZB1ER896xwdiE
   4HIlR4qGqZiX06kvyHFVBGLw6uJ29RofWXY1TOM0RA+JKlxegMQd/Y1i5
   PozkNBkQJbxXIJ3l7o+nBU7E/CUAF7eUy37Cty1gUe8rQ187NGKzY7UAo
   g==;
X-CSE-ConnectionGUID: EcwR9ulMSXGafyHVM/ynvQ==
X-CSE-MsgGUID: FDbt6IrvQRyCGIs+ElBGqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5305128"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5305128"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:27:34 -0800
X-CSE-ConnectionGUID: ls644Nr+TQS0K+wOB26ekw==
X-CSE-MsgGUID: L/907BdRRrW69pRGT/owcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5344619"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:27:31 -0800
Date: Thu, 3 Dec 2026 19:27:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Atulya Vats <coffeeisworking2409@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: media: atomisp: replace leading spaces with tabs
Message-ID: <axGmgdVj5Bh5nvTW@ashevche-desk.local>
References: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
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
In-Reply-To: <20261202174038.33789-1-coffeeisworking2409@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 11:10:38PM +0530, Atulya Vats wrote:
> Replace leading spaces with tabs in function parameter lists in
> atomisp_cmd.c to fix checkpatch.pl warnings.

NAK.
All the details you may find in the mailing list archives.

-- 
With Best Regards,
Andy Shevchenko


