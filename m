Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067877;
	b=Yweaidx/lFRxfyvD2pL5YagowsdMFHFeMEUSoK5H82zFdD/xZRk67UnWl90liinCG+ny
	 YpcpWnZl0AG/ARVjln9+JFwLsqdi/6QfDTPNpdbyIm10ESiffibogu5n6I0bZQESb3wxK
	 W8scx44n5PcX9DMO5CwkRT0k08rf3OA1sbL+ha3SNC7AER/i4PxZ5lLV3DIMWifHj8UgE
	 +teZv/uMFFepgYwQXAKHM9iRmv+7W58bUgNAafhZd05AnXVOGblodq13+jT9QazdXHguX
	 lP1XYCz+plAVsM4PXVTZR4BPUCJzPL2EFfR43Q+o9J4na9TFZpWSl+yFEPrUKpZswzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067877;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=INo50EelKAB1KA0Hmqf+2BLlhPst5HVaNUGvJjh69Qc=;
	b=UuY8UNSWO6H9ysSQS6hlJmZ/Nfj9uW2bvPD2qvFy5kIL5MzwJmSJqv3/xqbaGKKEhNyV
	 EWBHKrkecug5gW9EablB2ZwfJX3eTHmKBHFFKpQE6G0czRbwHZzybSO7rbcyVksc09yJM
	 McEiHIKABZt5E/yJuFprmZM//+NY5L41QBaHhsMu4k+Ypd7hLoTJRGwG68f5dWEvOWOjJ
	 0EMYxevSSjEmHWNHlThFHFSudgkMJ0iwZEx11f2kHwctwteRcGt2YsSZpLRJUlzvP/xIs
	 sQmGl1tp6iILtCEBbPCqssdyYo5t3bUUW/jTCK5LMk5CUAz1r0nPe+5mPge+G5GYnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Q0/xBwCN";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF82606A32C;
	Sat, 12 Dec 2026 09:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF82606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Q0/xBwCN
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad99323;
	Sat, 12 Dec 2026 17:31:11 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rcar_drif: unregister device before freeing ctrl handler
Date: Sat, 12 Dec 2026 17:31:10 +0800
Message-Id: <20261212093110.2754421-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2699795a303a1kunmf15af6d7111305
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaH0NNVhhPSExJHRlPGEJISlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Q0/xBwCNw3BeBuVqMXsSkmJTZhOBPFRv8KJcXR0B2DvX3fueo3kQ4m6oeW0nbZvyMdBr/Awj0E2jI9nHxjSJI7wbsPODrHcGZsisi3aOapSbMT+ih1Mqtl4Ft6FriZwZnm3ttf0hcbMsTRzuCz3hTs52yaqE26REVkVc11OdZKk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=INo50EelKAB1KA0Hmqf+2BLlhPst5HVaNUGvJjh69Qc=;
	h=date:mime-version:subject:message-id:from;

rcar_drif_notify_unbind() frees the SDR control handler before
unregistering the video device.  v4l2_ctrl_handler_free() destroys the
handler mutex and frees the v4l2_ctrl_ref objects, but /dev/swradioN is
still registered until the later rcar_drif_sdr_unregister() call, so a
concurrent open() can still obtain a registered device whose
vdev->ctrl_handler points at freed state.  A following VIDIOC_G_CTRL or
VIDIOC_G_EXT_CTRLS then takes the destroyed mutex in v4l2_ctrl_find()
and dereferences a freed ref->ctrl in prepare_ext_ctrls().  The window
is only a few instructions in an unbind, which is why it is not normally
seen.

This showed up while testing rcar_drif unbind with KASAN and the window
widened; the resulting slab-use-after-free in prepare_ext_ctrls() is
included below.

Move rcar_drif_sdr_unregister() before v4l2_ctrl_handler_free() in
rcar_drif_notify_unbind() so the video device is removed from the system
before the handler internals are destroyed.  v4l2_open() checks
video_is_registered() under videodev_lock, so an open() racing with the
unbind now fails with -ENODEV/ENOENT instead of obtaining the handler.
The change is a two-line reorder in the unbind path only and does not
touch locking or any other caller.  It only closes the open() entry into
the window: an ioctl that is already in flight on an open file
descriptor is not synchronized with the handler teardown, which is a
separate fops lifetime problem this reorder does not address.

Fixes: 7625ee981af1 ("[media] media: platform: rcar_drif: Add DRIF support")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_MUTEXES=y,
CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_KPROBES=y, CONFIG_DEBUG_SHIRQ=y) with a
synthetic device tree that instantiates two bonded renesas,rcar-gen3-drif
channels and a fake async subdevice.  The unmodified module reports the
KASAN slab-use-after-free in 3/3 runs once the window is widened; with
this change the same in-window open() fails with ENOENT and no
KASAN/DEBUG_LOCKS report appears in 2/2 runs.
A reproducer is available privately on request.

[   14.002441] BUG: KASAN: slab-use-after-free in prepare_ext_ctrls+0x1e5/0x780
[   14.002450] Read of size 8 at addr ffff88800b70a498 by task reproducer/97
[   14.002469] Call Trace:
[   14.002510]  prepare_ext_ctrls+0x1e5/0x780
[   14.002516]  v4l2_g_ext_ctrls_common+0xf7/0x790
[   14.002548]  __video_do_ioctl+0x312/0x650
[   14.002572]  video_usercopy+0x39d/0x9f0
[   14.002591]  v4l2_ioctl+0xd1/0xf0
[   14.002595]  __x64_sys_ioctl+0xc1/0x110
[   14.002641] Allocated by task 87:
[   14.002658]  handler_new_ref+0xbe/0x4d0
[   14.002660]  v4l2_ctrl_add_handler+0x100/0x140
[   14.002663]  rcar_drif_notify_complete+0xa2/0x320 [rcar_drif]
[   14.002675]  rcar_drif_probe+0x766/0x8b0 [rcar_drif]
[   14.002758]  v4l2_ctrl_handler_free+0xae/0x3d0
[   14.002761]  rcar_drif_notify_unbind+0x5d/0xc0 [rcar_drif]
[   14.002766]  v4l2_async_unbind_subdev_one+0x19e/0x1d0
[   14.002774]  v4l2_async_nf_unregister+0x42/0xd0
[   14.002778]  rcar_drif_remove+0x53/0x70 [rcar_drif]
[   14.002820] The buggy address is located 24 bytes inside of
[   14.002820]  freed 64-byte region [ffff88800b70a480, ffff88800b70a4c0)

 drivers/media/platform/renesas/rcar_drif.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
diff --git a/drivers/media/platform/renesas/rcar_drif.c b/drivers/media/platform/renesas/rcar_drif.c
--- a/drivers/media/platform/renesas/rcar_drif.c
+++ b/drivers/media/platform/renesas/rcar_drif.c
@@ -1120,12 +1120,12 @@
 		return;
 	}
 
+	rcar_drif_sdr_unregister(sdr);
+
 	/* Free ctrl handler if initialized */
 	v4l2_ctrl_handler_free(&sdr->ctrl_hdl);
 	sdr->v4l2_dev.ctrl_handler = NULL;
 	sdr->ep.subdev = NULL;
-
-	rcar_drif_sdr_unregister(sdr);
 	rdrif_dbg(sdr, "unbind asd %s\n", subdev->name);
 }
 
-- 
2.43.0
