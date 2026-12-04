Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384677;
	b=zfQAaG57KkfMkxqP8q2AXtAo5eWcX3M+BFMsxO7YRnsz9OT7BxKmGV8Bpj4sBLBUDA7F
	 AX03nkmKlL7lw8ZU287w75LE5Bm84+f6Y2/wKsiGVvMPA9w3iDnwwRDUnUY8Q0f4oVvt8
	 CAX2YhJyw4pFOtZulUvjaHbEQawmgwNNnYyydYGYxErP0gv60TpUUHmgzBpuXAidmOD8L
	 XLy6cYq4dRz2F+h+CwVCdASGW7qay1UbJL2vZbxYpTrxL2fQPmtxHFJH5VVWXhd9/FLRl
	 +CvRj2PQeWmJXcPtV/9n0qXhiAnM4TG/IBXWfW4nc2X92DIor6QAp8/BGeHOCU1JTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384677;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HFvqiRWwUmngQ+zUPDj71AEMENQgkw6tFkfdInUBX9U=;
	b=458vtAO2GasnZQL+huxCVQ0Nmlhd1FbnBdtlAc56s96E/lpHIpYS0nA+FZV5eUAKmjEX
	 gyrOW2+fDuYNUqXqmoNujh3yhMp+exgT52mJSr8OcPtpD7p2HU+AIU7IZEIG7Kj+INXHj
	 E+QT1OcWy0669tfOKrTjJkgtt2PWaCa2D3BcKyp/N3rfr8cnGDBxuD8C4iJ6TOw5VCDm1
	 VSiVNkZoiHAbY8jQBsh6KWYHUmozLJl7Rt0Xj4nSIgRACuDwkWpBC/koFkAGjmOusf2PO
	 dN4ELstJrkbagufVYFZ8dSHwQqxv1zvHdWWN3UM7S/5IhK50eiT1WBZSt0urGg01jTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KXPc43ik;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0B3606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 11:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KXPc43ik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384677; x=1827920677;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BcNERalxS2u7dzcdby0yYVBfUWD1+8XJbHx5TjSMVyE=;
  b=KXPc43iknehvA4bt8qI8M6Ra+C/Wx4ok/sspY84dOfUCVyG/hb/rMdEy
   a6n08PEOZjFuIAuRiwc6Q6SCDmrv9SNhkYLOvelEPUq5Fu4gl+VjcLojW
   qcfVv9DffYt9DlIbFSEYNmssCcsoqqUGgMzl7nqUnht/QJRZg4B62pebp
   lAzSSzblEga7ssGww23IJnd3M6t0F1e64gFcAXEwVmlGaZiUIKx9AhRcE
   MvwK8TNgpHgW1ghkSRXZqeYndhLXhLCbeXEzKSMrqNyRP+ZJXE7LtuIB3
   Yr+KVo9devFEXqblQhuGSclhboa+TEhb7CwL/Y72If6jmg1N1Rfu+7qcu
   w==;
X-CSE-ConnectionGUID: LONNG0y8TOqdgHPYptf8WA==
X-CSE-MsgGUID: wdjVzlnKRWm2ZSzzJ8KdfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="13935"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13935"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:44:36 -0800
X-CSE-ConnectionGUID: twglkdO1Sq+WBnbYe/Xuqw==
X-CSE-MsgGUID: MnUyu0b1T3yk2dXPU84DWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13864319"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:44:35 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 472DF121B3D;
	Fri, 04 Dec 2026 13:44:33 +0200 (EET)
Date: Fri, 4 Dec 2026 13:44:33 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: "Yew, Chang Ching" <chang.ching.yew@intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	"Sapre, Sarang" <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>, linux-media@vger.kernel.org
Subject: Re: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8
Message-ID: <axKnoT-D-dxNs9ZQ@kekkonen.localdomain>
References: <20261203054404.688784-1-chang.ching.yew@intel.com>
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
In-Reply-To: <20261203054404.688784-1-chang.ching.yew@intel.com>

Hi Chang Ching,

On Thu, Dec 03, 2026 at 01:44:04PM +0800, Yew, Chang Ching wrote:
> Set the CSI-2 port count to three for IPU7.5 and IPU8 instead of
> four, so the driver registers only the available CSI-2 ports.
> 
> Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>

I'll add Fixes: and Cc: stable here, too.

Can you either add quotes around your name or remove the comma in the
future? At least b4 in Debian leaves just the tag there, removing
everything after semicolon.

> ---
>  drivers/media/pci/intel/ipu6/ipu6.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/pci/intel/ipu6/ipu6.c b/drivers/media/pci/intel/ipu6/ipu6.c
> index 09e6d2a4e2a0..2e0b78fe6220 100644
> --- a/drivers/media/pci/intel/ipu6/ipu6.c
> +++ b/drivers/media/pci/intel/ipu6/ipu6.c
> @@ -399,10 +399,13 @@ static void ipu6_internal_pdata_init(struct ipu6_device *isp)
>  		isys_ipdata.csi2.nports = 4;
>  	}
>  
> +	if (IS_IPU7P5(isp))
> +		isys_ipdata.csi2.nports = 3;
> +
>  	if (IS_IPU8(isp)) {
>  		isys_ipdata.csi2.gpreg = IPU8_IS_IO_CSI2_GPREGS_BASE;
>  		isys_ipdata.csi2.gpreg_stride = IPU8_IS_IO_CSI2_GPREGS_STRIDE;
> -		isys_ipdata.csi2.nports = 4;
> +		isys_ipdata.csi2.nports = 3;
>  	}
>  }
>  

-- 
Regards,

Sakari Ailus
