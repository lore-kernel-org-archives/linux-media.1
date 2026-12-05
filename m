Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458900;
	b=cQJ5MSK6uYaiNbUp8frK5H8AZSqxQxb8ENd/HdCOpVJ8x7GEhRdKSw60TlyjOoPQfk9Z
	 BDD40keShmUTYEoY6FvZukuRAgzwdUpoL/J5w79JliUGoKWM2bbbdPsR8mn6hzGdNUb0B
	 WwVPe2yg6i8RkKA+MG2nX0AXyWtNPMl61qtKxUGso6Yci1bYUQs+QyTQTzyf+GYq97/9q
	 9WY/5o4IVDCK6QxvC/c6lrNd+MXbiBjsl+3hy5ShadoqWtpG/Rb4g9cKTq32RMJ2ewETT
	 immwpLjTyYs9p/eixXhYh+NpANvZ9MFM6dUP35Xi1FxMjaszi/ZLKjTc5rB4GEpfmGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458900;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pQF7OW/z5/qya2YMvMtCC2W7IbzmymcAFnphKNKhMkA=;
	b=cKdPZZJqCzOsowTCMt9B8FXGgIljsiP1Rs7vdrFCn6BipsH2BPJTJtXc/hmoV8wzuatS
	 QWwI4RomaL6k/tdQPegGWAgtcSHLCtAKeIPA/kK1tAr09+ZKqHi9rNVb+LniIYrWG/hvl
	 wo0hgT+baiWOP5xlPATn41lvgkLMAEx1SxVRvKr3wYsJSoSYqG/uz1ucJi0MZVC9C9LWF
	 JmOi7tnuoOis5dbpBnTuBLCVg/MmYFXVLqkK1cE++qbgCF2uolq9OXQr2drLEMUEM6G4A
	 3j8wSEWgHKmSDDIqmJ6EMKd2b3We3rU2O0xZ5gHbsomazOCM0pimJBUnPtHdBC1AAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YWXzt3hW;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1368606A330;
	Sat,  5 Dec 2026 08:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1368606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YWXzt3hW
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd3131d4;
	Sat, 5 Dec 2026 16:21:36 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: srinivasa.deevi@conexant.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cx231xx: Fix potential NULL access after DVB net init failure
Date: Sat,  5 Dec 2026 16:21:35 +0800
Message-Id: <20261205082135.3037039-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2454b5d3203a2kunmf111c3a2716dc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGh8aVhhDTx8fHk9PSB1JGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=YWXzt3hWIeaGsB6bAm+8Lhk94oQHS6+jxpuSUkRIGzHDN96/3204knJStVUBDUWe8o0xRiC9iead54jxcoUGpvCY6ffL4XFb6zOPLgthGKjRwb7s4bm7FxA0hKMHfVJzB2AJZgZZ1WjEVViZhRqODmlHVI8GAL6kzO6Ux/itHyU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=pQF7OW/z5/qya2YMvMtCC2W7IbzmymcAFnphKNKhMkA=;
	h=date:mime-version:subject:message-id:from;

register_dvb() ignores dvb_net_init() errors and can report success with
no DVB net device. Subsequent cleanup dereferences that missing device
in dvb_net_release().

Propagate the error and unwind the completed frontend stages.

This issue was found by our static analysis tool under development.

Fixes: e0d3bafd0258 ("V4L/DVB (10954): Add cx231xx USB driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/usb/cx231xx/cx231xx-dvb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-dvb.c b/drivers/media/usb/cx231xx/cx231xx-dvb.c
index 472a4405a105..0adeb7e6cc2f 100644
--- a/drivers/media/usb/cx231xx/cx231xx-dvb.c
+++ b/drivers/media/usb/cx231xx/cx231xx-dvb.c
@@ -556,7 +556,9 @@ static int register_dvb(struct cx231xx_dvb *dvb,
 	}
 
 	/* register network adapter */
-	dvb_net_init(&dvb->adapter, &dvb->net, &dvb->demux.dmx);
+	result = dvb_net_init(&dvb->adapter, &dvb->net, &dvb->demux.dmx);
+	if (result < 0)
+		goto fail_fe_conn;
 	result = dvb_create_media_graph(&dvb->adapter,
 					dev->tuner_type == TUNER_ABSENT);
 	if (result < 0)

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
