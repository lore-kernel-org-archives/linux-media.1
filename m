Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728667;
	b=dyYb60TfLMuqDihsjmTmCj8tE9EEBI352SIaD6vXPEUjYtPwZBrYYNT9Afbo18p9m3QN
	 dp2m0VW13Rezssy8sZVKktU00jXyma6TPfLsP+Qd8kWcKhsjIxTxVcl0SO/C5eHd9H4Td
	 gj3bLgpfBEvIgy7IuUNa6ogwufJcWLyO94WluSPGilkRGvIP1m1U5FO9fwDpZiQWSdE/y
	 0EnB86UuHVZm612joe7VkOL73NqCTq+cHRSCnp0xhfJ8RWiAUly299e5hkfM/2Alg/ZqI
	 asfd+OJX/yBeHj7RNMam/9+VqKWl1UUIK8HurWJBsePezlot0ujasununD/+5KC1W4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728667;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=18A9DEDYBuHfcaPYcPwuRQZ6BARH+rbJUZ4ilGVOyAE=;
	b=3M90km07n3honrgJB4wS9egRSWDCOUyhoLv25svtU4EDuciZe4yWc3mqfDsGjDJYsIiO
	 hPXG5GcMo4d8xT+V6ZxLLXzy85PKBurQSZKx2GBkr/rgdA0zBUIH+Ac434zmkCVaat+Ct
	 zmV0zw0qttdaTFY47BvWCLy+cKtF0Ho6XMJTaWfnICaG5tlXzA5bCJMqGAqUV6v1iChMG
	 JAL6vydgkWftlQ5jAL63o0r0pRmcQ2+XmZPqpJReyE0R4+vybqnwEge2SyvQwlZICzDbO
	 +FES/toKvd6QLvnnoLntccHK9l3KYcCB7S6dPnzuXTdeXR8zB9ReB0XaSu5yqbq2fWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ZsWt1rY7;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C40A606A33E
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 11:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C40A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ZsWt1rY7
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70286bd7e;
	Tue, 8 Dec 2026 19:17:42 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: crope@iki.fi,
	linux-media@vger.kernel.org
Subject: [PATCH] media: af9035: Unregister the IT913x tuner if no driver binds
Date: Tue,  8 Dec 2026 19:17:42 +0800
Message-Id: <20261208111742.2421666-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2555fab6a03a1kunm2bb9e784160e4d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCH0xOVh1OQk8ZHR8ZS0NPTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=ZsWt1rY74q0WRgoEVEdKHiZQsez/iYFCBDtleVLVDyn1mJRS72gVtQVHkYGtM26Gw0+bBplX38UqiyTTDb4IlNqq63yhiddpliOSKwcylb0t3E9o0v+xkcXfPnxGto6MW8GWcXouCsajOql+zCjHgEDrykxPV9jxSkGa0aHStyQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=18A9DEDYBuHfcaPYcPwuRQZ6BARH+rbJUZ4ilGVOyAE=;
	h=date:mime-version:subject:message-id:from;

A successful platform_device_register_data() leaves a registered tuner
even when no driver binds to it. In that case af9035_tuner_attach()
returns before storing the device for af9035_tuner_detach().

Unregister the tuner as on failure to get the driver module reference.

This issue was found by our static analysis tool under development.

Fixes: 35ef193b2aa3 ("[media] af9035: register it9133 tuner using platform binding")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/usb/dvb-usb-v2/af9035.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/af9035.c b/drivers/media/usb/dvb-usb-v2/af9035.c
index 17062672ea06..fc8b7f5d3e37 100644
--- a/drivers/media/usb/dvb-usb-v2/af9035.c
+++ b/drivers/media/usb/dvb-usb-v2/af9035.c
@@ -1592,11 +1592,11 @@ static int af9035_tuner_attach(struct dvb_usb_adapter *adap)
 						     PLATFORM_DEVID_AUTO,
 						     &it913x_pdata,
 						     sizeof(it913x_pdata));
-		if (IS_ERR(pdev) || !pdev->dev.driver) {
+		if (IS_ERR(pdev)) {
 			ret = -ENODEV;
 			goto err;
 		}
-		if (!try_module_get(pdev->dev.driver->owner)) {
+		if (!pdev->dev.driver || !try_module_get(pdev->dev.driver->owner)) {
 			platform_device_unregister(pdev);
 			ret = -ENODEV;
 			goto err;

base-commit: e7aa57247700733e52a8e2e4dee6a52c2a76de02
