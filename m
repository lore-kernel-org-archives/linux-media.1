Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=Lpefncotb/Bucq3lJII/K5HVsX91m5FP82RemCXhrHuE0nckbJ/P6i48tiYiSIpnVGvd
	 LAH3FPr2JWWktZy7Lhjuev3UdWcJowtQK+PWBASxSHdIeSEBWjg0mNNFbn+YIlvgE07I2
	 DFS6C07WNrmmI6eNo3BzCn6y6bkrg9s13pPKPlkGZGDMqaYQqpI6t0AeO3q0yvoj9CFuV
	 hAtaIgwYDcK8FIcN0IijbELLiahKWrqUYJVlEoLo4FKGPKeo+6i0vdDePAwHke4GRSn5G
	 jS2ExewMHh3PN0dWlnqDcp5Iqxxw9KYNMlPFFiuQHszZdmCdDnJ0NyKJLzhTmw9g85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hx6bybF/W1F1fYMA+5GZ72qAgXUEknUfGDzJ+gHya5g=;
	b=IZduB4TtwvTZe2PzyJbV5/ChtI4oRaxs/l1PHFQdfo/uNzzqNaBWlc6/+5Gd7ZBehZiG
	 XhWR0Pvh94J4SYCUf9qJVdTD9NQqwfw0UJxpYW6jWYZ/Q3/SHMYjlNktJs92O+ykShnQm
	 q6O/dDKBChhQiH6vCwW8ZAmBf+Vwb71ObgsdtfOzA9pnKE29Pr8irodrCanLXWgyEmjv7
	 0ftAAQP7d0UiJ8lPrcVkdtoEv/iu0PkmhDztp/6MUoZ5U6GUT1j83LbUplXV3nisUn/Ii
	 C+Nezb4yeJiZk8I5J8CwJMkmjnoNFCYfJoZuWMrmiNhH11ttphJrXYfPSrfSg2jg2gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbqDmJjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5EC607189A;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbqDmJjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904FE1F0180E;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=hx6bybF/W1F1fYMA+5GZ72qAgXUEknUfGDzJ+gHya5g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RbqDmJjEK0cNSRxhCzuujvRsH4hShxh0NnFh8tPHUWdzvSXIckiP5wfAeFrX+4CdN
	 OzF4gOAtT7ZLG824fXygs0qQIHwzY1uIhGGJ9Y/lnsS0jfu12eSU2rtZa5SymTrA//
	 jgLQC4+QCu5AkaDICnfHwJyzKt0SOfnDDnLLYzVaCoIZnQNyLFED6mul6kdsc5s2Da
	 2ymlQV93YKYdUqj2brz3aQ7++8H2+2nKxKc91Uu4UNV6goN0kf2muwzEw6EdG5odm2
	 Hyg48YZ6EfnL+GE/yQUR6VT12BNGGZeivcC48xac9EsQ9ega5D0UP5s86er5xJObsN
	 wMhFedtbZIUWQ==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, linux-kernel@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH] media: bdisp: disable IRQ and cancel timeout work
Message-ID: <20261214-energetic-boisterous-cobra-0e42ab@quoll>
References: <20261212092648.2752158-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092648.2752158-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:26:48 +0800, Hao Jiang wrote:
> bdisp_remove() calls bdisp_unregister_device(), which frees the struct
> v4l2_m2m_dev that bdisp_probe() allocated through v4l2_m2m_release().
> The threaded IRQ that bdisp_probe() requested with
> devm_request_threaded_irq() is released only by devres_release_all()
> after bdisp_remove() returns, so the threaded handler stays installed
> during the removal window.  bdisp_irq_thread() calls
> v4l2_m2m_get_curr_priv() and takes m2m_dev->job_spinlock on the object
> that v4l2_m2m_release() has just freed.  The same window has a second
> consumer: bdisp_device_run() arms the 100 ms delayed work timeout_work,
> and only bdisp_irq_thread() cancels it.  When the handler does not run
> in the window, because the IRQ is torn down first or no interrupt is
> delivered, timeout_work expires after the free and bdisp_irq_timeout()
> takes the same freed m2m_dev->job_spinlock from a kworker.
> 
> The report was reproduced on a QEMU guest running 7.4.0-rc6 built with
> CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y; the bdisp module under test was
> unmodified.  Unbinding the device while a memory-to-memory job was
> queued triggers the KASAN report below from bdisp_irq_thread().  With an
> earlier variant that only tore down the IRQ, the same object and the
> same free site are reported from bdisp_irq_timeout() on a kworker.  The
> report also reproduces on current mainline (07aa4b02beee).
> 
> Stop both consumers in bdisp_remove() before bdisp_unregister_device(),
> so that both are gone before v4l2_m2m_release() frees struct v4l2_m2m_dev:
> disable the IRQ, then synchronously cancel timeout_work.  The driver keeps
> using devm_request_threaded_irq(), so the action is still released by
> devres_release_all() after bdisp_remove() returns.  disable_irq() keeps
> bdisp_irq_thread() from being invoked in the meantime and, when it actually
> disables the line, waits for a hardirq and threaded handler that are already
> running (it calls synchronize_irq() internally), so no separate
> synchronize_irq() call is needed.  cancel_delayed_work_sync() likewise waits
> for a work item that is already running.  bdisp->work_queue is destroyed
> later in bdisp_remove(), so both calls happen while the workqueue is still
> alive, and no explicit free_irq() is needed.
> 
> Fixes: 28ffeebbb7bd ("[media] bdisp: 2D blitter driver using v4l2 mem2mem framework")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> CONFIG_PROVE_LOCKING=y.  The bdisp module under test was unmodified;
> only the test environment was added (a stub platform device supplying
> MMIO, IRQ and clock resources).  In the test environment only, the
> removal window was widened with a kretprobe.  Without the patch the
> KASAN report appears in 3/3 runs on 7.4-rc6 and in 2/2 runs on mainline;
> with this version applied it does not appear in 1/1 run, although the same
> unbind still reaches the widened window and a fake interrupt is still
> injected into it; the IRQ is disabled, so the handler does not run.  A
> reproducer is available privately on request.
> 
> [    9.002159] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    9.002175] Read of size 1 at addr ffff88800bfdf230 by task irq/26-bdisp/84
> [    9.002240]  <TASK>
> [    9.002414]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [    9.002465]  bdisp_irq_thread+0xa5/0x1e0 [bdisp]
> [    9.002503]  irq_thread_fn+0x40/0xb0
> [    9.002523]  irq_thread+0x28a/0x4b0
> [    9.002584]  kthread+0x1d7/0x220
> [    9.002615]  ret_from_fork+0x3c5/0x530
> [    9.002696] Allocated by task 82:
> [    9.002735]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [    9.002764]  bdisp_probe+0x48f/0x750 [bdisp]
> [    9.002956] Freed by task 92:
> [    9.002993]  kfree+0x31f/0x500
> [    9.003001]  bdisp_remove+0x3e/0xd0 [bdisp]
> [    9.003080]  which belongs to the cache kmalloc-1k of size 1024
> [    9.003087] The buggy address is located 560 bytes inside of
> [    9.003087]  freed 1024-byte region [ffff88800bfdf000, ffff88800bfdf400)
> 
>  drivers/media/platform/st/sti/bdisp/bdisp-v4l2.c |    6 ++++++
>  1 file changed, 6 insertions(+)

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




