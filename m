Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938222;
	b=O7pf2kUW1TDybPJrCRfn+shGiSufBwDpfeVg3B7ftBv+0Mh/hqbYCNFFIOjuosiU4MlD
	 5JeQZXb2X5ASwggivFyGGr+WCNq7IMIhU26ctbhBydwxnsXsLVKd3riGItTY8sBpeB3ap
	 LMJ8VlAkJ7Y0IAFehBa3w+I8/relilsFFZLburHRzfXCGi+sAhNIcYQ6DeJbnQ2tM8xjB
	 wI6J0GaTLxwHI2ZxqYSK40Dk06V7ZWcjRSLIJtWajCeAegBB1SCIz4BIqDWAu5uL1ot9b
	 +yuDz+p8A8qEwfzXQ1L1yXPdNKnLHCV8HZnKvydgSB1obs6FXgPS9cSznRcN4XPYV3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938222;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=xe6CRjmcM6LxHUwNixv7gal2yOokH2J1ETeP2aC2DxA=;
	b=14RpANQFf7AzlAxsbrKFoU81r44njPm/k5GQHR0tZbbzsV61hjRwQvXTl4UvlSSGjZTQ
	 rBFzWw03MBdNpHrNo2qGOPx2ZxkzRX+rvS8fjg7lr/pze3mukq8EqAzSz9dpv6DUEXZQ6
	 MVLMxxHAUShLwAAv6YmIhsXijLecJPqb8v0aWWdILY56N68y1i3hJZeV3PTgZhOfbLpeS
	 zR3kmEF1i1c1yK0z7avJum66vNikE+sMLtuI9gKitcWzNCk1LsMQ1LNtDa1vCxkPISO+l
	 P1F7xJXUw6SEDkEjdLIXHy3Ou6/DygnNDt1LHDULg70nTT34tgTqn1BhMY2xbEtXTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PoneLApR;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8CA606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 11:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PoneLApR
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261222111654euoutp0104281ebf253074f8336d3b4a2e6c1353~zj0e3gysI0882608826euoutp01Y
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 11:16:54 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261222111654euoutp0104281ebf253074f8336d3b4a2e6c1353~zj0e3gysI0882608826euoutp01Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797938214;
	bh=xe6CRjmcM6LxHUwNixv7gal2yOokH2J1ETeP2aC2DxA=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=PoneLApRR0JFnWJ6Eaus8odUJ2JCG0mLFjRF/RdbDCGmRgvd3MUVzQxg5JiwU3iBM
	 qB44yVNpvv6ElnJmssjJ91D21EMlrpipl6p/SV2d6jPmedE5xREvfwDqy78fnO7ymH
	 Z8ot/hTbJlnJYUjkLKfyhA15DgOj36Up6v35hhWI=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261222111654eucas1p1799aa0d0b83ada70af822022bfadff5d~zj0enOml_1694316943eucas1p1m;
	Tue, 22 Dec 2026 11:16:54 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222111653eusmtip271665d72785759e36de4b01bff687861~zj0dzedE70965809658eusmtip2I;
	Tue, 22 Dec 2026 11:16:53 +0000 (GMT)
Message-ID: <e48dd012-0375-4633-9cc9-97954b7949b8@samsung.com>
Date: Tue, 22 Dec 2026 12:16:52 +0100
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
Subject: Re: [PATCH v3 1/5] media: videobuf2-dma-sg: do not skip the first
 sync of a new buffer
To: jerome.berclaz@proton.me, Dmitry Osipenko <digetx@gmail.com>, Mauro
	Carvalho Chehab <mchehab@kernel.org>, Thierry Reding
	<thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, Sergey Senozhatsky
	<senozhatsky@chromium.org>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, Mauro Carvalho
	Chehab <mchehab+huawei@kernel.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261219-tegra-vde-fixes-v3-1-4ea951c0f2e2@proton.me>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261222111654eucas1p1799aa0d0b83ada70af822022bfadff5d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261219221824eucas1p2d5a9d196ad14fd13532717558944f02d
X-EPHeader: CA
X-CMS-RootMailID: 20261219221824eucas1p2d5a9d196ad14fd13532717558944f02d
References: <20261219-tegra-vde-fixes-v3-0-4ea951c0f2e2@proton.me>
	<CGME20261219221824eucas1p2d5a9d196ad14fd13532717558944f02d@eucas1p2.samsung.com>
	<20261219-tegra-vde-fixes-v3-1-4ea951c0f2e2@proton.me>

On 19.12.2026 23:18, Jerome Berclaz via B4 Relay wrote:
> From: Jerome Berclaz <jerome.berclaz@proton.me>
>
> vb2_dma_sg_alloc() allocates the pages with __GFP_ZERO, which zeroes them
> through the CPU cache, and maps them with DMA_ATTR_SKIP_CPU_SYNC, leaving
> the sync to the first ->prepare(). Since commit dcf3bfe7c71d ("media:
> videobuf2: do not sync caches when we are allowed not to"), that sync is
> skipped when userspace queues the buffer with
> V4L2_BUF_FLAG_NO_CACHE_CLEAN on a queue that allows cache hints. On a
> non-coherent system the dirty lines from the zeroing can then be written
> back over the data the device has written to the buffer.
>
> The flag tells vb2 that userspace has not written the buffer through the
> CPU since the last sync; it cannot know about writes made by the kernel
> at allocation time. Ignore the hint on the first ->prepare() after the
> allocation, so that a new buffer gets the same sync as without the hint.
> Later ->prepare() calls follow the hint as before, and queues without
> cache hints are not affected.
>
> Fixes: dcf3bfe7c71d ("media: videobuf2: do not sync caches when we are allowed not to")
> Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>

> ---
>  drivers/media/common/videobuf2/videobuf2-dma-sg.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/common/videobuf2/videobuf2-dma-sg.c b/drivers/media/common/videobuf2/videobuf2-dma-sg.c
> index c80d3232436d..5fac1cd4f5b7 100644
> --- a/drivers/media/common/videobuf2/videobuf2-dma-sg.c
> +++ b/drivers/media/common/videobuf2/videobuf2-dma-sg.c
> @@ -53,6 +53,13 @@ struct vb2_dma_sg_buf {
>  	struct dma_buf_attachment	*db_attach;
>  
>  	struct vb2_buffer		*vb;
> +
> +	/*
> +	 * Set by vb2_dma_sg_alloc(): the pages were zeroed through the CPU
> +	 * cache, so the first ->prepare() syncs them even if userspace
> +	 * passed V4L2_BUF_FLAG_NO_CACHE_CLEAN.
> +	 */
> +	bool				needs_initial_sync;
>  };
>  
>  static void vb2_dma_sg_put(void *buf_priv);
> @@ -155,6 +162,7 @@ static void *vb2_dma_sg_alloc(struct vb2_buffer *vb, struct device *dev,
>  	buf->handler.put = vb2_dma_sg_put;
>  	buf->handler.arg = buf;
>  	buf->vb = vb;
> +	buf->needs_initial_sync = true;
>  
>  	refcount_set(&buf->refcount, 1);
>  
> @@ -203,10 +211,11 @@ static void vb2_dma_sg_prepare(void *buf_priv)
>  	struct vb2_dma_sg_buf *buf = buf_priv;
>  	struct sg_table *sgt = buf->dma_sgt;
>  
> -	if (buf->vb->skip_cache_sync_on_prepare)
> +	if (buf->vb->skip_cache_sync_on_prepare && !buf->needs_initial_sync)
>  		return;
>  
>  	dma_sync_sgtable_for_device(buf->dev, sgt, buf->dma_dir);
> +	buf->needs_initial_sync = false;
>  }
>  
>  static void vb2_dma_sg_finish(void *buf_priv)
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

