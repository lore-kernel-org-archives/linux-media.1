Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299396;
	b=Matuhce+BdjIv7RHaw8mbPFZzkDM9/c2EZFsTUHSEVb5L3Oi0THfBzWMZH7TGCREpXkr
	 jj2SIsBNY5jhjOWuKJglSPNXwuxIjWiWNbVlvNLJPG3wal8eXnIvo+T4NY0IwJFxAqIM8
	 jBdwGnQYKd8SHrfFb+NbHqmbFcJSD04nuvf3u07quXfi5mMhnAn0aCeuoqlnuMch7NaUA
	 24q1L6uWtkfc9faG2+0vjSgoGl07Syq29R/bXDw9Fmoe5IoHLGmsv2GozOT3OGX/1klcE
	 M0J7Ggsxx1nrW+TSkSgqj8ey/wMjaFKh68E3Zw1RkMyiM0Wb8GPmkfJ/JXajd7PyyCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299396;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=l23KQzF3miTIocEYwHXX42DGE8cHq9QcWe4s+26yU5M=;
	b=nqJuYydH2Rq1T4i+lWA9AGo4kz7BcnwcVXG9R5XkSHIYyprnRI28J3P+8QkW3Q7pvrAW
	 RiDcKyTxMFic35JDXgbCi8XgbnadLIcf8blGoaVAHtilLbsqyXJvWtldk4MjTlqbiKGKp
	 Z0NTJGAMFkd/zR60aATqH+RmEFwB6Q22I1zLth56psBjJHMpAQlXUvRLavSGgmQqbCCYX
	 hbzw/AlxeVgKo2rtjjYB9uQNLr7DNiQjuCqpF15Yk1JOyZ2dDcZrwPBKEBM/b7q0iQazz
	 qLAath8LKG6AC4pI/mAiDL51Eg/Q4jbvW4cqd+N2jCALMHIucSwpDaSh6pGgaP6+Pjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dbtgHYiB;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C476606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 12:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C476606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dbtgHYiB
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe4223;
	Thu, 3 Dec 2026 20:03:10 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: isely@pobox.com,
	mchehab@kernel.org
Cc: tj@kernel.org,
	hverkuil@kernel.org,
	bhaktipriya96@gmail.com,
	linux-media@vger.kernel.org
Subject: [PATCH] media: pvrusb2: Fix potential work requeue during destruction
Date: Thu,  3 Dec 2026 20:03:09 +0800
Message-ID: <20261203120309.2319873-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23bc97d4803a1kunma8ad0c195cfc30
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaShpMVhoeSB1CGkIdSkhOHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dbtgHYiBG5oeYLEwskkYNtu+PDwcSWcAavql1KXcBVNyrxZyf5qGhPU91HNw29u83y2/YwYlZDIg5aowdaDf3zEsVRwB4SInYjCrAKgr4BtgWVzddmbaKricFWApUps6QweAQt15ZUZwbJtiEYVQqf00OxZUphspvAdz9J94nhs=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=l23KQzF3miTIocEYwHXX42DGE8cHq9QcWe4s+26yU5M=;
	h=date:mime-version:subject:message-id:from;

The state timers and device disconnection can queue workpoll after
pvr2_hdw_destroy() flushes it. That work can then access the hardware
context after it is freed.

Disable workpoll synchronously before shutting down the timers and
disconnecting the device, so these paths cannot queue it again.

Fixes: 29a3006e5209 ("[media] pvrusb2: Remove deprecated create_singlethread_workqueue")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/media/usb/pvrusb2/pvrusb2-hdw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-hdw.c b/drivers/media/usb/pvrusb2/pvrusb2-hdw.c
index c749ef7e490a..371e40d62aec 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-hdw.c
+++ b/drivers/media/usb/pvrusb2/pvrusb2-hdw.c
@@ -2665,7 +2665,7 @@ void pvr2_hdw_destroy(struct pvr2_hdw *hdw)
 {
 	if (!hdw) return;
 	pvr2_trace(PVR2_TRACE_INIT,"pvr2_hdw_destroy: hdw=%p",hdw);
-	flush_work(&hdw->workpoll);
+	disable_work_sync(&hdw->workpoll);
 	timer_shutdown_sync(&hdw->quiescent_timer);
 	timer_shutdown_sync(&hdw->decoder_stabilization_timer);
 	timer_shutdown_sync(&hdw->encoder_run_timer);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

