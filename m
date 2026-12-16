Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410942;
	b=TDUXUYYS/wd2vDDYv8bkcLuPLoLFefTqbnsu6ftI+nhzp6IFVqKL/wCipxC8CYZN9+Ij
	 qfng1JmvX2xpV/RWt341YvogWqeuZKe4VquG9j2Gxns90DOBL5ctERBt5HhEJlRREVYvG
	 S+8MsuYit1M+0nQ6IdTtUtzeSFiJco5ahir5/Uc7CAQ4i3l/RoiAEGSzGmUtmnkYYC9xW
	 izyPPfrwlFTdzw6aUeuz+0J3YI+G3jy30AVnchu2aWYy53Y2gie/18g+VC3v/jj6wfYA5
	 HMm7RI2+EOncjautqHwwuaatLKOGe7HWA0+BuPicjUKPGMnVAL962LNvDAPLPCWeGIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410942;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TAJP8yRkNtje7DTV5IqzmR/UFvW+Fv/Ei0vmEaf2kQg=;
	b=X5N+m8fhORI+VCsVdb12aLQPpGhHPktjI94fyb+erOpVE7F0QwjyyqGtSggLbuwD5fl0
	 OV+ybLzEftl68lYdWn28+LgP0BwW5g8V7tCQW4eSvTD/weLoI5oDAElBn1G8AgBklKPs1
	 +v/IagwezxDXxcFzl1tJTOcj39aT2AUH2z+M2fInR3Pw5LK85Gwa/F7CUc+BcCT9seCOh
	 RDNVyZaEKJ3IGc12dEeJK/vS/FqOuOjrd8SZeiZVr3m6cHwfk+6a/WcN2hU5hVYyyD0M0
	 /CZ8WTYQqdoI7MaYi9xM0uVEN8b8WiWw5oIG2O8tH1ZdDmXtoJf52RYbFibs1l6XlUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NotFJwH+;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A213A606A31F;
	Wed, 16 Dec 2026 08:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A213A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NotFJwH+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410942; x=1828946942;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TAJP8yRkNtje7DTV5IqzmR/UFvW+Fv/Ei0vmEaf2kQg=;
  b=NotFJwH+FDvfE6e+QVVx8+Tc507xlMsAS32246zZYeLw0H95DNRbvowR
   WgeoU+S1HSACNg5hBZtOC7qbvQgGQs+eMZF0+5JdTaLmlDISuC4piwCyP
   26EE6pAQKxRAk6bbOoDn2iIH2okS6oaTc03cbjQ+xpBhrdRrGQlF5/1NX
   EbVujUrIZUNsrsHGJugroWLuMQfjwAbmp195kBzuxX0Zr0m9p7rHYlnsb
   WtatsE7tfcFWRMRuksggi+ZOcF0poGl2bOxsRvsqz4dTSa+EgWFZE8c4e
   PwKOaaZfT6AhT23Gvpm5U4/Qbza+Fe2Zu59d1IG1BxSrfBKJ3rMPQ3yqq
   Q==;
X-CSE-ConnectionGUID: wLvmP8jiSO++OO3EXUsNXg==
X-CSE-MsgGUID: gH2rKT1LTn6jcPibD0IRcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6619447"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6619447"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:48:54 -0800
X-CSE-ConnectionGUID: 5xx335zKQ3OFHrmYxD3QMQ==
X-CSE-MsgGUID: pqGamtCNSyaQ7j7M1VQlmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17045445"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:48:52 -0800
Date: Wed, 16 Dec 2026 10:48:49 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Dan Carpenter <error27@gmail.com>
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>, dawei.feng@seu.edu.cn,
	hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com,
	andy@kernel.org, gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ayJQcemfnN-cDYDu@ashevche-desk.local>
References: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
 <ayIzHX2j3tzhE4tZ@stanley.mountain>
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
In-Reply-To: <ayIzHX2j3tzhE4tZ@stanley.mountain>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 09:43:41AM +0300, Dan Carpenter wrote:
> On Wed, Dec 16, 2026 at 01:50:01PM +0800, Guanxin Li wrote:
> > The single-output scaler descriptor is local to the video and capture
> > loaders. A failed allocation in the constructor leaves earlier arrays
> > allocated. After construction, both loaders can return on a scaler
> > allocation or binary lookup failure before destroying the descriptor.
> > 
> > Destroy a partially built descriptor in the constructor. In each loader,
> > route failures after construction to a common ERR label to destroy the
> > descriptor and clean up, and clear the capture scaler count if its
> > binary array could not be allocated.

> It really is always better to use normal kernel unwind ladders.
> https://staticthinking.wordpress.com/2022/04/28/free-the-last-thing-style/
> 
> The name "ERR" is bad and vague and doesn't say what the goto does.

Li, if you go this direction then I prefer to have a prerequisite or followup
to change it in the entire file.

-- 
With Best Regards,
Andy Shevchenko


