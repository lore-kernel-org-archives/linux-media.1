Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043697;
	b=GurwiXW+LmaJUTrP+05zrNitFKyemDymhXC54MMSkd4h/J4WZ17kDh1id1brSvO/RrCT
	 ekojlLaTj+uxiC2C0hHp4VdqlKa8ssTjtKJt3DOpGumyG+WFeAcy9a0APFuyI42dupX2Y
	 VJDxBF4lL1pdUUHoMosZI53Qc41z6TnlwmIckYLFxICaJOdXzj9RLvrvRn1c62Czr4LH4
	 0WZeDjZCAJY5wqA7GGAapNUoxpIJwf69QdfbEzOS61tH7qswiVAnbdkY2QZAyO7OvZjC7
	 GGacof+BJ4byOn3kUiy12ukzAiy7fJR5XhWDGrouBgvZBbjETGG0Q1XlPHuD/fVg/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043697;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JFNNBb+LriNCe6JdWTDMLytlBKqTmdTxeur8nEi//ik=;
	b=kTT8cRy3RseHqg+AVimNAJ55I0xqF9YGlnYnmwhnwnaz+jQyRz1bAnDUjxV18eImQCDH
	 FBw1PHIBlnH7xLh6ujRe6SZBjLcJU2l7/HbwvoBqrdo33C+pHGbdjIWSUeMIZtczVeu1F
	 Sz211lCZ6qKWez3bbD6w/0lWYLpddVWm43/Qznfwll5VOXDDffwc8HfraxwJeNFXjjP+N
	 98SMsZbmQR5j0s1ZR7zuAOgEYVrICmXbBOdVhWH/9AaJ4Ktbpdg3e1DVVRbhXYzBY7uW7
	 3jRuWU1EY4anLxh+p/eYPts4KUcPDJ9+WTiKl7iV/5LKFcHjuDAFT5PQVTeNLIGHIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pz6p0Gt6;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB6E606A32A;
	Mon, 30 Nov 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB6E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pz6p0Gt6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=JF
	NNBb+LriNCe6JdWTDMLytlBKqTmdTxeur8nEi//ik=; b=Pz6p0Gt6TZaMVQJ2c/
	9fjqU4sGOfgHv7VDMA1+TkgzOn23CoCxPiMWugBcljnyYUM/1uAkYYT0ANSVFZnV
	lG1iWRXMSKfltiEshrna3WApkmCGn+sq1f9W+fIwdeUZgTmqUt0g5FP7QXn2cAZ7
	BqMOOdbBcKQGVyIxASwNKmwLk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3X_+Ncw1r98tNLA--.22377S2;
	Mon, 30 Nov 2026 21:01:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: cosmin.tanislav@analog.com
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: maxim-serdes: select REGMAP_I2C
Date: Mon, 30 Nov 2026 21:00:59 +0800
Message-ID: <20261130130059.78050-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3X_+Ncw1r98tNLA--.22377S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWrKw1xGw45Ar1rGFW8tFb_yoW8XrWxpF
	WDKa45Ary7Gw4Yvr4UAa4IgFyruwnakFW3JF1avw12q3s2vFyjy34Yga17Za4kAr4kWa42
	ga4Fvas3AF40vr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsiSPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Q4e5msNc449IQAA3c

The MAX9296A, MAX96717 and MAX96724 drivers initialize I2C regmaps,
but their common VIDEO_MAXIM_SERDES dependency does not select
REGMAP_I2C. Enabling one of these devices without an unrelated I2C
regmap consumer therefore leaves the required transport
implementation unavailable.

Select REGMAP_I2C from VIDEO_MAXIM_SERDES, which already depends on
I2C and is selected by all three devices. This keeps the shared
requirement in one place.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 64f76d5d9fd1 ("media: i2c: maxim-serdes: add MAX9296A driver")
Fixes: ea15bcd94f0f ("media: i2c: maxim-serdes: add MAX96717 driver")
Fixes: bccc36c35947 ("media: i2c: maxim-serdes: add MAX96724 driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/i2c/maxim-serdes/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/maxim-serdes/Kconfig b/drivers/media/i2c/maxim-serdes/Kconfig
index d0c70d6..8857820 100644
--- a/drivers/media/i2c/maxim-serdes/Kconfig
+++ b/drivers/media/i2c/maxim-serdes/Kconfig
@@ -9,6 +9,7 @@ config VIDEO_MAXIM_SERDES
 	select MEDIA_CONTROLLER
 	select V4L2_FWNODE
 	select VIDEO_V4L2_SUBDEV_API
+	select REGMAP_I2C
 	help
 	  This driver supports the Maxim GMSL2/3 common Serializer and
 	  Deserializer framework.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

