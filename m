Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979952;
	b=0B164MuScVnecGgGLHBo+Bk7mv68htbkd2kKuuhh5TIgAKutu7Bitf8sMN5e1cvLLwM9
	 2OBt+gi2Hpc1gOnPdrwfrYOcuwve4SLMhBFYJNdkLOA+3/DPObIOTT1q4I2u3lxvO3T1l
	 sVU7nYXIbmiXagVO+hKz2f5stJCeG4ndLjaOjWcHIhGr4QQFHIPgemW0bZaiiLFmf4kkG
	 dzv6QhO1M7UY4igaVXUon97Pf0JSoTArh7PqA9w+XjJLaRB7xpa/5WvmfmuTSByY02PJi
	 6cGxvVWpTi5ISYNxfiw+VUIhhmSPlG5Xz68Qk0goKeU0X2ScZHyrbWuKQ4SJOcntj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979952;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=QHKk8v0P6yk7Q3XwXa7qAVabxTNqcPqmzGramwC+gVk=;
	b=wg1XVgo/Z7ieh7k+bWSFk5F1hCUxEWbruB7Ar1NnLQgA00im6ItCGoqEJT/dTRubfq1z
	 pHdmQJRms/Kw+XGLmnFFBnz8UwI96NMYcC0edof1ln7usiLq8VaufHMcVVGFeGQ7hGrCS
	 rTW+1ezOXRnIld2PcZOZazUAo/19fHXRVAyeme8au8bS2qvM49FnQ8LFRYE7dKI83vo0K
	 uCmPONVTFVCvvav0o7xGuUA1uwXgG0onPMLazJ/lfDGhMPmNRjLYwy3OpKt+akDCvq4LI
	 nIKZgue75ORrzCq3ufH+svKD40Wbb238JQvIK8pOD/7ElpmXvYBNACNH6yjd39Lprwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MQDSd0Ny;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF469606A680;
	Fri, 11 Dec 2026 09:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF469606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MQDSd0Ny
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7095b35ef;
	Fri, 11 Dec 2026 17:05:44 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Xavier Roumegue <xavier.roumegue@oss.nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: dw100: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 17:05:42 +0800
Message-Id: <20261211090542.2071225-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26459ec9a03a1kunmaf3f59bcceae2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ05CVkhNQhgaHUpOHk1IT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=MQDSd0NyqZUWHfe0Zc8RVH/sbEOwAiREieIJVlrdqMYoxOhjl2Djch0Vf069bnTDLJbEfaQMQeVRvMRtcENINqH61zh4hanYk8C/Z2CjOmMu9QtGlzwv2zcXj2nedf1For/Dj/lo7vkkn4xKb+aQ7qYmr6/1so+3iMZil2ZZMs4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=QHKk8v0P6yk7Q3XwXa7qAVabxTNqcPqmzGramwC+gVk=;
	h=date:mime-version:subject:message-id:from;

dw100_remove() frees dw_dev->m2m_dev with v4l2_m2m_release(), but the
threaded interrupt handler registered in dw100_probe() with
devm_request_threaded_irq() is still installed at that point: its devres
entry is only released by devres_release_all(), after remove() returns.
An interrupt in that window wakes dw100_irq_thread_fn(), which calls
dw100_job_finish() and then v4l2_m2m_get_curr_priv(); the latter takes
m2m_dev->job_spinlock in the freed object.  KASAN reports a
slab-use-after-free in _raw_spin_lock_irqsave().

On 7.4-rc6, unbinding the driver while the interrupt line is active
produces the report below.  The freed object is the 1024-byte m2m_dev
allocated by v4l2_m2m_init() in dw100_probe(), and the free stack ends
in dw100_remove(), so the access is the one described above.  The window
is short in normal operation, which is why this has not been seen
without a widened remove() in the test environment.

Free the interrupt before the objects it uses are destroyed: call
devm_free_irq() after video_unregister_device(), before mutex_destroy()
and v4l2_m2m_release().  devm_free_irq() unlinks the devres entry and
free_irq() does not return until the hard and threaded handlers have
finished, so no interrupt path can reach m2m_dev afterwards, and the
later devres_release_all() does not free the IRQ a second time.

Fixes: cb6d000fcaa6 ("media: dw100: Add i.MX8MP dw100 dewarper driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with
the unmodified dw100 module and a stub platform device that supplies
MMIO and a threaded interrupt.  In the test environment only, the
remove() window was widened with a kretprobe; the driver source and the
module under test were not changed.  Unbinding the driver reproduces the
report in 4 of 4 boots without this patch.  With the patch applied, the
same unbind produces no KASAN report in 2 of 2 boots, and the driver
still binds and registers /dev/video0.

A reproducer is available privately on request.

[    9.920148] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.920168] Read of size 1 at addr ffff88800bdcf230 by task irq/26-dw100/83
[    9.920225] Call Trace:
[    9.920374]  lock_acquire+0x106/0x2f0
[    9.920396]  _raw_spin_lock_irqsave+0x3b/0x60
[    9.920456]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    9.920502]  dw100_irq_thread_fn+0x36/0xb0 [dw100]
[    9.920545]  irq_thread_fn+0x40/0xb0
[    9.920795] Allocated by task 82:
[    9.920848]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    9.920889]  dw100_probe+0x2ae/0x540 [dw100]
[    9.921100] Freed by task 74:
[    9.921151]  kfree+0x31f/0x500
[    9.921163]  dw100_remove+0xa8/0xc0 [dw100]
[    9.921267]  which belongs to the cache kmalloc-1k of size 1024
[    9.921277]  freed 1024-byte region [ffff88800bdcf000, ffff88800bdcf400)

 drivers/media/platform/nxp/dw100/dw100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/dw100/dw100.c b/drivers/media/platform/nxp/dw100/dw100.c
--- a/drivers/media/platform/nxp/dw100/dw100.c
+++ b/drivers/media/platform/nxp/dw100/dw100.c
@@ -1678,6 +1678,7 @@
 	media_device_cleanup(&dw_dev->mdev);
 
 	video_unregister_device(&dw_dev->vfd);
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dw_dev);
 	mutex_destroy(dw_dev->vfd.lock);
 	v4l2_m2m_release(dw_dev->m2m_dev);
 	v4l2_device_unregister(&dw_dev->v4l2_dev);

-- 
2.34.1
