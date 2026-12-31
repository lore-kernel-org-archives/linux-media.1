Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709224;
	b=OIX/3/WCUTszc3rxOwMPhHyifdSzfFQujfK3MwwZH2h9uunHBFTh8d4Jjn3I1o8dTeVM
	 O8bds35NuETJ0fKDc4IbVkKXw6yHP5s+aH3fB68Yugi42iJtAACI3PTF3QK5RQesO6fdt
	 Hih2N8AreNTI7cRMb0FuM17Bw+JHqOTOz2A0pt5yT6m/IQSno+KwDNWap1G39zEjjv2BY
	 zDaCKbNes1MXSh87LaQmaYXtbKNb9JznF/ztC07AxKS/qAMQEEh2QC4Snca3H5hrgkKU0
	 xz9LY+aX2DCJN/Ntg7awtQ1FmH2COqqO3P3ma6dvZNd4935Nn8Ez4MZBJUZYqNKyLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Ac0dVNJvlsPKD9pvGjW7IhBtiAGkCYbygiOjTysbrk=;
	b=rIo4f1FmdhRCxvK0qUYOgpg+0uEqhP/8mLrp0Tfk3rqdBCWpXRYOadT/Ng4U/oAibcRc
	 Ji8VOLV08vqaUkmnbcjV8swLfJEZ16FRg6F6FSB2In8XTbhcrPx7ipWQF7WMy4dwRFLfE
	 EffL7kblO9dUWBr4bt5+bgwKrFBaWPK/LveVtP0k7K4gash1TRE5sLEEmAZ68tXwg2KH5
	 x2fFkQYrx5LcXrFl4Lz9kh6RWMYiM1JDKpFjfA0AgN3GOCnHJVcIe+quVuhmOwjtBfyI5
	 aHOofqjdCG29e0U4iM0L8QwfZ8W/d10+OsNemv2+H0IUpIDhpBM5SmWzwLvT7YMFkZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BecYEz/v";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF6B606A683
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF6B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BecYEz/v
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso2666905a12.3
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 01:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709223; x=1799314023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Ac0dVNJvlsPKD9pvGjW7IhBtiAGkCYbygiOjTysbrk=;
        b=BecYEz/vSklKC8lQOerUSQUwHhkK2eyufXqljGdHj2DFGfd8O2RatxrTqSlEanketZ
         9egBk84Z02PfyFB5JF/aj+1ApoOUEdODGj33lwTzQcYikwg9pO0UOLuAZG7ZZPfpi6Ht
         ZdGmnjAzgsWW1UP+uSkITen3Y3tquDEwxRChd0v6UJregeMZMglGd7dEW+zLqKyIVxNK
         JNcMI0W6o756vJpE+pxuZq7krNbNHvI04zjLe7SGzcmeB7hz6zRIMHfxHVvqkJHmYGBI
         B6Paj1DTWZ6zNKzlS0Jf03BbPcHOJRWQ06h63767HChE3+LKyvruTDhWWwCTwwfin37P
         eSjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709223; x=1799314023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ac0dVNJvlsPKD9pvGjW7IhBtiAGkCYbygiOjTysbrk=;
        b=AUI0NY6+WyohmYPvl3Iu0kOHxjgVsEOJIVqAhsI5tUaDwXX5sTnNwPys9wsVUZlz+h
         BXNNLwMU293iyEgf/A8Xm5ub9POcIAWewZxwMC54FnwvuI/i8OPAuOf4fP2x7hHDKDUd
         xpsRpy4U07WKtKaopZlygmZJdxFYk9JY4wkZNMyvLdkwLGDlPys5QPaYrkxQMiGxDPrH
         VOecfI3K3CW9/TcZp83a0MwfEVDEmtQkJqsyyYi1eQap9AbdeRnYFQ3RKWbGckjUIE6A
         z14+98KguLW3UFKb7nKzBMoMhRo4oIwjW0bMBONxvGK0iZIXF1iFvGn1Wr4bFrM43mv/
         6rcg==
X-Forwarded-Encrypted: i=1; AL+hErGDOvY21eMaWPOHjBbkHRe1Elw/edOsOCbZ0kpCKFjiAP673KJkZneFTcTFZPx4zgI0py7u6XtLF+rfzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwIszVLWa96Pi9+9VicNouSP0OIS5tpw/7s4qauV26nv6d+3F/
	OX+7HQkYP1RTx1bqmHbzA/gMDp9W0Et9Zr1azeyrRhufT+y8CD4yl8Vh
X-Gm-Gg: AZFdTZd6JFNs0X/Iiy4E2M3P7+GkiMSOSmvO/F55KWIJEphV+eX1sgQo2Jz6QpqWEiB
	E475PzqETCs0RjLZofcSp0rjxtM8SAy85ZCHv4rm8F4kkaxaClO9QSRzK2PonJzQ1UqbuFRfI1Z
	dPeaYgys1gCV1UWc6X0vTwn4Mr5SIzz4AsD433bpFpqHtshVIq9vgO4slCXHwsBItoz41nxCVGR
	Ft0KTO/dEwwdMlD/IVPGuvUej3OoSZTfwFFObLtPk0G+BsJw4TZUk66FruqvwmiakUCYxIk1AAb
	3W3Bo/dk+bKIOhNBM99IfRdunvgecEF+Yc3YaXxwKKiII6a2AVxF4dUbBUi6OOtxH0xHZwIralA
	HBX50baNZXWBBeqovkfk7MX0bldIKuFtF+KEMSDUbVYIfpiUawgQy76RFwhM8wu5deYmJucdwV5
	NunZzOvqimcrfZPjJfMOT0TgP2sEMXu6hT5DsTd31z98SHOk2c/YFtCK51HnzDtsYjUT/6fhLxK
	W9/223IHGpyEQU0/8L4P09Ik1Sgz3MSiFmpqvgbiahU1+qQ/dF63QIAVGlisLPLitapFdStAcWJ
	M6IrCzF9NfJaIvBJZTBL+RiAUPQ9kqmPY2irW4a9Bd/Q8ryBc2Z52dDUKlMyJNTn7FYFL2bSXxI
	S
X-Received: by 2002:a17:90b:3803:b0:3bc:e1de:f548 with SMTP id 98e67ed59e1d1-3bce1def966mr4770468a91.34.1798709222934;
        Thu, 31 Dec 2026 01:27:02 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm64782507a91.0.2026.12.31.01.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:27:02 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org
Subject: [PATCH] media: s5p-mfc: Unregister the video devices before clearing ctx->dev
Date: Thu, 31 Dec 2026 17:26:59 +0800
Message-Id: <20261231092659.856308-1-ginger.jzllee@gmail.com>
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

s5p_mfc_remove() clears ctx->dev of every open file while the video
devices are still registered. Everything that runs until they are
unregistered finds a NULL pointer:

  CPU0 s5p_mfc_remove()             CPU1 s5p_mfc_poll()
  mutex_lock(&dev->mfc_mutex)
  ctx->dev = NULL
  mutex_unlock(&dev->mfc_mutex)
                                    dev = ctx->dev
                                    mutex_lock(&dev->mfc_mutex)
                                    -> NULL pointer dereference
  video_unregister_device(..)

The ioctls and the interrupt handler use ctx->dev in the same way.

In s5p_mfc_remove(), unregister the devices before clearing the ctx->dev
pointers. Also disable the interrupt before the pointers are cleared.
Let s5p_mfc_poll() directly use video_drvdata() to get the device pointer.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection. The patch is
assisted by Claude-Opus-5.6.

Fixes: d695c12c57fe ("[media] media: s5p-mfc fix invalid memory access from s5p_mfc_release()")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -1027,7 +1027,7 @@ static __poll_t s5p_mfc_poll(struct file *file,
 				 struct poll_table_struct *wait)
 {
 	struct s5p_mfc_ctx *ctx = file_to_ctx(file);
-	struct s5p_mfc_dev *dev = ctx->dev;
+	struct s5p_mfc_dev *dev = video_drvdata(file);
 	struct vb2_queue *src_q, *dst_q;
 	struct vb2_buffer *src_vb = NULL, *dst_vb = NULL;
 	__poll_t rc = 0;
@@ -1458,12 +1458,19 @@ static void s5p_mfc_remove(struct platform_device *pdev)
 
 	v4l2_info(&dev->v4l2_dev, "Removing %s\n", pdev->name);
 
+	timer_shutdown_sync(&dev->watchdog_timer);
+	cancel_work_sync(&dev->watchdog_work);
+
+	video_unregister_device(dev->vfd_enc);
+	video_unregister_device(dev->vfd_dec);
+
 	/*
 	 * Clear ctx dev pointer to avoid races between s5p_mfc_remove()
 	 * and s5p_mfc_release() and s5p_mfc_release() accessing ctx->dev
 	 * after s5p_mfc_remove() is run during unbind.
 	 */
 	mutex_lock(&dev->mfc_mutex);
+	disable_irq(dev->irq);
 	for (i = 0; i < MFC_NUM_CONTEXTS; i++) {
 		ctx = dev->ctx[i];
 		if (!ctx)
@@ -1473,11 +1480,6 @@ static void s5p_mfc_remove(struct platform_device *pdev)
 	}
 	mutex_unlock(&dev->mfc_mutex);
 
-	timer_shutdown_sync(&dev->watchdog_timer);
-	cancel_work_sync(&dev->watchdog_work);
-
-	video_unregister_device(dev->vfd_enc);
-	video_unregister_device(dev->vfd_dec);
 	v4l2_device_unregister(&dev->v4l2_dev);
 	s5p_mfc_unconfigure_dma_memory(dev);
 
--
2.46.0
