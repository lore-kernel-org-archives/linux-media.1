Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268739;
	b=XnPRyO4jelXFbSVCTWDxve+aDGk4vLGTdazgB2WHlxGvLJGGs08Yjp4uP3bTGeE73Y/a
	 LTMubGZmDYyOUlK1uHsM9IJJK3ah1UmdobuvVD/A4HYOILux70j1M5qYMNnfAsj3R2E8B
	 zZmkqYmKhlcLEho1MNFnV7dHvc2cyUW6IxEqPUKsBTe7XorrQ8tuu0u8I8CqL6yt3u3wz
	 EvnVLj2Ba5elq6MSooO1nyNXjq2b6o0YcjokRmXR/rqrTvzQ75zZB90RKWuaBTGw3Ldvi
	 GoJxRpQk5AXR3hM2TCwTdWOXjiitC+OZ94pjN+bBU5t3K4jnBO12h3zwulpGzb28gLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
	b=rKNVXvKesSIo6JSMwDs/WMiPs2nmY1z2l+lADqjrjh+XBflWADtXkuMh5WBGj4+1sRWm
	 silJ1kksYvh4JCoB4HIonwNbIUGzO8f0qDDNn/lOm6ZLLt50K+SVsgn3z4ie4ENk4Iq/Q
	 9Jv86QUUTXSnTL0OdDjJSvux5wnDbqIcXa5x/CE6L53MzecZ/E+Ktdmcd5s6KAu9sRhOI
	 v2yB2A2s20MgSzp6+65iRqn0ll9beNv5tq5GsMs39vyPCGX7E6blIpmj4pUkBBpH6ZUJD
	 8DPRaU0N4FFrDMSQ/vUeX7vWXA0STSg4+nYsfgigycLwPQysjEPjKA3HBKO6kaMS1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr691y8O;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA3A606A689
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 17:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA3A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr691y8O
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso2260574b3a.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268738; x=1797873538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=nr691y8O+FmqNCLFnMUDzIftR7j5CfeAtFa5xLpdOHHTZUgyTNd4sbwIU+YLPBFvm4
         +zt7WGChpSA5Ti7gvVmG2RYsHKF9V2iC3qwQkUB4MKJY8VOD0QgQViNFojOhCugO9gBR
         RR+g35PBjoW5qu7kAD0AoiS+PiisL6GteCwP7dRMa2LWj1evqlvkade4DOZqR/8Nve5w
         jYR81xX68f89YkJAVvpTwE4JkraESmMBAvcwFUb4HsDD8ge+ykkr/pUa0fjaUhuFkWQL
         Yi9jNMXAzZ6+/P5S1ZY3F07yCNBAyxfiif0/keW4X5gBKWnNGhH3LddTFjBY4Btx9kLc
         ugBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268738; x=1797873538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=p+IAwldGETAnhEyiQwsQeiUUmY0+8mRD3ipHlgY96Paao82L+2nkd/Ru62pV0IVCIH
         8rNAFZtW9ymHIZLWZ9nLQSwtPUb9h3ubUa8YROnT6i4zHuxxOJDWwmbM3p3pw4H+lbzL
         18Ev59rFWcqBLr78uJ+OKvZKpRqNTfPNxcB9wtfxuO2ngWaINMySnK/EOPDJmVw9eF7l
         SvHTG+0IGUsLWKP3/nJrHPIwsxYc7O9pHhySmH/FwTIhnGD5Mq6QCji1PD9JpBQdFaHI
         egRfrObi6y6mNQdaxNE77eqJuNDPdudIvZMQ1fM37+ul5NN6zrt14BaOBenkAb7ikilm
         PfyA==
X-Forwarded-Encrypted: i=1; AL+hErFOeXfc2vesk7gQkYNSIiCathIPiuBoNFTh9ALw1jF9djxwIYAQ/4UIt+ECkBPEpV/TQZufYIOqVgQ6Fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHR1eNdJ6a9jCfAZ7lc5w2awLYMVooCm5IMPYEUkyQV8lkFP6Qr
	rUHPGq8u28MU0HCMyY56i/d6TWzDM3SwjMrj8D1vS83V9jpK/Ub8fR8d
X-Gm-Gg: AZFdTZeOB76s4aZ+rqS3IEc8VPMkZBxZglWJGwE/PLGtYkV4PLifO7NMuXlKZfs4iky
	Ovs2L0sZGeFMaJLSi3snwQftzfFHCX7zla6lhN6r5vO8DhgwZ2sRxbebHIy1XnPaJjNjjbXptYv
	DCAnjv5ip0HEN7oLGrU5LDR6FV/p0Km78ukovGEvjKmjhz8IUewx9AK+NWOyrkQU7o6FybCQJDs
	NwW0QvS/4HJKGNMmnvA5sTTOGeZw3LC0sTr+PaigPVVS74q9YCYvYfSRCkLFtca3qhBOfoLB6t6
	lDBpGPNdJIa0K1cW1wfDzDJF7GcgRktLaD4f99rFFf7F0qNBkkcg2x4zTkrcG+DGk6cT2P/m9ge
	Rrx1+ni9vPRmIGAPDMn628UuhPekiiMS0619bIgArJVBGwvzebwjEin8Hc6JEk95ckR5fLLPH8R
	iN5AGB6TFLMVvjUsB+lx+FZHBrkf0lUkiSyjEtmBVT+CN9ItVoG1h70Ez0ZrIUZEkRgLz0/iWQw
	AkXwEoy9MzobDT+6LMAAXrUlI0indscp/HeN4Z/45f+x/3xJxwNtiMurn3otIgxeSbmCAtEUxAl
	lUnHFnrPfOg0xXuj
X-Received: by 2002:a05:6a00:8c05:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8e984bdc80bmr6566186b3a.51.1797268738388;
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff157sm4155584b3a.1.2026.12.14.09.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: kernel-list@raspberrypi.com,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: raspberrypi: pisp_be: Avoid double teardown on probe failure
Date: Tue, 15 Dec 2026 01:18:54 +0800
Message-ID: <20261214171854.68608-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When pispbe_init_devices() fails, it already unregisters any created
nodes and subdev, unregisters the V4L2 device, and calls
media_device_cleanup() before returning an error.

Jumping to disable_devs_err in pispbe_probe() then calls
pispbe_destroy_devices() on the partially initialized and already cleaned
up device, locking a destroyed mdev->graph_mutex and calling
vb2_queue_release() on uninitialized queues:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  Call Trace:
   mutex_lock
   media_device_unregister
   pispbe_destroy_devices
   pispbe_probe

  KASAN: null-ptr-deref
  Call Trace:
   __wake_up_common
   __vb2_queue_cancel
   vb2_core_queue_release
   pispbe_destroy_devices
   pispbe_probe

Skip pispbe_destroy_devices() on pispbe_init_devices() failure and jump
directly to pm_runtime_suspend_err. Also destroy node_lock and
queue_lock in pispbe_init_devices()'s err_unregister_nodes rollback loop to
match pispbe_destroy_devices().

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/raspberrypi/pisp_be/pisp_be.o`
  (0 warnings). Reproduced the DEBUG_LOCKS_WARN_ON and null-ptr-deref
  crash in QEMU/KASAN on pispbe-tdn_input registration failure, and
  verified 10/10 iterations return -EINVAL cleanly with this fix.
 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb72302997..e87d55554ee 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1578,6 +1578,8 @@ static int pispbe_init_devices(struct pispbe_dev *pispbe)
 	while (num_regist-- > 0) {
 		video_unregister_device(&pispbe->node[num_regist].vfd);
 		vb2_queue_release(&pispbe->node[num_regist].queue);
+		mutex_destroy(&pispbe->node[num_regist].node_lock);
+		mutex_destroy(&pispbe->node[num_regist].queue_lock);
 	}
 	v4l2_device_unregister_subdev(&pispbe->sd);
 	media_entity_cleanup(&pispbe->sd.entity);
@@ -1739,14 +1741,12 @@ static int pispbe_probe(struct platform_device *pdev)
 
 	ret = pispbe_init_devices(pispbe);
 	if (ret)
-		goto disable_devs_err;
+		goto pm_runtime_suspend_err;
 
 	pm_runtime_put_autosuspend(pispbe->dev);
 
 	return 0;
 
-disable_devs_err:
-	pispbe_destroy_devices(pispbe);
 pm_runtime_suspend_err:
 	pm_runtime_put(pispbe->dev);
 pm_runtime_disable_err:
-- 
2.53.0

