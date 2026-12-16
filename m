Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423165;
	b=NPOBSpWJcfy7KTpAm8yTqsn3FYKvxYClVHABeyW6tfpe2Xnp/F5g/BizF50TeAdl072O
	 ls5zy7zOTR2XO+ENMFx1gxgIDsZiMj95+QZeP76C6n85EFI49u/7qfITeQ2M16m0BnjcT
	 r73TCiHp8AtBytwPn90+tngaw73lyknSlGQX56aKJLa+vmYJRlyw/QmwH64eSauM/w9oy
	 6GH63HOO3fWRIsMlbGva0XetE3FuQcXIzkG1PMo+B57pahQ8dMpROrGUrej2boTs2lZiq
	 RR3Oj5OXmY5ly+HYwrdYTe6RagcnGZHlWVafzhJtmq4UtXPyIDnvr6p0TSV3YeaU8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423165;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iEG8HrQJ0e19moIn8YGg6wllxSv0w3DQPJeT6mcEZj4=;
	b=YH64tIUE9+zoGs0nGLxAS3etvyzfZ1GYNXRGaE+W/PlyyaKfAlIu52WSHvXASTyX7EZU
	 qQSCjPTZe1s5H0fBIbnTxt/bg3ie8avlmWnzW7K6sEGoTWbYxHTGoku03sJsRqQFLPXY/
	 Zwl40QudW97gVb5QX0NqMyfgvo0eM7dnG1HqI0HAkriZt9znxmqmbO6cUpxIPSSP84Uxm
	 449R2ZrljYg0pxzygwABeapDuVtEgYF/MpA/DSc/NoxNg7MFZ+Stoj3oNMU+lCK/OLEyc
	 mo85pdGhFEMVJL4jvmf33fxAi/NPDOLoKwLu2RZE+Tfi7MBZl3uPLdcfdIDP4CqvT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YFhJlsIY;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9298D606A327;
	Wed, 16 Dec 2026 12:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9298D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YFhJlsIY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423164; x=1828959164;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iEG8HrQJ0e19moIn8YGg6wllxSv0w3DQPJeT6mcEZj4=;
  b=YFhJlsIYXJ8q3Rmd81K//vm3bo9iQwmTUK/jETW6pIrbQoCDCDYUxWLv
   O8utIiBPvngaJpsXFSzT+kNlg5DZfJjdbcKpf8teGwq7YWU+n7wsoR3zN
   IWojoF9HlkmBccI5N9PM0S7GL5+CjgbuvDwZjDFk+T15dhMcF8AEbN+05
   pfWKzxw6rOdrwmoCoUvbHnpRaYdkYFnwYLoEocVasuoHOc+GoPcNylfD9
   LL+HWVvTzbZh5W9E1WTJ2RcqeQtRpoKIphW5lk1CobZmkCjTQqIle3dCD
   2OkxsGsQC2jmNFhtuETYuLlkRdLN1QHuUPTrrvaHqreV1WGUhffV39dim
   g==;
X-CSE-ConnectionGUID: kt16w2hvRFGo5w4YLN7wJw==
X-CSE-MsgGUID: YQ2nuIgQRoSBrjlf89Z6oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6411096"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6411096"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:06:07 -0800
X-CSE-ConnectionGUID: GrpjaqPlQ8CPZDkhu3/Mfg==
X-CSE-MsgGUID: P+HV9QEYTpyVg129X6KZGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8849840"
Received: from mjarzebo-mobl1.ger.corp.intel.com (HELO alaakso-desk) ([10.245.246.30])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:06:05 -0800
Date: Wed, 16 Dec 2026 14:06:00 +0200
From: Antti Laakso <antti.laakso@linux.intel.com>
To: Marco Ziliani <rylos78@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] media: i2c: ov8865: Fix long frame lengths, VBLANK
 on mode change and gain steps
Message-ID: <ayJ-qA4XXAXsTz5u@alaakso-desk>
References: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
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
In-Reply-To: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>

Hi Marco,
On Thu, Dec 03, 2026 at 06:54:58PM +0100, Marco Ziliani wrote:
> Three fixes for the ov8865, found on the Microsoft Surface Pro 5 and
> Surface Book 2 (IPU3) and tested on a Surface Pro 7+ (IPU6) as well.
> 
> Patch 1 fixes the VTS high byte mask, which keeps only bits 11:8 and
> wraps any frame length above 4095 lines. libcamera now sets VBLANK on
> the IPU3 pipeline and its AGC raises the exposure up to the frame
> length, so with libcamera master the rear camera of the Surface Book 2
> goes black, or the stream stalls. It would be good to have this fixed
> before the next libcamera release.
> 
> Patch 2 resets VBLANK to the mode default on every active format
> change, so that a frame length left over from the previous mode or user
> doesn't stick.
> 
> Patch 3 lowers the analogue gain step from 128 (integer gains only) to
> 1, which the sensor resolves to about 1/128 of the current gain.
> 
> Tested on a Surface Pro 5 with the media next driver plus this series,
> built for the running kernel, against the unpatched driver, at 800x600:
> 
>                        unpatched                patched
>   VBLANK 5400          VTS read 1904, 30.25 fps  VTS 6000, 9.60 fps
>   VBLANK 14760         VTS read 3072, 18.75 fps  VTS 15360, 3.75 fps
>   VBLANK after full -> 800x600
>                        14760 (stale)            40 (mode default)
>   analogue gain step   128                      1
> 
> The patches come from the linux-surface tree [1], where irishchug
> (Surface Book 2) and Firas Sharary (Surface Pro 7+) tested them.
> 
> I used an AI coding assistant to draft these patches and the changelogs;
> I reviewed them and can answer for them.
> 
> [1] https://github.com/linux-surface/kernel/pull/181
> 
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>
> ---

The fixed my issues with Surface Pro7, thanks!

Tested-by: Antti Laakso <antti.laakso@linux.intel.com>

> Marco Ziliani (3):
>       media: i2c: ov8865: Fix the VTS high byte mask
>       media: i2c: ov8865: Reset VBLANK on mode change
>       media: i2c: ov8865: Allow fine analogue gain steps
> 
>  drivers/media/i2c/ov8865.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
> ---
> base-commit: d7e7bca7169873b46e857c025c10f3336c1258d8
> change-id: 20261203-ov8865-fixes-033b44cfd7a4
> 
> Best regards,
> --  
> Marco Ziliani <rylos78@gmail.com>
> 
> 
