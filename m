Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853024;
	b=tl2JqyNa/SiZmvWi0DDw3eFUUGbgDo4PaAI45kfsVSRpo4ptrUCDvGLaD0uSKXQDsLIx
	 wgJLlQLfhEkF7cVWbnm4sUM6BkP9x4tyKiKuFNYrwmrMFkT1odG6v08Xfit16mCRcwhox
	 mIT6VnIhZPZQRKk3+wlLYJF9pUuzwXucrb8/jYfUVLjT779kStkQKwAIxLPeowj0prOP/
	 doPRYK0Mt+y/RhPyqy2L4YyKqiWHxYmzCpYXaU3DlJ/jyt1aVO5EdF1GpOOm9105EVRGD
	 RJmA0QZVAS+Ci46V2IHSfJcoS/rht8cKH5gl3ZkChGNwMoUhalD0xoHNQRkhBQpYpTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853024;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2qPodMeMmIfMZJU01LrbKq+ydlqRa0u8b1oTKOrWPgY=;
	b=DNccSG4XNA5SxF/OXfkiUoAQOPhTMAeo2jOHrRv3sv8SoKl9sW4iRvlznZhfDoWeYr24
	 hFOxcJWypaHp5AKB1f9UTzw7fs42YmwbAxRwOYPyBUWT8TNgN13wQjy2w6Eens3whDyLU
	 w5RDpuUv8Bg4gc7u+/5JaLlfAxduPmXB2tQOc7aB9YFOZAkUObUEGVW9mzaA3aKkh/Bze
	 m/QAqkGNnda/yTBFO7ll7l2BUIIBM+dx9kjUu4wLx9j1Ksqt82Syuj4GIhcJLcFIegVcX
	 8CDH4xnnjRwj0lJj8YUOWwpxt/InWrElBhpFbbMbFN9JuocWXlOhFo3IcXSLwkFO6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TIpcvZW2;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA96606A31A;
	Wed,  9 Dec 2026 21:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TIpcvZW2
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7059927cb;
	Thu, 10 Dec 2026 05:50:21 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: [PATCH] media: cobalt: Flush queued work before unmapping bar1
Date: Thu, 10 Dec 2026 05:50:04 +0800
Message-ID: <20261209215010.1108724-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25cc9392b03a1kunm4bf59db15f98f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSEwZVkkfHxpJSkNMHkwfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TIpcvZW2aBgjzpeMTdmbYTziclBfF+pKvbxKdYsLa4VxAjQqQTtn8GPa0iuDHhTEwBBIfAFltPSxp9LxYK+qsr0dvWkt3VWLrr8mdoK8UsUIrtOB5Wv9RAnZMnsHTp5WoyCh+KcaB4HcOQ1OaAW1kQxqa4FwxENWyCevwlvtbEs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=2qPodMeMmIfMZJU01LrbKq+ydlqRa0u8b1oTKOrWPgY=;
	h=date:mime-version:subject:message-id:from;

In cobalt_remove() and in the err_pci unwind of cobalt_probe()
(drivers/media/pci/cobalt/cobalt-driver.c), cobalt_free_msi() calls
free_irq() on the IRQF_SHARED handler cobalt_irq_handler. With
CONFIG_DEBUG_SHIRQ=y, free_irq() invokes the handler once; the handler
queues cobalt->irq_work_queue with queue_work()
(drivers/media/pci/cobalt/cobalt-irq.c:173). The unwind then runs
cobalt_pci_iounmap(), which unmaps cobalt->bar1 and clears it
(cobalt-driver.c:285-286), and destroys the workqueue only afterwards
(cobalt-driver.c:746 and :781), so destroy_workqueue() flushes the
already-queued work after bar1 is gone.

When the flushed cobalt_irq_work_handler runs after the unmap, it reads
COBALT_SYS_STAT_MASK through cobalt_read_bar1()
(drivers/media/pci/cobalt/cobalt-irq.c:213), which is an ioread32() on
the stale mapping, and the read faults. This is reached by unbinding the
device, which runs cobalt_remove(), or by a probe failure reaching
err_pci. The oops observed:

  BUG: unable to handle page fault for address: ffffc90000900508
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  Workqueue: cobalt-0 cobalt_irq_work_handler [cobalt]
  RIP: 0010:ioread32+0x32/0x70
  Call Trace:
   <TASK>
   process_one_work+0x5a7/0xcf0
   ? __pfx_cobalt_irq_work_handler+0x10/0x10 [cobalt]
   worker_thread+0x30f/0x5b0
   kthread+0x1dc/0x220
   </TASK>
  CR2: ffffc90000900508

Drain the work before bar1 is invalidated: in cobalt_remove(),
destroy_workqueue() now immediately follows cobalt_free_msi(), before
cobalt_s_bit_sysctrl() and cobalt_pci_iounmap(); in the err_pci path,
flush_workqueue() is added after cobalt_free_msi() and before
cobalt_pci_iounmap(), leaving the existing destroy_workqueue() at err_wq
for the earlier failure branches. The work queued by the free_irq()
spurious call is then completed while bar1 is still mapped. There is no
functional change on the success path.

Fixes: 85756a069c55 ("[media] cobalt: add new driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa), forensic kernel config with
KASAN, lockdep and CONFIG_DEBUG_SHIRQ, run in QEMU. The cobalt driver
does not correspond to a QEMU device, so probe and removal were driven
against a stand-in PCI device (q35 machine, pcie-root-port, e1000e
bound to cobalt via driver_override, module built out-of-tree from the
unmodified sources with cobalt(ignore_err=1)), together with an
environment stub module: it fakes register read values (kretprobes on
ioread8/ioread32 for the stand-in BAR range) and widens the teardown
window (when the second pci_iounmap return unmaps bar1 it requeues the
work and busy-waits, so the teardown thread stays inside the
iounmap-to-destroy_workqueue window; the stub only supplies the
environment and does not modify the driver). With the unpatched module
the oops below appeared in 3 out of 3 runs; the excerpt is from one of
them. With the patched module built from the same sources, the same
test runs to completion with no oops or warning and shuts down
normally; probe and removal behave as before. The patched module
builds against the same tree, and scripts/checkpatch.pl --strict
reports 0 errors and 0 warnings.

A reproducer is available privately on request.

[    3.718335] BUG: unable to handle page fault for address: ffffc90000900508
	...
[    3.719742] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
	...
[    3.721024] Workqueue: cobalt-0 cobalt_irq_work_handler [cobalt]
[    3.721313] RIP: 0010:ioread32+0x32/0x70
	...
[    3.725378] Call Trace:
[    3.725501]  <TASK>
	...
[    3.725812]  process_one_work+0x5a7/0xcf0
	...
[    3.726650]  ? __pfx_cobalt_irq_work_handler+0x10/0x10 [cobalt]
[    3.726935]  worker_thread+0x30f/0x5b0
	...
[    3.727324]  kthread+0x1dc/0x220
	...
[    3.728795]  </TASK>
	...
[    3.729462] CR2: ffffc90000900508
---
 drivers/media/pci/cobalt/cobalt-driver.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/cobalt/cobalt-driver.c b/drivers/media/pci/cobalt/cobalt-driver.c
index ca96cbe4f194..a0c835598746 100644
--- a/drivers/media/pci/cobalt/cobalt-driver.c
+++ b/drivers/media/pci/cobalt/cobalt-driver.c
@@ -739,6 +739,7 @@ err_i2c:
 	cobalt_s_bit_sysctrl(cobalt, COBALT_SYS_CTRL_HSMA_TX_ENABLE_BIT, 0);
 err_pci:
 	cobalt_free_msi(cobalt, pci_dev);
+	flush_workqueue(cobalt->irq_work_queues);
 	cobalt_pci_iounmap(cobalt, pci_dev);
 	pci_release_regions(cobalt->pci_dev);
 	pci_disable_device(cobalt->pci_dev);
@@ -774,11 +775,11 @@ static void cobalt_remove(struct pci_dev *pci_dev)
 	}
 	cobalt_i2c_exit(cobalt);
 	cobalt_free_msi(cobalt, pci_dev);
+	destroy_workqueue(cobalt->irq_work_queues);
 	cobalt_s_bit_sysctrl(cobalt, COBALT_SYS_CTRL_HSMA_TX_ENABLE_BIT, 0);
 	cobalt_pci_iounmap(cobalt, pci_dev);
 	pci_release_regions(cobalt->pci_dev);
 	pci_disable_device(cobalt->pci_dev);
-	destroy_workqueue(cobalt->irq_work_queues);
 
 	cobalt_info("removed cobalt card\n");
 
-- 
2.43.0

