Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=o2zaz6pH2kijD49O+ioS2CvvVDWU7LDRmR41VgfLbMnond2vMft4Af7XGDvJkyNnPB9c
	 cp3jfMpAPYm0pvFQ256pWnR7knIiG9aZj073GjYCty1L1jOT3J4UQ2oSzRHYSa/h+Rcjj
	 OjV4IS9AabDL6Se+5HFE12yfPGYcIp/4QHYhSv0w4Sn58XzHOJj2YNU1bSgJf0nibIBUA
	 5h0jjit2jWr/+Qzj9JSeM2gKdcwN2H0bvH+qM13rtynklL/tXGM4xeZ0CaGchJotfxDWl
	 lj4ypFwDU82mjRNRVA6jBRyUNg0G3aTgky9QlpKDSN28osWV5oj2XclkJubXXq1w7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=suSpurSVVvs+sI80Fl8P3vpNEooX0td2s+rFjRM0ze8=;
	b=sCAb/s6sPK+mD1nkrNHqqwnokDAPFNthLceJB6cQZH3AcA+JpSOoJxlxWJHW1thNSw2C
	 vKONxXHkLOaOXKBgn5BqTNZfUOoA/oeexQx7ALZQW8csUa/aIKWYjI5UQ+cy28MhSrmd4
	 CZjTA1xVMmy8vdY16vGyHVD2nuP5ooFNnt/A2NWmXk8rsU4KU1kY2/WBW3FqAsTqFpfcr
	 hKhbq6LPMJx/2jW5S3rl0EQ6ACobF5G6BeQ/IkBiGpZL5chwiacQvKGlBGnKn/ca/WzvC
	 OVL1cG16Yl1U5+/bDazmpXR22mVDiDPZ1oF31SpCjKNWUYWrDoMmIrT7XuPcHEafhSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Asm/73MI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776A360718A4;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asm/73MI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99FA1F02824;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=suSpurSVVvs+sI80Fl8P3vpNEooX0td2s+rFjRM0ze8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Asm/73MIfaXeyqrv7T7QDNeQOmUGGZ5zD+yUlH9GZrb4CD+trrE9BH5X+SziGzQqd
	 kUL5HULMXzqzgvg+Bb4+flx+os+BcF4Y66EU31plRM/nlAAKmkx3p30ZQte97rxV0a
	 UbuSLUL7SH6tJmhwxwKfUT3M2LsdWZzxJYHLRwwFapUJoA2sUfCaCHs5ixaln/VJne
	 KhdZq4bRPv1WRkkSDh1+kH05b0f9WQ3+BWf/9/oB7aFYhw8pZXaHnWSlhUTbYfGIMl
	 IaH6hEc2LkkIy8QJUdeS38uZgZx7HB8SNnMTzii11h84JZ/4xEZkZdkZpkl0HrgpNX
	 u+LxUFN4DqjqA==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-media@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>, Jacek Anaszewski <jacek.anaszewski@gmail.com>
Subject: Re: [PATCH] media: s5p-jpeg: manage the m2m device lifetime with
 devres
Message-ID: <20261214-miraculous-grinning-junglefowl-daa4d1@quoll>
References: <20261212092640.2752140-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092640.2752140-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:26:40 +0800, Hao Jiang wrote:
> s5p_jpeg_remove() releases the mem2mem device with v4l2_m2m_release()
> while the interrupt handler registered by devm_request_irq() in
> s5p_jpeg_probe() is still installed.  The devres action that removes the
> handler runs only after ->remove() returns, so an interrupt delivered
> between the kfree() in v4l2_m2m_release() and the end of
> s5p_jpeg_remove() executes exynos3250_jpeg_irq() ->
> v4l2_m2m_get_curr_priv() -> spin_lock_irqsave(&m2m_dev->job_spinlock)
> on freed memory.  The window is only a few microseconds wide, which is
> why the race is not observed in normal operation.
> 
> The handler stays registered for the whole of ->remove(), so any
> interrupt that is taken on the device during that time will run it.  A
> KASAN report obtained on Linux 7.4-rc6 is included below.
> 
> Fix this by putting the mem2mem device lifetime under devres: initialise it
> with v4l2_m2m_init() before devm_request_irq() and register
> v4l2_m2m_release() with devm_add_action_or_reset().  Devres actions are run
> in reverse order of registration, so the interrupt handler installed
> afterwards is removed first and v4l2_m2m_release() runs only after it.  The
> manual v4l2_m2m_release() calls in s5p_jpeg_remove() and in the probe error
> paths are dropped, and the m2m_init_rollback label is no longer needed;
> devm_add_action_or_reset() also releases the mem2mem device if probe fails
> after it has been created.
> 
> Fixes: c781e4a565a6 ("[media] media/platform: convert drivers to use the new vb2_queue dev field")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (x86-64, CONFIG_KASAN=y,
> CONFIG_DEBUG_SHIRQ=y, CONFIG_PROVE_LOCKING=y) with this patch applied to
> the unmodified s5p-jpeg driver; only the test environment was modified.  The
> removal window is held open by a kretprobe in the test environment only, so
> that the race is deterministic.  Without the patch the KASAN report below
> appears in 4/4 runs; with this patch the window is still widened after
> v4l2_m2m_release() and 9 fake interrupts are still injected inside it, but
> no KASAN report and no warning appears.  Probe and unbind complete normally.
> A reproducer is available privately on request.
> 
> [    9.186351] ==================================================================
> [    9.186358] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    9.186377] Read of size 1 at addr ffff88800c08da30 by task s5p_jpeg_env_ki/79
> [    9.186433] Call Trace:
> [    9.186439]  <IRQ>
> [    9.186565]  __kasan_check_byte+0x3a/0x50
> [    9.186580]  lock_acquire+0x106/0x2f0
> [    9.186617]  _raw_spin_lock_irqsave+0x3b/0x60
> [    9.186675]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [    9.186720]  exynos3250_jpeg_irq+0xe3/0x390 [s5p_jpeg]
> [    9.186833]  handle_simple_irq+0xda/0x100
> [    9.186861]  irq_work_single+0x94/0x110
> [    9.186920]  sysvec_irq_work+0x6b/0x80
> [    9.186933]  </IRQ>
> ...
> [    9.187361] Allocated by task 80:
> [    9.187415]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [    9.187457]  s5p_jpeg_probe+0x206/0x8b0 [s5p_jpeg]
> ...
> [    9.187669] Freed by task 90:
> [    9.187720]  kfree+0x31f/0x500
> [    9.187731]  s5p_jpeg_remove+0x83/0x120 [s5p_jpeg]
> [    9.187778]  unbind_store+0xac/0xb0
> ...
> [    9.187851] The buggy address belongs to the object at ffff88800c08d800
> [    9.187851]  which belongs to the cache kmalloc-1k of size 1024
> [    9.187861] The buggy address is located 560 bytes inside of
> [    9.187861]  freed 1024-byte region [ffff88800c08d800, ffff88800c08dc00)
> 
>  drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 32 ++++++++++++++++++--------------
>  1 file changed, 18 insertions(+), 14 deletions(-)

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




