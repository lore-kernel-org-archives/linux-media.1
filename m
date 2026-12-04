Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391120;
	b=xHVhO3BUxubLTEkfazw5uYTzHsTzk5qZTeqxfBB8uvqoWdGbSTkg8R68I2HwrWvrKxAJ
	 W76EBOAfuCfQB4RaCwX3L5i+CaNKsy/oxBqJwXnyCgYGf5aa8RBK3+5bjUPZm+lVnWUvI
	 IJ3BzmntZX3B7JDcZuZuvM7bHF7pVlEZgxx7/6SlCFNuzPhewi5t3zm6nC1g3VwJ+smH2
	 QZThRZJ5zDik0Xjic3rKPF/D2cwAQhxGJ/1Zpyje/lXJI2oY11ViRs5P6x5naZbXO5tS/
	 h8qNbxFQn9+I6K3Di78AMzyl8xswoE6I/aL75+n61h+9AE8v46Mmq1ZkdkCAc0l0vpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391120;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=fjf6yuKfNR31A616O0MQMyVrtcp/WBE9TUIrw/iYfvE=;
	b=RvmcsBy9Mc2MaWnUnMnR3mvN+BBlflF2O1VvpygDSPrbwONxyLI9/Vl50at+/DpeHSRh
	 3iPM970/Mz5p90k0wFhdiaFPPmD6PzfPzXAc3OaJDDlcM33akYFUQPROVDqTJFNEhBWfe
	 TKWf40O5ScVVdg00geUoTxVazkzaxPbuHHWtoxikK79ZbGk5Ax/0LazQa32bFRQtnLzIe
	 L29ehlatPFWMc1WY/HUMkcGvdKjC9prWeuthK/KR3SAle9km51y0eqIkviz610skzGEik
	 dyu7TjTbWOK+qLYT5RpJ8GNa+1D71McKVCxr7aoLh8N7kDZi9Xq6xysLIH6FgXARLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MkisRi5e;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C667606A337;
	Fri,  4 Dec 2026 13:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C667606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MkisRi5e
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e9161;
	Fri, 4 Dec 2026 21:31:56 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: hverkuil@kernel.org
Cc: mchehab@kernel.org,
	hansg@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: radio-shark: Unwind partial LED registration
Date: Fri,  4 Dec 2026 21:31:51 +0800
Message-Id: <20261204133152.1956324-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa241411eef03a2kunmbe8a9722448e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSBgZVhoYGBlDQk4ZGksdTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=MkisRi5e4m2U8Lp8amG/6OFrXWpFJkYdUuWuGSDnccxzPrOK1RI+FALIF/EMHiohW/D3HBO441BcuNUHNQ/hr4JNP7btY2mVT6Xv81UNLYZ0tpue63uXlA/SwDS3m6ol847ufVSS4CxNgAI+VyEmQJ+WJfy/1dF7tqQ5kADYJeE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=fjf6yuKfNR31A616O0MQMyVrtcp/WBE9TUIrw/iYfvE=;
	h=date:mime-version:subject:message-id:from;

If registering a later LED fails, probe frees the radio while earlier
LEDs are still registered and their brightness work can still run.

Unregister the successfully registered LEDs and cancel their work
before returning the error. Set the USB device pointer before LED
registration so work queued during registration or cleanup can use it.

This issue was found by our static analysis tool under development.

Fixes: 3e3b92cac537 ("[media] radio-shark: Only compile led support when CONFIG_LED_CLASS is set")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/radio/radio-shark.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/radio/radio-shark.c b/drivers/media/radio/radio-shark.c
index c1f356c5f41e..f203cea9f637 100644
--- a/drivers/media/radio/radio-shark.c
+++ b/drivers/media/radio/radio-shark.c
@@ -251,6 +251,9 @@ static int shark_register_leds(struct shark_device *shark, struct device *dev)
 			v4l2_err(&shark->v4l2_dev,
 				 "couldn't register led: %s\n",
 				 shark->led_names[i]);
+			while (i--)
+				led_classdev_unregister(&shark->leds[i]);
+			cancel_work_sync(&shark->led_work);
 			return retval;
 		}
 	}
@@ -335,6 +338,7 @@ static int usb_shark_probe(struct usb_interface *intf,
 	if (!shark->transfer_buffer)
 		goto err_alloc_buffer;
 
+	shark->usbdev = interface_to_usbdev(intf);
 	v4l2_device_set_name(&shark->v4l2_dev, DRV_NAME, &shark_instance);
 
 	retval = shark_register_leds(shark, &intf->dev);
@@ -348,7 +352,6 @@ static int usb_shark_probe(struct usb_interface *intf,
 		goto err_reg_dev;
 	}
 
-	shark->usbdev = interface_to_usbdev(intf);
 	shark->tea.v4l2_dev = &shark->v4l2_dev;
 	shark->tea.private_data = shark;
 	shark->tea.radio_nr = -1;
-- 
2.34.1

