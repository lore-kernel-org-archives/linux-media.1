Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=4YZCF7NG0bFY442iv6g8ZaNRHZEHtSOenQQrCvmeVDG6V7kh2Q92rlsPTqdl+HolgX6r
	 9N4Fm6BRpotK5SDaWAdA5E4uMNp9/zF91f5g0CISBvBmIlUnSO786FA64rtFleLykm2tG
	 s5KIZ/rWPVio6kzGWE61FZznHN7FkSrSQE0C+WQ8/7wYE/og1jVd6jKo5w1az3Yw1O2Te
	 G+LsJ13YA8n3TIunCukFm9Q6V6QxfJ4ZRPD+x/RZmchSjl1KSMIHpms/pJcH/7RbIAKVx
	 PWr4RTjALNGIiaZBlXRc3SqwI9cIkf2OQkad/IBQHlhDcvLmmSVSdMqgI99tiUSSDrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=48c0p92cXEOzIQtOzLiCCfsaFBL+dMMH4rBvUEBlbmU=;
	b=RI9Hdjl+7OddEyHRo6wfDM+8mNZ2DVf5URgJ08XTPd1WhedGlJcZBCyRHyTKhWq1o6hE
	 0+l7QLDDcFmFEL1Y8WJsXwRf9puW5HBe0JM2bJMQR6enztcIprcmliZJkwcZQSQ+VM05N
	 P8Mr8WtCnJVZ+W+1vU2Ni1iGO97YT+wLexqOkGr+u4AMEt6C+0NYviAXJk5P1UTuaS2fE
	 cp4vt+5z2D+/SrX5g1Kiu5rJwhImTBvAZYk9L7z9HcGClY3P68brRj9AEcBWpWg6KCV/j
	 ShegbGpT9mLI5Ajik73QhMGkLhJEh3UXfhNZYkMk61RtI4Hm5F/q6nzosCB5hLpYpMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrtSVYbK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73A66070DA6;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrtSVYbK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02F7E1F02828;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=48c0p92cXEOzIQtOzLiCCfsaFBL+dMMH4rBvUEBlbmU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GrtSVYbKg/5qKTMPWRpPfHgaGxA7mwCcKz6wY8DHZD1AC/QTSDMQ/sOaIn5hrY99x
	 y16OVeSoQfuTI1dYn/TsJSlkSKwvlTp07xmw9dcwrqzqwRSJmfzUnY4QB6x9bz0ab3
	 yIWoWa60teEiFaz0lSdu1hJEPBxit83EDGmc5cgBGLhDWjIw6v7eFc+KLx4aW5qqWT
	 0GotSfmJQFSSZhvl47YFnW43OGPMpS/4ItjZnSKWCqpRtKvgefEbxD6FTzuS3BlIk9
	 sGPpbB5y1Wc+73Ztev6VKsv+nbetv+EAalPlz8IS3yXBRHRCuuzshkwWhVs2N6LXzk
	 o8AaXTl5pb7zA==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org, Sean Young <sean@mess.org>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ir-hix5hd2: disable the IRQ before removing the
 device
Message-ID: <20261214-stylish-fantastic-dog-cccdc8@quoll>
References: <20261212092806.2752778-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092806.2752778-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:06 +0800, Hao Jiang wrote:
> hix5hd2_ir_remove() tears the device down while its interrupt handler can
> still run.  hix5hd2_ir_probe() registers hix5hd2_ir_rx_interrupt() with
> devm_request_irq(), so the action is only dropped by devres_release_all(),
> which the driver core calls after remove() returns.  remove() itself calls
> rc_free_device(), which drops the last reference to struct rc_dev and frees
> it.  Until devres_release_all() runs, the handler can still be invoked and
> ends in ir_raw_event_handle(priv->rdev) (ir-hix5hd2.c:239), which
> dereferences rc_dev->raw and so reads freed memory.
> 
> A KASAN report in ir_raw_event_handle is included below.  It was reproduced
> on 7.4.0-rc6 with the unmodified driver bound to a fake platform device that
> provides the MMIO window, the IRQ and the clock, then unbound while a real
> hardirq was delivered in the removal window.  The read is at rc_dev + 0x608,
> which is struct rc_dev.raw, and the driver frame is
> hix5hd2_ir_rx_interrupt+0x19d, the call to ir_raw_event_handle() at the end
> of the ISR.
> 
> Fix this by stopping the interrupt first.  At the top of remove(), before
> the clock is disabled and before rc_free_device(), disable the IRQ that
> probe requested with devm_request_irq(), using the IRQ number probe stored
> in priv->irq.  The driver keeps using devm_request_irq(), so the action is
> still released by devres_release_all() after remove() returns.
> disable_irq() keeps hix5hd2_ir_rx_interrupt() from being invoked in the
> meantime and, when it actually disables the line, waits for a handler that
> is already running (it calls synchronize_irq() internally), so no handler
> can reach ir_raw_event_handle() after rc_free_device() frees struct rc_dev.
> No separate synchronize_irq() or free_irq() call is needed, and the change
> adds no new locking.
> 
> Fixes: dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq callbacks")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (x86_64, CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y)
> with a fake platform device standing in for the HiSilicon IR block.  The
> unmodified module was bound, then unbound while a real hardirq was delivered
> in the removal window: 4 out of 4 runs report the KASAN splat below.  With
> this version applied, the same sequence reports no KASAN report in 1 out of
> 1 run and the log completes cleanly; the removal window was still widened
> with a kretprobe and a fake interrupt was still injected into it, but the
> IRQ is disabled so the handler does not run.  A reproducer is available
> privately on request.
> 
> [    8.828755] BUG: KASAN: slab-use-after-free in ir_raw_event_handle+0x14/0x40
> [    8.828775] Read of size 8 at addr ffff88800bbfe608 by task repro/86
> [    8.828842]  <IRQ>
> [    8.828990]  hix5hd2_ir_rx_interrupt+0x19d/0x290 [ir_hix5hd2]
> [    8.829046]  __handle_irq_event_percpu+0x110/0x430
> [    8.829067]  handle_irq_event+0x54/0xc0
> [    8.829081]  handle_simple_irq+0xda/0x100
> [    8.829617] Allocated by task 87:
> [    8.829671]  rc_allocate_device+0x2c/0x200
> [    8.829681]  hix5hd2_ir_probe+0xed/0x440 [ir_hix5hd2]
> [    8.829874] Freed by task 98:
> [    8.829925]  kfree+0x31f/0x500
> [    8.829961]  rc_free_device+0x68/0x80
> [    8.829970]  device_release_driver_internal+0x21b/0x2e0
> [    8.829983]  unbind_store+0xac/0xb0
> 
>  drivers/media/rc/ir-hix5hd2.c |    3 +++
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




