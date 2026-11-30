Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027378;
	b=CS0zXXJOt6z6+jRqnEQhGboLYkY4qb5uz6xfsWrxrjLmVPjGoa64G+69tuOvW5BtiCbr
	 oru2aOM5pAKmGi9s0WA12wffky+eHRCUXDnnYFFmyMlaQHIc7hl27Ur3elsvSoRW+FKMx
	 /HgNVz0YZd9ZizO7vmc+tg2tt7MzTIGEfTGoa2D40qW6kDfXJIKihykdYeD3f7O5tTR+n
	 Fn0OlhdEroGastamllU7TCTnXFhNtAggiNc0H1VWPpzzew+OuCbdy8tKgCTWFIV/yq1rt
	 Xb8hsP5QYwIglOM37qmyYxKgYYdRWIOfo4eS/w6a8YF/Z020BnjXQTVhWAuHt9EaEew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027378;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wwLZVWR7fIeIEnYNMtIo8+vwDhMgn1jl5g4pCrbJHPg=;
	b=POOUMJwFhpOVbY2NZmOoLPTrawI7XRHzex6ujNa13MvteecvJFba3D5nF7aJ7cOOipvg
	 uAg47HFD4KEFmYuY8pwdJGTdi4cCQSFhWq37i4EFfaQQpgZh4eFZWIdW4ZZol5GiTMMVj
	 FjRxmX48MlpDQbM2CVGKDAk7O9ZDOyux8rn5fx57a+WJlHT0d2avhRWP6EJ/i11o+iAKl
	 uHBF6TfZ+YJ1wvBmno8sIMIWnxaWWIwFtkCYk2tHzao0k6KER/xLi9OLVJFtnv8twO53x
	 rwD2k9rnx3nwFi7L4eFNurlSXNkhW13mspb4CwPeqbxTMbIIyxjfdvPeqDCw+ZgGYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T+8aifPe;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF9C606A31C;
	Mon, 30 Nov 2026 08:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF9C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T+8aifPe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796027378; x=1827563378;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wwLZVWR7fIeIEnYNMtIo8+vwDhMgn1jl5g4pCrbJHPg=;
  b=T+8aifPeVIM20oABLRohfBxHKy1jqeir8RQdM3r16rPM+8tffjjUk7DT
   lrkqMz7OiQyhK8ST5d1MtcjnjcT2XFrQ94XfaLcBIuXP0a8GjQvMUzN3q
   VwZyLoLnoeLxqXpy3hhjUPhBNrYB5VhWyp7hIXyChjCp3m4jzxirs6MoZ
   1tOkJifzjf8GuQZTdOlqDmjkdEwfomECytbyfZ4UGQSMWhRpgBNiXLvSz
   pYa4o7W86xk90CkiuieM5SPwWo4GBkeUEAszoM6UmLHmK3o2mu81i41zU
   l51yoK0X35fdK5nUz17D4r4YD5xUIHFzWjbA/HU+BDdB29mGrlRXERKas
   Q==;
X-CSE-ConnectionGUID: HmXH4E4EQrGUIfgl0WjS9A==
X-CSE-MsgGUID: oscuIWIbTqe/rDbMak3RIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4747135"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4747135"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:28:08 -0800
X-CSE-ConnectionGUID: Il32aPAIR6WuBIeJNPlUQQ==
X-CSE-MsgGUID: YUFzAEdBS56uDmG7yy18BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14884742"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.62])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:28:06 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id A52CB11FBCC;
	Mon, 30 Nov 2026 10:28:13 +0200 (EET)
Date: Mon, 30 Nov 2026 10:28:13 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Anthony Garcia <TonysTracer@pm.me>
Cc: antoine.pichot@gmail.com, linux-media@vger.kernel.org,
	mchehab@kernel.org, hansg@kernel.org,
	andriy.shevchenko@linux.intel.com, dan.scally@ideasonboard.com,
	djrscally@gmail.com, dmanresa@gmail.com,
	dave.stevenson@raspberrypi.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] media: i2c: ov7251: fixes and infrared strobe for
 Surface Book 2
Message-ID: <aw0znep0gOFzWW96@kekkonen.localdomain>
References: <9M76pTkfqTFYYV0x7QQegwNjy5ZHwG2LsiwewU-KWrCowx5tvfp2L4W6za362xj-ymlfYDci3p_aGCNp9tPMPgy-jzBu-OFHHZJaNw-1o0c=@pm.me>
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
In-Reply-To: <9M76pTkfqTFYYV0x7QQegwNjy5ZHwG2LsiwewU-KWrCowx5tvfp2L4W6za362xj-ymlfYDci3p_aGCNp9tPMPgy-jzBu-OFHHZJaNw-1o0c=@pm.me>

Hi Anthony,

On Fri, Nov 27, 2026 at 06:10:27PM +0000, Anthony Garcia wrote:
> Tested-by: Tony Garcia <tony@loafecho.com>

Always reply to the same thread; otherwise these will be ignored.

-- 
Regards,

Sakari Ailus
