Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067864;
	b=idattl2uvQGvZZiRT0Mf6fBkU26xHQWglqcpQWyWlZTMgqZxxL761F8tW2Y7FTCYh7HD
	 6SjEnF0sOaVA92X0XLpk/nOfZr2NNiDvxHUjYPf5Y++4CLWDHuIDIzIRFazzz+50b4s4n
	 NMJkmhkPnkZBc7ZVAkexFR/qCUTu16zF6vJ4P8RFJbvO3QgogpUik9H2Gsb0CXQ/nTg2y
	 nJvA6tDwLL7vV0IQCQlcGfJs1Pp/WLsCiAuel9U1fnivN5ZB4m0g8Ji343bKdVE2O7Cax
	 3i1MV5GHWQq8lrDFAByu7qBSYIxm36xAp5Snkqmph9c3Tdf2YBxgCiZuW3fAWwfL66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067864;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=FQWsg1MNVnzD1f+Qa+hoTlZ54VswZzv8n4xYGh069zg=;
	b=hu8sKhfkktBnf1czvuo3tDAiy4/af/DUi5odi0j9Ydb/fEcK6s8txhZsBEVbydhE1WGI
	 q+x2q40frhIlDMabjZc3V/8/tz8WIcwXQGSK9uFvDPD2kNKWW/BHSnOfEGLf9q7d+Fz88
	 Lc7xMuTfLMrMwAksUSixNy1xMZ1xqT+raqlVnCrIRz9CKD3tQmC08WU22iiH5WQxOZx6t
	 UB5zXtRnvp44dC9+VZsmE9tB2MrBXMU9f49tbFv+iQf525q6/QaoKuX9XaEtF6HqZR2Hw
	 TCxX6W7yVR9w1uCnh/AaMTuC8+EoCo2TR5VL7NX4w0wQ288YGdgWVAUCO4TxHqoAn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LDwXTTNq;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08503606A32F;
	Sat, 12 Dec 2026 09:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08503606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LDwXTTNq
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad97997;
	Sat, 12 Dec 2026 17:30:59 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: m2m-deinterlace: unregister device before m2m_dev release
Date: Sat, 12 Dec 2026 17:30:58 +0800
Message-Id: <20261212093058.2754278-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2699765d403a1kunm3cffcebc1112e5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGBpNVktNSxlNGR4YQ01JHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=LDwXTTNqF7L9HNnL+7VN3bK9FtKnGtesCQMGvjuKJqeTq56EnulN6nu2nR6i1Cno2d7JENt9ouTXJz6tLPUfDG5masoYF9/6zMV6K8F/f0dVffRH0PmLa6VvnYQU3SK5gOXC9qdpiRDbrAgdhY6qcsvBAuz/Ctnn0u09y/HP5Ho=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=FQWsg1MNVnzD1f+Qa+hoTlZ54VswZzv8n4xYGh069zg=;
	h=date:mime-version:subject:message-id:from;

v4l2_m2m_release() frees the struct v4l2_m2m_dev that v4l2_m2m_init()
allocated in deinterlace_probe(), but deinterlace_remove() calls it before
video_unregister_device().  Until video_unregister_device() returns, the
video device is still registered and v4l2_open() still accepts opens, so a
userspace open() that lands in this window reaches deinterlace_open(),
which stores the already freed m2m_dev pointer in the new context.  The
following close() calls deinterlace_release(), v4l2_m2m_ctx_release() and
then v4l2_m2m_cancel_job(), which takes &m2m_dev->job_spinlock on the freed
object.

A KASAN report from a debug kernel is included below.  The object is the
kmalloc-1k allocation from v4l2_m2m_init(), freed by deinterlace_remove(),
and read again from the release path.

Unregister the video device before releasing the m2m device, so that the
window no longer exposes an openable device.  Swapping the two calls is
safe: at this point pcdev->vfd, pcdev->v4l2_dev and pcdev->dma_chan are
still valid, video_unregister_device() does not touch m2m_dev, and
v4l2_m2m_release() is still called by deinterlace_remove().  This change
only closes the open-in-window path; it does not extend the lifetime of
m2m_dev past removal for descriptors that were already open, which are
released after deinterlace_remove() returns and are outside the scope of
this patch.

Fixes: 8f0755c06b90 ("[media] media: Add mem2mem deinterlacing driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SPINLOCK=y,
CONFIG_KPROBES=y).  Without the patch, opening and closing the still
registered video device inside the remove window produces the KASAN report
below 3/3 times; with the patch, the same open fails and no report appears
2/2 times.  A reproducer is available privately on request.

[   11.736923] m2m-deinterlace m2m-deinterlace: Removing mem2mem-deinterlace
[   11.759353] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.759364] Read of size 1 at addr ffff88800c03da30 by task sh/73
[   11.759502]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
[   11.759577]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
[   11.759596]  deinterlace_release+0x56/0xc0 [m2m_deinterlace]
[   11.759605]  v4l2_release+0x12b/0x1a0
[   11.759612]  __fput+0x1f1/0x4b0
[   11.759643]  __x64_sys_close+0x50/0x90
[   11.759728]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.759745]  deinterlace_probe+0x394/0x440 [m2m_deinterlace]
[   11.759856]  deinterlace_remove+0x43/0x70 [m2m_deinterlace]
[   11.759900]  which belongs to the cache kmalloc-1k of size 1024
[   11.759904] The buggy address is located 560 bytes inside of
[   11.759904]  freed 1024-byte region [ffff88800c03d800, ffff88800c03dc00)

 drivers/media/platform/m2m-deinterlace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/media/platform/m2m-deinterlace.c b/drivers/media/platform/m2m-deinterlace.c
--- a/drivers/media/platform/m2m-deinterlace.c
+++ b/drivers/media/platform/m2m-deinterlace.c
@@ -979,8 +979,8 @@
 	struct deinterlace_dev *pcdev = platform_get_drvdata(pdev);
 
 	v4l2_info(&pcdev->v4l2_dev, "Removing " MEM2MEM_TEST_MODULE_NAME);
+	video_unregister_device(&pcdev->vfd);
 	v4l2_m2m_release(pcdev->m2m_dev);
-	video_unregister_device(&pcdev->vfd);
 	v4l2_device_unregister(&pcdev->v4l2_dev);
 	dma_release_channel(pcdev->dma_chan);
 }
-- 
2.43.0
