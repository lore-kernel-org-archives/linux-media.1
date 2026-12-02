Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180412;
	b=OyzMm1uFiXXURs5O1h6dEq+P15uMN/O2cGIvrpjjTdlB5LfEgxNQGS6m++t2KYbMLit5
	 9rSxxEdibZs88nvO1LITtbA3NXuQIUYjyBzuYcbVf2Q3L8gMaChN3AdeDjPtj4l+Aa1+e
	 cJz3x2bPvQ7MBoUSv5uHGkh7f9PEAYQNDbZsSN0+HStVeyh5Oc/SN4P+9NEaQ/IryhiBb
	 IXeYyZSyyoUauY7j0PNhSWLDrF8ucLn1ZrAtTl7P95sAka9gvWV5r5uq3DCMp+wihFFOv
	 sLXUkyQJs2APpAhkDl3DDDIBb6CDpa5PGNdsfrjTMyyQxYcXh5hVbH8ooCsNkWuqiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180412;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w9yJXzGWbFizDImhuaScPt2AurOxystljtodXGMeqfg=;
	b=sbIlTh42V2kf6C+dJuXvWO6AYnzyev+4E2AhtNaQaKE48oVUL0cHlIe83+/m0el6yO5q
	 Wq2opprp/7WGD+T8LPf7EBm1UBaCAqNxFtqQ8/ouyKzrJAMPCLIgP4Y82vCcMcfeTYqCP
	 8+fsl3F1wDILY2NTm+PPMV8JXKkzJAKSunYn/1CPHgIML2z8JAA3pbXa5QKv3yr4axXu/
	 j8S7JvowaYbF1mcwixk+GoIINN1ywrzszPIcS3Lp7ArQ7bfg+ZnwbMKmgpDsgjLAzcSto
	 STK3nylMI+pkz02K+wDtqFEba8gDnJUNRkKtt4r1vIH40EOzIrc9noP/CRfrcYGjNsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AE7606A31A;
	Wed,  2 Dec 2026 03:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1077591|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00608044-0.00505258-0.988867;FP=7095139087492323244|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=wangjichen@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kEfCg8-_1796180405;
Received: from ubuntu.example.org(mailfrom:wangjichen@kaihong.com fp:SMTPD_---.kEfCg8-_1796180405 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 11:00:06 +0800
From: Wang Jichen <wangjichen@kaihong.com>
To: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com
Subject: [PATCH v2] media: em28xx: check media_device_init() before register
Date: Wed,  2 Dec 2026 03:00:05 +0000
Message-Id: <20261202030005.97494-1-wangjichen@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127035024.3598938-1-wangjichen@kaihong.com>
References: <20261127035024.3598938-1-wangjichen@kaihong.com>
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

em28xx_init_dev() ignored -ENOMEM from em28xx_media_device_init() while
em28xx_usb_probe() still called media_device_register(NULL) under
CONFIG_MEDIA_CONTROLLER.

Reported-by: syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=8769efb8c3d52870334c
Signed-off-by: Wang Jichen <wangjichen@kaihong.com>
---
 drivers/media/usb/em28xx/em28xx-cards.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/usb/em28xx/em28xx-cards.c
index 8440eafad..3886c720a 100644
--- a/drivers/media/usb/em28xx/em28xx-cards.c
+++ b/drivers/media/usb/em28xx/em28xx-cards.c
@@ -3944,7 +3944,9 @@ static int em28xx_init_dev(struct em28xx *dev, struct usb_device *udev,
 	else
 		dev_info(&dev->intf->dev, "chip ID is %s\n", chip_name);
 
-	em28xx_media_device_init(dev, udev);
+	retval = em28xx_media_device_init(dev, udev);
+	if (retval)
+		return retval;
 
 	if (dev->is_audio_only) {
 		retval = em28xx_audio_setup(dev);
@@ -4438,11 +4440,13 @@ static int em28xx_usb_probe(struct usb_interface *intf,
 	 * topology will likely change after the load of the em28xx subdrivers.
 	 */
 #ifdef CONFIG_MEDIA_CONTROLLER
-	/*
-	 * No need to check the return value, the device will still be
-	 * usable without media controller API.
-	 */
-	retval = media_device_register(dev->media_dev);
+	if (dev->media_dev) {
+		/*
+		 * media_device_register() may fail; the device remains usable
+		 * without the media controller API in that case.
+		 */
+		retval = media_device_register(dev->media_dev);
+	}
 #endif
 
 	return 0;
-- 
2.34.1

