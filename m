Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742635;
	b=Tc2MygD7j3ELjNg8a+b1pEZYGllxhedlpe1xZ1/wQ413MgcV7SV70ye9QK5E2Z/9muz+
	 pG6lmVa+Lpg8Ojf1jF81MF/FDFvcN2/IQ6FdaAJwuusotrC16MdEl7LzFYrSv4F+3HwT4
	 6YlsWhmSm/UiEHnycRLL4cRItuay0FgUxxCPaOZ+uDSIWJpOQUEa5uMKtn91pBfRH/7pv
	 4jNtIiqj4OR+/xug6Zxp5eg2xC/yatR0w/3Nlpq6EIwQNb5dVMXNycTVLWSmmiCFsx85H
	 KLPMXUoC0jQcb/TKW9cMlcS7PoywBTbzAIFRXvEZuJzVrXhMKUvvosoybWspHkq2wRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742635;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AiobKYlbsidymgCcnN7mCVbCJ1QEwhQ1OAeZ0Gk2DPQ=;
	b=EZ7hZQpl3NzIHlpJz4CJlHZXOWc3AttOMWG+pZf07Q4U1+dLK/1sQaoYK9MHFgICwVe3
	 VTtVJpiV+/TsowAlLVvY0OF7NxMB+ESCFi6JQYkxu5yIcWvFaiYZUT9mpvxppLKnLBBKX
	 UOrlSCe+TUARutjzfHcopm++T3WEXa32BkFoszeFhh2Ur4b76rej5GYe0m4Zt+XTdaN4a
	 bv1tBNFPEylS61ygo5UmG7ncqGBN1XgWvzRjrwoPQkKaANW5CMGJALW3m5J60DmhwCp1h
	 evRzZnCve5sGJMTBNHphFcJ3roT6saSBwRs8FU/iAIOe8xdTUp75kTeM06rlF3m0dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EBxiuuh5;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153FD606A31D;
	Tue,  8 Dec 2026 15:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EBxiuuh5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796742635; x=1828278635;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AiobKYlbsidymgCcnN7mCVbCJ1QEwhQ1OAeZ0Gk2DPQ=;
  b=EBxiuuh5GiDc/6EfIXsNWzCR27scEfsbl61HT3AWF3ygdrrXaJpCFcOt
   whAWZF4AYGb8ERtfoOBzasjGfTbotb3ODZkLxABUzuk/W/1KAKFmQmNZ7
   EOyUAHNfFbMHDKAJ37d1hWJpmXN1NqFkG06GGIQRECLreD6vejiRVXkzj
   yLFk0sU0XyLEwXb08A6h2sa68OlIBz9uUbM/clEeukm9RutPSufNqHuo6
   B4y3a8mO6DQbXJBRp7LcxbCewQ6hceT9pjR/nNy4MfaUFiQwHDebEQNyc
   8pNV/fNUFNtbLKerOfhF82Jwbjfyh3jbB4aSqNBCc4ECKfKyEHKBLnOam
   A==;
X-CSE-ConnectionGUID: Lob/25drThCZMfFNQuo2uw==
X-CSE-MsgGUID: YcR/eeQOQDqMbR/DTqBJWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5797149"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5797149"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:10:35 -0800
X-CSE-ConnectionGUID: KFmiTmh+R528IIcZbDW7jQ==
X-CSE-MsgGUID: K8+kmrxiR9WVHYlIddFDow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14944207"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO mdjait-mobl) ([10.245.244.210])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:10:33 -0800
Date: Tue, 8 Dec 2026 16:10:26 +0100
From: Mehdi Djait <mehdi.djait@linux.intel.com>
To: Matthew Laux <matthew.laux@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Mehdi Djait <mehdi.djait@bootlin.com>, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH v8 09/12] media: tw9900: allow board-specific register
 tables via platform data
Message-ID: <axgdS0p-KFKxq3xT@mdjait-mobl>
References: <20261125194951.19072-1-matthew.laux@gmail.com>
 <20261125194951.19072-10-matthew.laux@gmail.com>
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
In-Reply-To: <20261125194951.19072-10-matthew.laux@gmail.com>

Hi Matthew,

Thank you for the patch.

On Wed, Nov 25, 2026 at 01:49:48PM -0600, Matthew Laux wrote:
> Allow bridge drivers to supply initial configuration data for the tw9900.
> Behavior for the original configuration supported by the driver is
> unchanged. Fall back to the existing initialization data if none is
> supplied by the bridge device.
> 
> Signed-off-by: Matthew Laux <matthew.laux@gmail.com>
> ---
>  MAINTAINERS                |  1 +
>  drivers/media/i2c/tw9900.c | 49 ++++++++++++++++++++++++++------------
>  include/media/i2c/tw9900.h | 34 ++++++++++++++++++++++++++
>  3 files changed, 69 insertions(+), 15 deletions(-)
>  create mode 100644 include/media/i2c/tw9900.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c08aade46f61..102362c386fe 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -27505,6 +27505,7 @@ M:	Mehdi Djait <mehdi.djait@bootlin.com>
>  L:	linux-media@vger.kernel.org
>  S:	Maintained
>  F:	drivers/media/i2c/tw9900.c
> +F:	include/media/i2c/tw9900.h

If you will keep having access to the tw9900 hw, would you like to
co-maintain this driver ? Help with testing, reviewing is greatly
appreciated.

If yes, please send a separate patch to add yourself as a second
maintainer for this driver.

--
Kind Regards
Mehdi Djait
