Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006692;
	b=zkzTA2rhi+sXk7qMCySPoTO6UFYHs0AJCBcsN/GNB+G0Xnv0h88FjBDUfNJMTGibT1v6
	 EdtfLjV5vlMLjlCMb12AwHNMkg6LOHnQ/f/0l0qP39H8T40fwpHeXL6drV8CBEXeDmxYV
	 0iX+q8qSHkRt8pFc0We4+CohkYcTyfjHY/7cnx//dZQxrfwQ77IP+by4S/ZhkNAxAqfNV
	 xeDMMvww1e0kUu12kePjrdPbepGT9nQvLF+JZ85APnl3PuGBC/QK1lAiUHVVswtjc4jRF
	 NNzEEfJtlTOd/Zjvcq8J+5NBO4umFmhuHcbQLVQgC48dIAY32SiVQLokFCZ1Y1kvy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=1QhH+wFOQSxmhZYyBOkUalQu6+nRGMZW7KD+XTK7Bpc=;
	b=VHHOgrIb7gLb3Scqs03Wh1rVOgiqLrlvtzYl4ludqPJnqmTz5cfCkFtEwhKgT6Dz6lG0
	 5LPFiZN1uABhg5KY1AOmRB+jTs3lLlYP0/nFrNLz7NAluIkVtDVGpMXJs64Zd8UCrUs6r
	 wbrXEXReSbJpNbus4KzdOYq0mGkVy8wf6tKFsLtDp49QbWCo8LF0j85Jnk0y7qtq4Y6Ck
	 jb8dXyKCDHYBuxysaAN2pgF0VJk0q0q8VxD7EcSxem84CQkuK343DZw8PVAnz9KywEuQY
	 zjxJmpKHjZv9aQGXs0qkiLzGZUso+DtK/3tmBSa+H28dTVK9txG0cNeLhKRcKBjbluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BxrezWpQ;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD8F606A336
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 06:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD8F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BxrezWpQ
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so1766954b6e.1
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798006691; x=1798611491; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1QhH+wFOQSxmhZYyBOkUalQu6+nRGMZW7KD+XTK7Bpc=;
        b=BxrezWpQXq/EjAcTzTGf85EcqIJT8RZsENFQoGE2JY+6AWub4++jvp0/RGGW0RP1K1
         Vux8WdBJnR3qaX08wUEdfBWV854jDMJrcvvbMyggR/elZyOEVxZH501iJlnX73ytGGLv
         ceiLWspqNFa1MHcsJ0LsDkgXgwlcHRnHCxZxa0fUFPp7fViZnakrg4Tw0mYOLsaI9CKa
         OUgO4YlDXtU5qMeqbLBYJaNuUobyypoEZfp6z5hTWP0/9W2pUwpUi5OLPKgyfWeOv+vA
         y/GTIOyPt9/VFIsRMmawLhF83cZVBo1HiS7APJgixkzc5SaJiJ/o3qFlQ1B+/HppgmXT
         G80Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006691; x=1798611491;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QhH+wFOQSxmhZYyBOkUalQu6+nRGMZW7KD+XTK7Bpc=;
        b=sseGpTPtGBFPpuHd7eMFGVqBAJcf4HHZTFcxcZDmeoKpQIGJipBSaLxEXOZRndQ4qK
         OHGW8ocDY/KPm+PNktWNnsCQehSHw8n+BY4RxcL5zvCOie7xElAuENkx5PvRXY3JkT9n
         ZRZxqQRj09WBjF+dfdgMNEHxYFOhI1+RzgsAGM6dTuTZSYlwAJFQUSwDlie6p6ykPEoG
         amRhEKKdTmQNnRwENjzD/ghXue40lEKrmNwPLK778xzu8LLhjeW7Vm0pb+Jv6QiyJf0r
         0ny34TeUVY4w3l7Lh9WMMJ+wns3omhe2B/nEWXzZPqnzPQh4nxE2i7/qxnFL+wVRUXtU
         98og==
X-Gm-Message-State: AB4q+uGuiRUQSNOtRj9BpEOXuZH73YT5JZcMJC4FG4xqwo/lQzFfDRt+
	aTqPDk0fidZvHDkblHaoHJRuuXebjgUxgRIZrCGayJLS4AF73AuuSP39kkVRa7+UkbhJSsoYjY8
	5RImkbUeY6m3ttSWzIzEe+ym/qNh0vRsp5GRl3ORuB0WXwM2LlODW+erRDW/gQxxEhZr59trXPH
	y6bKS+I353MpYX8FRw5Rr5Mf4HrLRKRx0QjHjQ8Ei/npqFLXg1DrbWfRSLsFj41SOImgW5wX3YF
	h0=
X-Received: from iofz21-n1.prod.google.com ([2002:a05:6602:8515:10b0:9ea:3f2b:7a16])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:15a4:b0:53b:30cf:ba6e with SMTP id 5614622812f47-5899a59e7demr3934291b6e.1.1798006690457;
 Tue, 22 Dec 2026 22:18:10 -0800 (PST)
Date: Wed, 23 Dec 2026 06:18:08 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223061808.224460-1-zhenwenliang@google.com>
Subject: [PATCH] media: hackrf: fix NULL deref on close after disconnect
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"

hackrf_disconnect() clears dev->udev, but streaming continues until the
file that started it is closed. Closing it then runs
hackrf_stop_streaming(), whose hackrf_ctrl_msg() dereferences the NULL
dev->udev.

Unregister both video devices with vb2_video_unregister_device() before
clearing dev->udev, so that streaming is stopped while dev->udev is
still valid, as commit 2f378dc45e68 ("media: airspy: use
vb2_video_unregister_device() on disconnect to fix NULL deref") did for
airspy.

Reproduced on next-20261210 with a HackRF One emulated by raw_gadget on
dummy_hcd: streaming on the RX node, unplugging, then closing the file
oopsed (7 of 7); with this patch it does not (9 of 9).

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 969ec1f6bd92 ("[media] hackrf: HackRF SDR driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/media/usb/hackrf/hackrf.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/media/usb/hackrf/hackrf.c b/drivers/media/usb/hackrf/hackrf.c
index 70fd95f3e97d..71a8856fc10a 100644
--- a/drivers/media/usb/hackrf/hackrf.c
+++ b/drivers/media/usb/hackrf/hackrf.c
@@ -706,15 +706,20 @@ static void hackrf_disconnect(struct usb_interface *intf)
 
 	dev_dbg(dev->dev, "\n");
 
-	mutex_lock(&dev->vb_queue_lock);
+	/*
+	 * vb2_video_unregister_device() stops streaming through
+	 * hackrf_stop_streaming(), which sends a control message and frees
+	 * the URBs, so it must run while dev->udev is still valid. It takes
+	 * vb_queue_lock and stop_streaming() takes v4l2_lock, so neither may
+	 * be held here.
+	 */
+	v4l2_device_disconnect(&dev->v4l2_dev);
+	vb2_video_unregister_device(&dev->tx_vdev);
+	vb2_video_unregister_device(&dev->rx_vdev);
+
 	mutex_lock(&dev->v4l2_lock);
-	/* No need to keep the urbs around after disconnection */
 	dev->udev = NULL;
-	v4l2_device_disconnect(&dev->v4l2_dev);
-	video_unregister_device(&dev->tx_vdev);
-	video_unregister_device(&dev->rx_vdev);
 	mutex_unlock(&dev->v4l2_lock);
-	mutex_unlock(&dev->vb_queue_lock);
 
 	v4l2_device_put(&dev->v4l2_dev);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

