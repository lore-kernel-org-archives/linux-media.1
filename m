Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331628;
	b=23qye0ifRorLp590L+wwgPsFUOB2MoICzOMpV8fsIGt2r5CBacEYkzRVlwWwwikQHFOw
	 g7wMAN1XkQ88ojpdKneBoOd4dOFxjQuTRG/Y7qkC/1hLL56OLFcSd6uRpPDuIlx6dKgoi
	 d+F06w0DsCFMQt9OGvoJkQDjZ2rCCU9K785BKWk0sEvRap0E/5ipvMndkdl1WX5bAnmTX
	 3ltf+q0PYLG32udqg5yc8gtELyro0KugGsfdqGkALhdcTzxrAXUoru+nLUn4yNUlajJoa
	 b+ebiYFu5S93mjnQ3ZsFGYy8DItGD6kuPUhwgEPtSyAJYvSYcClXnKYDxuKMW+vYN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331628;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=o4VMmyI/ds2g6GOVRjKT+6rVLBLcBHyBt25EQNOVTN8=;
	b=4eKthMuxZ9wt3mMZ46a/p9taw2QDiQ1HNOUswF6mdT5Vsbf8uE4M6zqqVn528MY/YUyT
	 F9vVfRHKTW/uCh90cXRM1zBf+xHkEVQNOKBovTVDivBAX9qU2bh/3J6thH5A2NbRa4ytb
	 T460X6qz0kcRVYiXirB/LjnqhecGGLvHTlsEKP2ZQtgpNjTMsnNaJ1VU7QS+OVqKzycvX
	 /OjjoR3O0HPJvPk3sPc3sJ8LPluR1tbDtkXV5jAq63iisr2BQLgqHYBC1i+AM7vmop6p2
	 Rzfy82dKu16nqFg4Y5wYDXYsNE5Hx9KNtnpIWe5K66Sg5f38d/0qUF+Wo1HQxAEbkpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UHgAgQ8U;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D80606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UHgAgQ8U
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261215104658euoutp02c5f87d7af85ec38c16a2999d39aa5f37~xZ5WWib9U0764107641euoutp02N
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:46:58 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261215104658euoutp02c5f87d7af85ec38c16a2999d39aa5f37~xZ5WWib9U0764107641euoutp02N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797331618;
	bh=o4VMmyI/ds2g6GOVRjKT+6rVLBLcBHyBt25EQNOVTN8=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=UHgAgQ8UgbWHVxAP4isakPlAtCbcODKkuxjKuPRKFAS3DgWiHyIJl/yC7BvAe7wSi
	 XzOzcuYOqP2RcFKbEhgzF/6lMa+0/IV9ErbXNh/+48D/yQkOUJPYfNJaYR7VFv8+yg
	 vItJHmPT0Z6ihGF2SZe3nZqEEIYatUk+whBz++RA=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261215104658eucas1p2dcb51b36f0d3bdc492576a33ae34cffe~xZ5WF-K2H0726407264eucas1p2u;
	Tue, 15 Dec 2026 10:46:58 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261215104657eusmtip10108eb2d5a4c54cefd373ac66bcfdc4f~xZ5VZzYDF2399223992eusmtip1B;
	Tue, 15 Dec 2026 10:46:57 +0000 (GMT)
Message-ID: <09f654ac-4e63-4838-a3ab-94231fa46710@samsung.com>
Date: Tue, 15 Dec 2026 11:46:56 +0100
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
Subject: Re: [PATCH] media: videobuf2: dma-contig: Sync non-coherent buffers
 on CPU access
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, Hans
	Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	linux-media@vger.kernel.org, bryan.odonoghue@linaro.org,
	stable@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261214-non-coherent-fix-v1-1-797ff380c36c@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261215104658eucas1p2dcb51b36f0d3bdc492576a33ae34cffe
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261214170045eucas1p1fa1dcac5599f9a4079345414bf977141
X-EPHeader: CA
X-CMS-RootMailID: 20261214170045eucas1p1fa1dcac5599f9a4079345414bf977141
References: <CGME20261214170045eucas1p1fa1dcac5599f9a4079345414bf977141@eucas1p1.samsung.com>
	<20261214-non-coherent-fix-v1-1-797ff380c36c@oss.qualcomm.com>

On 14.12.2026 18:00, Loic Poulain wrote:
> The begin_cpu_access() and end_cpu_access() dma-buf operations of
> vb2-dma-contig are no-ops since commit 129134e5415d ("media:
> media/v4l2: remove V4L2_FLAG_MEMORY_NON_CONSISTENT flag"). When
> support for non-coherent memory was reintroduced with
> V4L2_MEMORY_FLAG_NON_COHERENT, cache maintenance was only
> implemented in the vb2 prepare and finish operations, called when
> buffers are queued and dequeued.
>
> This is not sufficient when userspace skips that cache maintenance
> with the V4L2_BUF_FLAG_NO_CACHE_INVALIDATE or
> V4L2_BUF_FLAG_NO_CACHE_CLEAN buffer flags, and synchronizes the
> caches with DMA_BUF_IOCTL_SYNC when the buffer content is actually
> accessed by the CPU, as required by the dma-buf API. Since the sync
> ioctl is a no-op, the CPU may read stale data, or the device may
> miss CPU writes.
>
> Implement the begin_cpu_access() and end_cpu_access() operations
> for non-coherent buffers, mirroring the vb2 finish and prepare
> operations. Coherent buffers don't need any cache maintenance and
> are left unchanged.
>
> Fixes: de27891f675e ("media: videobuf2: handle non-contiguous DMA allocations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>

Sashiko points some issues, but those are preexisting items that need
more work on the corner cases of the dma-buf handling in vb2:

https://sashiko.dev/#/patchset/20261214-non-coherent-fix-v1-1-797ff380c36c%40oss.qualcomm.com

> ---
>  .../media/common/videobuf2/videobuf2-dma-contig.c    | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/media/common/videobuf2/videobuf2-dma-contig.c b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
> index d4f5e06ee04f..ceb3e6d24475 100644
> --- a/drivers/media/common/videobuf2/videobuf2-dma-contig.c
> +++ b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
> @@ -428,6 +428,16 @@ static int
>  vb2_dc_dmabuf_ops_begin_cpu_access(struct dma_buf *dbuf,
>  				   enum dma_data_direction direction)
>  {
> +	struct vb2_dc_buf *buf = dbuf->priv;
> +
> +	if (!buf->non_coherent_mem)
> +		return 0;
> +
> +	if (buf->vaddr)
> +		invalidate_kernel_vmap_range(buf->vaddr, buf->size);
> +
> +	dma_sync_sgtable_for_cpu(buf->dev, buf->dma_sgt, buf->dma_dir);
> +
>  	return 0;
>  }
>  
> @@ -435,6 +445,16 @@ static int
>  vb2_dc_dmabuf_ops_end_cpu_access(struct dma_buf *dbuf,
>  				 enum dma_data_direction direction)
>  {
> +	struct vb2_dc_buf *buf = dbuf->priv;
> +
> +	if (!buf->non_coherent_mem)
> +		return 0;
> +
> +	if (buf->vaddr)
> +		flush_kernel_vmap_range(buf->vaddr, buf->size);
> +
> +	dma_sync_sgtable_for_device(buf->dev, buf->dma_sgt, buf->dma_dir);
> +
>  	return 0;
>  }
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

