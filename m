Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=l4VrpzYf1xbndd5hu+hEnNkqOtNylvRlkpJQv0nMfjqPZGGA5YohcaH6JmoofT1V+PNY
	 LkdmhJ9l4VrP7PEascdAdW0G6wNvRAy0NBaRGTGF+I6nbFJaVL2+J7/TgmrGCn/zmjLw6
	 30F8ocTz0mZIQZp2wodo1sVGW20AExXru3G/TX5BaPFQa/MQvmINFSEGzRKbpJgEGGVtx
	 GJjdjpka6IkY7MkZr+Luww2vOfhMOdYtOrO2z3B0CN0+yagHoPV8r3WHFLSwYCA0847Ik
	 h+IhTSBVSZUxPC/wO+tUZ871h9OWP4a2l5+DN7DIQZzkwQ7Sv9BYQq0AYPI106mTNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rhSKP8bGNxRwIZjuX1L3hAq5sK2xMTpzxQemi/6klBg=;
	b=D9SmZ7f8lLcnnKTQBE6LUUJa8SBTAPkME+bqq0F5UnP75jqurlLxwXQF63MqCKBnwWoq
	 qwfkwd56UH8IaqcGX7vdrtRJgHTzp1f24aECoQ2M8X9rMvtKjy4y2bcMN5GIIYU2KWMZ5
	 5aNMjhU4ZLhq3Tt4sLcv3ziK5ta+0neHSyPWh43MFusdESJjGuGLhd68yK71STfMIveYO
	 rUw4ijB88udbUkjMJrQ2eEFzf1FBpvnf24jmeC3cn1RE43avHmRSBaannCOJbuCXkegmi
	 0Cu4Q4vBFNMbTcN7KfoBnQClRBj7giiTIgJSB+20+QadCd4M53jpLmCrPNvZ4MnfhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc4AidbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D36D607188E;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc4AidbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71C941F02812;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=rhSKP8bGNxRwIZjuX1L3hAq5sK2xMTpzxQemi/6klBg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dc4AidbOuqwyRHyvOHbUuUWA9hTbcau6+jzwOYO4g4TtKe5nJtKXmE22Q16N6TMJr
	 fFXvSrj17bo1aSPZO85x5wIqDHWjzCXEyCD6u77hS648cg+v1kXaoqQCdQDKX7rLP2
	 8iIWdlm+y04N2voDBzjAzZoSpct39iUsBPBBT5JqY5ILQjJvPPG+D70LFyThvHJFcq
	 sEXES3Yl4labKxjJurug1+aswUgtlYTzAhXRCqEjq6feDXFv4yxau9iJCg6E8x/xD1
	 ZXWKJ4RRvy0zX2hARN/i+o4h1x5RFkk+2F5EQE551EFhr79i7qGURreO+ENDiwy63S
	 UKQJqgRJCt8hQ==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-stm32@st-md-mailman.stormreply.com, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, linux-arm-kernel@lists.infradead.org, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Subject: Re: [PATCH] media: stm32-dma2d: manage the m2m device lifetime with
 devres
Message-ID: <20261214-dramatic-ancient-bug-cac0d7@quoll>
References: <20261212092733.2752538-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092733.2752538-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:27:33 +0800, Hao Jiang wrote:
> dma2d_remove() releases the mem2mem device before the video device is
> unregistered and before the interrupt is freed. v4l2_m2m_release() frees
> struct v4l2_m2m_dev, but /dev/videoN remains registered until the
> following video_unregister_device() call, and the IRQ stays requested
> until devres_release_all() runs after remove() returns.
> 
> A userspace open() that races with the removal still succeeds, and
> dma2d_open() stores the freed m2m_dev pointer in the new context; the
> matching close() then calls v4l2_m2m_cancel_job(), which takes
> spin_lock_irqsave(&m2m_dev->job_spinlock) on freed memory. An interrupt
> arriving in the same window makes dma2d_isr() call v4l2_m2m_job_finish()
> on the freed m2m_dev as well.
> 
> Fix this by tying the m2m device lifetime to the device lifetime instead
> of releasing it by hand in the middle of teardown.  Create the m2m device
> before requesting the interrupt and register v4l2_m2m_release() as a
> devres action with devm_add_action_or_reset().  Devres actions are
> released in reverse order of registration, so the interrupt is freed
> before the m2m device, while video_unregister_device() in dma2d_remove()
> runs even earlier and removes the video node before either is released;
> v4l2_open() therefore rejects new opens with -ENODEV and no context can
> reference the freed m2m_dev.  Delete the manual v4l2_m2m_release() from
> dma2d_remove() and from the probe error paths.  An interrupt delivered
> while the video device is being unregistered still sees a valid m2m_dev,
> so no new race window is introduced.
> 
> Fixes: 002e8f0d5927 ("media: stm32-dma2d: STM32 DMA2D driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
> CONFIG_DEBUG_SHIRQ=y and CONFIG_DEBUG_OBJECTS=y: without the patch the
> KASAN report below appears on 3/3 runs; with this patch applied to the
> same kernel and the same workload the same unbind still reaches the
> widened removal window, the racing open() is rejected because the video
> device is already unregistered, and no report appears (1/1).  The
> unpatched module was re-run with the same harness to confirm the trigger
> still reproduces.  The driver and its v4l2-mem2mem dependency were built
> from that tree.
> A reproducer is available privately on request.
> 
> [   11.947734] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   11.947750] Read of size 1 at addr ffff88800c5f4a30 by task sh/73
> [   11.947768] CPU: 1 UID: 0 PID: 73 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   11.947785] Call Trace:
> [   11.947796]  <TASK>
> [   11.947976]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
> [   11.948080]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
> [   11.948119]  dma2d_release+0x5f/0xa0 [stm32_dma2d]
> [   11.948133]  v4l2_release+0x12b/0x1a0
> [   11.948147]  __fput+0x1f1/0x4b0
> [   11.948190]  __x64_sys_close+0x50/0x90
> [   11.948288] Allocated by task 83:
> [   11.948327]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   11.948355]  dma2d_probe+0x349/0x4a0 [stm32_dma2d]
> [   11.948491] Freed by task 91:
> [   11.948526]  kfree+0x31f/0x500
> [   11.948534]  dma2d_remove+0x4b/0xa0 [stm32_dma2d]
> [   11.948609] The buggy address is located 560 bytes inside of
> [   11.948609]  freed 1024-byte region [ffff88800c5f4800, ffff88800c5f4c00)
> 
>  drivers/media/platform/st/stm32/dma2d/dma2d.c | 28 +++++++++++++++++----------
>  1 file changed, 18 insertions(+), 10 deletions(-)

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




