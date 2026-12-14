Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=RIArOQEOlfM+3l2CZLP1bm64Z0fd+KQOVBnYQyRG3bEjgiyzAQ39GbqL4TCF4gwL2s9C
	 pIbWb6feLlFlKPTWvtuuiMAdne0wuCi6u3oWQgCTPr4qoxIUcZgI+QFVJA9tgWm/rxjQx
	 upX3gdz2+IsIqyyzs0ixcP1HcwcOb+wXW31VQAPrB0diXuAA8BIvcDptMB0vF1TTrWAdM
	 ndw13YgELbA0h4e+qiyL0mkLnYDb5NnflDE/xN0iyxH0bS46q3CmyB24OPGTeZsQNKcRF
	 8JavQNdsnKgsSgYN+PvbRcqX1IBIj9hQ6lD5PusdoHWQmyj0LuHIPDzm5JYkT5wn9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+v77oQZ0EySIRv77dZzq0RJsNMQxlATwu0roaqi6il4=;
	b=LZ/3hQy/5myw1Eee7JELNmBPUVG1x+YBVpRnT6LSDDLiy2MVyEpUSWt8+Mm7wF/oxy8Z
	 LK/RDHr1tryn4OyNhfBiFpITJL6c/rnR9/32c/E1g6cdsJr9WYv91qzRQnawpiV8TrKou
	 wOW71iZ4+cphgDPigkCD4VXKEAp688nX7zv8ozsNrFF/XGCn0lTfGdysGG0sD3pHThvAP
	 Nm+4SPshJZQhUAtCoGvocYd4QhGWpLgfxLc8SZAIIBIvOMi1YlSizoA/pS3oZNGJ+y/Of
	 0WFXUaR3/dzN+TlXZDkTdXbiIh7ulEXT7ibVhYe3HMYEQ+PHAemDJvpU0xui0gnrQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBf71Jyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4466075CD8;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBf71Jyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30911F02803;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239287;
	bh=+v77oQZ0EySIRv77dZzq0RJsNMQxlATwu0roaqi6il4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBf71Jyz5LSPklt1GKy+vxcyDvVRnBN7F4prVJcPpn90T5jL8H3O4WgIcP0JXjtrK
	 biF5127PCITUMg8ozlNiT0HkR7P2CrvMJV3AgVJ2taQxWNDOeLWjlKsFd+BWq5GWau
	 4Yk0wAs5wnG6qAWTgjE5klLD3oQLPevDzAnDrDCMPZANbWDRB+7cMoIlnr2eUbb8Oi
	 t938pf26hRW4lvm1xAM8P+cGdB15JvQmGuO8cLxQ0Xd92wNqsRmfevJgVlJw4o9ymZ
	 9fIBhnV5HZTQtlml4m8RIGQME1VhV9VQQRpHtTICAntWuO7LFqpDGbyrsY+lxThyPx
	 1gGuU3BstGiDw==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Hans Verkuil <hverkuil@kernel.org>, linux-kernel@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Subject: Re: [PATCH] media: cobalt: Flush queued work before unmapping bar1
Message-ID: <20261214-fluffy-roadrunner-of-felicity-8d6ee4@quoll>
References: <20261209215010.1108724-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261209215010.1108724-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 05:50:04 +0800, Yuanfu Xie wrote:
> In cobalt_remove() and in the err_pci unwind of cobalt_probe()
> (drivers/media/pci/cobalt/cobalt-driver.c), cobalt_free_msi() calls
> free_irq() on the IRQF_SHARED handler cobalt_irq_handler. With
> CONFIG_DEBUG_SHIRQ=y, free_irq() invokes the handler once; the handler
> queues cobalt->irq_work_queue with queue_work()
> (drivers/media/pci/cobalt/cobalt-irq.c:173). The unwind then runs
> cobalt_pci_iounmap(), which unmaps cobalt->bar1 and clears it
> (cobalt-driver.c:285-286), and destroys the workqueue only afterwards
> (cobalt-driver.c:746 and :781), so destroy_workqueue() flushes the
> already-queued work after bar1 is gone.
> 
> When the flushed cobalt_irq_work_handler runs after the unmap, it reads
> COBALT_SYS_STAT_MASK through cobalt_read_bar1()
> (drivers/media/pci/cobalt/cobalt-irq.c:213), which is an ioread32() on
> the stale mapping, and the read faults. This is reached by unbinding the
> device, which runs cobalt_remove(), or by a probe failure reaching
> err_pci. The oops observed:
> 
>   BUG: unable to handle page fault for address: ffffc90000900508
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   Workqueue: cobalt-0 cobalt_irq_work_handler [cobalt]
>   RIP: 0010:ioread32+0x32/0x70
>   Call Trace:
>    <TASK>
>    process_one_work+0x5a7/0xcf0
>    ? __pfx_cobalt_irq_work_handler+0x10/0x10 [cobalt]
>    worker_thread+0x30f/0x5b0
>    kthread+0x1dc/0x220
>    </TASK>
>   CR2: ffffc90000900508
> 
> Drain the work before bar1 is invalidated: in cobalt_remove(),
> destroy_workqueue() now immediately follows cobalt_free_msi(), before
> cobalt_s_bit_sysctrl() and cobalt_pci_iounmap(); in the err_pci path,
> flush_workqueue() is added after cobalt_free_msi() and before
> cobalt_pci_iounmap(), leaving the existing destroy_workqueue() at err_wq
> for the earlier failure branches. The work queued by the free_irq()
> spurious call is then completed while bar1 is still mapped. There is no
> functional change on the success path.
> 
> Fixes: 85756a069c55 ("[media] cobalt: add new driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa), forensic kernel config with
> KASAN, lockdep and CONFIG_DEBUG_SHIRQ, run in QEMU. The cobalt driver
> does not correspond to a QEMU device, so probe and removal were driven
> against a stand-in PCI device (q35 machine, pcie-root-port, e1000e
> bound to cobalt via driver_override, module built out-of-tree from the
> unmodified sources with cobalt(ignore_err=1)), together with an
> environment stub module: it fakes register read values (kretprobes on
> ioread8/ioread32 for the stand-in BAR range) and widens the teardown
> window (when the second pci_iounmap return unmaps bar1 it requeues the
> work and busy-waits, so the teardown thread stays inside the
> iounmap-to-destroy_workqueue window; the stub only supplies the
> environment and does not modify the driver). With the unpatched module
> the oops below appeared in 3 out of 3 runs; the excerpt is from one of
> them. With the patched module built from the same sources, the same
> test runs to completion with no oops or warning and shuts down
> normally; probe and removal behave as before. The patched module
> builds against the same tree, and scripts/checkpatch.pl --strict
> reports 0 errors and 0 warnings.
> 
> A reproducer is available privately on request.
> 
> [    3.718335] BUG: unable to handle page fault for address: ffffc90000900508
> 	...
> [    3.719742] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 	...
> [    3.721024] Workqueue: cobalt-0 cobalt_irq_work_handler [cobalt]
> [    3.721313] RIP: 0010:ioread32+0x32/0x70
> 	...
> [    3.725378] Call Trace:
> [    3.725501]  <TASK>
> 	...
> [    3.725812]  process_one_work+0x5a7/0xcf0
> 	...
> [    3.726650]  ? __pfx_cobalt_irq_work_handler+0x10/0x10 [cobalt]
> [    3.726935]  worker_thread+0x30f/0x5b0
> 	...
> [    3.727324]  kthread+0x1dc/0x220
> 	...
> [    3.728795]  </TASK>
> 	...
> [    3.729462] CR2: ffffc90000900508
> ---
>  drivers/media/pci/cobalt/cobalt-driver.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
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




