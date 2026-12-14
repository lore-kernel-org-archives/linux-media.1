Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=pHwoV4KHOrJRXKza4o5iczfVOllqe+iJJ5cI7metotysw7Ic6okDXvA3J0IfzaK7UD0D
	 KlkI0B7QnkMYkStq3jlfBfxNMZF+6y5+D3tjdY9r0HGFWR84N1CV7p35XoHqZE6iUXuyC
	 SBJHM0b0ayd8x0LxhP2HyiH7i3saDKYGr+scMUcLd/jr52ZoFBJ5kOM55RAIhJq/lWyxa
	 Nsu2Cjs5Yi8lXaN9L5ReaufgLQqUcaYj83iEiEb7ODD8NV0KqAUID8E8pxbqXqYQj7QZi
	 CJ8UnpBlGf7RwsXq81HIWjMn5OjfPluvIH5nQLx2fX//sEvvc0RhlBOLKNQzuH3s9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nspKETLi6y9izS2/hdQGwJtX7cqb2b3+jPduXLI0jZ4=;
	b=WT2MSFab8nUWuNMWKZNBzOYbIGEvJIrmSaR9Bzmqk0aPB0eTcrl759xQvfR8LDj5v1uS
	 Ig9MR56m6WX9Yc8PO/cFtmyfdWHiILi7dhHbiwH8EZF4+N2LdSO3ghHdNtn7q6WLr1r4a
	 hDgB5MEQ8V+dZlj0um6Pm6TAdvTzP/GoFcG2IW2UhoskTa6YstKElJQHwnGQixSvkOBi7
	 n0IYpI/liEosENnK64M2Oj4LdFza5Dpc7Jvh7/DsFBZTkeXOhq37/sGjB4XZdBvUJH78Z
	 LQDrxuJnwGN52AyGq2I/1hKELkQPd/D3PLz/pjiKw0yxLDjm0fmbzyJtUeQc5JzqBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jStONzOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9506074AA8
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jStONzOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BD811F01571;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=nspKETLi6y9izS2/hdQGwJtX7cqb2b3+jPduXLI0jZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jStONzOb+qYsgYPmWYgSYAVuqUA0SioigUncOeeKnNYecuM8Qfdl32TYS4BGOI7aQ
	 +KjtoJG1f3JDiTjk648RkSsD9zWB3WGwzIIlRJz14sYb1zBzwplA7tiLDdbdOIR/ri
	 e8vpgiDvRqbaXNiFPpUC22gnXeuzSYZl8HEZ94bZdJZ7rvSaD1tueggdzUDKmu4EBu
	 10V/z9OePQUyVVSIp7ltnDfpgIloWPda/gQLiNuButl656eUKYyDhu3eg2GdUnhK7J
	 C3apHW1L2Xkg89l01z97J9zEIeKZGhf+VEr0UJbJZLo4kaqLsGDgtZ7SsORxRcdsk6
	 vlmrOp7Rn/QNw==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: mchehab@kernel.org, mkaricheri@gmail.com, linux-media@vger.kernel.org, 
	hvaibhav@ti.com, hverkuil@kernel.org
Subject: Re: [PATCH] media: omap_vout: set drvdata before registering the
 video device
Message-ID: <20261214-influential-nuthatch-of-progress-e6d4b8@quoll>
References: <20261211152120.1712166-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211152120.1712166-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:21:19 +0800, Yuanfu Xie wrote:
> omap_vout_create_video_devices() calls video_set_drvdata(vfd, vout)
> only after video_register_device() has returned.  video_register_device()
> publishes /dev/videoN to userspace before it returns: it adds the
> character device and registers the device, and by the time it releases
> videodev_lock the node is fully usable.  A userspace task that opens the
> new node and issues VIDIOC_QUERYCAP in that window reaches
> vidioc_querycap(), which does video_drvdata(file) and dereferences the
> result without a check.  Because the drvdata is not yet set,
> video_drvdata() returns NULL and the driver dereferences vout->vfd,
> crashing the kernel with a NULL pointer dereference.
> 
> Move video_set_drvdata(vfd, vout) in front of video_register_device().
> The assignment only depends on vout and vfd, both of which are already
> available at that point, and on the error path the video device is
> released with video_device_release(), so no stale drvdata is left
> behind.
> 
> Seen on Linux 7.3.0 with KASAN on the unmodified driver, while a test
> held probe inside video_register_device() and another task opened the
> freshly published node and issued VIDIOC_QUERYCAP:
> 
>  BUG: KASAN: null-ptr-deref in vidioc_querycap+0x46/0xa0 [omap_vout]
>  Read of size 8 at addr 0000000000000028 by task vidcap/85
> 
>  Call Trace:
>   <TASK>
>   kasan_report+0x96/0xd0
>   ? vidioc_querycap+0x46/0xa0 [omap_vout]
>   vidioc_querycap+0x46/0xa0 [omap_vout]
>   v4l_querycap+0xf2/0x230
>   __video_do_ioctl+0x317/0x650
>   video_usercopy+0x3a2/0xa00
>   v4l2_ioctl+0xd6/0xf0
>   __x64_sys_ioctl+0xc6/0x110
>   </TASK>
> 
> Fixes: 5c7ab6348e7b ("V4L/DVB: V4L2: Add support for OMAP2/3 V4L2 display driver on top of DSS2")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
>  drivers/media/platform/ti/omap/omap_vout.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Tested on the shared forensic kernel (Linux 7.3, KASAN + LOCKDEP) with
> the driver built as an out-of-tree x86_64 module.  Probe was driven by
> a stub module registering a fake omap_vout platform device; further
> stub modules supplied the missing OMAP DSS symbols, and a kretprobe on
> __video_register_device() held the probe thread for 3000 ms to widen
> the window; the natural window was not tried.  With the unpatched
> module, a second task opening /dev/video0 and issuing VIDIOC_QUERYCAP
> inside the window hit "BUG: KASAN: null-ptr-deref in
> vidioc_querycap+0x46/0xa0 [omap_vout]" on 3 of 3 runs; with the patched
> module the same trigger completed inside the window with no report
> (one negative-control run).  Applied to the local master snapshot
> b83b037f934ea2bc (2026-12-08) with git am; checkpatch --strict reports
> no issues apart from the missing Signed-off-by.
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




