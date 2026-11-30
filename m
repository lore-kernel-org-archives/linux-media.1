Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045484;
	b=2MYX/6oWYByPS5M2VP7AxmUHct6Ok1sei/8wdSxJF/o2YLxTVs1aIDzF6Pe+Mz66v8lb
	 58Afre1Kekzils+TPA+T8QCZKMiYBM9RkdMN7V5BJuLOXwOH+ajF5xEy22yrJpPANFbDm
	 9CyeH5AgnuMRcDKQdg2AKKvMy11fKtl59qYXN77MoHJj66vIB05KKx2E+iQC6q/o2v2+0
	 eZJRXB1CbbgNFzZjwZUB3mhE/YJG727OB+182OFycC0vptnoCP5DKh0p1ivF1wv4COOY7
	 o7Dh+qgkNy7fYB7E9m2R3c3E6AC5ZDCETdzIamh7+5luf0SbDBJGIBWnKzWesp9XbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rHZsoYbqOSHXZMxfaVYuIU6FBF/AOnJu5QDfSZ/zey0=;
	b=c0bxN3ASEJuPUhQ6GdqedwMR1x6FjDKIcpraAb19QYqHogvcGgw1e3P/zZ6gzP9P5q7p
	 Ru4ZDvG8iWr5GKsxggN0iFsJyzX1YfCkYy4FkZ3MFWztq1rojOU0ZSWhDOSfcLFyTlJyg
	 oA83zP/XIheL2SnsCEf+RZ+DUWtDU8AUZZteFE7MEERCygm4byVqbyaPniK00cylx8SnH
	 jyEyjUdo7G5C8JaTUQx5TOCN5zfrzSUgk7yKY7TEjYFQsQIw4EdxiCI/ku87uzRRkbY52
	 PvoQWRqH1uzJPVf/fW9fh9ggXWtZFrI953uBIvV00vUWIFMuM87f/CH0WTxXgYl50mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iNETuPVj;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139F5606A31C;
	Mon, 30 Nov 2026 13:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139F5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iNETuPVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rH
	ZsoYbqOSHXZMxfaVYuIU6FBF/AOnJu5QDfSZ/zey0=; b=iNETuPVjpllS/5fakF
	hqEhWmwDWS0w0bmoIQlwKhA0gchF6jz2m08sSXRiIdwFeUz8Ebw6zbCSPtprUeq3
	LHvsEczHlD8U2vFLstJ+vv0w4PpKdmej83GZ4vL2l/1wKl5+QWoMDoQuFCJKhaGn
	h25v3sAgzDIAgY/ILpgmi55p0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wB3n5l_eg1rRi96Kg--.59491S2;
	Mon, 30 Nov 2026 21:30:40 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: mchehab@kernel.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: meson-ge2d: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:30:37 +0800
Message-ID: <20261130133037.84849-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wB3n5l_eg1rRi96Kg--.59491S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CryUZr43Xr13AF4DKry3Jwb_yoW8GFWxpr
	Z7Ka4xAr97XrW5KF1jva47uFW8JwnaqFW7GryrZwnF9r98ZFnIk34j9a1a9r98Ars7Aa1a
	qrWrKanIvF4DArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUb2-bUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QDcpWsNeoBwFwAA3v

ge2d.c initializes an MMIO regmap using devm_regmap_init_mmio(), but
VIDEO_MESON_GE2D does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 59a635327ca7 ("media: meson: Add M2M driver for the Amlogic GE2D Accelerator Unit")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/amlogic/meson-ge2d/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/meson-ge2d/Kconfig b/drivers/media/platform/amlogic/meson-ge2d/Kconfig
index 312c416..ba51bd6 100644
--- a/drivers/media/platform/amlogic/meson-ge2d/Kconfig
+++ b/drivers/media/platform/amlogic/meson-ge2d/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_MESON_GE2D
 	depends on ARCH_MESON || COMPILE_TEST
 	select VIDEOBUF2_DMA_CONTIG
 	select V4L2_MEM2MEM_DEV
+	select REGMAP_MMIO
 	help
 	  This is a v4l2 driver for Amlogic GE2D 2D graphics accelerator.
 	  GE2D is a standalone 2D graphic acceleration unit, with color converter,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

