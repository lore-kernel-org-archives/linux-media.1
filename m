Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742731;
	b=aacMH1fX0gqEflHN6cFHKhDfbdMd4ba3N028NJue/ALVnU6SM98xzGjCnL8QNgbJqpzV
	 7zAkkb2G7IeYIPydK3PdrzqaIvy99Fwsf3FH6qcXf25c1yGch/4HC+a2jxfivj+0SfcC4
	 WJGwtKuB5JBAcoGg1L/4BWvJ54YtqDHrV6LdaA7QLaolStrLhUrCHBshKP0viUfAClZ7S
	 WrY/TR2Z6/6fV1ULXkOvrVB4HSDZFdyXRw+kGXS/LOzjnOon12yszmM6HvwhohkTja+Uh
	 PPntDvK42dsuHKpEK8hqAqajWF8EccDTIzTgwoHfgw1aeJDaJki74LmzY/Sj5CEYa6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+I+IwXvi20vQCoOZLQvDJttwdi8bcT4AwIpytHBrJww=;
	b=ZsRZa34oHUMjllPxXbEVu3IobS2DY03O62bYy8W3c0w9InAe7CPoaqt9kNBPXFGsM7Cv
	 +xSjIaXhHFXhMvFbq/asG/slv1QpYBXH8giI9KU3SqIGZmILIbHA4CbcXQrg32vqyiD3J
	 p3ppFAVrCtkgaWmSm/egZ1HyO1chT5wIgfqpVNPwfnv3p6N14ARL6FxJhQNSwyIvjxdPI
	 /5xlZiQC986BWvyH29QFPEZm/8T5ea++1ivPyoHPL7+V1MlS4ZbfRh8K2EHLFtdSdhHJx
	 WhkdIHT5bQsLaMrjS9QfT603Hs6f9o8R4JoawgotgyvL9fzhcQ9kw34MqvAc/6rWX5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dS4AIu93;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8FF606A68C;
	Tue,  8 Dec 2026 15:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8FF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dS4AIu93
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+I
	+IwXvi20vQCoOZLQvDJttwdi8bcT4AwIpytHBrJww=; b=dS4AIu93xsPil3cceQ
	4iwTmPs0fU1GMq4gNLHNvjSB1ypsfllaxiueS4yG+BSt8339WP3obgecTL6eASlF
	i0VZCNYim17USm1lsUr0IBP4g49n73BXOfXZ9o8pR+ICoRHOfJHgUO6ecm7R9O0+
	Ot6TZeCnHtYOZ+02T3imjAp34=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD33xE1HhhroN3oMQ--.55798S2;
	Tue, 08 Dec 2026 23:11:49 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: saa7134-go7007: defer freeing hpi_context until v4l2_dev release
Date: Tue,  8 Dec 2026 23:11:48 +0800
Message-ID: <20261208151148.2158506-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD33xE1HhhroN3oMQ--.55798S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1kWryrZryrXFW5XFyDtrb_yoW5Zw1fpa
	18Ga4Sy3y5JF4UGa1xGa1jkw13Krn3X3y3uayxZaySkFyrJ34DWr40v345KF98G34xJF40
	yr45ArnrAF4jkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j4g4fUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RV1xWsYHjU9BAAA3p

saa7134_go7007_fini() frees saa->top, saa->bottom, and saa before calling
vb2_video_unregister_device(&go->vdev).  While streaming is active or a
video device fd remains open, stream_stop() and
saa7134_go7007_irq_ts_done() dereference the freed go->hpi_context and DMA
pages.

Unregister the video device, clear dev->empress_dev with WRITE_ONCE(), and
synchronize the PCI IRQ before dropping the v4l2_dev reference; read
dev->empress_dev once via READ_ONCE() in the IRQ handler and move freeing
saa and its DMA pages into go7007_hpi_ops.release, matching go7007-usb.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 452015de2e2a ("[media] saa7134: add saa7134-go7007")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/pci/saa7134/saa7134-go7007.c | 31 ++++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/media/pci/saa7134/saa7134-go7007.c b/drivers/media/pci/saa7134/saa7134-go7007.c
index 1f4d77179..ea6e46324 100644
--- a/drivers/media/pci/saa7134/saa7134-go7007.c
+++ b/drivers/media/pci/saa7134/saa7134-go7007.c
@@ -219,8 +219,14 @@ static int saa7134_go7007_read_interrupt(struct go7007 *go)
 static void saa7134_go7007_irq_ts_done(struct saa7134_dev *dev,
 						unsigned long status)
 {
-	struct go7007 *go = video_get_drvdata(dev->empress_dev);
-	struct saa7134_go7007 *saa = go->hpi_context;
+	struct video_device *vdev = READ_ONCE(dev->empress_dev);
+	struct go7007 *go;
+	struct saa7134_go7007 *saa;
+
+	if (!vdev)
+		return;
+	go = video_get_drvdata(vdev);
+	saa = go->hpi_context;
 
 	if (!vb2_is_streaming(&go->vidq))
 		return;
@@ -365,6 +371,17 @@ static int saa7134_go7007_send_firmware(struct go7007 *go, u8 *data, int len)
 	return 0;
 }
 
+static void saa7134_go7007_release(struct go7007 *go)
+{
+	struct saa7134_go7007 *saa = go->hpi_context;
+
+	if (!saa)
+		return;
+	free_page((unsigned long)saa->top);
+	free_page((unsigned long)saa->bottom);
+	kfree(saa);
+}
+
 static const struct go7007_hpi_ops saa7134_go7007_hpi_ops = {
 	.interface_reset	= saa7134_go7007_interface_reset,
 	.write_interrupt	= saa7134_go7007_write_interrupt,
@@ -372,6 +389,7 @@ static const struct go7007_hpi_ops saa7134_go7007_hpi_ops = {
 	.stream_start		= saa7134_go7007_stream_start,
 	.stream_stop		= saa7134_go7007_stream_stop,
 	.send_firmware		= saa7134_go7007_send_firmware,
+	.release		= saa7134_go7007_release,
 };
 MODULE_FIRMWARE("go7007/go7007tv.bin");
 
@@ -484,14 +502,11 @@ static int saa7134_go7007_fini(struct saa7134_dev *dev)
 
 	saa = go->hpi_context;
 	go->status = STATUS_SHUTDOWN;
-	free_page((unsigned long)saa->top);
-	free_page((unsigned long)saa->bottom);
-	v4l2_device_unregister_subdev(&saa->sd);
-	kfree(saa);
 	vb2_video_unregister_device(&go->vdev);
-
+	WRITE_ONCE(dev->empress_dev, NULL);
+	synchronize_irq(dev->pci->irq);
+	v4l2_device_unregister_subdev(&saa->sd);
 	v4l2_device_put(&go->v4l2_dev);
-	dev->empress_dev = NULL;
 
 	return 0;
 }

base-commit: 601effc89f04e2fda7b5713f0d0b598a1f6abd03
-- 
2.43.0

