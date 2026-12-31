Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714755;
	b=HTKsKfYDRo1rQJN1iLXL7WIc1ZjQXS7j7I4APfIENNKEwLPNtHLXPv3oWvYlptBXBkyA
	 CQbvw88AdLpIq9E5NsBpmp/BiOjBGg4ceG96iOBY3QHIuh8V8Eg5o2H9jisXn0KhRjfEK
	 Qek8wfu75uXn3g+qQOlG2ETDEz4hI2jRh369DpDtrsri62SrGzt0/hNz9qgz6WUsDF4AM
	 ud2SY03F4JQ/+W+ogbeD9uni8lsk6nWt9oeeFFDd/7OOpHONUdtEIXp9ttJUBXMdxJLSI
	 nRyqk+RxiANzpDMWwoxlc2D7xMUJomrKHOkWfB6QkPlyAqiuqpX7iLMruUfxo55Iz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714755;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=X1YNimGpu2BsRUXkRgJJ0DGzLQ0pn/aNi1vgGth3IGs=;
	b=M8DGR/QYtchfqQCwr3W0u8NOEWXQ4h7359596ehjALo1pyzj0SEfhl6l7vsb4hPNl0m5
	 hxADLXe9zpOiodh/8ZHiJ7s3LahxP1dF88jv2aY0Ynnubw+ps8TYoT7kW4KxeKB7Ywes7
	 Vg0tTLRKTkClTgm/wwqeREDeHcU4viMTLbY4OWG3DiL9BVRQOxDF2T1EakqU0TH0EjpPR
	 iEEGqgTbDDKDP4rlD5D17EeSW/3PcSEPd5dCT91yNGRAvcRSML7Qwhpel6OEqkH89l53t
	 Ss8csCTeQW71E3/llbqE3LaXe7SfkpPYT/4/XD2P9lwlJIlEE+Va4LHSGfjArMmmqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=IrWK+44R;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A82606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 10:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=IrWK+44R
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261231105906euoutp02a775fda5cc0977ba4492b7c676619af8~2UYgxURY60431504315euoutp02K
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 10:59:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261231105906euoutp02a775fda5cc0977ba4492b7c676619af8~2UYgxURY60431504315euoutp02K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798714746;
	bh=X1YNimGpu2BsRUXkRgJJ0DGzLQ0pn/aNi1vgGth3IGs=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=IrWK+44Ra8qfwAG3K4BeP0ESGgPxGyH2Ta8e2ifFffR85n3A6RhT9kVdsSKLdShgN
	 tNVRy3yjvTZePn01nfMsOeF6QOA2YUmg0iMfdro1ClX0VFwYybKUkVEsIRJRN66rnQ
	 HMTZoObxhA3nY+VnwcMwy5r1xPmqc8w8LhhaRUV8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261231105905eucas1p1e8cbcc4997c5d7c255bc3219e4fac154~2UYfqYxo41592015920eucas1p13;
	Thu, 31 Dec 2026 10:59:05 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261231105904eusmtip2abd46836ba3265412f42a6323c327996~2UYfPGv3a2651126511eusmtip2L;
	Thu, 31 Dec 2026 10:59:04 +0000 (GMT)
Message-ID: <aea06245-db8f-4496-9ae8-67dac49a58cc@samsung.com>
Date: Thu, 31 Dec 2026 11:59:03 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] media: s5p-mfc: Unregister the video devices before
 clearing ctx->dev
To: Ginger Li <ginger.jzllee@gmail.com>, Andrzej Hajda
	<andrzej.hajda@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261231092659.856308-1-ginger.jzllee@gmail.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261231105905eucas1p1e8cbcc4997c5d7c255bc3219e4fac154
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261231092708eucas1p2d8ca8f3bec256c15686fce29a3fdde6d
X-EPHeader: CA
X-CMS-RootMailID: 20261231092708eucas1p2d8ca8f3bec256c15686fce29a3fdde6d
References: <CGME20261231092708eucas1p2d8ca8f3bec256c15686fce29a3fdde6d@eucas1p2.samsung.com>
	<20261231092659.856308-1-ginger.jzllee@gmail.com>

On 31.12.2026 10:26, Ginger Li wrote:
> s5p_mfc_remove() clears ctx->dev of every open file while the video
> devices are still registered. Everything that runs until they are
> unregistered finds a NULL pointer:
>
>   CPU0 s5p_mfc_remove()             CPU1 s5p_mfc_poll()
>   mutex_lock(&dev->mfc_mutex)
>   ctx->dev = NULL
>   mutex_unlock(&dev->mfc_mutex)
>                                     dev = ctx->dev
>                                     mutex_lock(&dev->mfc_mutex)
>                                     -> NULL pointer dereference
>   video_unregister_device(..)
>
> The ioctls and the interrupt handler use ctx->dev in the same way.
>
> In s5p_mfc_remove(), unregister the devices before clearing the ctx->dev
> pointers. Also disable the interrupt before the pointers are cleared.
> Let s5p_mfc_poll() directly use video_drvdata() to get the device pointer.
>
> Found by an experimental static analyzer for concurrency bugs. The
> bug was further examined through source-code inspection. The patch is
> assisted by Claude-Opus-5.6.
>
> Fixes: d695c12c57fe ("[media] media: s5p-mfc fix invalid memory access from s5p_mfc_release()")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
> ---
>  drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
> --- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
> +++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
> @@ -1027,7 +1027,7 @@ static __poll_t s5p_mfc_poll(struct file *file,
>  				 struct poll_table_struct *wait)
>  {
>  	struct s5p_mfc_ctx *ctx = file_to_ctx(file);
> -	struct s5p_mfc_dev *dev = ctx->dev;
> +	struct s5p_mfc_dev *dev = video_drvdata(file);

s5p_mfc_poll nukes a few lines later if video_drvdata() returns NULL, so this change doesn't help much...

>  	struct vb2_queue *src_q, *dst_q;
>  	struct vb2_buffer *src_vb = NULL, *dst_vb = NULL;
>  	__poll_t rc = 0;
> @@ -1458,12 +1458,19 @@ static void s5p_mfc_remove(struct platform_device *pdev)
>  
>  	v4l2_info(&dev->v4l2_dev, "Removing %s\n", pdev->name);
>  
> +	timer_shutdown_sync(&dev->watchdog_timer);
> +	cancel_work_sync(&dev->watchdog_work);
> +
> +	video_unregister_device(dev->vfd_enc);
> +	video_unregister_device(dev->vfd_dec);
> +
>  	/*
>  	 * Clear ctx dev pointer to avoid races between s5p_mfc_remove()
>  	 * and s5p_mfc_release() and s5p_mfc_release() accessing ctx->dev
>  	 * after s5p_mfc_remove() is run during unbind.
>  	 */
>  	mutex_lock(&dev->mfc_mutex);
> +	disable_irq(dev->irq);
>  	for (i = 0; i < MFC_NUM_CONTEXTS; i++) {
>  		ctx = dev->ctx[i];
>  		if (!ctx)
> @@ -1473,11 +1480,6 @@ static void s5p_mfc_remove(struct platform_device *pdev)
>  	}
>  	mutex_unlock(&dev->mfc_mutex);
>  
> -	timer_shutdown_sync(&dev->watchdog_timer);
> -	cancel_work_sync(&dev->watchdog_work);
> -
> -	video_unregister_device(dev->vfd_enc);
> -	video_unregister_device(dev->vfd_dec);
>  	v4l2_device_unregister(&dev->v4l2_dev);
>  	s5p_mfc_unconfigure_dma_memory(dev);
>  
> --
> 2.46.0
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

