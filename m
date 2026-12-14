Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=eS/DDYDav+R5T+3pTmjA8zxMI8WTmA2csYwgNoxr6jm8ZtunDCkipUADkbKJsaxmtkpc
	 3COllNfSF0DZ6+GhgYaiXaWnkwT3EWbi2mFpCx89wwOjbQnUxm9njQhvE4hJVNdh9cLJT
	 kmLUtvocPENRFIuq4VfWXYsoyhMMyyRrPtQ6lRYAoFhm0/k6eA48EAU0coNTIuw3eSTZE
	 F/Ysw9zl3dErSnAEasOvAqS4E61zCqKJgSullEMWb1SMi3ArkEFIHg9Cn2Gx1VGYzQL0v
	 aX1Th98xWQ4CccJ+tNyJzXo85RTJtFBZvgmZNegLsIvknKO5mqpjnmiW83s1bHjV++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oJVjElwIY7BLwBszxf+19D8P43/82DZRMOKLoEaXRXY=;
	b=TKjFFAQ9jXmRgy0nBrgrw0mrbkBzuRG5s2b0gQyFBUW6CPOeRt2HUDHpTuLi5jcWQIkU
	 TDLDbSE3zPb63n9QOdC41vv5aG733kD5q66E8DA79fDDrjupaVdvN0xSpwRH4PFfmTBc1
	 mXKzSVryh8Mxi7Qiew5mbWoXyD1PrR8GDPzvXgaOEGujm62mxpH9figAD5y+ytNFEQ74N
	 daDGRoA5JJMVilvBd2ZcNoT3o8uATc0HX0xTd2IEeFvyPlmwlwKUoLHnsRWE181QW7Gs6
	 3zq113ubIwEN6brCeNu8Fu2QbQftSoa5LHxDZ5rtWfLawaFwbLflqhjy0dSK7aS0okg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHzCcbbS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CAF606AF1D;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHzCcbbS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17D11F01577;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=oJVjElwIY7BLwBszxf+19D8P43/82DZRMOKLoEaXRXY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHzCcbbSvof5SIOkHqGr3canIlDXr7K9aCT/0MSpLWQm5DhM7LT0puK7QEVVv5RBj
	 2RgrRImofnEEV3NQHy3cr3FMON9SSKHpSHALicT5P6BlobzvgKHZqYW/K4NyH2Hcze
	 KEFV7pNcWWzHj6HFfNLHX1wxyLDQZiwlQnTua7gj4qYDozphTz9o2TjNwx8Z95oFjJ
	 ubUOCWO2swPzDNxUWz4MR1pNg7Db8YE7F35UDMLjZoomVjpy/SX4vGSlRgvKN7bHZC
	 RVrF7Iay+6TeeInjfpKW2/lgWpcxFy0djYzwxCVz4RWOwwHJIKvtI83llc95jHbcWR
	 C9pbyrLzsqwMQ==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Patrice Chotard <patrice.chotard@foss.st.com>, 
	Sean Young <sean@mess.org>
Subject: Re: [PATCH] media: st-rc: disable the IRQ before removing the device
Message-ID: <20261214-masterful-khaki-tortoise-ac651c@quoll>
References: <20261212092811.2752848-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092811.2752848-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:11 +0800, Hao Jiang wrote:
> st_rc_remove() unregisters and frees the rc device, but the interrupt
> handler requested by devm_request_irq() in st_rc_probe() is still
> installed at that point.  The devres entry that releases the IRQ is
> only handled by devres_release_all(), which runs after st_rc_remove()
> returns, so an interrupt delivered in between runs st_rc_rx_interrupt()
> against a freed struct rc_dev: ir_raw_event_handle() reads dev->raw
> from the freed object.
> 
> The window is only a few instructions wide and the driver has nothing
> that serializes the handler against the teardown, so hitting it needs
> an interrupt arriving on another CPU at exactly that moment.
> 
> A KASAN report in ir_raw_event_handle() is included below.  It was
> reproduced on 7.4-rc6 with CONFIG_KASAN=y when the platform device is
> unbound; the freed object is the struct rc_dev allocated by
> rc_allocate_device() in st_rc_probe(), and the stale field read is
> struct rc_dev.raw at offset 0x608.
> 
> Stop the interrupt before the rc device is released: disable the IRQ at
> the beginning of st_rc_remove(), before dev_pm_clear_wake_irq() and
> before rc_unregister_device()/rc_free_device().  The IRQ remains
> devres-managed by devm_request_irq(), so devres_release_all() still
> releases it after remove() returns.  disable_irq() keeps
> st_rc_rx_interrupt() from being invoked and also waits for a handler
> that is already running, so the handler can no longer touch the freed
> struct rc_dev or the device registers.  No explicit free_irq() is
> needed.
> 
> Fixes: a2d1e1ed18db ("media: st-rc: remove misuse of IRQF_NO_SUSPEND flag")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_LOCKDEP=y): without the patch the KASAN report below appears on
> 3/3 runs; with the patch applied to the same kernel and the same steps
> the interrupt is still delivered into the teardown window and no KASAN
> report appears in 1/1 run.  The remove() window was widened with a
> kretprobe in the test environment only; the driver source and the module
> under test were not changed.
> The same report reproduces on current mainline (07aa4b02beee).
> A reproducer is available privately on request.
> 
> [    9.066364] BUG: KASAN: slab-use-after-free in ir_raw_event_handle+0x14/0x40
> [    9.066370] Read of size 8 at addr ffff88800be5d608 by task reproducer/80
> [    9.066385] Call Trace:
> [    9.066386]  <TASK>
> [    9.066426]  ir_raw_event_handle+0x14/0x40
> [    9.066430]  st_rc_rx_interrupt+0x22c/0x310 [st_rc]
> [    9.066449]  __handle_irq_event_percpu+0x110/0x430
> [    9.066466]  handle_irq_event+0x54/0xc0
> [    9.066470]  handle_simple_irq+0xda/0x100
> [    9.066474]  handle_irq_desc+0x5b/0x70
> [    9.066527] Allocated by task 82:
> [    9.066543]  rc_allocate_device+0x2c/0x200
> [    9.066546]  st_rc_probe+0xaf/0x4f0 [st_rc]
> [    9.066604] Freed by task 94:
> [    9.066618]  kfree+0x31f/0x500
> [    9.066622]  device_release+0x70/0x100
> [    9.066626]  kobject_put+0xad/0x120
> [    9.066630]  rc_free_device+0x68/0x80
> [    9.066632]  device_release_driver_internal+0x21b/0x2e0
> [    9.066636]  unbind_store+0xac/0xb0
> [    9.066660] The buggy address belongs to the object at ffff88800be5d000
> [    9.066660]  which belongs to the cache kmalloc-2k of size 2048
> [    9.066662] The buggy address is located 1544 bytes inside of
> [    9.066662]  freed 2048-byte region [ffff88800be5d000, ffff88800be5d800)
> 
>  drivers/media/rc/st_rc.c |    3 +++
>  1 file changed, 3 insertions(+)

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




