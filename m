Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=GjSfGQPEoCQf+N7leumuKHIjO1De+5ysaO0x30Gy0vttC6WBZY/P+r1vGaOaeE6x53Rm
	 wqZfg4ATS3DGjhWwuyYBHvKGKh8HDJTQpXFQqBUhJrRqISGTGUrZImRjrC/YMEnyqDn6I
	 YWrExYVhY7qvlOBRby1FO9vZlS2mJTWfW+frFSDG2l6rc+mtMcAyNVZhbqMLuEqkSHq+W
	 bANZth00eWABuR1GbH56AunlKRj3t7TOJe8jqxrDuKYFBjG2xxe64Ry4zVkkwENer4bzn
	 1H3wrXKh5zFkns1rAirJhqQ500npbXlt2JXNyM4CQY/ssxvJU/ph0wSWCaJzmfMY/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EZRF16so9nopPaBysbML2NmGiMAC+JIS6eTfkmHX8E0=;
	b=jgRnTlABSFcU/Zk67wZTbb5Lke7BC9T8+Q0eUL37FNFr8RIxVM/6zs0dOl+Y+UaKMNAe
	 58f4tbJBtWlG8bCGijPFXrtYmifz7XCe+8SkbBcMz5f7unS0Lqkd1YVOmM7eutmHkFj8D
	 670SdDDdqgNR8eNLL0TyVxiRJte8NnkV2RBWOCcqxbBwkXxivZjJEbORLF0NBSZhlTOYe
	 N5ZZlGfhXWFLdirnd4H37eQp24+jo9O1iVSudrdD4xs6PW2X47UHeyT19r+y1+eJAduWr
	 RidZ/InCnnklcyxW4W9JTPr0cpRtaX4qHetBnG09Oado+O3NELj/wYZiR00St2MTRNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIt33Tvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377A760753E8;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIt33Tvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7314C1F01D68;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239287;
	bh=EZRF16so9nopPaBysbML2NmGiMAC+JIS6eTfkmHX8E0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VIt33TvgH6z+6ice9MyRx+zSaCSbFnRFWwiBQw1Ie7Ar3Pzp5rhQHCJFXTTTAz3/y
	 HXGtUo01CoinrsGStzBVpnoLgUlgGzoTnbWcwD7Tg6SIKfJ5kFTtOudHzJ5Cncw1p4
	 cJI7vZI8/I+z8F6NXmHi1PoGb/DX9I5fEg133kFPezHHcMgZjzcyOoSLHLEKXUUcEV
	 6gjgpQKCRpvGgipLog4zyYw6fLetYhvuVmUUMf/KsG94xMJGBWM01ussi47Ea9c2mL
	 epm2m252NPx5Xt7W15k8FKfIY1uzE5X/1XfUmyV71pjAdeAqOGrCUkXw69fibAyRiX
	 l2VJQmtqz4cJQ==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jai Luthra <jai.luthra@linux.dev>, 
	Pratyush Yadav <pratyush@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Rishikesh Donadkar <r-donadkar@ti.com>
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Unregister PM notifier first in
 remove()
Message-ID: <20261214-meticulous-tough-bumblebee-496e74@quoll>
References: <20261210075621.4178250-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210075621.4178250-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 15:56:19 +0800, Yuanfu Xie wrote:
> ti_csi2rx_remove() tears down each context with ti_csi2rx_cleanup_ctx(),
> which releases the DMA channel (dma_release_channel(ctx->dma.chan),
> taken only when the device is not runtime-suspended) and then calls
> vb2_queue_release() and video_unregister_device(), while
> unregister_pm_notifier() only runs after the context loop.  Until then,
> every PM_SUSPEND_PREPARE broadcast still reaches
> ti_csi2rx_pm_notifier(), which calls ti_csi2rx_suspend() (a no-op when
> the device is runtime-suspended) and then ti_csi2rx_drain_dma(); the
> latter passes the released ctx->dma.chan to
> dmaengine_prep_slave_single().  dma_release_channel() frees the
> channel's private resources while ctx->dma.chan keeps pointing at the
> channel, and the notifier path and remove() take no lock that
> serializes them against each other.
> 
> Unbinding the driver from a runtime-active device, e.g. while a stream
> is running, at the same time as a system suspend therefore uses the
> channel's freed resources and reports use-after-free on a KASAN
> kernel.  The ordering was pointed out in public review of the series
> that introduced the notifier, but no fix followed.
> 
> Unregister the PM notifier before the contexts are torn down, so no
> suspend callback can run concurrently with cleanup.  Inside
> ti_csi2rx_cleanup_ctx(), unregister the video device and release the
> vb2 queue before dma_release_channel(), so that stop_streaming, called
> from vb2_queue_release(), does not operate on an already released
> channel.  pm_runtime_set_suspended() moves to the end of
> ti_csi2rx_remove(); it only takes effect when runtime PM is disabled,
> otherwise it returns -EAGAIN without changing the runtime status.
> No other behavior changes.
> 
> Fixes: ec8d4573c3d5 ("media: ti: j721e-csi2rx: Support system suspend using pm_notifier")
> Link: https://lore.kernel.org/r/20260520131456.DD9FE1F00893@smtp.kernel.org/
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa) with a KASAN-enabled kernel,
> under QEMU.  The test kernel has no k3-udma, so the DMA channel is
> provided by a minimal out-of-tree OF DMA provider stub that hands out
> one real channel and frees its page-allocated private block in
> free_chan_resources(), so that memory reuse does not mask the KASAN
> report.  The device itself is provided by an out-of-tree device-tree
> module and has no source subdevice, so no video node is registered;
> the reordered video_unregister_device() and vb2_queue_release() calls
> only ran in that unregistered, empty-queue state.  The j721e-csi2rx
> driver itself is compiled unmodified (out-of-tree build of
> j721e-csi2rx.c, cdns-csi2rx.c and phy-core-mipi-dphy.c taken from the
> tree).  The device is kept runtime-active by writing "on" to
> power/control before probe, because the suspend path returns early on
> a runtime-suspended device.  pm_test is set to freezer, so each
> suspend attempt runs the suspend notifier and then aborts instead of
> suspending.  The window between dma_release_channel() and
> unregister_pm_notifier() is widened by a kprobe module that delays the
> return of dma_release_channel() by 3000 ms.  With this, the same
> reproducer reports KASAN use-after-free in 3 of 3 runs on the
> unpatched driver (one report excerpted below); with only
> j721e-csi2rx.ko rebuilt with this patch and everything else identical,
> the same reproducer produces no KASAN report or other warning in one
> run.  scripts/checkpatch.pl --strict reports no errors or warnings.
> 
> A reproducer is available privately on request.
> 
> [   15.532752] lc,stub-dma 10000800.dma-controller: stub: priv free ffff88800b6cc000
> [   15.532882] kprobe_widen: [1] widening window after dma_release_channel() by 3000 ms on CPU 0
> 	...
> [   15.768015] BUG: KASAN: use-after-free in stub_prep_slave_sg+0x2e/0x60 [stub_dma]
> [   15.768028] Read of size 4 at addr ffff88800b6cc000 by task sh/91
> 	...
> [   15.768063] Call Trace:
> 	...
> [   15.768159]  stub_prep_slave_sg+0x2e/0x60 [stub_dma]
> [   15.768166]  ti_csi2rx_drain_dma+0x121/0x210 [j721e_csi2rx]
> 	...
> [   15.768194]  ti_csi2rx_pm_notifier+0x1ba/0x440 [j721e_csi2rx]
> [   15.768205]  notifier_call_chain+0x5d/0x1e0
> 	...
> [   15.768220]  blocking_notifier_call_chain_robust+0xb7/0x120
> 	...
> [   15.768237]  pm_notifier_call_chain_robust+0x1d/0x40
> [   15.768243]  pm_suspend+0x167/0x3c0
> [   15.768248]  state_store+0x86/0xf0
> ---
>  .../media/platform/ti/j721e-csi2rx/j721e-csi2rx.c | 15 +++++++--------
>  1 file changed, 7 insertions(+), 8 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




