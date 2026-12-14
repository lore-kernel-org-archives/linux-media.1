Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=2GfYYj6v4Qk/zFi9Id4x8l0p6jlf7iFSmwce32XNrx5zzjO1PA+oB7uCfnU7ioXdURzQ
	 rDH/N9JDMBbH+6/FCGDjSukqL6IKPqIilrdbA/UJ03heNOd/tpz4S1niGn1ddpGVqaNQN
	 ubhOE1k3HSYQ1+7PccqhgGoTVXsNRfRgxd1oqDS+Bv0mxZQlCigk1vLZ0PlGpQp3FX3PA
	 qP4/EuZ23Pg0g5CVufiLYkJbU2IK6om679rAGQK+cHLqfgtnRZB6pn9UMd4C7rqirqpW0
	 ECApnOPPd3YdbT4l2eOqo4rUfLwdpb9G6G5wm1Ubt4u7jNJDCkDU23vkMXasjeodXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ugWj0XVcgzMfZWWH/lfCvZ5lsjO38cPVnII0aSFPWLA=;
	b=KSwdd5TOUbzCEzqOo9UTymsb8CC+Yr7GWtumHgSy/6PtawrTGM9yJ7HLwjHdAumY8btO
	 jdmlM6j7EbxTdVXfBvwPlySkYOyEN4KD1qiP7vnLUr9EwiD7eyCuaKIXkJ4N080eBBgap
	 aQpxRdK2GDQof9NurhsBmRhZ7GN6wh1bsHCfGi4zXz3/ORaHz85dEaDV5KwjBNsvNxc0h
	 N8av9kpJhEnwVfUIqmvEdgWP/qcNtBzEr7DJYueqMGFxFgilFaJVAbHmEKovep/vgrcpb
	 37YUe/a+eX0oVt98zdbM5rAknaBYuiDNJUb4tvdhtaqalZGMjGnpcgM1Q0p7eWsh9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbbYqMqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCD7607043D;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbbYqMqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36AC1F01D64;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=ugWj0XVcgzMfZWWH/lfCvZ5lsjO38cPVnII0aSFPWLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WbbYqMqq1y/w5eX3WAjxXSI+/jUq/lr+l3rUBfwFSe5iPlKVfhWZ9H/9kywMWLcjx
	 OAMtBKSiFr6JUbX/Rcl1BbO2HOpwYi/EQb9J7Oa+it7hInjA/yEiKFZIMIxSc8Cxem
	 Irx91R8q2A6h17UqnZDUXgd1iroJMrJnHiOL2d3rWCurvo5CcZW5GIuXbtAH5nNV8f
	 dzQNC0/ukrOEE7aR6sv8FI+cgoA6R+YLmBqEgBteyDT5lPYsBlfwIEGMSke5yc7oJ+
	 OVa+2IXrUnG2YQaFAPKxFTWIR31FoRQL0Dq1FOP5Wkl9ABczsSpOcjf8CNIVPI4xc5
	 3q/T5RjUk9Knw==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Antti Laakso <antti.laakso@linux.intel.com>, "Sapre, Sarang" <sarang.sapre@intel.com>, 
	Manik Bajpai <manik.bajpai@intel.com>, linux-media@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Divyamani Tripathi <divyamani.tripathi@intel.com>
Subject: Re: [PATCH] media: intel/ipu6: stop the ISR before freeing fw msg
 buffers
Message-ID: <20261214-vengeful-crayfish-of-eternity-41a6e7@quoll>
References: <20261212093052.2754261-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093052.2754261-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:30:52 +0800, Hao Jiang wrote:
> isys_remove() frees the firmware message buffers with free_fw_msg_bufs()
> while the parent's interrupt can still dispatch to the input system ISR.
> The interrupt is requested by the ipu6 PCI driver with
> devm_request_threaded_irq() and is only released in ipu6_pci_remove(), so
> unbinding the auxiliary device runs isys_remove() while
> ipu6_buttress_isr() still calls adev->auxdrv_data->isr for that device.
> If a firmware response is pending at that moment, ipu6_isys_isr_one()
> takes the PIN_DATA_READY path and ipu6_put_fw_msg_buf() list_move()s
> &msg->head of a buffer that free_fw_msg_bufs() already released through
> ipu6_dma_free() -> vunmap().  Because the buffer is a vmap()ped object,
> KASAN reports the access at msg + 0x180 (&msg->head.prev) as
> vmalloc-out-of-bounds, and the list operation then faults on the unmapped
> page in __list_del_entry_valid_or_report().
> 
> The report below was captured on Linux 7.4-rc6 (292ac9b693fa) and on
> current mainline (07aa4b02beee) with the unmodified intel_ipu6_isys
> module.  The window is short, so it needs an interrupt delivered after
> the buffers were freed but before the auxiliary device is gone.
> 
> Fix this by telling the ISR that the device is going away and by draining
> handlers that are already running before the buffers are freed.
> isys_remove() sets isys->removing before free_fw_msg_bufs() and, when the
> parent PCI device has an IRQ, waits with synchronize_irq(); both
> ipu6_isys_isr() and ipu7_isys_isr() return IRQ_NONE when the driver data
> is gone or when removing is set.  The buffers are released after
> isys_unregister_devices() and isys_notifier_cleanup(), so those teardown
> paths can no longer run against buffers that have just been released.
> The new bool is added at the end of struct ipu6_isys, so no existing
> field moves, and the flag is read once in the interrupt path.  The !isys
> test also covers the window after the driver core has cleared the
> drvdata, where the previous code dereferenced a NULL isys in
> isys->pdata->base.
> 
> Fixes: f50c4ca0a820 ("media: intel/ipu6: add the main input system driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and a stub
> auxiliary device that delivers a pending firmware response and enters the
> driver's ISR in the teardown window.  Without the patch the report
> reproduces in 3 of 3 runs on 7.4-rc6 and in 3 of 3 runs on mainline; with
> the patch applied the same ISR injection enters ipu6_isys_isr() and
> returns IRQ_NONE without touching the freed buffers in 3 of 3 runs, and
> the unbind completes without a report.  The emulated PCI device has no
> usable IRQ line, so synchronize_irq() is a no-op there; the removing flag
> check is the part that was exercised dynamically.  A reproducer is
> available privately on request.
> 
> [    7.989238] ==================================================================
> [    7.989243] BUG: KASAN: vmalloc-out-of-bounds in __list_del_entry_valid_or_report+0x15/0x140
> [    7.989265] Read of size 8 at addr ffffc900000b5180 by task reproducer/81
> [    7.989284] CPU: 1 UID: 0 PID: 81 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [    7.989316] Call Trace:
> [    7.989446]  __list_del_entry_valid_or_report+0x15/0x140
> [    7.989466]  ipu6_put_fw_msg_buf+0x4b/0x120 [intel_ipu6_isys]
> [    7.989516]  ipu6_isys_isr_one+0x1ea/0x3c0 [intel_ipu6_isys]
> [    7.989568]  ipu6_isys_isr+0x12c/0x3b0 [intel_ipu6_isys]
> [    7.989914] The buggy address belongs to a vmalloc virtual mapping
> [    7.989991] BUG: unable to handle page fault for address: ffffc900000b5180
> [    7.990037] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
>  drivers/media/pci/intel/ipu6/ipu6-fw-isys.c |    7 ++++++-
>  drivers/media/pci/intel/ipu6/ipu6-isys.c    |    9 +++++++--
>  drivers/media/pci/intel/ipu6/ipu6-isys.h    |    2 ++
>  drivers/media/pci/intel/ipu6/ipu7-fw-isys.c |    7 ++++++-
>  4 files changed, 21 insertions(+), 4 deletions(-)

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




