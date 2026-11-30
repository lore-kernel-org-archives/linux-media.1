Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042564;
	b=oGkCxPfPU+zMrkf6J6Sm1mdau5WkaDCeitgx2siRDMNqbJYfBA9uwWD96eNyNRsftTSO
	 k5/zOew1Mf3kM/DOYu/4z53VxfJnl12Fg/j215mhPGoJXXtniOR7VMhMNRKIgHpURtKjM
	 scrcdmKWivGeY1teQ4mthisetXEWxj2f2jEULA5m++AWh75MC3E6FKZAMGVbLWior1iew
	 6r6xLsAB8a0Ws3PZpackEG6Va8AVthXYrgppJ7AyT7S1R5vMCVN9deYyDEuIhKLsfqQsU
	 M+51GG6NLhclL+BcFfDfIUYdMVBb2FLYNiZeSkg01BXD4tDOPHV6q+GUeUvxBln6PoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042564;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RQu3pm8pt1qH13i42fAAE82db1u5hqmqIeqxhQqNY0s=;
	b=2JyjwnoMe8N+NVjZm7yLOrKsKfYl66cPdFm7O0vDnlYU+JsE3U8hEYJ+BoM1OH3DxQ2W
	 u6Goh0k9gFQnYmsEIoGvddZOm2FGrYS8eqdU+8seonP0S75jJRmqQiXiMCLLLgLGce84m
	 HJEwN/A9lu97mI4RnrUTzh8RMSG6Bb6m+nk/x41kal2utqdC5b8+yfDeOSk5aQidkPyL0
	 QExMBdQbIZ4NaBnEAsgfa2rfJxv9Tw3cslff/StZSUbAoxWYmyWJ7uvGJCoBCE3g0auN9
	 x7NIt4c5jPhPbYqWhom4LyUctKMhKtVWWRKjgglMRlrzmefNPWVg5szHup/pm+3WE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gZCPe5aw;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A856606A31C;
	Mon, 30 Nov 2026 12:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A856606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gZCPe5aw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=RQ
	u3pm8pt1qH13i42fAAE82db1u5hqmqIeqxhQqNY0s=; b=gZCPe5awIYNm6Q+hH4
	26UwVAQ9AIeteiuLaopIE0fzKyw3jdDKYgOpt9lPhPo5AyYlUJP17/zu8EaGrQY3
	DeJmf//AXRD6ekiSZlHjZq9Z+v7a5VE1Alc7JygXR9TkdfgawDLOLFSu2nHtZRDV
	cY/wZA6+mWfghUH3/+/jT2mSg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDnph0cbw1rwLkhIg--.36958S2;
	Mon, 30 Nov 2026 20:42:05 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: detlev.casanova@collabora.com
Cc: ezequiel@vanguardiasur.com.ar,
	mchehab@kernel.org,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: rkvdec: select GENERIC_ALLOCATOR
Date: Mon, 30 Nov 2026 20:42:03 +0800
Message-ID: <20261130124203.74167-1-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgDnph0cbw1rwLkhIg--.36958S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry3Jw43tF1DAr43ZFWxtFb_yoW8JFyDpF
	s8K34xAF4kWw4jqr4DXw1fWayFyanYvFWUGr4vq3W8Zr93ury7C3sY9F1fAr9rArn7Z3y3
	G34FgFWUAF4YvrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h0ByWsNbx1RmgAA3k

The RKVDEC RCB/SRAM implementation calls gen_pool allocation and
free helpers, but VIDEO_ROCKCHIP_VDEC does not select
GENERIC_ALLOCATOR. Cross-platform compile-test configurations need
not enable genalloc via the Rockchip platform and can therefore fail
to link the decoder.

Select GENERIC_ALLOCATOR from the driver that uses these helpers.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e5640dbb991c ("media: rkvdec: Add RCB and SRAM support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/rockchip/rkvdec/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/rockchip/rkvdec/Kconfig b/drivers/media/platform/rockchip/rkvdec/Kconfig
index 5f3bdd8..1617012 100644
--- a/drivers/media/platform/rockchip/rkvdec/Kconfig
+++ b/drivers/media/platform/rockchip/rkvdec/Kconfig
@@ -9,6 +9,7 @@ config VIDEO_ROCKCHIP_VDEC
 	select V4L2_MEM2MEM_DEV
 	select V4L2_H264
 	select V4L2_VP9
+	select GENERIC_ALLOCATOR
 	help
 	  Support for the Rockchip Video Decoder IP present on Rockchip SoCs,
 	  which accelerates video decoding.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

