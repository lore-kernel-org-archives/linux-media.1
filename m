Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268954;
	b=PmVSC0FVOzNf5kgCUDA6xfnCvJLpo9Z2G8gPuIBOIR4MV6SWqJ7AugfRmh1MFR/lgvWx
	 xUD/sC2f5hQCnuBLdhC3MByTelVK9ZXOp2hknHaJHs/iyj10iAd948jYJr/1QdCA3gEPV
	 Zh9Ilp/Y6qu4Te+lDQ4Bi8M3XwQPRX2U8/ljwtIgv8S7ArpaC+ccWAeOfxoGiIRqMI9iT
	 e1ERLJ56REpiVFazygoncxzNLcjoahsTmQqNteTzRmEW5nDTVXHYfY3i+voGHwbOc5C6G
	 cBfzqOoXsKO4cV665SeoYvxaV8BN8XxIU7oAF93+zEGKO3k6iXpoh92Hkle79CnYGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268954;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9I8UE2JjapjWjZ6aFpO8GVQMfqC+rqsklAxt09fSqZs=;
	b=oRs27H4fDzJw3ZGLOwGBxzrql4kKA1S2Os7bbKWaXN/JhFvo+3kvrBTFdPdlky2qTgYV
	 yvCJF6rcrJNnRF0+XUqBJKVvm/OhhRsc7xPNXhQXkT1ag0fQJWcyRxOLAA3jPpgrlHuv6
	 N+d1lWJ0luppQeawiAWW0kweDeZpuSIG8ueLZoEzKCJOicsXY/Lle1hJe9sBs71cs5Y/M
	 X7MkyMA5/QvA/zimvfFpLHhEvZ9gI/SRTMfXPpBWm+3yP98keXUIgehp3frC3CDo74BBH
	 jt/M0mGsfnu8uKR2E27B3ep33//WWJzaaFPfDOHF2BSCnirJnrvpSLGJ2P0IZ4LMpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DVMrZl4Z;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF50A606A322;
	Thu,  3 Dec 2026 03:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF50A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DVMrZl4Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=9I8UE2JjapjWjZ6aFpO8GVQMfqC+rqsklAxt09fSqZs=;
	b=DVMrZl4ZUSr6yBS5JCnTw+EwTYaE7jiefALLR0PQcrKZUqgzQt+kNztaw6BPGG
	NQ/6OBHkexTHQBMe0h1ArwAUCu9LyqoN3XDEKGQSky76FpT6XLBATjmPL+NlU37Z
	ph3FKmy812iz3brIjVCKjVnBzXN3USlPofd85aV1utITI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgB3ohmL4xBrzJgjJA--.34865S2;
	Thu, 03 Dec 2026 11:35:40 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	y-abhilashchandra@ti.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: ti: cal: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:35:37 +0800
Message-ID: <20261203033537.58786-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:PSgvCgB3ohmL4xBrzJgjJA--.34865S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4rXFW7GF45JF1xAw4Dtwb_yoW8Gw4rpF
	Z2k34xAr9rGw4Yyw48JF1xuFWrCws3XrWUWFyfuw4kur98WFnru3y2yayjqF9rJrsIkay3
	Wr1FqrWfAF4UZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCALiUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Qz6w2sQ44yomgAA3+

CAL first looks up the PHY control regmap through syscon. If that
lookup fails, the legacy resource path calls regmap_init_mmio(). That
call needs the MMIO backend at link time even on systems using syscon.
Select REGMAP_MMIO from VIDEO_TI_CAL.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 65ee4280f19c ("media: ti-vpe: cal: Add per platform data support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch.
Previous version: https://lore.kernel.org/r/20261130133120.85015-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/ti/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/ti/Kconfig b/drivers/media/platform/ti/Kconfig
index 03df5617e99df94dabaa0de49f1becff314a613b..e0fed6744334e8f59d73318902eb089305cbc7b6 100644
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

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe

