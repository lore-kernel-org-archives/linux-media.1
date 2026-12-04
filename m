Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391123;
	b=F19pNSBgCBQRqjvjt+ZYzGnY7hKtfstxwxWWS2w575s1jFy4wuFFqIiQ/VHJYg+aeW0H
	 KcyxuJf3qUbnXWz6s8Z3Snedbda6ZpJWK+G8kMVb3n7rOyja+1ojHwCJqUeZ4369u7VAY
	 GJFFxcwSiWPgPaxTCNFwWIUbR396ftaDs0ZvpSFtv3Kwe36lKqZIi++sMj2mUiHhy8LrI
	 3q2GMNm9ZUxVrDBKtxFBIe8bJVFnZEX46FqfJ60F8RClOIbmfx0zgxgJU9z1kBWcXtyoB
	 /40EKoHWkDPXmZpjLTNQUpE3r/whTS31Z9+Tg0yXCfrmgRBpHSw5yXdZLabIiTH6xZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391123;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=m/Lk3u39LyyWwbM+px6ySNjhoa5Gy58bVLyI0fIT7B4=;
	b=ZwOQmmuiUWXX9dFjI/uzuj1+a7055PHHjboSmEcv3tQI+I8DuuWnyIAOzS0YDL8lpa1+
	 MwpfXAd8qvBuOrL7qChawDQ8s5sO3Rb6ccYyjQuBGFwYR61b9gle5d0gPqH7BPiNjrvrS
	 5GVP4I7lQbh12YQtIKJ0mv9B0tEswuATgvD9hi6JnFSVLEQHj1nJV9tpYHxknAysJWGor
	 i/TDWKHwxqzZ6JcLodmhbizYikeaOAdmK6zVJ60ZD+P7NNYrtot53yusvWn5wAr8wcNNe
	 au0h3lJpbKr+YifZ83WynjYgy4L6Y7g4xe1VExanhHh/8UE6uWgL1PUCwCFaM7/JTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="PQrAWS/Q";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F71606A6A5;
	Fri,  4 Dec 2026 13:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F71606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PQrAWS/Q
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e8faa;
	Fri, 4 Dec 2026 21:31:58 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: hverkuil@kernel.org
Cc: mchehab@kernel.org,
	hansg@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: radio-shark2: Unwind partial LED registration
Date: Fri,  4 Dec 2026 21:31:52 +0800
Message-Id: <20261204133152.1956324-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204133152.1956324-1-202300460064@mail.sdu.edu.cn>
References: <20261204133152.1956324-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2414126e803a2kunmbe8a9722448e9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0MeVkpCSU4eTUweTkxNGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=PQrAWS/QZ1I57PstaI/NjimooXm4AuTRS3PcGBVPbHf8dlWhBj0BiBQzNJ/R/UJiSqmgHoBvNnFPjx5jr3ahKczH4yOuXui1Hixy1AeAJH4gHb94Jo+N8eIFWdxesjCdOCjpb2L+pH85WJ9Mmko6oOEayLra8Ax/eDeHZVUxHek=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=m/Lk3u39LyyWwbM+px6ySNjhoa5Gy58bVLyI0fIT7B4=;
	h=date:mime-version:subject:message-id:from;

If registering a later LED fails, probe frees the radio while earlier
LEDs are still registered and their brightness work can still run.

Unregister the successfully registered LEDs and cancel their work
before returning the error. Set the USB device pointer before LED
registration so work queued during registration or cleanup can use it.

This issue was found by our static analysis tool under development.

Fixes: be0c44fb480f ("[media] radio-shark2: Only compile led support when CONFIG_LED_CLASS is set")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/radio/radio-shark2.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/radio/radio-shark2.c b/drivers/media/radio/radio-shark2.c
index 7cc173e21074..278d9db4a254 100644
--- a/drivers/media/radio/radio-shark2.c
+++ b/drivers/media/radio/radio-shark2.c
@@ -217,6 +217,9 @@ static int shark_register_leds(struct shark_device *shark, struct device *dev)
 			v4l2_err(&shark->v4l2_dev,
 				 "couldn't register led: %s\n",
 				 shark->led_names[i]);
+			while (i--)
+				led_classdev_unregister(&shark->leds[i]);
+			cancel_work_sync(&shark->led_work);
 			return retval;
 		}
 	}
@@ -301,6 +304,7 @@ static int usb_shark_probe(struct usb_interface *intf,
 	if (!shark->transfer_buffer)
 		goto err_alloc_buffer;
 
+	shark->usbdev = interface_to_usbdev(intf);
 	v4l2_device_set_name(&shark->v4l2_dev, DRV_NAME, &shark_instance);
 
 	retval = shark_register_leds(shark, &intf->dev);
@@ -314,7 +318,6 @@ static int usb_shark_probe(struct usb_interface *intf,
 		goto err_reg_dev;
 	}
 
-	shark->usbdev = interface_to_usbdev(intf);
 	shark->tea.v4l2_dev = &shark->v4l2_dev;
 	shark->tea.private_data = shark;
 	shark->tea.ops = &shark_tea_ops;
-- 
2.34.1

