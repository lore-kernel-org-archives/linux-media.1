Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034840;
	b=mUjX/sxnAuRoL9QatmRJ0K59HqCnLwtJ74TCag+WO26/1hKD0PFDTHIFKMyQ3GxIZnWo
	 QktcUoYVjwdoj4pd6Wf4B7OU8lArxgeaKRziQPn2tUbQQPsgdvYYFFe1GPaQywXKbME7d
	 n1utcw7egWQT08VlsYsiLqp3Cu8hGcb0+f2en/AlPBKO3hJIMbSpL6id5sRt+qA4YDRxg
	 lZnTFaQHRo2uGPS+Wrhsa7794fqt3WDawjcTfDeiHmVe6EGREclI17qPrOqDfn9+OKhoE
	 qmdhvs/HkvPgwKcEpdmYoXDSelKezV1Enj9cim7rmmEZvM+Ro3SByZ5yDNIWnVRHbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034840;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pNO1Sx8wn2Dyjh4pzYxXrXbIstnr5IwbRMy9c77Ai/I=;
	b=JWu4zCWIjjlurhSfzxcjCqwWZPwWNEe8j6kd9jGZlAWX4TNtSHbiaX3DMroN1YBzT500
	 /IpWvHbRlafLEXpsq/iFTTdvLc29u47z9mk7NJo1igTPgdle1YCFB9ymTnuTRwPBW+R8j
	 VodFcLx0t6iAqwAzN6O045jRDhCTUdhLAFSex6W1gCkIMUG1p6a4GvRNo0e48/vCH6CKd
	 XtLtukFGM3morxKO9KsafopkQW+RxTNtRFWemPDcCJw9U6MJL01YRHRbdGMPxDYt0hkQw
	 oITpic52iE+sLLLOV+XU/Sj+WQKqI5VxWAVdlrKyV6f52lUNt7WDrmZFViA3Z/EppaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fn+k7glP;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C53606A31C;
	Mon, 30 Nov 2026 10:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C53606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fn+k7glP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pN
	O1Sx8wn2Dyjh4pzYxXrXbIstnr5IwbRMy9c77Ai/I=; b=Fn+k7glPVZHmWI6d9m
	hCqp9ymBgCvwFIuOVeEDVPjTuteS3g59PHsOV6a5a4F7Q+CEakyEh/PaWhQidUEs
	94Fq4l+YmwMBXXxTOUGnDoeAyJyfo+U1eUVBrZTcTy965Bext7oKHZ8VQGEsju3Y
	68Sz3NGuYolNweOD45zgYV9fg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnDwQNUQ1rQPZNMA--.48411S2;
	Mon, 30 Nov 2026 18:33:49 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: tw68: guard empty active list and serialize stop_streaming
Date: Mon, 30 Nov 2026 18:33:49 +0800
Message-ID: <20261130103349.1383941-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnDwQNUQ1rQPZNMA--.48411S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryDGw43AFW8tw13Gw4xXrb_yoWrWF43pa
	93ta45C3yxXrZ8ua17Aw43Gr4Yvw1rWFWxurWfCwn3ZF4UtF48WFWYq347Ar18GrW2vrs8
	Wr45XrZ7Wr4UuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlZXrUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g51xWsNUQ6QKQAA3Q

tw68_irq_video_done() unconditionally calls list_entry(dev->active.next,
...) and vb2_buffer_done() on TW68_DMAPI interrupts without checking for
an empty list, while tw68_stop_streaming() drains dev->active without
masking video IRQs, calling synchronize_irq(), or holding dev->slock. A
racing interrupt during STREAMOFF/close therefore operates on a bogus
struct tw68_buf derived from &dev->active. tw68_resume() has the same
unconditional container_of() on dev->active.next when no buffer is queued.

Use list_first_entry_or_null() in tw68_irq_video_done() and tw68_resume(),
and mask video IRQs, synchronize_irq(), and lock dev->slock in
tw68_stop_streaming().

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(VB2 state warning and corrupted active list before the fix;
0 findings after).

Fixes: 5740f4e75f71 ("[media] tw68: add original tw68 code")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/pci/tw68/tw68-core.c  |  7 +++----
 drivers/media/pci/tw68/tw68-video.c | 26 +++++++++++++++++++-------
 2 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/media/pci/tw68/tw68-core.c b/drivers/media/pci/tw68/tw68-core.c
index 1263e26ec..bd4a88281 100644
--- a/drivers/media/pci/tw68/tw68-core.c
+++ b/drivers/media/pci/tw68/tw68-core.c
@@ -394,10 +394,9 @@ static int tw68_resume(struct device *dev_d)
 
 	/*resume unfinished buffer(s)*/
 	spin_lock_irqsave(&dev->slock, flags);
-	buf = container_of(dev->active.next, struct tw68_buf, list);
-
-	tw68_video_start_dma(dev, buf);
-
+	buf = list_first_entry_or_null(&dev->active, struct tw68_buf, list);
+	if (buf)
+		tw68_video_start_dma(dev, buf);
 	spin_unlock_irqrestore(&dev->slock, flags);
 
 	return 0;
diff --git a/drivers/media/pci/tw68/tw68-video.c b/drivers/media/pci/tw68/tw68-video.c
index 6232bac17..8e9ce000c 100644
--- a/drivers/media/pci/tw68/tw68-video.c
+++ b/drivers/media/pci/tw68/tw68-video.c
@@ -16,6 +16,7 @@
  *  Copyright (C) 2014 Hans Verkuil <hverkuil@kernel.org>
  */
 
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <media/v4l2-common.h>
 #include <media/v4l2-event.h>
@@ -505,16 +506,23 @@ static int tw68_start_streaming(struct vb2_queue *q, unsigned int count)
 static void tw68_stop_streaming(struct vb2_queue *q)
 {
 	struct tw68_dev *dev = vb2_get_drv_priv(q);
+	unsigned long flags;
 
 	/* Stop risc & fifo */
 	tw_clearl(TW68_DMAC, TW68_DMAP_EN | TW68_FIFO_EN);
+	dev->pci_irqmask &= ~dev->board_virqmask;
+	tw_clearl(TW68_INTMASK, dev->board_virqmask);
+	synchronize_irq(dev->pci->irq);
+
+	spin_lock_irqsave(&dev->slock, flags);
 	while (!list_empty(&dev->active)) {
 		struct tw68_buf *buf =
-			container_of(dev->active.next, struct tw68_buf, list);
+			list_first_entry(&dev->active, struct tw68_buf, list);
 
 		list_del(&buf->list);
 		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
 	}
+	spin_unlock_irqrestore(&dev->slock, flags);
 }
 
 static const struct vb2_ops tw68_video_qops = {
@@ -982,13 +990,17 @@ void tw68_irq_video_done(struct tw68_dev *dev, unsigned long status)
 		struct tw68_buf *buf;
 
 		spin_lock(&dev->slock);
-		buf = list_entry(dev->active.next, struct tw68_buf, list);
-		list_del(&buf->list);
+		buf = list_first_entry_or_null(&dev->active, struct tw68_buf,
+					       list);
+		if (buf)
+			list_del(&buf->list);
 		spin_unlock(&dev->slock);
-		buf->vb.vb2_buf.timestamp = ktime_get_ns();
-		buf->vb.field = dev->field;
-		buf->vb.sequence = dev->seqnr++;
-		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
+		if (buf) {
+			buf->vb.vb2_buf.timestamp = ktime_get_ns();
+			buf->vb.field = dev->field;
+			buf->vb.sequence = dev->seqnr++;
+			vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
+		}
 		status &= ~(TW68_DMAPI);
 		if (0 == status)
 			return;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

