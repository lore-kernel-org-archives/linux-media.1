Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806670;
	b=E4+DckdJFWuyy5NyL4Pz+OgcZtQyNpzNCh6ccb1lHbmQKe77b3J5/nMzeDigoOGyq81s
	 4sH8lWyUoVu7I1VjpPnUF1OP6nOceZfhytJ93MneY9OvQ4H6t/zqx51PGhAeXS3ws6XU4
	 DkEEEObozKWlYcfDw1we8mqru2nAF3lweiu/qnpySJb53fp+a7hrAW48JLagSp6RNkY7j
	 eu3XooaLLLU9TiG2XBQFeP9MJ99yu1Rd3deFtp40+LsiGIpS4okjsOwmlt/LjjeF7sU/w
	 pVn/n4319mYbP9M26z+KBU5V6EJyz4oqtG5pht4637vmjFmEo7YhbAYngNAYuD8Bkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806670;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=dmlLkt+HVhfZ0XASyASh6gn+vDJnrEqz3airwlRy/DQ=;
	b=fob6ofR4bgmx1to4Co+vpIJ2SoiWSiQxVdPTtkA9msSSFqjvZksYYq8BNzbUccHuSL2s
	 bxnekN2UonQS4lllbtsq0JksoEW5PJ3IgsmLJu+g6KVZxYD5OSqoN4AOmrvSQfAOPTvG3
	 +IM/Hfq1zuzzBuIcjT2f94BRRY8NXnXehnSw+AzNHcY1ny5vQaqGNr5MuYJQeZTtfWcT9
	 K6WvDQEPyES/YzZorHpufMm9dZ767hconRHZcK7axisLPBuvH80LIlbvvQwWmT94u7fqJ
	 wLoR6P5tNxnCRbO0Fh8MX6HYwKvQArLaoYeobloqf/ZptMXLBAJs1cH/ABOkrm4DG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=F0sfv0fM;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72470606A31D;
	Wed,  9 Dec 2026 08:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=F0sfv0fM
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7049c8bbe;
	Wed, 9 Dec 2026 16:57:43 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] media: solo6x10: release the IRQ before freeing the device
Message-Id: <63A8036E-3A46-40D4-9F51-2BF5BD82D9C1@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 16:57:33 +0800
Cc: linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>,
 Ricardo Ribalda <ribalda@chromium.org>
To: Bluecherry Maintainers <maintainers@bluecherrydvr.com>,
 Ismael Luceno <ismael@iodev.co.uk>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a05de5f03a1kunm7eb586a53b49f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTx1OVhlKHhpPQ0kaQk1JGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=F0sfv0fMjOSVUcoTkzWovG8ZD6fphhbRwEg2E74nqwrKfke09aD9kaRJQFcTVFZwOoj6A3GRrkPCiZnzQVWGDU4+TmKPfwIscuBSEYDY7B4uai9ynEd0wGu0JXZgDrBkLrmMkSS2wjcMosdHtyz7n5imYLUOkep04s35yHBuLHo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=dmlLkt+HVhfZ0XASyASh6gn+vDJnrEqz3airwlRy/DQ=;
	h=date:mime-version:subject:message-id:from;

solo_pci_remove() and the probe error path both call free_solo_dev(),
which kfrees solo_dev, but the interrupt requested with =
devm_request_irq()
is only released afterwards by devres_release_all().  The handler runs
during that window: an interrupt can still be delivered, and when
CONFIG_DEBUG_SHIRQ is enabled __free_irq() also calls the handler =
itself.
solo_isr() reads solo_dev->reg_base as its very first action, after the
structure has been freed.  The probe error path has the same ordering
problem, since every failure after devm_request_irq() jumps to
fail_probe and frees the device.

KASAN reports a use-after-free read in solo_isr() when the driver is
unbound, or when the probe fails after the interrupt has been requested.
An excerpt of the report is included below the --- line.  It was
reproduced on 7.4-rc6 with CONFIG_KASAN=3Dy and CONFIG_DEBUG_SHIRQ=3Dy.

Mask the card interrupts, release the IRQ with devm_free_irq() before
free_solo_dev() in remove, and route every probe failure after
devm_request_irq() to a new fail_irq label that does the same.  The
devres entry is dropped by devm_free_irq(), so the later
devres_release_all() no longer sees it and the IRQ is not freed twice.

Fixes: cfe22d41ee6a ("media: solo6x10: Use devm functions")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=3Dy, CONFIG_DEBUG_SHIRQ=3Dy) =
with the
solo6x10 module built out-of-tree from the 7.4-rc6 source and a stand-in
PCI device that makes probe fail after the interrupt has been requested.
Letting the probe fail gives the report below in 3 of 3 boots of the
unmodified driver; with this patch applied, the same failure produces no
warning or KASAN report (1 boot).

A reproducer is available privately on request.

[    8.837600] solo6x10 0000:00:05.0: Error detecting SDRAM size
[   11.182796] solo6x10 0000:00:05.0: probe with driver solo6x10 failed =
with error -5
[   11.182895] =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[   11.182897] BUG: KASAN: use-after-free in solo_isr+0x80/0x2d0 =
[solo6x10]
[   11.182905] Read of size 8 at addr ffff88800c37c018 by task =
init.sh/76
[   11.182908]=20
[   11.182911] CPU: 1 UID: 0 PID: 76 Comm: init.sh Not tainted 7.4.0-rc6 =
#2 PREEMPT(lazy)=20
[   11.182914] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   11.182916] Call Trace:
[   11.182918]  <TASK>
[   11.182919]  dump_stack_lvl+0x68/0xa0
[   11.182931]  print_report+0xcb/0x5f0
[   11.182936]  ? __virt_addr_valid+0x19b/0x300
[   11.182941]  ? solo_isr+0x80/0x2d0 [solo6x10]
[   11.182948]  kasan_report+0x96/0xd0
[   11.182952]  ? solo_isr+0x80/0x2d0 [solo6x10]
[   11.182961]  solo_isr+0x80/0x2d0 [solo6x10]
[   11.182970]  ? __pfx_solo_isr+0x10/0x10 [solo6x10]
[   11.182978]  ? mark_held_locks+0x49/0x80
[   11.182983]  free_irq+0x350/0x4c0
[   11.182989]  release_nodes+0x5a/0x90
[   11.182994]  devres_release_all+0xec/0x140
[   11.182998]  ? __pfx_devres_release_all+0x10/0x10
[   11.183003]  ? __device_links_no_driver+0x11b/0x150
[   11.183007]  device_unbind_cleanup+0x4d/0x120
[   11.183011]  really_probe+0x247/0x3d0
[   11.183015]  __driver_probe_device+0xf0/0x1f0
[   11.183019]  device_driver_attach+0x75/0x100
[   11.183023]  bind_store+0x96/0xf0
[   11.183027]  ? __pfx_sysfs_kf_write+0x10/0x10
[   11.183032]  kernfs_fop_write_iter+0x1f3/0x2b0
[   11.183036]  ? __pfx_kernfs_fop_write_iter+0x10/0x10
[   11.183039]  vfs_write+0x5fd/0x7d0
[   11.183044]  ? __pfx_vfs_write+0x10/0x10
[   11.183051]  ? lock_is_held_type+0x9e/0x120
[   11.183056]  ksys_write+0xc9/0x160
---
 drivers/media/pci/solo6x10/solo6x10-core.c | 25 +++++++++++++---------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/media/pci/solo6x10/solo6x10-core.c =
b/drivers/media/pci/solo6x10/solo6x10-core.c
index 282c2c87151f..5976c5feccbd 100644
--- a/drivers/media/pci/solo6x10/solo6x10-core.c
+++ b/drivers/media/pci/solo6x10/solo6x10-core.c
@@ -553,7 +553,7 @@ static int solo_pci_probe(struct pci_dev *pdev, =
const struct pci_device_id *id)
=20
 	ret =3D solo_i2c_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	/* Setup the DMA engine */
 	solo_reg_write(solo_dev, SOLO_DMA_CTRL,
@@ -579,45 +579,48 @@ static int solo_pci_probe(struct pci_dev *pdev, =
const struct pci_device_id *id)
=20
 	ret =3D solo_p2m_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_disp_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_gpio_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_tw28_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_v4l2_init(solo_dev, video_nr);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_enc_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_enc_v4l2_init(solo_dev, video_nr);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_g723_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	ret =3D solo_sysfs_init(solo_dev);
 	if (ret)
-		goto fail_probe;
+		goto fail_irq;
=20
 	/* Now that init is over, set this lower */
 	solo_dev->p2m_jiffies =3D msecs_to_jiffies(20);
=20
 	return 0;
=20
+fail_irq:
+	solo_irq_off(solo_dev, ~0);
+	devm_free_irq(&pdev->dev, pdev->irq, solo_dev);
 fail_probe:
 	free_solo_dev(solo_dev);
 	return ret;
@@ -628,6 +631,8 @@ static void solo_pci_remove(struct pci_dev *pdev)
 	struct v4l2_device *v4l2_dev =3D pci_get_drvdata(pdev);
 	struct solo_dev *solo_dev =3D container_of(v4l2_dev, struct =
solo_dev, v4l2_dev);
=20
+	solo_irq_off(solo_dev, ~0);
+	devm_free_irq(&pdev->dev, pdev->irq, solo_dev);
 	free_solo_dev(solo_dev);
 }
=20
--=20
2.43.0

