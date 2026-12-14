Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=yPropQ2mOeac1E/ctrITmubiTXRC4NSjKPwHNm9b2lGia9KsEMdfemayzN0zVqw0x2kv
	 MyfZWz+cMw6ffgZ616eu2RFHAxAUBv9srd5H7aqlTnBZbxV9HuHc11dVQHj0IY0KhB8qq
	 zAyIjhBeRkXVWz0dT2tcJ3wcRxao41iufr6o868YgBWDTSo47bRaV73fhyV2GqiLdh+vj
	 6TwytQdxvpmVdRuEK9JneUI6XQIFLhf6JZLvPDWuNhjelsnG5IX7DTahpK6yLdJpJWLV5
	 RWfa5tWOq6q7z9mTpo4aq1BVuXM6LDVolinCEpL+O0EClifheL/sKqg8X2gMgxnQdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yv4fBgAygO20L0iTaw+/0i+fN5eN5ARzEbrKG2KTQoU=;
	b=mZ6EztLI2SbWd+xGV4lkBwI93lp5NONZ5lD/erO2+fCRmwMKpWdsrjKqUrkZWc/1VvOh
	 Wk2v2EJ0+Yl4WwLHHt1HZ7JKWviCqUrI/K28rw2aEf5yTB4rNB0aVOErEM0804u+3XTme
	 HInWOhXsnjrdBisVVM3D3bCKbsmh9wNZ9oSYpRWCIPsAo/TCn8uijz7KVISl0V1wu0GnT
	 v6/beYRZqVUDRjMXn0OO5oFYKgcnTtkY8mWWqfkFgHXgfXh8BXCp5fPbM+FmTTO7N46/V
	 Je8WEQ5NnWLix0bJB9H+AHe7LPn8WIVdb1XNwWxHK90dRBqCwPzKMCXQ3ZjuQKpNemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTcKQ1mb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED97607040F;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTcKQ1mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46CD01F01D63;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=Yv4fBgAygO20L0iTaw+/0i+fN5eN5ARzEbrKG2KTQoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DTcKQ1mbfvDhcssmCpsQJH/+BW/hTnVOnlThqtpJH6nnuyMbnmzxlu4SuK6oftUuO
	 sxf2P53QQJqRKNTiekaJAoE8b+40bikBTjBQPAUUDxCpXD0/7vsFLIxMlr84oEknvn
	 cFOE83hWT0aBCBFU25mDtcwCXY+AA4kx+usAetNDMcFahg3NDruqYTAWfa7hDN1H8A
	 O2fm4ydk6gBtP195y9eny8f0HDT6StoULeOyiR6tiz29scl/0Pujbp88j3et2zU3xL
	 nGYqzvcWkqUDPACC487KMBfRPra1Xy2WxEUVrHiK61PTd6gafW8toilvyFa5pX22fS
	 KfogiXdbvnSvQ==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: m2m-deinterlace: unregister device before m2m_dev
 release
Message-ID: <20261214-steady-miraculous-pegasus-fb8686@quoll>
References: <20261212093058.2754278-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093058.2754278-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:30:58 +0800, Hao Jiang wrote:
> v4l2_m2m_release() frees the struct v4l2_m2m_dev that v4l2_m2m_init()
> allocated in deinterlace_probe(), but deinterlace_remove() calls it before
> video_unregister_device().  Until video_unregister_device() returns, the
> video device is still registered and v4l2_open() still accepts opens, so a
> userspace open() that lands in this window reaches deinterlace_open(),
> which stores the already freed m2m_dev pointer in the new context.  The
> following close() calls deinterlace_release(), v4l2_m2m_ctx_release() and
> then v4l2_m2m_cancel_job(), which takes &m2m_dev->job_spinlock on the freed
> object.
> 
> A KASAN report from a debug kernel is included below.  The object is the
> kmalloc-1k allocation from v4l2_m2m_init(), freed by deinterlace_remove(),
> and read again from the release path.
> 
> Unregister the video device before releasing the m2m device, so that the
> window no longer exposes an openable device.  Swapping the two calls is
> safe: at this point pcdev->vfd, pcdev->v4l2_dev and pcdev->dma_chan are
> still valid, video_unregister_device() does not touch m2m_dev, and
> v4l2_m2m_release() is still called by deinterlace_remove().  This change
> only closes the open-in-window path; it does not extend the lifetime of
> m2m_dev past removal for descriptors that were already open, which are
> released after deinterlace_remove() returns and are outside the scope of
> this patch.
> 
> Fixes: 8f0755c06b90 ("[media] media: Add mem2mem deinterlacing driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SPINLOCK=y,
> CONFIG_KPROBES=y).  Without the patch, opening and closing the still
> registered video device inside the remove window produces the KASAN report
> below 3/3 times; with the patch, the same open fails and no report appears
> 2/2 times.  A reproducer is available privately on request.
> 
> [   11.736923] m2m-deinterlace m2m-deinterlace: Removing mem2mem-deinterlace
> [   11.759353] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   11.759364] Read of size 1 at addr ffff88800c03da30 by task sh/73
> [   11.759502]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
> [   11.759577]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
> [   11.759596]  deinterlace_release+0x56/0xc0 [m2m_deinterlace]
> [   11.759605]  v4l2_release+0x12b/0x1a0
> [   11.759612]  __fput+0x1f1/0x4b0
> [   11.759643]  __x64_sys_close+0x50/0x90
> [   11.759728]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   11.759745]  deinterlace_probe+0x394/0x440 [m2m_deinterlace]
> [   11.759856]  deinterlace_remove+0x43/0x70 [m2m_deinterlace]
> [   11.759900]  which belongs to the cache kmalloc-1k of size 1024
> [   11.759904] The buggy address is located 560 bytes inside of
> [   11.759904]  freed 1024-byte region [ffff88800c03d800, ffff88800c03dc00)
> 
>  drivers/media/platform/m2m-deinterlace.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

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




