Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808025;
	b=jTJMXM2qd/RlQtMCGBAwNbl1Z5SuGdpZpFkpi+ghPO9P4/bDhYfjTa0e0WMaA7LCvOVm
	 tEgpythKXQz2/4q2VCzb59EJVM9s5oSWhyJJ05FqcO40cVm2kuKvReMqpGS4IVVQZfOrR
	 DI6KICqvDUWhhzx3ABodoX6DZn8YeXus8KVv0+Di6m6Wq1Lok40+odxBsOswbmWM+KCpR
	 VtTfOcbUUZ8LxgmN0SHQj3c/U9/VHzYFYO1lYiDDj2cfZDNGqdViiZrK73npEf9l8TjXF
	 Uwb5vyQ8NyxfuHIuVPXHbfLDarvJSMMxqimgwJ7btxZSzDen61Hf8C5FPmJ+LzkiwDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808025;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dRTOGtm2QEf+HqIozDjFhS9tBQqbtNGs+n8KbKYfNiY=;
	b=yrCv8sZ+DvND4R9tqRpj+SAwXjfjJzEhv+a+awY9knT9YY2BIO4EcMaPUglqeruEMset
	 XDaWnVLq6sJBDA70EHvJnDX+PuU0j0tcXceiY/W5YL+0xKrBW8rSGF7SyPYaQRPmpqvkL
	 5A38K/xYWR3I5uH2Im+0sK/vLlNR3Hc1D0uUbJb6oZshv/hCleDu+ZsAB7Ya3s4Xmmguj
	 QYeZseulX1Dh+AOyGhjAoUGuijik7L4tlLW3SRDx865Ed5fNhYolBJSL5sMy9Gb/tSDyu
	 7E4RcfCVbnQpVD6Z9ZOmhiGsrzLJfecthAFCYxdrCUAHjLkgcjAqyypl1b8fV8LoqIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=LAlSxpDx;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93A8606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 09:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E93A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=LAlSxpDx
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 2055CBB;
	Wed,  9 Dec 2026 10:17:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796807858;
	bh=Xt/wSMmkWGD9EEONooWlepWbfZ+eMx5RWkso+zDaLCU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LAlSxpDxn5RM1tm5GFbVZQm7MMaSagDNcHcX57aJYEu8Pc3VsRFrM68jEghUV91UM
	 x66GSpNC0vjPBX6Fxa+okVJZpCZ6S/AOH6K7R1ZNnvBAnAxstacQ5sqGDvcRZM0J5l
	 gzCMSREF6vYuzdBYvtjrTCyWffDS+wE6yMUHKeeg=
Date: Wed, 9 Dec 2026 18:20:17 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: liruijian <li.richking@gmail.com>
Cc: miguel.vadillo@intel.com, sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com, mchehab@kernel.org,
	mehdi.djait@linux.intel.com, linux-media@vger.kernel.org
Subject: Re: [PATCH] media: i2c: cvs: release the subdev state when
 registration fails
Message-ID: <20261209092017.GA1507909@killaraus.ideasonboard.com>
References: <20261209083755.73702-1-li.richking@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209083755.73702-1-li.richking@gmail.com>

On Wed, Dec 09, 2026 at 04:37:55PM +0800, liruijian wrote:
> v4l2_subdev_init_finalize() allocates the active state for the CVS
> subdev. If v4l2_async_register_subdev() fails, cvs_csi_init() cleans
> up the media entity but leaks the state and its two pad configurations.
> 
> Release the subdev state before cleaning up the entity. A failure in
> v4l2_subdev_init_finalize() still goes directly to entity cleanup.
> 
> Claude and Codex helped identify the leak, draft the change and its
> description, and review the error paths.
> 
> Fixes: 8e2b43d2c10b ("media: i2c: cvs: Add driver of Intel Computer Vision Sensing Controller(CVS)")
> Signed-off-by: liruijian <li.richking@gmail.com>
> ---
> Build-tested the driver object on arm64 with GCC 13.3.0 and W=1
> (next-20261207). No hardware test was run.

Please don't send LLM-generated patches for initialization error paths
without testing them on hardware.

>  drivers/media/i2c/cvs/v4l2.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/i2c/cvs/v4l2.c b/drivers/media/i2c/cvs/v4l2.c
> index 71da2d60c4f8..d00df0aa5bc8 100644
> --- a/drivers/media/i2c/cvs/v4l2.c
> +++ b/drivers/media/i2c/cvs/v4l2.c
> @@ -505,10 +505,13 @@ int cvs_csi_init(struct icvs *ctx, struct device *dev, struct i2c_client *i2c)
>  
>  	ret = v4l2_async_register_subdev(&ctx->subdev);
>  	if (ret)
> -		goto err_entity_cleanup;
> +		goto err_subdev_cleanup;
>  
>  	return 0;
>  
> +err_subdev_cleanup:
> +	v4l2_subdev_cleanup(&ctx->subdev);
> +
>  err_entity_cleanup:
>  	media_entity_cleanup(&ctx->subdev.entity);
>  

-- 
Regards,

Laurent Pinchart
