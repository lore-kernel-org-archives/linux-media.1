Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=MJYMBX80tfKFi4B9Fr8nw6zWjviPnxSFg0HXf9dtk2d+iklN3pdnbzRui0naxR/ivpn9
	 foS9Ys9gxM/1YZL+kFIo8JjHs75lDoNk1HEQV+2JZF+troyf9SPpJ3colpfo1iIwETJUa
	 KyYfqAQHs+jM3DVIJ/MEWTIPNVfQTOX4zkSYJJR9hsoPIM7DhsOvJqcz9lRwEu4P5y+yJ
	 LhRQzI2vLY0eziYpBK8iUKIT3Gp0tY02FcNdKnUeWZkIoklN9zWPmEILsBVyzHDQxJ5FM
	 oWKYamd9X47gQQmo/kGE/iJF9pHdG1y3H4O/IP6S2jHQa/i88+i23HtWiPs2szIgovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7kiVqeNxfnosXpy7sr5BkQHtNTc6HY84T8llMwydg9g=;
	b=4qSkTj2aXkHyc/fWqzerIp1prIXtx1kXCDEVk6u/lfsGPjYPMB9II9H2IgHb86evQo6D
	 Fd00KBQo2yzp97Lx5IMvDlIpJIvFinPstjzPXStTbvzW/VlkqR2I+n3dhIyP0DuUrPX7J
	 ZuqH3uobAHFqNL0D1WOdpRQTGnNCiyRCNYNHswy0XDxZgAnXD18gAvValK2hiegnKfrS2
	 4lwFT4Jts48adGJdZ+S9ovqSS+v9PYxwXl5saxYthyBh6qSEUYpJkY3UQHNG+h8KFT8XA
	 Qj0/0ZoK3q0+kf2TeYr9HUj1F+Ro2uHVoHGI3mF5xD+7JLDqnxwW3GGi4g4uLBFTgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/ALTBec";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A286070DBF;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/ALTBec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4174B1F02822;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=7kiVqeNxfnosXpy7sr5BkQHtNTc6HY84T8llMwydg9g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l/ALTBecyZLc+Szq0EBbfp3Rl/INH/H0t2fEtVyb5pXQu/Vx8DPF5oybWHU2NyvbD
	 o35Qc1RO9CIWLOTE1WDQzE+AFVI3TICt8NXRWf8M6g5udBjf715b208nGzrgoTBYxy
	 pJykiqKAxU3S5TZy3eRvYvNEiTzMD/cmXuT3VvR5VYuGVqX2/8CvhzKfT64Sn37tue
	 DR8y57tCatpmDtSrJbcMxqjHTHfSJhjQZbGXvbag8en/KUUAEi29SXD31AXJBRpAhj
	 vvpGFj4ZtfvfeoKBfrmSO+mvmbnQSJ7qllepbjLQM3wYtJSFvyA1eeFn44pSz0XLBj
	 C5QTIrFXacsKg==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>
Subject: Re: [PATCH] media: sun8i-rotate: manage the m2m device lifetime with
 devres
Message-ID: <20261214-thoughtful-axolotl-of-realization-dbbe1b@quoll>
References: <20261212092749.2752630-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092749.2752630-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:27:49 +0800, Hao Jiang wrote:
> rotate_remove() frees dev->m2m_dev with v4l2_m2m_release() while the
> interrupt handler is still installed.  v4l2_m2m_release() is only a
> kfree() of the struct v4l2_m2m_dev, but the rotate_irq handler registered
> by devm_request_irq() in rotate_probe() stays in the genirq action chain
> until devres_release_all() runs after rotate_remove() returns.  If an
> interrupt arrives in that window, rotate_irq() calls
> v4l2_m2m_get_curr_priv(dev->m2m_dev) and takes m2m_dev->job_spinlock, so
> it reads the freed m2m device structure.  The video device is
> unregistered after the same free as well.
> 
> KASAN reports a slab-use-after-free in rotate_irq() when the driver is
> unbound; an excerpt is included below the --- line.  It was reproduced on
> 7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, using a stub
> platform device that supplies the clocks, reset controller, MMIO page and
> interrupt, and raises one interrupt during the teardown window.  The
> unbind produces the report 3 of 3 times without this patch; with the
> patch applied the same interrupt does not reach rotate_irq() and no
> report appears (1 of 1 boot).
> 
> Create the m2m device before the interrupt is requested, and release it
> through devres instead of explicitly in remove(): call v4l2_m2m_init()
> before devm_request_irq() and hand v4l2_m2m_release() to
> devm_add_action_or_reset().  Devres actions run in reverse order of
> registration, so the IRQ action installed afterwards is released first
> and v4l2_m2m_release() runs only after the interrupt handler has been
> removed.  The explicit v4l2_m2m_release() in rotate_remove() is gone, and
> so is the err_video rollback path that only existed for a
> v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
> device when probe fails after it has been created.  No explicit
> free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.
> 
> Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_LOCKDEP=y) with sun8i-rotate built
> from the 7.4-rc6 source and a stub platform device that provides the
> OF node, clocks, reset controller, MMIO page and interrupt.  Unbinding
> the driver gives the report below 3 of 3 times without this patch.
> With this patch applied the same test still reaches the injection point
> after v4l2_m2m_release() and still injects the fake interrupt, but the
> handler never runs and no report appears in 1 of 1 boot.
> 
> A reproducer is available privately on request.
> 
> [   10.813951] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   10.813961] Read of size 1 at addr ffff88800c07d230 by task swapper/1/0
> [   10.813970] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   10.813982] Call Trace:
> [   10.813984]  <IRQ>
> [   10.814066]  _raw_spin_lock_irqsave+0x3b/0x60
> [   10.814070]  ? v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   10.814092]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   10.814112]  rotate_irq+0x25/0x140 [sun8i_rotate]
> [   10.814289] Allocated by task 80:
> [   10.814306]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   10.814320]  rotate_probe+0x3d8/0x570 [sun8i_rotate]
> [   10.814411] Freed by task 89:
> [   10.814428]  kfree+0x31f/0x500
> [   10.814432]  rotate_remove+0x3a/0x60 [sun8i_rotate]
> [   10.814442]  unbind_store+0xac/0xb0
> [   10.814535] sun8i-rotate sun8i-rotate: Instance released before the end of transaction
> 
>  .../platform/sunxi/sun8i-rotate/sun8i_rotate.c     |   27 +++++++++++---------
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




