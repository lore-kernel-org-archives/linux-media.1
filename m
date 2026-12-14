Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=XaFI9CGJJwnkydhbxdtdRmJslvnumROxNymH+YoRSQuLUQW2PhxSeuRn3Ono8DKc1WNW
	 8/OKeNVjc1mLe83gBLvBEJNPTwO7+IO7up6fuKifNWrabv+sEGa84luj05t27FdN9ASqr
	 Bhj0Y2g3z5HYVDov/UwjQJukNal8WJSkKpAmAteAqXEBBZzIM9zzqBl6w0V1ob981dRZ0
	 9bvZ+jYjSKUULEPZ8OBU11rcfhMxvaUUujy/rJPY4Q8gcypPFKH2PUXrpW0wH4QN/WhgV
	 YI7oifs9cpV3adJkscHt45vMutHsK6hYvFRepCXbBUAjznKTmRCa5o68vnL+bvNKIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fT+ik6os6vshrYwRypElw6sh/+s/Mv/7++5Zwm7INKQ=;
	b=eyQJZcpSM4AuwDPJYyukLCFEV/J8sA5r9ISsSLucUX1gGRpflgClsv3JAefD4ljcrl4W
	 6gdyz1m0jHGGDI1UXii9r3ZhadUq6SVr5+4/ZzhSnEpvfPthSLcoL9YqTGzSwB9NXLtLv
	 m6EHpwJK6nINAFxkxFERiSmUwRTYyqGEXeY1T5uCFykHUkX+VuZROjWdfXePSQts9oSQz
	 YmaPuGOYK/3KCYM1Iqrqlc2/iGfkXYStMYpgoJd9avs2VuYhjwAJn2W6ikkKuhGReWHma
	 LzuwxT0g0u2uTEky1mxWi6PljnctLcCjdLTWhEBYR0MyXAfIP4CbcXnZRclgWJ8m7fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3Xqae+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEF8606B58E;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3Xqae+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2E01F01D63;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=fT+ik6os6vshrYwRypElw6sh/+s/Mv/7++5Zwm7INKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M3Xqae+UhTs6gUahVi0E/QYb8FUaPlN2FC+9F+7Rt6DpvFX5dbHS0u/UFJfr3Qxo0
	 Aead05CkzDRXgQj/Ag3R1VcT8Wj3MidqVABEYwQgElOgTGC9PscMO4jiyRu39QDBJT
	 3I2nqmDxugtBVAeLQCn5rogY5f6nRJD4sVV7l1HQnLKy7MIJJDHq6z1pWrJhA2h4SG
	 Yl+sX3OKXjfTvBLTUY3m74A8upRSqWYpnLLzfneTjXT8saTe2Ol8UNEe5JBXTNGK6f
	 rOnWoaroRDNC0wfo4bc88OydqV/8BlwYMf8Tx1dx6xxVovJ8hkxTnFFvnxDSqEKfZG
	 Yq5wvurCZKIoQ==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
	Magnus Damm <magnus.damm@gmail.com>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH v2] media: rcar-isp: manage the RPP lifetime with devres
Message-ID: <20261214-inquisitive-independent-manticore-f64712@quoll>
References: <20261211173654.GD2981378@ragnatech.se>
 <20261212100757.2779447-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212100757.2779447-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 18:07:57 +0800, Hao Jiang wrote:
> risp_remove() destroys the ISP core while its interrupt handler is still
> registered.  risp_core_probe_resources() requests risp_core_irq() for the
> "core" interrupt with devm_request_irq() and IRQF_SHARED, so the action
> stays live until devres_release_all() runs after risp_remove() returns.
> risp_remove() first calls risp_core_remove(), which frees struct rppx1
> through rppx1_destroy(), while risp_core_irq() passes core->rpp to
> rppx1_interrupt() without checking it.  An interrupt delivered in that
> window, from another device sharing the IRQ line or from the
> CONFIG_DEBUG_SHIRQ call in free_irq(), runs rppx1_interrupt() on the
> freed object.
> 
> Manage the RPP lifetime with devres instead of freeing the devm IRQ by
> hand: create core->rpp before requesting the IRQ, register rppx1_destroy()
> and put_device() with devm_add_action_or_reset(), then request the IRQ
> last.  Devres actions run in reverse order, so free_irq() runs before
> rppx1_destroy() and the handler cannot reach the freed RPP.  The manual
> rppx1_destroy()/put_device() calls in risp_core_remove() and in the probe
> error paths are dropped; devm_add_action_or_reset() also releases them if
> probe fails after they have been set up.  The -ENODEV paths for devices
> without an ISP core return before any devres action or IRQ is registered.
> 
> Fixes: af1ffd628adf ("media: rcar-isp: Add Renesas R-Car Image Signal Processor driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Keep devm_request_irq() and manage the RPP lifetime with devres instead
>   of calling devm_free_irq() manually: rppx1_create() now runs before the
>   IRQ is requested and rppx1_destroy()/put_device() are registered with
>   devm_add_action_or_reset(), so the IRQ action is released before the RPP.
> - Drop the manual rppx1_destroy()/put_device() calls from
>   risp_core_remove() and the probe error paths.
> 
> On the review questions:
> - No interrupt was injected: the report is triggered on a plain rmmod by
>   CONFIG_DEBUG_SHIRQ invoking the shared handler during free_irq().
>   Because the IRQ is registered with IRQF_SHARED, masking the ISP hardware
>   interrupt cannot stop another device on the shared line (or DEBUG_SHIRQ)
>   from invoking risp_core_irq(), and disable_irq() would mask the line for
>   other devices as well.
> - The goal is not to remove devm_ for interrupts; the issue was mixing a
>   devm-managed IRQ with manual teardown of core->rpp.  v2 keeps
>   devm_request_irq() and moves the RPP cleanup into devres so the lifetime
>   order is handled automatically.
> 
> Test notes:
> - QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, with a
>   fake R-Car ISP platform device and the unmodified rcar-isp driver.
> - The report is reproduced by a plain rmmod: when free_irq() releases the
>   IRQF_SHARED action, the IRQ core invokes the handler once more, after
>   risp_core_remove() has freed core->rpp.  No interrupt is injected.
> - Without the patch the report appears in 3 of 3 runs.  With this version
>   no KASAN report and no warning appears in 2 of 2 runs; unbind completes
>   and the module unloads normally.
> - The probe error paths and the -ENODEV path for devices without an ISP
>   core have been reviewed; those return before any devres action or IRQ is
>   registered.
> 
> [   10.940934] BUG: KASAN: slab-use-after-free in rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.940952] Read of size 8 at addr ffff88800c52a008 by task rmmod/91
> [   10.940961] CPU: 0 UID: 0 PID: 91 Comm: rmmod Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   10.940974] Call Trace:
> [   10.940977]  <TASK>
> [   10.941048]  rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.941060]  risp_core_irq+0xf4/0x260 [rcar_isp]
> [   10.941102]  free_irq+0x34b/0x4c0
> [   10.941109]  release_nodes+0x55/0x90
> [   10.941116]  devres_release_all+0xe7/0x130
> [   10.941141]  device_release_driver_internal+0x255/0x2e0
> 
> [   10.941240] Allocated by task 82:
> [   10.941253]  __kmalloc_cache_noprof+0x235/0x5e0
> [   10.941258]  rppx1_create+0x31/0x690 [dct_rpp_x1]
> [   10.941269]  risp_core_probe+0x2d8/0x590 [rcar_isp]
> [   10.941276]  risp_probe+0x4c4/0x590 [rcar_isp]
> 
> [   10.941362] Freed by task 91:
> [   10.941378]  kfree+0x31f/0x500
> [   10.941381]  risp_core_remove+0x93/0xc0 [rcar_isp]
> [   10.941388]  risp_remove+0x32/0x70 [rcar_isp]
> [   10.941418]  which belongs to the cache kmalloc-2k of size 2048
> [   10.941421]  freed 2048-byte region [ffff88800c52a000, ffff88800c52a800)
> 
>  drivers/media/platform/renesas/rcar-isp/core.c |   54 ++++++++++++++++--------
>  1 file changed, 35 insertions(+), 19 deletions(-)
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




