Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=MmBeUbdf+3a1uwB+lk0DWsNJ56cxlKHLno3ic/evnJgBbXg1o9zgGBqUZ0PlZL/HicpA
	 8rB2tTWo6OEzMmTlF/iHHPHfnoFbC16o5uOHVKb7DKVfE15Grg5BtHyHLPYZSIad8ZfBO
	 uj/Fc2VTPYpTXJ15478UlMmW/9VGwFKAbpxRif4TV8wIhzdsUDIETwAzIUh9HjcySNxky
	 DXBP6NuJOAgZIMiFYSbdOR59oZz3Z5ftRwZzEuv5USd4N0YGk07rpHF+LK8pt+gk0Mc4Z
	 DFfrz8ryoB7CqZQLQLQAfsUrwgwdba//nBvkRQP0kcDT8Ahh5nc/xuReiUBFgDgCQLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/nl/hA3rkPerA4lr//M9UgFD/zseKHmlkmmu0Z6XCQY=;
	b=bSwoLtbHwkdnaP3w6rAJxt5DLk3JOdnkxosg7vlZwDStjM8QCnJw8R7EHMqApTlcVEIn
	 45TBEPz6FN+5BdL04NAmX/9Ps+xjUQ9Ohvvuiy3xAVIvNECLYpxgLYDbi5FC/hVuwabFt
	 eMDoVeE2+s8B7KGfnzL8l0y0/9lS1RObfxf8518NbmSFKfwrhQhL0O56N6psaLlJM82du
	 f7MfmaXonenzxpCWdr5w+tUGIxnPwztaDp8Lii4A+qguQm3JmY/VwfaahVXraqDSDzO2S
	 iJdRVxOgPXEMttq1loEzOiYkvPnEBw4NnBTISBLBm43Xmvm1oF3C2304ApjZMQqBYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc+XoevE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE5E606F0F6;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc+XoevE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E831F0281F;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=/nl/hA3rkPerA4lr//M9UgFD/zseKHmlkmmu0Z6XCQY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yc+XoevEoovIzL8DTl+UrqwzJJ1ymQQMqRSjo7z7qZrw0Q9x+0qW7lk10yisaTi0N
	 iZz+kMhXMkwHXh4TE6+sYi6fvFJfe3JlJYOuAFCVCDopcJ0kcZPH0URb01C+HXMmZ0
	 PrlH6WRuiTdXlL23V22g/if7NJH5nFZiC5NHZ1JdjWCZ9vKbtsPhhi+LEH0q/gfN/h
	 XIY0C+HaLq0m1RRttL0FHa/g3ga/rhv5U2//J+s9SSAUIc4bcfw5XNHLaZLUXzlzdK
	 mRfWYKTmc1717PDsqnXR0EkCpr2+pznoR7+eXgPKwQh0/tXImWot56l1GH1tElSs7y
	 uSd1O9ynuTiOQ==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-renesas-soc@vger.kernel.org, Magnus Damm <magnus.damm@gmail.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	linux-kernel@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-media@vger.kernel.org, Nikita Yushchenko <nikita.yoush@cogentembedded.com>
Subject: Re: [PATCH] media: rcar-jpu: free the IRQ before releasing m2m_dev
Message-ID: <20261214-awesome-space-raptor-52feb1@quoll>
References: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>


On Fri, 11 Dec 2026 21:51:43 +0800, Hao Jiang wrote:
> jpu_remove() releases the mem2mem device while the interrupt handler is
> still registered.  jpu_probe() requests jpu_irq_handler() with
> devm_request_irq(), so the handler is only released by
> devres_release_all() after jpu_remove() returns, while jpu_remove()
> calls v4l2_m2m_release(jpu->m2m_dev) first; that function just kfree()s
> the struct v4l2_m2m_dev.  The interrupt is not disabled in between and
> the removal path takes no lock shared with the hardirq handler.
> 
> An interrupt delivered in that window runs jpu_irq_handler() ->
> v4l2_m2m_get_curr_priv(), which locks m2m_dev->job_spinlock and reads
> m2m_dev->curr_ctx.  Both accesses hit the freed allocation; the handler
> then returns after reading a NULL curr_ctx.
> 
> A KASAN report from Linux 7.4-rc6 (292ac9b693fa) is included below, and
> the same report reproduces on current mainline (07aa4b02beee) with the
> unmodified rcar_jpu module.
> 
> Free the IRQ before v4l2_m2m_release().  devm_free_irq() removes the
> action registered by probe() and waits for any in-flight handler, so
> once it returns the handler can no longer reach m2m_dev.  It also drops
> the devres entry, so devres_release_all() will not free the IRQ a
> second time.  The arguments mirror probe()'s registration
> (&pdev->dev, platform_get_irq(pdev, 0), jpu), and a successful probe
> guarantees that the IRQ was requested.
> 
> Fixes: 2c42cdbaec56 ("[media] V4L2: platform: Add Renesas R-Car JPEG codec driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
> IRQ and clock resources; only the test environment was modified and the
> rcar_jpu module under test was unmodified.  In the test environment only,
> the remove() window was widened with a kretprobe.  Without the patch the
> report reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on mainline; with
> the patch applied it does not appear in 2/2 runs, although the fake
> interrupt is still delivered inside the same removal window in every run.
> A reproducer is available privately on request.
> 
> [    8.911100] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    8.911120] Read of size 1 at addr ffff88800bbb0230 by task rcarjpu_env_kic/80
> [    8.911146] CPU: 1 UID: 0 PID: 80 Comm: rcarjpu_env_kic Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [    8.911179] Call Trace:
> [    8.911186]  <IRQ>
> [    8.911364]  _raw_spin_lock_irqsave+0x3b/0x60
> [    8.911432]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [    8.911477]  jpu_irq_handler+0xc1/0x470 [rcar_jpu]
> [    8.911568]  handle_simple_irq+0xda/0x100
> ...
> [    8.912262] Allocated by task 81:
> [    8.912329]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [    8.912373]  jpu_probe+0x197/0x810 [rcar_jpu]
> ...
> [    8.912592] Freed by task 91:
> [    8.912644]  kfree+0x31f/0x500
> [    8.912655]  jpu_remove+0x4b/0x60 [rcar_jpu]
> ...
> [    8.912759] The buggy address belongs to the object at ffff88800bbb0000
> [    8.912759]  which belongs to the cache kmalloc-1k of size 1024
> [    8.912769] The buggy address is located 560 bytes inside of
> [    8.912769]  freed 1024-byte region [ffff88800bbb0000, ffff88800bbb0400)
> 
>  drivers/media/platform/renesas/rcar_jpu.c | 1 +
>  1 file changed, 1 insertion(+)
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




