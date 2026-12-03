Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269059;
	b=Xa1L12PQ884apVScndIJO+9aBONGO5+gL15pABpbcom8bQ4LMkHm/klv2Es4PFzcxOBQ
	 sw5YaoK0Cajz6XMUjwzQGR+gK6wxbj+hhDmWqK6sNxhgVvzk7+S1sDOZlOrwRjeqWvgF4
	 a93FsrtJC+4WUMm3wuUQ1BFHVDcd8lFE6It5TOo+LUn4zduMmRsM4Ybg0ltHk1sFSUYle
	 KpDmb6gnjYh4F24GNKmpfEyBksHImWN9mOMaBplmTZgqmFdDyM7aHCzzvtPzU9KWO6zc1
	 67VTQ/BjuHY1RQFCMQ8RcW5OX5/h2T+u7gsMm1McLUlfqzktxwg/4QcVH4oXgrcqyDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269059;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nhwAd2QT/Nh9Fwklkgdy/CBehO6Br7DAs7iM3xqzBsM=;
	b=K4MezVr+O6uwpx3Z2Hpi4yUv2LuOgoFPGcGgbfEq4QkjZgxmyFuI6JVCC543u23o29AX
	 XP1DEijr53vaee/Mv/+ZzI92cTIVpr6rVefIWMQpU8/O5MtX2PQdYO90L8gXbW5kI7AaZ
	 jhoEmIg2zPMHifHCoSfW1YPlbDOt6cCGJ4xYnnqPA2v+9tygBph2mPQhV9qjFkhUH+9JK
	 x1XCgIZUR8nPX9qho05qTjRMaCrCdS4ZKOfJJqYSvjIJlqRbQYZey+loRMfWYoWM3LXv4
	 tXI78w7HUSEBRRC2qMa615OWAkm2ijHRYxcOOKw0zbwuvO+TYtzRmBLDf2DOdjgS9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="f9/pl0AN";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF80606A684;
	Thu,  3 Dec 2026 03:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF80606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f9/pl0AN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=nhwAd2QT/Nh9Fwklkgdy/CBehO6Br7DAs7iM3xqzBsM=;
	b=f9/pl0ANvhcYyKQyCiU+k5q4e3T1FJC2M8rY5LXL4sne3h3qCNQLH9mi7AjMf8
	gNiJeyoD61JVB/BVDl0QTJLrvT+QtbGMWh834joOHDmfYF96TmmuVTfFat1SDjFs
	OfcyUKWYsFnHYdKPRhENRVlpJHd3Llgh0TTHaDUfQaBVQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD332PL4xBrRXMFLw--.3852S2;
	Thu, 03 Dec 2026 11:36:44 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: kwliu@nuvoton.com
Cc: Pengpeng Hou <hppiscas@163.com>,
	kflin@nuvoton.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: nuvoton: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:36:41 +0800
Message-ID: <20261203033641.59276-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD332PL4xBrRXMFLw--.3852S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1DuFykKrWrKF15trWfuFg_yoW8XF1DpF
	W2ga4xAFyxWa1rta1UJa4xuFWrAws3JrW0qw1I9w4kuas3Zay2g39Fyay5t34qyrs7AFy2
	9ryF9ryfGF4jvrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRwa9cUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gwL02sQ48zLPgAA3b

The NPCM video driver initializes both the VCD register block and the
optional ECE block with devm_regmap_init_mmio(). Select REGMAP_MMIO to
make the backend available to both paths.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 46c15a4ff1f4 ("media: nuvoton: Add driver for NPCM video capture and encoding engine")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch.
Previous version: https://lore.kernel.org/r/20261130133733.86797-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/nuvoton/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nuvoton/Kconfig b/drivers/media/platform/nuvoton/Kconfig
index 40b36d1be8dc3d36c23f6645227be60bd707dda2..490e9d5515baec25fd76713560ccd0983bb4e264 100644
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

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe

