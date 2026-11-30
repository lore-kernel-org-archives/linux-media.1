Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043292;
	b=w5Lh/D9zIUD8mLlzRHm4wuaAe33eEmGxplRuWeiKiJchlJl5qjwt2/gePhygbjm/8NEV
	 TfUpozlxDhLdGoOa+i1K6ymyKe7dffCWJKBusnvdBfnFR4gyWQTCYWk9F48Rf93eQach6
	 NRgCxuSOCM06Kp1T3Saia7dEzEHspSEryVNCAi0jGNL4xmUpIhy6WHjefCqoRxcDDyedo
	 xifjQnvPp0qTzisW326A+t0uTgEEkpTCbrK0mlhBmlz9q29c2UtI0SS9Z7CjJvQkQpH2i
	 CqCFC1iXyajVJUVuR0JdyXGgaViCuCow6SCPqx8OuWiKUCjGZiVUbwfPh+AHRscOp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043292;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oJPP4z2WE9v9glDbvxy42DodVx9zdhkilBGipFNeu/s=;
	b=y2ItEEzof16EbcZevhGZG5R119zZtpQ/Aelwn650v0tPDrcRFXQaWs97aVYOffE522+k
	 AVdVkCbcpi3s/JDlky8X4XWij7S1NkqiA1b57XuzHzJ1wny042rn8NDV4bk3AjWlUsIuA
	 2wcWykkWkAyGoD5FMaHPuZR6UWkjuY/91sj7lKw2CPle5+XzHxwDRKP3rrmhof7B0aWMY
	 WGVZIsb8Inevqkg4LKhVMh5/7qrTrTJ46nY02TJEJNgM47UVRBNikkytA2SDngaZnGTib
	 0Sgvwau9vqgebKUiurd/9xf1J5ChuDfIfA1y3uXI3gmRRe8Ai0KZWDmCJVU1WFAv9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H6Y5hRvS;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF148606A31C;
	Mon, 30 Nov 2026 12:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF148606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H6Y5hRvS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oJ
	PP4z2WE9v9glDbvxy42DodVx9zdhkilBGipFNeu/s=; b=H6Y5hRvSc/imN7axJh
	6qZqpDcxprEuGcwT7DnGhuImobLnP7au1HxikL46BtPofnxCaGZkRl1l7WZ9Ffot
	08+nPAz+Z3aG6pcXDWxCrLxjrJv9Kn/Ef2EAWdeUYuy2hBsnGs4qrAEjtB05c5TI
	wllw/sHBATRkuBRsaRYjsGUAU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3X7D7cQ1rKgckJA--.11455S2;
	Mon, 30 Nov 2026 20:54:20 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: olli.salonen@iki.fi,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: tda18250: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:54:18 +0800
Message-ID: <20261130125418.76659-1-hppiscas@163.com>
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
X-CM-TRANSID:QCgvCgD3X7D7cQ1rKgckJA--.11455S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFy3WrWDJF1xCw1DAwb_yoW8Jr17pF
	sFg34DAF97Ka15tF40ya4xCFyrC3Z2qFW7Crn7W34q9FykuFyfCw1Fqa13ta98AF4xCrWj
	q34UWFySyF4DArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsiSPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Ry5gmsNcfz8JgAA37

tda18250.c initializes an I2C regmap using devm_regmap_init_i2c(),
but MEDIA_TUNER_TDA18250 does not select REGMAP_I2C. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 148abd3b5b14 ("media: tda18250: support for new silicon tuner")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/tuners/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/tuners/Kconfig b/drivers/media/tuners/Kconfig
index 0c01b02..0879c35 100644
--- a/drivers/media/tuners/Kconfig
+++ b/drivers/media/tuners/Kconfig
@@ -216,6 +216,7 @@ config MEDIA_TUNER_TDA18250
 	tristate "NXP TDA18250 silicon tuner"
 	depends on MEDIA_SUPPORT && I2C
 	default m if !MEDIA_SUBDRV_AUTOSELECT
+	select REGMAP_I2C
 	help
 	  Say Y here to include support for TDA18250 tuner.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

