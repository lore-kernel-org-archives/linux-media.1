Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=ZEoY2agRwyVnnRwEpUNN32YlTl3Yf2sci0XTTgZ01RZau5m5zYcobmWDQL3IEThysCHs
	 NvsXCTkAfftJ4A2TYbVmPZ9nzjAiZKhU4M3+X0CoUBqVcEwcZ7F5qaKYO4dFZualz8JsA
	 NC7pnQk8qxZRw/8v4fjxbjWBNEHLxHw0WjDLmIlZZycsul5Ycfb908KDF8hboUzpyHZF4
	 J198gxTEJfP7VGJxW9MH+quv1tw0WY8tmB7OgDklAW9UyCtuToFH+XrnYGX3koyKRyYk+
	 SzrkpB88ek7ldDpX/5sgIN5/eD1zSHp0yrDbpkE0Wr2l7S5WBNVkXbq9rWt0JAqZGcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DIg472nG3wynBKP4ERMHPmFt/tBlsr8birYxWosKRqA=;
	b=OlIhQjr880iHdnnUkGM4N8mBZf+MYCopEa4us0f051fwlCLpUrhGxElbpFtZKZ3PHFQx
	 PZR3PmSYVyJhVIHKuhk4+B0FLf24r5ZNSnhxDLvhD1rmaPuFhmv3uHOIxFu43HmnHzsMt
	 yqz4MVTrcbSRiZkxT0Rx7UmwnITVo40p6nttkJn4QzjUa8Jc4lGieTMCs4mk0egCyG0od
	 xep0+B+kgLQ/qkjHB37xkn1Xvg/E5m1rjrlJA9LlquLc+8i656+Inbj8/hmjDXpPjUCt7
	 Ipqotq+6V9W6qobmftdLxZvgClOnYtE6OU9jU7CIpEBkxaG6UJx5g6uhEXbMA7oaogQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIjLC7iy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A046070420;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIjLC7iy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0D01F01D63;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=DIg472nG3wynBKP4ERMHPmFt/tBlsr8birYxWosKRqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RIjLC7iyPGeehAC7MnMAPj58JQ11IybU8/f2/7ghxT8s77PFiLkWTmhQapD4q3m4o
	 Htarns5dGSiu7DunqEiuqNlcmvdQ6+MqcMj6XSoP+SapJ59YRNyiJ8dceCMSb4Q3oY
	 rrHUfZ9Lt3xmnTM74fCUVMDyRmncQ6521Ifi8xQOf3T7KYIxlugDUZa965z8+trdHG
	 vL6UWOg4IHlJepgHPl5gDsvwsMEajaL+c5N8nhFPXwtTsF0EMJii4WXJ2O0BbL43s8
	 k4h0HEvkAkEBSsz8LOB51funLKJx4+sld56y3WmIiXvZTg6h23Rft4NB5WKS3mD2WW
	 VXN5XjAwMjr6w==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Samuel Holland <samuel@sholland.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>
Subject: Re: [PATCH] media: sun8i-di: manage the m2m device lifetime with
 devres
Message-ID: <20261214-rough-sapphire-kingfisher-228b69@quoll>
References: <20261212092742.2752613-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092742.2752613-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:27:42 +0800, Hao Jiang wrote:
> deinterlace_remove() frees the m2m device before the interrupt handler is
> unregistered:
> 
> 	v4l2_m2m_release(dev->m2m_dev);
> 	video_unregister_device(&dev->vfd);
> 	v4l2_device_unregister(&dev->v4l2_dev);
> 
> v4l2_m2m_release() is a plain kfree() of struct v4l2_m2m_dev. The handler
> installed by devm_request_irq() in deinterlace_probe() stays requested
> until deinterlace_remove() returns and the driver core runs
> devres_release_all(). An interrupt delivered in that window reaches
> deinterlace_irq(), whose first statement is
> 
> 	ctx = v4l2_m2m_get_curr_priv(dev->m2m_dev);
> 
> and v4l2_m2m_get_curr_priv() takes
> spin_lock_irqsave(&m2m_dev->job_spinlock) on the freed object. The window
> does not depend on userspace using the device: the m2m device is
> dereferenced before the if (!ctx) check, so one interrupt during removal
> is enough.
> 
> The KASAN report below was captured on 7.4-rc6 in QEMU, and the same
> report reproduces on current mainline (07aa4b02beee). Without the patch
> it reproduces in 3/3 runs on 7.4-rc6; with the patch applied the same
> test produces no report in 1/1 run. The faulting address is 0x230 bytes
> into the freed kmalloc-1k object, i.e. the lockdep map of job_spinlock
> (job_spinlock is at m2m_dev+0x218), and the allocation and free stacks
> point at v4l2_m2m_init() from deinterlace_probe() and kfree() from
> deinterlace_remove().
> 
> Create the m2m device before the interrupt is requested, and release it
> through devres instead of explicitly in remove(): call v4l2_m2m_init()
> before devm_request_irq() and hand v4l2_m2m_release() to
> devm_add_action_or_reset(). Devres actions run in reverse order of
> registration, so the IRQ action installed afterwards is released first
> and v4l2_m2m_release() runs only after the interrupt handler has been
> removed. The explicit v4l2_m2m_release() in deinterlace_remove() is gone,
> and so is the err_video rollback path that only existed for a
> v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
> device when probe fails after it has been created. No explicit
> free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.
> 
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_LOCKDEP=y and CONFIG_DEBUG_SPINLOCK=y. The sun8i-di module under
> test was unmodified; only the test environment was added (a stub
> platform device supplying MMIO, IRQ, clock and reset resources). In the
> test environment only, the removal window was widened with a kretprobe.
> Without the patch the KASAN report appears in 3/3 runs on 7.4-rc6 and in
> 1/1 run on mainline. With this patch applied the same test still opens
> the window and still injects the fake interrupt after
> v4l2_m2m_release(), but no KASAN report and no warning appears and the
> unbind completes normally (1/1 run on 7.4-rc6). A run without widening
> also hit the same report once. A reproducer is available privately on
> request.
> 
> [    9.144889] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    9.144907] Read of size 1 at addr ffff88800bacea30 by task repro/81
> [    9.144964] Call Trace:
> [    9.144971]  <IRQ>
> ...
> [    9.145157]  _raw_spin_lock_irqsave+0x3b/0x60
> [    9.145234]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [    9.145296]  deinterlace_irq+0x27/0x210 [sun8i_di]
> ...
> Allocated by task 82:
> [    9.145942]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [    9.145983]  deinterlace_probe+0x41d/0x5e0 [sun8i_di]
> ...
> Freed by task 92:
> [    9.146238]  kfree+0x31f/0x500
> [    9.146249]  deinterlace_remove+0x3a/0x60 [sun8i_di]
> [    9.146278]  unbind_store+0xac/0xb0
> ...
> [    9.146352] The buggy address belongs to the object at ffff88800bace800
> [    9.146352]  which belongs to the cache kmalloc-1k of size 1024
> [    9.146361] The buggy address is located 560 bytes inside of
> [    9.146361]  freed 1024-byte region [ffff88800bace800, ffff88800bacec00)
> 
>  drivers/media/platform/sunxi/sun8i-di/sun8i-di.c |   27 ++++++++++++----------
>  1 file changed, 15 insertions(+), 12 deletions(-)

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




