Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=0ytmoy2rJneHs7ITWNN5G6V2rqmASd9rDMM/b7evW/OIJbxS+BIBNY6JqetTfKG/OjJg
	 vykL5kMTvopMK5qAPSavjsEirImgX1Lh95z/mpjOoKhmmaCqlXvCMwygbcTHuX1Aw06Ol
	 WgHOMI5nt+m1GDJgdv6Gc0Kb7EOMNkT2yKJykscKWWsIQI8Tuu4zC0vAgAdmCqufSzK39
	 jzkrpHLHx1alhhJl4+KDC6P1Y/XMngjB1kRgIGnMU4qFtxf5CMwShSGRVcKyDGHBid3rN
	 aWZHz5aDHRUtK/YKbXa2hxeClWla9ndoSRzJZ83jDWwgp4GQnpWNz566KVXjqx0+KFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yUr0BUQGx3QmtGXdrj5LnVg8xWub2bQnC4HFXhUvN2g=;
	b=IRe0Dibkll13W/ppxRGdCjQCjmIK58VlqX35eiCcxuES4R4jMZxvuslheCh+wG7Oa9yg
	 WGDcfWRErwH/CWPWP2nerVeqFeZb4Blv7HzhsChO2JAXi+S7D8z7QUFhg3xFlZURPcB0n
	 I9/ZE0M5jSxiillkh0VlSP/RCq1yVKgK5ZsQxR4oTtwPbykab+4MV2V1SnRczqg8MM4cD
	 BY61aYvPcCVIbcwUsR1XHU9gEsAdIPJT7fwklRoSaS1Qc8EV+H693qEcQoC5tKRg4esUB
	 WpR5lWNO5yyq0zr39uTGabuOide6Jg71XYgezbthMv4TJWaX3xT/hvZR/t+9+2hpKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpY7TTJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1591F60753D8;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpY7TTJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F5B1F02809;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239287;
	bh=yUr0BUQGx3QmtGXdrj5LnVg8xWub2bQnC4HFXhUvN2g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FpY7TTJqQdZ8AQLD0GnL99xC4YVSdI7WprPGTl1WcIamnE4XrDpIYQiOLXCZgXhW0
	 syCNEVuce3DWrzOsOsPfa4N/ZZcdrKM6RfVJPkij3kRzFERdLfGAY2uXL5eEfzJEiK
	 BDs88sKU18qJ9K+SammMcLQ+JEhKrBfE28HogDD8j7xgInfGGfAupr6n/Vi/4x21gR
	 Zrp4CAHUPXtCSiTrxeVGiRznikjL6r0Iqtqt3+f/9xLtWc1f+44kCLHO6IuDYVZgZt
	 0HdE8ByOC79D+RwD9EQiuKMibRHgJAHmkFIIdsaf7uKUaUQxyrh4NVVBVgWgWZ+aQL
	 odhbNm/J+/ouQ==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, Hans Verkuil <hverkuil@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Subject: Re: [PATCH] media: vpif_display: free channel objects after the IRQ
 is freed
Message-ID: <20261214-greedy-busy-echidna-a3beeb@quoll>
References: <20261210080045.4187745-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210080045.4187745-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 16:00:43 +0800, Yuanfu Xie wrote:
> vpif_probe() registers vpif_channel_isr() with devm_request_irq(),
> passing &vpif_obj.dev[res_idx]->channel_id as the dev_id cookie.
> That pointer points into a struct channel_obj allocated with
> kzalloc_obj() by initialize_vpif() and freed by free_vpif_objs(),
> which kfree()s every vpif_obj.dev[i].
> 
> vpif_remove() calls free_vpif_objs() before returning, and the probe
> error path does the same at the vpif_free label.  The devm-allocated
> IRQ action is only released afterwards, when the driver core runs
> devres_release_all() -> free_irq().  With CONFIG_DEBUG_SHIRQ enabled,
> free_irq() invokes the handler once with the dev_id cookie, so
> vpif_channel_isr() reads *(int *)dev_id from memory that
> free_vpif_objs() has already freed.  Every driver unbind takes this
> path; with KASAN it reports a slab-use-after-free:
> 
>   BUG: KASAN: slab-use-after-free in vpif_channel_isr [vpif_display]
>   Read of size 4 at addr ffff8880090206b8 by task rmmod/86
>   Call Trace:
>     vpif_channel_isr [vpif_display]
>     free_irq
>     release_nodes
>     devres_release_all
>     device_unbind_cleanup
>     device_release_driver_internal
>     driver_detach
>     bus_remove_driver
>   Freed by task 86:
>     kfree
>     vpif_remove [vpif_display]
> 
> Fix this by allocating the channel objects with
> devm_kzalloc_obj() in initialize_vpif() instead of kzalloc_obj(),
> so they are released from the same devres list as the IRQ, and by
> dropping free_vpif_objs() and the vpif_free label.  Device-managed
> resources are released in reverse order of registration, so
> free_irq() -- including its DEBUG_SHIRQ synthetic callback -- now
> runs before the channel objects are freed.  The success path is
> unchanged.
> 
> Fixes: 9c63e01e2b67 ("[media] media: davinci: vpif_display: Convert to devm_* api")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU on a debug kernel
> config with CONFIG_KASAN, CONFIG_DEBUG_SHIRQ=y, CONFIG_PROVE_LOCKING,
> CONFIG_DEBUG_OBJECTS_TIMERS and CONFIG_DEBUG_OBJECTS_WORK enabled.
> vpif.ko and vpif_display.ko were built unmodified out of tree against
> that tree; a stub module registers a vpif_display platform device with
> platform_data (subdev_count=0) and an IRQ resource so that probe
> succeeds, and another stub module plus a reserved memory page
> (memmap=4K$0x10000000) provides the vpif.ko register window.  The
> free_irq() DEBUG_SHIRQ synthetic callback is synchronous in the rmmod
> thread.  Before the patch, rmmod hit the KASAN slab-use-after-free
> below in 3 out of 3 runs.  With the patched module and an identical
> test setup, probe and rmmod complete and no KASAN or other warning
> appears in 1 out of 1 runs.
> scripts/checkpatch.pl --strict reports no errors or warnings for this
> patch, and the patched module builds and loads.
> 
> A reproducer is available privately on request.
> 
> [    6.677860] BUG: KASAN: slab-use-after-free in vpif_channel_isr+0x1e/0x330 [vpif_display]
> [    6.677866] Read of size 4 at addr ffff8880090206b8 by task rmmod/86
> 	...
> [    6.677877] Call Trace:
> [    6.677916]  vpif_channel_isr+0x1e/0x330 [vpif_display]
> [    6.677920]  free_irq+0x350/0x4c0
> [    6.677926]  release_nodes+0x5a/0x90
> [    6.677930]  devres_release_all+0xec/0x140
> [    6.677942]  device_unbind_cleanup+0x4d/0x120
> [    6.677945]  device_release_driver_internal+0x25a/0x2f0
> [    6.677949]  driver_detach+0x80/0xf0
> [    6.677953]  bus_remove_driver+0xa8/0x110
> [    6.677956]  __do_sys_delete_module+0x25e/0x3b0
> 	...
> [    6.678075] Freed by task 86:
> [    6.678084]  kfree+0x324/0x510
> [    6.678086]  vpif_remove+0x45/0x60 [vpif_display]
> ---
>  .../media/platform/ti/davinci/vpif_display.c  | 34 ++++---------------
>  1 file changed, 7 insertions(+), 27 deletions(-)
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




