Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385449;
	b=QQhrXnYl6zytj9456TfpSeAjd17EAzS8Aw6kbkfOXhg9emSGqenJwwd8ZcqzFHbfWQoN
	 FDgkTjvWqitfFZR9g1befNQAbTIVWq7ZVMwfTM4zqgdkZZ4/StDHzoSDkdvm6zGThDstW
	 4AALvcI+HHbcMdopqMij6xlvR0kos1WumVRyXBy/4o852w1nonNxfj7MjaLaInqAI1YIV
	 TtLB7VWpd19CBCM3tNnzP9vN50WHWQFvXSVEmKYxEMkh0SjGtPVtuVcaLWHqhHuk+cM/B
	 0cKICRWUItccD6fZ5/DcQ7Qj/o7g9nS7hb36wE7etUygGXd6p9YWsungtlcb1TS7Lxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zbtEp3HSDLJTPyVjKXny8mmOmzrg/IAHpIvoA11lyK8=;
	b=dMljKK5FxJvymJnjm7i1G0gXV+3Aa+kpslJdHjsL7kDuovyjtx4ignPCj8pxVrrgqaZC
	 2ZOvpCEngoTmJ/MRuKLs8au4pUVIKwrVdJjxBTTP7lIIdvDIj+546PBqMBUNQ3ZU1ralh
	 aRHbCR1M33tyRx+inRuU5MSJE4X7XFB5JMYag7XPs27dBTjpoJkvRGdmkKW1rZtuFa3i8
	 QahqEMCt3BiVRt+geQkZS5UPVeoa2FBiIhafTT5runnK1SLDG4ATU1js5gH+sD64TUT9y
	 35Dn5DggrLfW6ET1cDw9MPExtG6gqJ7CTbtovBtqUxRGLJ+ON3FxH4k/X/AoRydQjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qkpa4PR2;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3AC606A32D
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 11:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D3AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qkpa4PR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796385450; x=1827921450;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zbtEp3HSDLJTPyVjKXny8mmOmzrg/IAHpIvoA11lyK8=;
  b=Qkpa4PR2vGI/85Y28M7IJsqSs3DEWtmaj7OXs6QvRxUof1TzkIwq7bN2
   ntripXTNFAkIVrgVuaQqGf602xAXJrR/bRIR0VFV1+bMCQyZxLDbKviaN
   gieI7fefL+uKi7BLyt/wIjZoQrqyeVFVo5xM82kyjFGyi6O0S547k6sNx
   5GjVD0Rbg1Vs+iaCZTVOiYZO/t9Kcc/ZOgpfvyCC96HyU8YMhcU27wD01
   OFyNjupnGfqfw+MGR9kCw7t6GNTTGK/Xmzq9GwoUcxiK0qgmYAyGmHdSV
   3jNs5XaMWLdDM5oIc2Kp/n1UTVR/40YqJUBzNe3nVmHBjvO13XcMTA55g
   w==;
X-CSE-ConnectionGUID: qCqOnGhySVu7DN2chbrYnw==
X-CSE-MsgGUID: DWLEFsDFR62QbsS9LL53Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5287758"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5287758"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:57:30 -0800
X-CSE-ConnectionGUID: O/0wakzuT4SlNf4kcKQd3w==
X-CSE-MsgGUID: xpAShjsiQ/q6T0EpztphCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14185901"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:57:27 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 6EFD4121B3D;
	Fri, 04 Dec 2026 13:57:25 +0200 (EET)
Date: Fri, 4 Dec 2026 13:57:25 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Nayden Kanchev <nayden.kanchev@arm.com>,
	Konstantin Babin <konstantin.babin@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	laurent.pinchart@ideasonboard.com
Subject: Re: [PATCH] media: mc: Reject disconnected pads on an active pipeline
Message-ID: <axKqpUgxgZiGsgwL@kekkonen.localdomain>
References: <20261124-mali-c720-media-controller-fix-v1-1-961de9306170@arm.com>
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
In-Reply-To: <20261124-mali-c720-media-controller-fix-v1-1-961de9306170@arm.com>

Hi Anthony,

On Tue, Nov 24, 2026 at 04:37:52PM +0000, Anthony McGivern wrote:
> From: Anthony McGivern <Anthony.McGivern@arm.com>
> 
> When starting an already active media pipeline, graph validation is skipped
> and its start count is incremented. This allows a disconnected origin pad
> to return success even though it does not belong to a pipeline.
> 
> Reject a disconnected origin pad with -EINVAL before incrementing the
> start count.
> 
> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
> ---
>  drivers/media/mc/mc-entity.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
> index 7938f785e2e3c76372a585426faa0482d78083ef..4508afacdd68e2a9ab81261561997317ab525662 100644
> --- a/drivers/media/mc/mc-entity.c
> +++ b/drivers/media/mc/mc-entity.c
> @@ -791,10 +791,13 @@ __must_check int __media_pipeline_start(struct media_pad *origin,
>  		return -EINVAL;
>  
>  	/*
> -	 * If the pipeline has already been started, it is guaranteed to be
> -	 * valid, so just increase the start count.
> +	 * If the pipeline has already been started, ensure the pad is a part of the pipeline.
> +	 * If so, it is guaranteed to be valid, so just increase the start count.
>  	 */
>  	if (pipe->start_count) {
> +		if (!origin->pipe)
> +			return -EINVAL;

Can this happen somewhere? Presumably, the caller will have provided a
pipeline that has been started and a pad that isn't a part of it. This case
was intended to allow dynamically adding entities (or pads) to the
pipeline, but I don't think this has been implemented anywhere (nor it
probably works in practice).

> +
>  		pipe->start_count++;
>  		return 0;
>  	}
> 

-- 
Regards,

Sakari Ailus
