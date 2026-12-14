Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=f89pvjHYotzlGMgn6H+fj6OMAxryvdwMcsUj78J8wsIIShngKBeFmo1Qg/8niGEPp2aX
	 8GNJXdRqNhHC/3FhmIbmak2QmFt7Jn+QYV82P9GRnv232bY+7EOfv3QGAWr5Ro7G9bQDA
	 7raeeEuJ5bn8HiI8r+yNgxswSduuSexxUQCHuGNr1dqeYaVugJJYrd+UVSrFbL/FKEfHe
	 6jPErlNczH6Pnq1VUs5ieofZXG88OqMadsgBfnxDdiHw6q5VYlLLhYVzDWes09hexCD3c
	 zU/88I8vE6/TG3EPMHP1TXgbvvInJp78YmoQAALN8A2BYjhYq7XA6+ofLgqWxJuP50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aEyQWWNJmCC9g5Ti11md1GeC3eT2cCOnpQ5ZNxYBYpc=;
	b=xn5XG5xy7RoVtsrwAjD1z0LGMN6qC0RMNUfiT8WbILuZULl8gwD1EuWuA2ebBybIy8gx
	 yNk/2ZM976xm+0oUnDPL6trUFl4jYLDxQ9q03sL4Rbypz/NCyc5LkxdQLUj4/CSpBo9Vo
	 UJNteDR6UK4SHSW0QuTM3F4q9JxkOh9LUSN4fQ+9J5LsSgZqcxL6oYWUgzGJwW+KN7AgZ
	 XAGTG3+prytVokIU04sHZvPQ2BvKLGzFq84tLunpNd5SVXkbY35Hov3B19zSmTYzaWSPT
	 mjKwSrKpH+/Ef3fC2Wsr1hRaNkwsIgqKD4PnhX1A6ulsJHTTmgH2uZyrO4MDhTGdDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKocCWHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9EF607040C;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKocCWHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A34C1F01808;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=aEyQWWNJmCC9g5Ti11md1GeC3eT2cCOnpQ5ZNxYBYpc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YKocCWHJe5kwowsg4ynV2mCXAgQ+wSsN0kJ/iP+RhlKOrZkMbqvheUDXwwenP/J5A
	 nGgNd59FZ/qovLzPJeViA88YOaaRcNA8sxegUJXMnJYlAVn2FCW4CWo7tc2q/q7x0j
	 1VVwjqYoaofYcu4l4tJqJvRnDuyfX4h54fnFqozgR8Uw4rYWnBePQyB/J2T5bEvuq4
	 +eCkO8J/Xq6aZ2sgClkHi/rj7QFQoMPP86r2ew16OcT1CCq9auBaN98o3vKOG34St1
	 IRAJgIDtZw6bd5lrpxBE5cjyvMCr4Gcnf9ml2n+tHjMtAQ7UI5PBMUichSLeYp9qUi
	 hAjkcWgEzgGyg==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Magnus Damm <magnus.damm@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] media: rcar_drif: unregister device before freeing ctrl
 handler
Message-ID: <20261214-holistic-imperious-collie-dee317@quoll>
References: <20261212093110.2754421-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093110.2754421-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:10 +0800, Hao Jiang wrote:
> rcar_drif_notify_unbind() frees the SDR control handler before
> unregistering the video device.  v4l2_ctrl_handler_free() destroys the
> handler mutex and frees the v4l2_ctrl_ref objects, but /dev/swradioN is
> still registered until the later rcar_drif_sdr_unregister() call, so a
> concurrent open() can still obtain a registered device whose
> vdev->ctrl_handler points at freed state.  A following VIDIOC_G_CTRL or
> VIDIOC_G_EXT_CTRLS then takes the destroyed mutex in v4l2_ctrl_find()
> and dereferences a freed ref->ctrl in prepare_ext_ctrls().  The window
> is only a few instructions in an unbind, which is why it is not normally
> seen.
> 
> This showed up while testing rcar_drif unbind with KASAN and the window
> widened; the resulting slab-use-after-free in prepare_ext_ctrls() is
> included below.
> 
> Move rcar_drif_sdr_unregister() before v4l2_ctrl_handler_free() in
> rcar_drif_notify_unbind() so the video device is removed from the system
> before the handler internals are destroyed.  v4l2_open() checks
> video_is_registered() under videodev_lock, so an open() racing with the
> unbind now fails with -ENODEV/ENOENT instead of obtaining the handler.
> The change is a two-line reorder in the unbind path only and does not
> touch locking or any other caller.  It only closes the open() entry into
> the window: an ioctl that is already in flight on an open file
> descriptor is not synchronized with the handler teardown, which is a
> separate fops lifetime problem this reorder does not address.
> 
> Fixes: 7625ee981af1 ("[media] media: platform: rcar_drif: Add DRIF support")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_MUTEXES=y,
> CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_KPROBES=y, CONFIG_DEBUG_SHIRQ=y) with a
> synthetic device tree that instantiates two bonded renesas,rcar-gen3-drif
> channels and a fake async subdevice.  The unmodified module reports the
> KASAN slab-use-after-free in 3/3 runs once the window is widened; with
> this change the same in-window open() fails with ENOENT and no
> KASAN/DEBUG_LOCKS report appears in 2/2 runs.
> A reproducer is available privately on request.
> 
> [   14.002441] BUG: KASAN: slab-use-after-free in prepare_ext_ctrls+0x1e5/0x780
> [   14.002450] Read of size 8 at addr ffff88800b70a498 by task reproducer/97
> [   14.002469] Call Trace:
> [   14.002510]  prepare_ext_ctrls+0x1e5/0x780
> [   14.002516]  v4l2_g_ext_ctrls_common+0xf7/0x790
> [   14.002548]  __video_do_ioctl+0x312/0x650
> [   14.002572]  video_usercopy+0x39d/0x9f0
> [   14.002591]  v4l2_ioctl+0xd1/0xf0
> [   14.002595]  __x64_sys_ioctl+0xc1/0x110
> [   14.002641] Allocated by task 87:
> [   14.002658]  handler_new_ref+0xbe/0x4d0
> [   14.002660]  v4l2_ctrl_add_handler+0x100/0x140
> [   14.002663]  rcar_drif_notify_complete+0xa2/0x320 [rcar_drif]
> [   14.002675]  rcar_drif_probe+0x766/0x8b0 [rcar_drif]
> [   14.002758]  v4l2_ctrl_handler_free+0xae/0x3d0
> [   14.002761]  rcar_drif_notify_unbind+0x5d/0xc0 [rcar_drif]
> [   14.002766]  v4l2_async_unbind_subdev_one+0x19e/0x1d0
> [   14.002774]  v4l2_async_nf_unregister+0x42/0xd0
> [   14.002778]  rcar_drif_remove+0x53/0x70 [rcar_drif]
> [   14.002820] The buggy address is located 24 bytes inside of
> [   14.002820]  freed 64-byte region [ffff88800b70a480, ffff88800b70a4c0)
> 
>  drivers/media/platform/renesas/rcar_drif.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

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




