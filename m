Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946161;
	b=CpunRuqyQhzG5cjZEB4/Ye0bgehKozGJQUfxhGFl0TTmTnKoYmA59kq9KnSrLEpts4Bt
	 jAOpx9s4tHzRBEl4UzKyWxV+ZjyxG8mNvAm1/Eag6cgwx5NQmfNP0cfe676TA377drv5s
	 jHvlg/p8r37sVQ8zG5HFjd+PNRnBA2L11VAQ0aVVah3RPvD4bVBA/C9DNInyqclBgxgde
	 SDO00hWZQTnxjKk6XPRCWRydUvAAmp3WaIFN/eriOympH2VuhxZUSfTHIsJigMb//cJ2X
	 LlJpbhvpX0cnXku0SneHfHOkT2CZ2jTaC7TRUYA0XqH1W9r++0vkD9J01cGaHkHxiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=M4KRmCp4ZpnpKyMxbsrqLBKygCVLahkNFsUGI0Y+x8I=;
	b=Qa0CtbC4GTnhjvHTC0PuikXIRzK0LOA/RYSY0RpwVh2fALItgFYDyL4WUXZGjsvAJuGd
	 7ef9HdoCguvyuMGiNBITxEH0aUWb0kruKb44RQbVVwekcMyBNsPrUrA7yGy1wEQR8WkOZ
	 kUBh93bmUB2wLNWikSicqbiY+SbrwipSloEdFx6Xu786kjAVZa5mU24Ks7h4VbZVgzygQ
	 Xm7hzLVYk1Xy67GqLvoENOZQzpf/7rxUuhnlyJZ+1j+b+mBzYmc0Ku3vSoe4O1aJbAX/n
	 BiQUwG3ZQD1DTqY7S4Tcukog4Qv46r5ccJNOfSY1+6z+8AmZPdsxev1v/yREECBvqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGYvhRwa;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82357606A31A;
	Tue, 22 Dec 2026 13:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82357606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGYvhRwa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797946160; x=1829482160;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=M4KRmCp4ZpnpKyMxbsrqLBKygCVLahkNFsUGI0Y+x8I=;
  b=FGYvhRwa/fLH2jdZYBcKktBlnp2yja5uF85/w/OIWUtVW3aL9zzIlcYK
   s+TTykSFKJlcli1+XwtZuIf1DQjnPKqeNUStyp8LLrZMMoRYBiael+M/I
   gsUxSlpg7rgkZQNMu+/UVt8Ze/2SSPyzvqSoVyrjq3msQhzdkL8S4odDI
   B7L287ffI8gXfSGwVs8dBETVb1doU1adA385DnxwMZ124PetOiHFod28q
   7qYUYJivLlKMkMoooeQUXUXAjRBDCKPIDsysNN7WHTkgeBUYHddmIrzWg
   cXwR95RBe52s/TknsRdICf38IZPEPfmOPyQxXFMKpYZXXzVE8+LLm5iPA
   A==;
X-CSE-ConnectionGUID: vqkdGCZHRy+Q3IIHpfWPNw==
X-CSE-MsgGUID: WVl6KjcQRvGZqMNKPzoEnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055898"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055898"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:29:20 -0800
X-CSE-ConnectionGUID: gjQmQtp6TOuZ3L6mgUXvlw==
X-CSE-MsgGUID: WXAcPe22SkCH99snOhbAJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19130137"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:29:17 -0800
Date: Tue, 22 Dec 2026 15:29:15 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: error27@gmail.com, dawei.feng@seu.edu.cn, hansg@kernel.org,
	mchehab@kernel.org, sakari.ailus@linux.intel.com, andy@kernel.org,
	gregkh@linuxfoundation.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v3 1/2] media: atomisp: Fix scaler descriptor leaks on
 setup failure
Message-ID: <ayp7K7ZZlmW98rFy@ashevche-desk.local>
References: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 09:47:27AM +0800, Guanxin Li wrote:
> If allocation of a single-output scaler descriptor fails, the arrays
> allocated so far are leaked. The video and primary capture loaders
> can also return after a scaler allocation or binary lookup fails
> without destroying their local descriptor.
> 
> Unwind the constructor allocations in reverse order. Destroy the
> descriptor on failure in both loaders and free the video output-stage
> array first if the binary lookup failed. Clear the capture scaler
> count if its binary array could not be allocated, so that the unload
> path does not index a NULL array.

...

> -ERR:
> +	goto out_trace;

Instead, make the below...

> +err_free_vf_info:
> +	kfree(descr->vf_info);
> +	descr->vf_info = NULL;
> +err_free_out_info:
> +	kfree(descr->out_info);
> +	descr->out_info = NULL;
> +err_free_internal_out_info:
> +	kfree(descr->internal_out_info);
> +	descr->internal_out_info = NULL;
> +err_free_in_info:
> +	kfree(descr->in_info);
> +	descr->in_info = NULL;

...go after return and put goto there, so all goto:s are used only in error
paths.

> +out_trace:
>  	ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE_PRIVATE,
>  			    "ia_css_pipe_create_cas_scaler_desc() leave, err=%d\n",
>  			    err);

Other than that, this looks good to me, thanks for fixing this issue.

-- 
With Best Regards,
Andy Shevchenko


