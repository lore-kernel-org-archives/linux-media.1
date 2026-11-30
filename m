Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045509;
	b=XLQQ8Yi0aj1btrgO7qO5F4QAF92j0OBo/scRVC4C5AYPHsi66QO7Feyy2ZNIEx8NHYbV
	 xuZovwgRMnVaRxdsEClyO6acWazODyaCcWI2qCyuglQuBRjutrHX8cwSgWoSziz6aZogt
	 12EbINHFfT3LpMP9l2IE3E92qnuJYGGuxJuSiTy6avTWDbX0QfypoGBNNboxD+c2hOrjy
	 cqtReNMLAbLiHKHD/+X/091emidumIuUNt72sZpQFj0TkaFkmyRJE/au/8lcmlULlFtU6
	 vg6is/eBplHtVnCUq3noNcw2pnx6P8oK2hAimGj1mDe/BI3BBwX5UW8GQk5rWziYdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045509;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NTYQeJFcDXgDc00PBwXt5QYKCIwT+hLbyQZ2PGaYcTY=;
	b=nvlIO5zshmg3se1u4PfUbsD5Cr/Ka6JkWht8KljYex6ze+6TnxeiTLmcxEmt7j0f/bJT
	 uy3W9bNA5WInDOv0yduFMhjhXV8eLRwMSuez4n0LFcSXlwo0GzT00xJXWrVbWRWj15upi
	 lYQ9k0n07HpuHWfW5ELPLwc+m9GSqnOYDDu+fO95RoPjxCaNXqjmD6FN+kmvTgw9ksBWL
	 ovuFSqFGzEm/RLrBNfFEyTBX7QM6S7mq2R3MXcFbARJuV8yQXBXxpGVBDdy3S2MTtdjzh
	 IflDmKYQga/LBvzVMPb/fRYhaJTHCvHEI1HjvLtnpRA8nb1kYY1SX4iS/tNIBIytIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L+RRTzqH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12C7606A329;
	Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12C7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L+RRTzqH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=NT
	YQeJFcDXgDc00PBwXt5QYKCIwT+hLbyQZ2PGaYcTY=; b=L+RRTzqHxmMXMBfb32
	JEnQOjwB0630tOjArmKC60yxXH/QY5W1VoYi4/9WKnG0Pty0/KvYHvusIdP3qTIz
	L1brMRTS26ZwiiD67AFvyXi1RcAPk03A4+kPS85Q5MUP50QxVE94jsZiL+sLLpHe
	iteV+n+V4+gRDzVp7YVhYJlZU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3P1mqeg1rj+JtMA--.59849S2;
	Mon, 30 Nov 2026 21:31:23 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: y-abhilashchandra@ti.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: ti: cal: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:31:20 +0800
Message-ID: <20261130133120.85015-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3P1mqeg1rj+JtMA--.59849S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw13AFW5ur13Ww1xGFykKrg_yoW8Jry8pr
	Z7K3yfAr97G3yYya1jya4fuFW3uwnYqFW7uF93uw4kuF98CF9I9w12qa13tFyDJrn3G3y3
	WryFga1fAa1UZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRRbyPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gvmr2sNeqtGVAAA3J

cal.c initializes an MMIO regmap using regmap_init_mmio(), but
VIDEO_TI_CAL does not select REGMAP_MMIO. The driver can therefore
be enabled without the required register-transport implementation
and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 65ee4280f19c ("media: ti-vpe: cal: Add per platform data support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/ti/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/ti/Kconfig b/drivers/media/platform/ti/Kconfig
index 03df561..e0fed67 100644
--- a/drivers/media/platform/ti/Kconfig
+++ b/drivers/media/platform/ti/Kconfig
@@ -24,6 +24,7 @@ config VIDEO_TI_CAL
 	depends on SOC_DRA7XX || ARCH_K3 || COMPILE_TEST
 	select VIDEOBUF2_DMA_CONTIG
 	select V4L2_FWNODE
+	select REGMAP_MMIO
 	help
 	  Support for the TI CAL (Camera Adaptation Layer) block
 	  found on DRA72X SoC.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

