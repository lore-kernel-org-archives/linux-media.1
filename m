Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106756;
	b=dgbdQ0nW5iiKX0Pi4bAHx3L0AV/Q/4Z9oJfBHl0HVZf2Bm9VzrMFOaaWq4os3elOzM5j
	 wLryQqKiDRQi+iUTPnx9w6UBZmLsX7KsTJAL2O/dTQC8PIbSXr3mRQqd//lyY7V7dztY+
	 SFQaRBgMaJtPowtFcIrAkc2bjfr+EXM+aw4i28DGFwADkwwjnUTrpfjIVeecaJPSds0qs
	 ChV7jvwErZRQPs3CP+pup5oBOtANdY5T9egp880BN+Z6qGfb4kccfcy6DBr8tJFEcq57F
	 PN5Q2qP5EuE+WZoQ/96cye7EJeM4w4ff2/ykYX7BEIy+u2hOsWhWy8mgugehcApmkjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106756;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4CYtm+Wcc0SX5ABgIQMPeqRAuumorLK29iWSCwwTT1k=;
	b=EuU9zTPOLROxo222JNBOByJquT+iE3lMImQKV0N911UXFPWDaxXxmhvIzeWGoRaj7kAQ
	 BHHJ2F3q7TutQ4+eLxksVUwC5urnOnWx9z+qc6CQU3vxqIgoOnbm/G+44t4WqtuuJ1yuH
	 TziiMdhfHTv7f1pycS5eUx5I6ptWxUKaY8ZC0UyBJ3dSYgRTNfzDaddDKu2E9gIW8lsqm
	 8n820/8nsCnKqdi/asZIPWp8eCQgpWLyjv7OMgMIQFYbJHA+MDrIuavkNyKNPSDj99hzi
	 4qawGVh3X9wWSRCBCBo/KMri7NlyPSKfPSFpj73e74kZnmkn1NcTH+8G2xl4zYnRGsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=rxagVtlE;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0A8606A31A;
	Tue,  1 Dec 2026 06:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=rxagVtlE
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E2ADD4B0;
	Tue,  1 Dec 2026 07:29:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796106595;
	bh=rD7FA7s1WDuvnz48BgyRZd8RDdLvNNauCk/ckMzhwTw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rxagVtlE0+Icleesiiq8jH29BtgELcOk8OwRE+ewi6MBl6pMWsvQ8exs+zGoz/TXm
	 vecmKrxdwVrbLlJL4f7SI0le0ksMc+meVLHb4OFjpb6n/I2j0SDNH4PH5obqwcRR7b
	 9FqeMS6T21aTCTkQx7oaXNA663FS2niZTHvQKSUk=
Date: Tue, 1 Dec 2026 15:32:28 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: uvcvideo: Enclose UVC_INFO_* macros in
 parentheses
Message-ID: <20261201063228.GE57763@killaraus.ideasonboard.com>
References: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
 <20261201-uvc-sorted-v3-3-a68b2f3afb08@chromium.org>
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
In-Reply-To: <20261201-uvc-sorted-v3-3-a68b2f3afb08@chromium.org>

On Tue, Dec 01, 2026 at 06:20:45AM +0000, Ricardo Ribalda wrote:
> Wrap the values around UVC_INFO_QUIRK() and UVC_INFO_META() in
> parentheses to fix checkpatch.pl errors:
> 
>   ERROR: Macros with complex values should be enclosed in parentheses

It's one of those cases where I would have ignored checkpatch, as those
macros are used in very specific contexts that should make them safe
without parentheses. If you think parentheses are better, I don't mind.

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

> No functional change intended.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> ---
>  drivers/media/usb/uvc/uvc_driver.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index 81373cafad2c..4ca3502df2a2 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2536,9 +2536,10 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
>  	.quirks = UVC_QUIRK_FORCE_Y8,
>  };
>  
> -#define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
> -#define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
> -	{.meta_format = m}
> +#define UVC_INFO_QUIRK(q) \
> +	((kernel_ulong_t)&(struct uvc_device_info){ .quirks = (q) })
> +#define UVC_INFO_META(m) \
> +	((kernel_ulong_t)&(struct uvc_device_info){ .meta_format = (m) })
>  #define UVC_INFO_VERSION(v) \
>  	((kernel_ulong_t)&(const struct uvc_device_info){ .uvc_version = (v) })
>  

-- 
Regards,

Laurent Pinchart
