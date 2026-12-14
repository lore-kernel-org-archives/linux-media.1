Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=NZMg5G6u8L8qU7JQzTHzG85dEJhhikD01pKfemQB93Q37KQ8OcUL9Lw0FzZJoYvfE7w3
	 e7EJdLHCtZ3CvG87kmZzxQK8mAlPPMDyhuMmfpFoopFilxFTXigQ+KxNyf3GBQoYdxkHK
	 vtRRokOSaON8uI0Wb+yA26ZaLFjKc5LfsWTBkhiqU/SiaEjRYVbP/IgCXnBC1uqx0COIe
	 WlO0zuYUO5hF8uIBcy1sH4RH3D3pt5jTdvXyiXUCYUUAFAHBIE8o4eR52KxI5W4RgiLEX
	 Sv3LkI8sxTxVDPMo21ZRbLGazJFZHyAc2iU/4d25HjvFp8q/J2bNB6LPd14+M4eeObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w7+VkYPo1SRvzKZPMlfRJ/HDrpO29Ybv756EupmWEvM=;
	b=QvGMGKmiR/325qDqkXMWKkCUXUww8kHwATxKo0XVUau+0z0pfyoLbP48gsuPPXEBdZRz
	 k/kSWzxB4ddd50ElzwY6Ml4KiyYhgo8JU8qzuWzuBmdYzcEKJYeRIvs+k8mO/AzneldjM
	 nY3DazFIuWUjn/5yvRmOFN//K/NL26WRSUSs3MJGdbTsumFVUEq2IyMlf2zxrjFycKGWC
	 LeWM1BOmpXTvNqgfYvptLY/TE0nKWZtZV9P3CEfvA2LCwbltNEXGDAvXtZYWYNeGOfPYR
	 Rs6eS31yyeVkXyRHuHpJkxUXdffYVsEmMOGknAT0wQ5eUkwLWTouHUfqtKWQU/i5eHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2YllOhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58CE606B588;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2YllOhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DCE1F01D5E;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=w7+VkYPo1SRvzKZPMlfRJ/HDrpO29Ybv756EupmWEvM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n2YllOhQCJaN1s1AddH8aFg2mMAuIqCxHVwT910g1sU1GGqgSuaoAvc/ixGQZK8y5
	 /d688jzfCC9am95UhRP3TGDbfs0PbP60XYBvJBoTFS6mhpLXffBv0NdJpxJ+RcTPFu
	 zAntOG0SKHPXXAWQvqBeXXNsQZ2xThffRviWb9C9t7quQSj/YU0jVAEHYyMKkbOnrW
	 0fPZZT0efqNLZGE8pz6eF6gJdaifz6Vupw0pVoMWaKVpLA/0hdnrdGAMQosVpmOhJo
	 PL4cRyc5L1L0v7o9hO3FyDIxtr6heP1NXSWZeLRM2w+vpqhIgBB234smm6Qy/yXbMw
	 nAdeKiI3pnaLA==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Magnus Damm <magnus.damm@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] media: rcar-isp: free the core IRQ before removing the
 core
Message-ID: <20261214-mysterious-arboreal-kangaroo-7a41d6@quoll>
References: <20261211092006.2081917-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261211092006.2081917-1-haojiang@stu.pku.edu.cn>


On Fri, 11 Dec 2026 17:20:06 +0800, Hao Jiang wrote:
> risp_remove() destroys the ISP core while its interrupt handler is
> still registered.  risp_core_probe_resources() requests risp_core_irq() for
> the "core" interrupt with devm_request_irq() and IRQF_SHARED
> (core.c:801-806), so the action stays live until devres_release_all() runs
> after risp_remove() returns.  The first thing risp_remove() does is call
> risp_core_remove(), which frees struct rppx1 through rppx1_destroy()
> (core.c:914, rppx1.c:144-148), while risp_core_irq() passes core->rpp to
> rppx1_interrupt() without checking it (core.c:690).  The IRQ is neither
> disabled nor synchronized in between, and the remove path shares no lock
> with the hardirq handler, so a "core" interrupt delivered in that window
> runs rppx1_interrupt() on the freed object.
> 
> The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
> unmodified rcar-isp module.  A KASAN report in rppx1_interrupt() is
> included below.
> 
> Fix this by freeing the IRQ before risp_core_remove(), both in
> risp_remove() and in the risp_probe() error_core path, and by using
> platform_get_irq_byname(pdev, "core") to match the IRQ that probe
> requested.  devm_free_irq() drops the action synchronously and removes the
> devres entry, so once it returns the handler can no longer reach
> core->rpp and devres_release_all() will not free the IRQ a second time.
> The driver also supports devices without an ISP core (risp_probe() treats
> -ENODEV from risp_core_probe() as valid, csisp.c:693-701); in that case
> risp_core_probe_resources() returns before devm_request_irq() and no IRQ
> exists, so risp_remove() frees the IRQ only when isp->core.base is set.
> 
> Fixes: af1ffd628adf ("media: rcar-isp: Add Renesas R-Car Image Signal Processor driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with a fake R-Car ISP
> platform device, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y.  Without the
> patch the KASAN report below reproduces in 3/3 runs on 7.4-rc6; the same
> report also reproduces on current mainline (07aa4b02beee).  With the
> patch applied it does not appear in 2/2 runs on 7.4-rc6.
> A reproducer is available privately on request.
> 
> [   10.940934] BUG: KASAN: slab-use-after-free in rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.940952] Read of size 8 at addr ffff88800c52a008 by task rmmod/91
> [   10.940974] Call Trace:
> [   10.940977]  <TASK>
> [   10.941048]  rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.941060]  risp_core_irq+0xf4/0x260 [rcar_isp]
> [   10.941102]  free_irq+0x34b/0x4c0
> [   10.941116]  devres_release_all+0xe7/0x130
> [   10.941141]  device_release_driver_internal+0x255/0x2e0
> [   10.941156]  __do_sys_delete_module+0x25e/0x3a0
> ...
> [   10.941362] Freed by task 91:
> [   10.941378]  kfree+0x31f/0x500
> [   10.941381]  risp_core_remove+0x93/0xc0 [rcar_isp]
> [   10.941388]  risp_remove+0x32/0x70 [rcar_isp]
> [   10.941395]  device_release_driver_internal+0x21b/0x2e0
> [   10.941406]  __do_sys_delete_module+0x25e/0x3a0
> [   10.941418] The buggy address belongs to the object at ffff88800c52a000
> [   10.941418]  which belongs to the cache kmalloc-2k of size 2048
> [   10.941421] The buggy address is located 8 bytes inside of
> [   10.941421]  freed 2048-byte region [ffff88800c52a000, ffff88800c52a800)
> 
>  drivers/media/platform/renesas/rcar-isp/csisp.c | 5 +++++
>  1 file changed, 5 insertions(+)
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




