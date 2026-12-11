Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979529;
	b=VkZX8HX42ZTsryfuSzbZZILMqq9LrvDU5Qz2pXsMA5p/V1lo2yTj9Cy7eibF35UXy+N+
	 yd7VKEUYZjKWWsWazHQ/oBosbesCu5AhszKErYJIo1K5g7B5Hib8BgmFbwnzxKORmSUhA
	 mrRDFCaxkloyw7jN7YuLYeux3WsXpwzCXc3YEDXm8Xe+S88k2kPeRS+zjbQz4SOL2xA1Q
	 owdjY69Pq9J/wWxheShC7d+BsdG0O7K5lVZNttRdoU58H68P49QSBK1KI8JxDuc0iwGA+
	 gE5M94Z34sXJcFIuzpxtl5BiRoEPSsXVej3m1BrVOs8VcGqhkPA3Xn5TBfIWk/Syh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979529;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2OzDzaUdlpG4LOl8c+hvZkhij/gsyVdkLoYVqJTJAko=;
	b=Rc3onZ7OZCq3OAgysHRf/VS3OxjlxTJwyYpuAIb9BEG3C74QnV0s9etUhh4Itw965TaL
	 jqIXiztyr9sDoIBM2FKDI0iJW3tVVyInZ295oH+I33NjmfHFygxy6grTjUUu3pITzr4Zs
	 RJh/Q/Z1VTjXfvBpj8Y/Gtp7Sthfoq35QtST8AvdszFz6mKqk1kYXbg/SLO2RLZ5QdtlD
	 CkldyLuAWXHHueI8RTr9x4Qy2Vog3itJC8QMOcDAryE5J5njAB7jq7LJ2VL1FYmpImD98
	 eCi1UCFYJacDCasdVOmh0OsGOsE08sosD2iAgGsDbueWsIW9Gpma0/gsfLHW03XcGCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HbSDzxtb;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354FF606A680;
	Fri, 11 Dec 2026 08:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354FF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HbSDzxtb
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70955c13a;
	Fri, 11 Dec 2026 16:58:41 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Bin Liu <bin.liu@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] media: mtk-jpeg: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 16:57:46 +0800
Message-Id: <20261211085746.2066076-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26453772d03a1kunm7b281484ce2e4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHxoaVh9LTU9LGkhKGk8fGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HbSDzxtbUT/9+h+fxhKCTu8fq4Hw9nT1J/rC3tF4ybIeGhJ4YCtqzPeuRtEZBQEz2cC6V4x5SxVbn/M2nRzWKZVRdk8dsra5IoF8qoRnFP+fQjA8Hp+qNQ0hsGCHJuEDdjgmz4mnU50d7EF6yXay09BiSRSDRGQeuHKmq/zBcYs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=2OzDzaUdlpG4LOl8c+hvZkhij/gsyVdkLoYVqJTJAko=;
	h=date:mime-version:subject:message-id:from;

mtk_jpeg_remove() releases the m2m device with v4l2_m2m_release(), which
frees jpeg->m2m_dev, before the interrupt handler registered by
mtk_jpeg_single_core_init() is torn down.  That handler is registered with
devm_request_irq() and stays active until devres_release_all() runs after
mtk_jpeg_remove() returns.  An interrupt arriving in that window enters
mtk_jpeg_enc_irq() -> mtk_jpeg_enc_done() ->
v4l2_m2m_get_curr_priv(jpeg->m2m_dev), which takes job_spinlock inside the
already freed m2m device, causing a slab-use-after-free.

A KASAN report in v4l2_m2m_get_curr_priv() is included below.  The window
is short, so the fault needs an interrupt delivered between the two calls;
it was triggered on Linux 7.4-rc6 with CONFIG_KASAN and CONFIG_DEBUG_SHIRQ
enabled.

Free the IRQ with devm_free_irq() before v4l2_m2m_release().  free_irq()
removes the action and synchronizes with any handler in flight while
m2m_dev is still allocated, and it consumes the devres entry so that
devres_release_all() will not release the IRQ a second time.  Only free
the IRQ when it was registered on this device: the single-core init path
is the only place that requests it, so guard the call with
!jpeg->variant->multi_core, exactly mirroring the registration site.  The
multi-core (mt8195) variants register their interrupts on the component
devices and their core platform device has no interrupt resource at all.

Fixes: b2f0d2724ba4 ("[media] vcodec: mediatek: Add Mediatek JPEG Decoder Driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_LOCKDEP=y) with a fake MediaTek JPEG platform device.  Without the
patch the sequence below triggers the report; with the patch applied the
same injection produces no KASAN report and the device unbinds cleanly.
A reproducer is available privately on request.

[   11.437965] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.437985] Read of size 1 at addr ffff88800c14e230 by task mtk_jpeg_env_ki/82
[   11.438044] Call Trace:
[   11.438051]  <IRQ>
[   11.438345]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.438413]  mtk_jpeg_enc_irq+0x96/0x200 [mtk_jpeg]
[   11.438477]  __handle_irq_event_percpu+0x110/0x430
[   11.439060] Allocated by task 84:
[   11.439114]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.439156]  mtk_jpeg_probe+0x2bc/0x790 [mtk_jpeg]
[   11.439365] Freed by task 96:
[   11.439416]  kfree+0x31f/0x500
[   11.439427]  mtk_jpeg_remove+0x5d/0x70 [mtk_jpeg]
[   11.439449]  device_release_driver_internal+0x21b/0x2e0
[   11.439462]  unbind_store+0xac/0xb0

 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
index e01dd4d80..b6138eac6 100644
--- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
+++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
@@ -1405,6 +1405,8 @@ static void mtk_jpeg_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 	video_unregister_device(jpeg->vdev);
+	if (!jpeg->variant->multi_core)
+		devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpeg);
 	v4l2_m2m_release(jpeg->m2m_dev);
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 }
-- 
2.43.0
