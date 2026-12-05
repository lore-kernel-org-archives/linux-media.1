Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458885;
	b=ED8uZajQj/8LNSVMzYjiYFfLHGxljm0BSnRjZoTfiXsEaFfnrSUjeunJUid6s3GZoFSb
	 RBddrLyFVU+KMTO5xXeMfLoX59gI6Y3C0W/fOo1ctANNFhdzQjkZj6BKQ+ZKpZm+b9n9S
	 4QRCTgeIOxNuzwq+5mCd2cB7pmieiZH7l2FddJ70ySqagzBn7z0mS4hexdhWvk0NJdPCR
	 SJVGrL1zJ9L7UEToPJ7W+ankIijApeGi+Rv786YLbLqOCJ/NAjF+Cj+08cpDYIJZ1KJd5
	 NnHq/Wghwmv8qAO7RCGugL6oa1o8+WKB6S1T3lPLKF+6Qh2ugzPxzrdyX/oG/XHWTzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458885;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=TlhUsjouY8C1sSzJ5h6si1LUSF2Kkf9810BIuNbaVjI=;
	b=QJD0qtrTLdl9SCEWQcXbM54yfkGjobm4VdTjnZqQgvZhaK2g1u73iOtRVVBlXutLPU1a
	 +QBH5mfTsFQ3MMBaaPJMWOc+9JcX9vnP/ZHtejxpf6piXWSkRGMXuw7yW7vwzWDWYxJCH
	 eez6DaMc+t+oV486yJ1KwG+4ksqjU3J2HHsG1yT+c7eE0VmWArswbYMbll5lOcp4VMWGZ
	 aEcSTjUy/u3aDTiLWtaXPn5BGUnn77nGNGUNDt4lBNiXpbRLt1MOJ6cFRN8Sf3glzGJty
	 3+q+YHvdybqzR+N7QXnRcF/oqD5fJV0XuGcRDWMWYgTancLqT4BDH+3Cw5DU03gMZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WxLxFAfX;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DD8606A33C;
	Sat,  5 Dec 2026 08:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DD8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WxLxFAfX
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd3144f0;
	Sat, 5 Dec 2026 16:21:20 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: dvb-usb: Fix potential use-after-free on remote init failure
Date: Sat,  5 Dec 2026 16:21:18 +0800
Message-Id: <20261205082118.3036841-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2454b1d7103a2kunmc3bf2b25716a3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGkgdVh4eTUtLH00ZTR4YQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=WxLxFAfXc5aItJhajCnNejt4dwOtQdE+62n0IpKuPfjnn767ygihmaFlFqAdcxrcZoSOkNHBLYZ9ghzCPTAV7VFyPB5Kjw6fu7nfxdeWRK+/S919ZVtMv/b/dayXBihBMPyj5i3Ofw5Bejbf3q9BEof0Kjyb8AAbYyQtr6z6XCY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=TlhUsjouY8C1sSzJ5h6si1LUSF2Kkf9810BIuNbaVjI=;
	h=date:mime-version:subject:message-id:from;

Legacy remote initialization frees the input device if registration
fails, but still starts polling and sets the REMOTE state. Later device
removal can unregister the freed input device.

Clear the input pointer and return before starting polling on failure.

This issue was found by our static analysis tool under development.

Fixes: 6520342ba9a8 ("V4L/DVB: dvb-usb: add support for rc-core mode")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/usb/dvb-usb/dvb-usb-remote.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/dvb-usb/dvb-usb-remote.c b/drivers/media/usb/dvb-usb/dvb-usb-remote.c
index 6dc11718dfb9..53df228bfbff 100644
--- a/drivers/media/usb/dvb-usb/dvb-usb-remote.c
+++ b/drivers/media/usb/dvb-usb/dvb-usb-remote.c
@@ -222,8 +222,11 @@ static int legacy_dvb_usb_remote_init(struct dvb_usb_device *d)
 	input_set_drvdata(input_dev, d);
 
 	err = input_register_device(input_dev);
-	if (err)
+	if (err) {
 		input_free_device(input_dev);
+		d->input_dev = NULL;
+		return err;
+	}
 
 	rc_interval = d->props.rc.legacy.rc_interval;
 

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
