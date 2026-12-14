Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=nubBWmAaHKH+3ca/SRHhkD4dhI42x90VFXr6HCA8Oxavdov7SiJpJ9hJ9Fk+folrdj+K
	 bFU5X1xCUCTb0edJ3oYne88ZG/yHCWSe88vkI8n+6iJ6sFFA0jqfXmOaacVFV3E3GZn0M
	 4DfAksvSk0FxlwMzXD70jInpr20XeoG1QG1X1uN0mdj6TmU9meaI8MetuaT5d+R38MWtX
	 k0dl7xFzOup+gDahcygvg6U8YsTAHgtZd2mAK84uibKg4/mces0R80/QaC23aWfAAJF8v
	 U8Vw1B1JV9CGH6ggNBO9549FdiQMKfcYZfSb/uPlf5cHAoH4RygIGECnERbGMfJXaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aBjV6dxs/+P0GaXdVJH71UvKpIFeNUE96Ykt5xj2ZeQ=;
	b=cTN1fcchBF+0HGomPQn0+ALQXlA6agm3YZmoZ+HqUPNzHCJROrd5++H76c3TM4J3cuCe
	 cPh/I1XjWZvQpez3cDedroQWRsXV19wryaej8Uewe3vAFJBzK6n8iOtTONfWJJT9eucrV
	 NWKENkwEPpk68QizFFz+1eroQvFi4MJdq+TZ4ztqP42hiLF2djWJhZs/TIg4wo/Smm5l3
	 flFBT6HGee/OgpSc0AbdvyNdsYoSt9QEY+BC0beK2py9eTOoA/lMINhT+gSJn0GnT7CBm
	 0pbBD6lgxrpVwHVu+b8u2LdMWx6kDWPG/Qui3l+3t9p+d2T8xxFiH5flisxgjfRhxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDMmhwRa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B780607188B;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDMmhwRa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0901F0282B;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=aBjV6dxs/+P0GaXdVJH71UvKpIFeNUE96Ykt5xj2ZeQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UDMmhwRa2l+tquJThjKBuE0rvR73/Wth/9mO+zXzf7pL3HnUm/M25lg3VGnDvCu1b
	 +SWBODsOpoIboswx7t3MS1ThIBxiPp2Mo+4rt+XflOZHqVnn8fvIevYy6maMyS4xtD
	 t3A+YgCW7zUqJkYhCEgauSe7OVMJuBhSGIgqR6W+qw8k50LsA0ttgzNig1dAQptFfU
	 LDzyWBsOkvz898YwZcBLYCi7rOyaWZXZpJIMUTvrbzDft0z0+eGeRrgjataB1ZguPl
	 jEL/XN/6ClWG6ZtpMsJe6LCCtCLAaBaA/gU+yhwBbt0I13Wtd4prbxMlvlQDXqFCYV
	 n3/iq/bYMuVoA==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, 
	Yemike Abhilash Chandra <y-abhilashchandra@ti.com>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Subject: Re: [PATCH] media: ti-cal: disable the IRQ before destroying the
 context
Message-ID: <20261214-brawny-precise-locust-0beef7@quoll>
References: <20261212092801.2752760-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092801.2752760-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:01 +0800, Hao Jiang wrote:
> cal_remove() frees the per-context structures with cal_ctx_destroy(),
> which kfree()s each struct cal_ctx, while the interrupt handler
> registered by devm_request_irq() in cal_probe() is still installed.
> The handler's devres entry is only released by devres_release_all()
> after cal_remove() returns, and cal_remove() itself never disables or
> frees the IRQ.  If an interrupt arrives after the contexts have been
> freed, cal_irq() walks cal->ctx[] and cal_irq_handle_wdma() dereferences
> the freed context, so the kernel reads a freed slab object.
> 
> A KASAN report in cal_irq() is included below.  It was reproduced on
> 7.4-rc6 with CONFIG_KASAN=y when the platform device is unbound; the
> freed field is ctx->v_fmt.fmt.pix.height, and the free stack points at
> the cal_ctx_destroy() call in cal_remove().
> 
> Store the interrupt number in cal->irq in cal_probe() (the struct field
> exists but was never assigned), then disable that IRQ in cal_remove() after
> cal_media_unregister() and before the contexts are destroyed.  The driver
> keeps using devm_request_irq(), so the action is still released by
> devres_release_all() after cal_remove() returns.  disable_irq() keeps
> cal_irq() from being invoked in the meantime and, when it actually disables
> the line, waits for a handler that is already running (it calls
> synchronize_irq() internally), so no separate synchronize_irq() call is
> needed.  No cal_irq() call can then reach the contexts after they are freed,
> and no explicit free_irq() is needed.  The error path in cal_probe()
> destroys the contexts the same way and is reachable only after the IRQ has
> been requested, so disable the IRQ there as well, before cal_ctx_destroy().
> 
> Fixes: 9e67f24e4d90 ("media: ti-vpe: cal: fix ctx uninitialization")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_LOCKDEP=y) with a stub platform
> device that provides the MMIO windows, the clock, the interrupt and the
> OF graph, and raises interrupts from another CPU while the driver is
> unbound.  Without this patch 4 of 4 runs report a slab-use-after-free
> in cal_irq() with the handler still being invoked after the contexts
> were freed; with this version applied 55 interrupts are delivered into
> the same teardown window in 1 run and none of them reports a
> use-after-free.
> 
> The same report reproduces on current mainline (07aa4b02beee).
> 
> A reproducer is available privately on request.
> 
> [   13.891082] BUG: KASAN: slab-use-after-free in cal_irq+0x2a1/0xc20 [ti_cal]
> [   13.891116] Read of size 4 at addr ffff88800c2a897c by task reproducer/82
> [   13.891141] CPU: 1 UID: 0 PID: 82 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   13.891173] Call Trace:
> [   13.891180]  <IRQ>
> [   13.891342]  cal_irq+0x2a1/0xc20 [ti_cal]
> [   13.891438]  __handle_irq_event_percpu+0x110/0x430
> [   13.891458]  handle_irq_event+0x54/0xc0
> [   13.891473]  handle_simple_irq+0xda/0x100
> [   13.891502]  irq_work_single+0x94/0x110
> [   13.892165] Allocated by task 81:
> [   13.892221]  cal_ctx_create+0x2b/0xb0 [ti_cal]
> [   13.892246]  cal_probe+0x600/0xa50 [ti_cal]
> [   13.892510] Freed by task 91:
> [   13.892563]  kfree+0x31f/0x500
> [   13.892574]  cal_remove+0x172/0x2a0 [ti_cal]
> [   13.892705] The buggy address belongs to the object at ffff88800c2a8000
> [   13.892705]  which belongs to the cache kmalloc-4k of size 4096
> [   13.892715] The buggy address is located 2428 bytes inside of
>              freed 4096-byte region [ffff88800c2a8000, ffff88800c2a9000)
> 
>  drivers/media/platform/ti/cal/cal.c |    7 +++++++
>  1 file changed, 7 insertions(+)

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




