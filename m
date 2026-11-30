Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045896;
	b=mqm10VflbXyeKbjCXBmOeeFvmOR8+j8KBxfx2NlvUoJScbJG8PadCElCYtXoimfWAX8+
	 esDan+Rj2VUMhKVA9tNoYCEiRSuw46R3A7pLH8kRovIWhhe2DuCEaEk86YfcMfkOPLjCe
	 pS4+vo2E/n8slsAjUcoVpqFflR3okp+Drr7bQowDZ39TpPshAV7m2igSL+JzYTEy0NHKv
	 0e6LcUrOnLtq6xDsGJePBtXncdS33iEx7CnVRziqOBIFojmUMv2/ICETA4ACgz1rfAi5b
	 KYR97DBoYAVzEKxePJpQbc+M0GWM1g+MPXPXFZqGs69KKiO9w0wEziLt0HvlD07Xzhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045896;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IDJNjyreawOb/QOVewntdUhcnFO2qIPvt9ll/bleZis=;
	b=bB0rlj9WbV5M6mD6yzf8xamf/sdRJn9R6BRQw/++sNm8xjm3THhMhJgk15UgmhHtxlHN
	 /t79Z2ectM52uQdsBvEHfcYEk2puPTwyedkG5oDHQ5sOTuXs3E8bdEyclP2s3zXUejUFx
	 EyuVi5Fc9X2feBHya1vdok6+gdRTSlT73i7Uzj9Po09KNykx/8tCOx6LEnYYDqzwfObgO
	 cCEtaEtnuejEmvjYTmzXJglCnG8DQxDfiZ8QPxKHRQAXKxjnZQELhvKTdWbrXpqxo49TY
	 a6aACPLuKjbPqGUtMaN8JLE29V1qwjMlTfa9fjYWhJlsMccWRDyOL4Qhmqtc4Fo9i5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UbsDeOeJ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D475A606A327;
	Mon, 30 Nov 2026 13:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D475A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UbsDeOeJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ID
	JNjyreawOb/QOVewntdUhcnFO2qIPvt9ll/bleZis=; b=UbsDeOeJSRMGXrfbML
	xYprmfLLU5ITeksVGAzhHcn6/P+t9xtvc6Q1TXAL2a+3+3pEGJR+jnKxTi8v38/Z
	JeUSMUHCuhyx+AEBR0X204KG/5BqdRX/NmFKHW//rOR34C5oTo8tl2qXIzrafNkx
	SZIOk2EhgqojITvlmWWoOxInQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wC3E2wffA1rYssoLg--.19777S2;
	Mon, 30 Nov 2026 21:37:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: kwliu@nuvoton.com
Cc: kflin@nuvoton.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: nuvoton: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:37:33 +0800
Message-ID: <20261130133733.86797-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wC3E2wffA1rYssoLg--.19777S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFy5ZFy8tr1xCF4fuF1fXrb_yoW8JFyDpF
	W5Ka4xAFyxGa1jya1UJa4xuFW5Aws3XrW7Wr129w409as3AFW293yjyay5t34DArnrJa4a
	g3sY93WfAF4YvFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRmZX5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QBFDmsNfCDIkQAA3F

The NPCM video driver creates MMIO regmaps for both its VCD and ECE
register blocks, but VIDEO_NPCM_VCD_ECE does not select REGMAP_MMIO.
The driver can therefore be enabled without the required backend and
fail to build.

Select REGMAP_MMIO to provide the backend for both initialization
paths.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 46c15a4ff1f4 ("media: nuvoton: Add driver for NPCM video capture and encoding engine")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/nuvoton/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nuvoton/Kconfig b/drivers/media/platform/nuvoton/Kconfig
index 40b36d1..490e9d5 100644
--- a/drivers/media/platform/nuvoton/Kconfig
+++ b/drivers/media/platform/nuvoton/Kconfig
@@ -7,6 +7,7 @@ config VIDEO_NPCM_VCD_ECE
 	depends on V4L_PLATFORM_DRIVERS && VIDEO_DEV
 	depends on ARCH_NPCM || COMPILE_TEST
 	select VIDEOBUF2_DMA_CONTIG
+	select REGMAP_MMIO
 	help
 	  Support for the Video Capture/Differentiation Engine (VCD) and
 	  Encoding Compression Engine (ECE) present on Nuvoton NPCM SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

