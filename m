Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268909;
	b=3lFujsHg5SRu2FcC92QApDyyAZ2sNL1VKFR3DE9ziMgJi5gS6sNTlqb026OEJM7zMaPU
	 52qcvqqvLL0V0tcDw86PcUtaI5nrRz4HGm3VJvktjWoj+csmgNEUe1wr9wYiPbWhquLXd
	 2hTLVzflMg1Fy6fOlYOM9bbOmO3Xl7CCxcs9uf4jmQO7xfbJVc0Be01aHOlgLdFEXpJfW
	 d9v8MhHnvgfaCZe6HVd5QFg2RqobniL1DE7wqSTN0Tn+VzTdI5/NraYZgf1N9VwPhTX0n
	 jJ3NhHAL9qwsT+lUqOAP8rkAnkTRlt6dstXEk8B6J/VbwNptLZQr5ixKoxzZ1o+ow2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jTjy2cKKRL7JYj1do7S4DOgL+jh9ziFlEtKQ2zi7Mio=;
	b=Yqc+Qiz4u3hJ7KkghYPVXmOlmRm4g/dg0hHN6QYRR7/gNr9o+5xSvg0et0YIQg7v98vE
	 ujEcztKJncmiw6sCsk2Sh1ZVHgs7YJ6VpMgaSvpRUREfKMpCWskOPs3Hy9p7iJ5FOSbwP
	 6G7bAVeMpXN2DJhM4HjyEZKVuAjc3AmvEC6YjQuYWc96wSyPoIes0TI4rstA2vQKK2WcL
	 g5j50A/7tFL0Y+48rxhJf8L9qyK6AqJ6sDEbI5eU/THDkDrrg1IClkTqJQu3LgwC4ETOB
	 0UCI6a9P6q/QDL9BFmWqiPB0dszXX3gX7n49oF99fQpRUzDVT8EcA+cP31RjPPgrmLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZT+XfPgJ;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9FD606A322;
	Thu,  3 Dec 2026 03:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZT+XfPgJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=jTjy2cKKRL7JYj1do7S4DOgL+jh9ziFlEtKQ2zi7Mio=;
	b=ZT+XfPgJX6EddFkGhwPSsJ2Y4dRL8iWH2KvzVkTmbUpKFFevA9aRWFVPiVAozC
	n2wldAP+swgSVNV+BFhkaRR5T+Nd0CdJk4EdAfeaTNkBFo8paCJoLSwD+zDI4IJY
	VJG3f5ZVFvHAgIEUHnRSSuQM4Fof/oa0LY2NkZdOzcxso=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXf6ZJ4xBrcgpAJg--.16247S2;
	Thu, 03 Dec 2026 11:34:34 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	mchehab@kernel.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: meson-ge2d: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:34:31 +0800
Message-ID: <20261203033431.58268-1-hppiscas@163.com>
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
X-CM-TRANSID:QCgvCgDXf6ZJ4xBrcgpAJg--.16247S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4kGFW7uw4xArWDCF4Durg_yoW8Xw1UpF
	WxKa47Ary7Xw48Kw4Yva43WFWrAwn3tFW7Gryruw1Ivr98ZFnrCrWjkayagr98Ars7Aaya
	qFWFg3yavFWYvFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRME_ZUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QrpsmsQ40qXQAAA35

The GE2D driver maps its registers with devm_regmap_init_mmio(). Select
the MMIO regmap backend when enabling GE2D so that it does not depend on
an unrelated driver to supply it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 59a635327ca7 ("media: meson: Add M2M driver for the Amlogic GE2D Accelerator Unit")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch.
Previous version: https://lore.kernel.org/r/20261130133037.84849-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/amlogic/meson-ge2d/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/meson-ge2d/Kconfig b/drivers/media/platform/amlogic/meson-ge2d/Kconfig
index 312c4169e3c23dadcfbdb71a707b610abf4196ed..ba51bd679194d106e1875fca8372a70441e327e3 100644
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

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe

