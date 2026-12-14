Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=UDj0I8XKBldEBhTfUPvcbbaaHCko0dr6AC6i2LetBCefxHIru0veWdQ+UmY5ZzD7Ev31
	 Oj0AE9yfghJfLHkJZL3nMrCPGEP399GV8tPMEEEO873+nzWIsvaJTSQ4Ss4we8pZRtbAx
	 7ESgbxyll0AKJkGLd2KhSnfzqL4sJkIqqSUctQy3Ih1U2W1RoR/Qq5+/tyzlNNgnUL9QD
	 h6ruCuIno2Q8hBPGuLn+8e3NdOTsCuwG4SmN2XCaP6SOiekUQXBrialChS2K6grqoiGeU
	 ZGGqVcmUDfgqckfr+XHwqpV2LlyRAl+ULENeA9OpNIRipEEhk9FQXUuqTD2tD8dxKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H7NvCY5/pxNpTJSWlHpU/Rb23pDxL4By5dKCuOuvVLU=;
	b=yufdWmWoaTdf4dctsXRcjVEyVfWqNGqcnk1f0k+VnlZUvqPHuZ4AruweLH0BVXQ2p1c0
	 Nqvc13cmaoGbAyKByu18gNGeaGptj8h+eDPRBgyC/jmPOrG3OgFSRulw2VjFi4RNaXxoa
	 g6IBZsGQnEh2tOYK0FdpnDJVRKQHlUznK/gINh9DjIB/gcxJZq1NWlRjU88zsL1QNulJu
	 p6G93AChC+pPt8U/06aHoqWbxKEu7WnjAnQeTxBinIVglmZBVOEWLtqAw0tr7qBH2o+qZ
	 hK/kBYxFA1CMAXx91VV4y+hmZrNd7Ym2M07puP5BI0Py9tN5Th7IM7KAX7xiefP894A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of2GmEJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D546072382;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=of2GmEJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29121F02831;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=H7NvCY5/pxNpTJSWlHpU/Rb23pDxL4By5dKCuOuvVLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=of2GmEJmquUf23zE//9HI/SHSmhtRxN25vZgbKYLOosXjdYCgxJue6C8WLfQC0gbF
	 ZW1TIjJpHFaeLBelUudMgFNIVmYQsmdJUo4rpeSrpPoHVCIX8J4Og0Z0FHwH74vLNP
	 zLLY+jeUSwvTG/nAn6pnirBMFM+a7KyRllJElC6rZN6sR+TD+pwxJkxqkXOFBKO8Al
	 saubw5HXv/HydQ4cNy0fVAxNwylZ1w4+WpKGVwmfv/HywcpE+fwqHdKvFGRKBJQ9aA
	 Dw1QkbD7miKoLjNLBrNamuw/yPgd8kNYc4ER3FaoLETN1Tjgsooz7SQ4DVqJ0/YRGt
	 drFa4ClPnRXtg==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-media@vger.kernel.org, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-kernel@vger.kernel.org, 
	Daniel Scally <dan.scally@ideasonboard.com>
Subject: Re: [PATCH] media: rzv2h-ivc: free the IRQ in remove()
Message-ID: <20261214-optimal-manatee-of-will-db2ecb@quoll>
References: <20261212092523.2751465-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092523.2751465-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:25:23 +0800, Hao Jiang wrote:
> rzv2h_ivc_remove() tears the device down without freeing the interrupt
> requested by rzv2h_ivc_runtime_resume().  The handler is normally
> released by rzv2h_ivc_runtime_suspend(), which runs from an autosuspend
> or from the runtime PM cleanup registered with devm_pm_runtime_enable().
> That cleanup is pm_runtime_disable_action(): it first calls
> pm_runtime_dont_use_autosuspend(), which goes through update_autosuspend()
> -> rpm_idle() -> rpm_suspend() and can therefore power the device down
> synchronously, and only then calls pm_runtime_disable().  Since
> pm_runtime_autosuspend_expiration() returns 0 once use_autosuspend has
> been cleared, that path enters rzv2h_ivc_runtime_suspend() and releases
> the IRQ after remove() has returned.  It does so only while the device
> has no runtime PM usage references left, however.
> 
> When the device is still in use at unbind time, for example while a V4L2
> streaming call holds a pm_runtime_resume_and_get() reference, the usage
> counter is non-zero and the devres rpm_idle() does not suspend.  remove()
> then returns with the handler still registered, and the devres cleanup
> that follows unmaps the MMIO region, frees the rzv2h_ivc structure and
> clears the device drvdata, leaving the IRQ action pointing at a detached
> device.
> 
> An interrupt delivered in that window enters rzv2h_ivc_isr() with the
> device pointer as context.  dev_get_drvdata() then returns NULL and the
> first statement of the handler, guard(spinlock)(&ivc->spinlock),
> dereferences a NULL-plus-offset address.
> 
> The fault below was reproduced on Linux 7.4-rc6 (292ac9b693fa) and on
> current mainline (07aa4b02beee) with the unmodified rzv2h-ivc module.
> 
> Release the IRQ in rzv2h_ivc_remove() before the video device and the
> subdevice are destroyed, exactly once, and serialize the release
> against the runtime PM callbacks: they can run concurrently with
> remove() and both paths call free_irq().
> 
> Track with ivc->irq_requested whether the handler is currently
> registered, and protect that state with a dedicated mutex.  It is set
> after request_irq() succeeds in rzv2h_ivc_runtime_resume() and cleared
> after every free_irq().  remove() and rzv2h_ivc_runtime_suspend()
> release the handler through the same helper under that mutex, so
> whichever path runs first frees it and the other one leaves it alone.
> remove() sets ivc->removing under the mutex before it drops the
> handler, and rzv2h_ivc_runtime_resume() returns early instead of
> requesting the IRQ again once removing is set.  The runtime PM cleanup
> can still power the device down afterwards, and free_irq() also waits
> for a running handler.
> 
> Fixes: f0b3984d821b ("media: platform: Add Renesas Input Video Control block driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
> CONFIG_DEBUG_SHIRQ=y and CONFIG_PROVE_LOCKING=y.  Without the patch the
> fault reproduces in 3/3 runs.  With the patch it does not appear in 2/2
> runs of the original unbind-while-in-use reproduction, in 2/2 runs of a
> variant that runtime-suspends the device before unbinding, in 1/1 run of
> a variant that pins the device suspended with runtime PM disabled, nor
> in 10/10 cycles of a bind/unbind stress test that races a concurrent
> runtime_suspend() against remove().  No attempt to release the IRQ twice
> is logged, and the driver's line is gone from /proc/interrupts after
> unbind.  The change applies unchanged to current mainline
> (07aa4b02beee), where the driver is identical.  A reproducer is
> available privately on request.
> 
> [   10.964660] Oops: general protection fault, probably for non-canonical address 0xdffffc00000001ac: 0000 [#1] SMP KASAN NOPTI
> [   10.969754] KASAN: null-ptr-deref in range [0x0000000000000d60-0x0000000000000d67]
> [   10.988864] Call Trace:
> [   10.989536]  __kasan_check_byte+0x14/0x50
> [   10.990129]  lock_acquire+0x106/0x2f0
> [   10.990622]  _raw_spin_lock+0x2c/0x40
> [   10.991513]  rzv2h_ivc_isr+0x26/0x70 [rzv2h_ivc]
> [   10.992548]  __handle_irq_event_percpu+0x110/0x430
> [   10.993521]  handle_irq_event+0x54/0xc0
> [   10.993915]  handle_simple_irq+0xda/0x100
> [   10.994711]  generic_handle_irq_safe+0x47/0x60
> 
>  drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc-dev.c | 38 ++++++++++++++++++++++--
>  drivers/media/platform/renesas/rzv2h-ivc/rzv2h-ivc.h     |  3 ++
>  2 files changed, 39 insertions(+), 2 deletions(-)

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




