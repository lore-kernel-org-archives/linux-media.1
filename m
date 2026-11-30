Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041987;
	b=b2DkQgZ3FIDXfvavHRXTC8o15VTQEvcxjIatiA9blJvALrIdZTeqSpSxPsUsIBqLsrWK
	 gdSmRZ2iwPHPEIRZ8gmyPlqS7ClP5x0Rzn1e7iXXr10LbSHi+s8XVG6I5S4zA/UJ8eJNK
	 fsTFOwkv6TVntc5jr96tag2dfY1EEYYR8O6EhdgcZl7vumWvJOXZYNZrsjVP3RM85yYCR
	 j22gFcaoSUvljJX1jCAisVavi/76d+nu5Z1EzERYndv6v3R2dl5noiSnJPiqluTkYqGPf
	 zh+zVGYExg4ZGByBoFdsq2EQTmnaPI/LOz9xlO6Pof0wSTWi9XT5kt8D+vX62V3jcAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041987;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L3OkOd0z02iTy+/wbMaUfuNT5+WWVf/epjphKjZ2/pE=;
	b=FeGa/rwRaYPegKqbbarW3ThWZf9SnoXlcJnch8kWo6y5d2pbwyWOG5QGg/IqaKRCwCWd
	 27mGNWA7ECPu8lEwN/xwF8tfbZlJdf09Glx/g4D6UYClINYmZJkoluZ3zlYpD/dI0awPO
	 S1Wr9Q1z6SEIvVxb5Rl44xEdZbfs7+wAGMmK6hH2PMs/ZOjLTs1VA29q+UgxIoCpIVy1p
	 xrgGe4GCxKC6NJJ4jbucrvR31rjg6wsenRJRSlyK9kXxMmYz+UhxV41V1OSaTIDnZm4O0
	 WILSHa4x/NJSvPiJPq9E91zHWkybSdbvV5NR/c2YllONu3pJ8fuAIRYaM1k1GZlWERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VdOIbNsT;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733EE606A31C;
	Mon, 30 Nov 2026 12:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VdOIbNsT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=L3
	OkOd0z02iTy+/wbMaUfuNT5+WWVf/epjphKjZ2/pE=; b=VdOIbNsTPu92RqvmHz
	mCySFM/DrTd5JLsVHW/8WVObrz1VHl9a9qpBQ6DxUWuxIwkI6p9WeKSlHSHodyaI
	fdrjLajSdy2RFzxNpGZ5ekDewYcCmvvOG4cwe2J4gB9TasnMCfn88kiQQFeEZJoR
	dzUQ7bkRsa73PAVYhWgmglhMI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHr7_qbA1r1kKHKw--.32376S2;
	Mon, 30 Nov 2026 20:32:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: dan.scally@ideasonboard.com
Cc: jacopo.mondi@ideasonboard.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: rzv2h-ivc: select V4L2_ASYNC
Date: Mon, 30 Nov 2026 20:32:40 +0800
Message-ID: <20261130123240.72059-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDHr7_qbA1r1kKHKw--.32376S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrZFWrWw4xAr4UAFWDZF43Jrb_yoW8JrWkpr
	sYg347ArZ8Ga15tw4UJ3ykuFWfZwn2yrW3GFn2vw1kuay5C3yrAw12q3WrA34DArn7Xay2
	qa4Fgw1xAFWUAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsXo5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QtzPGsNbOsvWAAA3-

The RZ/V2H IVC subdevice code registers and unregisters V4L2
asynchronous subdevices, but VIDEO_RZV2H_IVC does not select
V4L2_ASYNC. A built-in IVC driver can therefore reference a modular
asynchronous-subdevice provider.

Select V4L2_ASYNC to keep the provider reachable from the IVC
driver.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f0b3984d821b ("media: platform: Add Renesas Input Video Control block driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/renesas/rzv2h-ivc/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/renesas/rzv2h-ivc/Kconfig b/drivers/media/platform/renesas/rzv2h-ivc/Kconfig
index eb6c6ce..586dc1f 100644
--- a/drivers/media/platform/renesas/rzv2h-ivc/Kconfig
+++ b/drivers/media/platform/renesas/rzv2h-ivc/Kconfig
@@ -10,6 +10,7 @@ config VIDEO_RZV2H_IVC
 	select VIDEOBUF2_DMA_CONTIG
 	select MEDIA_CONTROLLER
 	select VIDEO_V4L2_SUBDEV_API
+	select V4L2_ASYNC
 	help
           Support for the Renesas RZ/V2H(P) Input Video Control Block
           (IVC).

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

