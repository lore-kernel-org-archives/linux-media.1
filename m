Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137231;
	b=I8dsKpWW8DgtqFyrbLTlwjwM9ncnNqpxwYvvHJQI2OsQEv2gKWOf98x20mW6xgEBFJCu
	 pyDd3yIHFiZUGa9GdruQkivvZ3QWejxA7yWA3YN2s+EDhXx80fcEHIhbLsxnT2Lv2ctWq
	 8q+Zc8byCG+X5qCQI/1mUu9quLr55AXPCs/wnO1vHIiaR6Jw3VdyFojwb79jpaeek4iuY
	 V4FsSRNhvk1hf3zA3Wmoq/Xgv2CCAusdgjNZSYmWnQ3AzoWHb1/Fnz/27eugSWUrphsQD
	 5jPfJrt9Uz+7pAjUZr81kghCeIUjqeIyW77a1T0SdXDzecIMfHPCjtuAcDdc0ZeK6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137231;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w56xJV3JC9bIn9QifjF8Coi4Lkc+P3OzZx02Bsoqgno=;
	b=NnEGCjYe3Qbq/U6ps5rpExWEzAma0tybX49SoApbqZQRkq2p03sM2RIlTNm+QC9V+JGG
	 t4KX/NOdmJOyEB1mnk+w40YfL7BzEkMUU/jsbD4Yyxqcv9RwAtKytKeLBDFlSU3D//QyE
	 DVVU2y9xdsrJYG+KGD5ir3hBNSkPEI3Xo6k5dG45/dQ1Z+o8hYFqnog9YNeWiLg286a4G
	 umjo+n6i30rPgaCR1A/bfC3riMQZPMO7sykYIph4KnGvtpi1jCv5sGPr0y27G4POb4W5m
	 Yo9S4RBW+wjC9ZRBDBgS0swsU+mRWPoBwl+BRw3HNsLInUDDvrGX+fMxSz8HemMh3Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p4T5O1mt;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2602606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 15:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2602606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p4T5O1mt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=w5
	6xJV3JC9bIn9QifjF8Coi4Lkc+P3OzZx02Bsoqgno=; b=p4T5O1mtqqmTYj01RZ
	YkulcTdEVvsX2UMjhyeSgMHi/La/EdvSBGKu4rqCNFCqDJLzmKvY4DNikKvWa1Zz
	6jryWXTCPudYuKWW+dBM2Zi8bUngqIdMjiUULfYU/yyRAnkNGmvwkJBAVKHqVq6A
	84JKQ5eXwP9RQgROzwksjXCF4=
Received: from Ubuntu26.04LTS (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3vzbe4A5ru+WWMQ--.34971S2;
	Tue, 01 Dec 2026 22:59:42 +0800 (CST)
From: Jiaqi Shi <shijiaqi_develop@163.com>
To: linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev
Cc: slongerbeam@gmail.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	Frank.Li@nxp.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Jiaqi Shi <shijiaqi_develop@163.com>
Subject: [PATCH v7 0/2] media: imx: staging cleanup and remove frame interval monitor
Date: Tue,  1 Dec 2026 22:59:37 +0800
Message-ID: <20261201145939.840441-1-shijiaqi_develop@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3vzbe4A5ru+WWMQ--.34971S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry7uFy7Gry3Zw17AF13urg_yoW5JF45pF
	WSk3sxC347JFs8Zr1DJ3W7AFy5X3WfCaykKwnrX34Fqa4rAasxXr18ta48tr98Jry3A3y3
	ZF15WrWUWa1jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEHGQDUUUUU=
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbC7x-NIWsO4N+c0AAA3K

Changes in v7:
- As requested by Hans, do not export the frame interval monitor to
  v4l2-core. Instead remove it entirely: it is disabled by default, is
  only used by the CSI driver, has no documentation of a real use-case,
  and its private controls/event have no standard equivalent.
- Keep the legacy video node control and format handling removal. Per
  Frank's review, legacy_api is left enabled: the remaining legacy-only
  ioctls (STD, frame-interval) are outside the TODO scope, and the MC
  path does not yet implement g_selection or SOURCE_CHANGE, so switching
  would silently drop them. A full legacy removal can be a follow-up.

This series cleans up the i.MX staging media driver by removing the
legacy control inheritance and source-dependent format handling from
capture video nodes, and by dropping the i.MX-private frame interval
monitor.

Validation:
- allmodconfig build and sparse on drivers/staging/media and drivers/media
- checkpatch.pl --strict is clean
- i.MX register-level and hardware DMA paths remain untested

Jiaqi Shi (2):
  media: imx: remove legacy video node control and format handling
  media: imx: remove frame interval monitor

 Documentation/admin-guide/media/imx.rst       |  31 +-
 .../userspace-api/media/drivers/imx-uapi.rst  | 125 -----
 .../userspace-api/media/drivers/index.rst     |   1 -
 MAINTAINERS                                   |   2 -
 drivers/staging/media/imx/Makefile            |   2 +-
 drivers/staging/media/imx/TODO                |  13 -
 drivers/staging/media/imx/imx-ic-prp.c        |   1 -
 drivers/staging/media/imx/imx-ic-prpencvf.c   |  11 +-
 drivers/staging/media/imx/imx-media-capture.c | 418 ++++++-----------
 drivers/staging/media/imx/imx-media-csi.c     |  72 +--
 .../staging/media/imx/imx-media-dev-common.c  | 113 +----
 drivers/staging/media/imx/imx-media-dev.c     |   1 -
 drivers/staging/media/imx/imx-media-fim.c     | 431 ------------------
 drivers/staging/media/imx/imx-media-utils.c   |   9 +-
 drivers/staging/media/imx/imx-media-vdic.c    |   1 -
 drivers/staging/media/imx/imx-media.h         |  21 +-
 include/linux/imx-media.h                     |  25 -
 include/media/imx.h                           |  11 -
 18 files changed, 181 insertions(+), 1107 deletions(-)
 delete mode 100644 Documentation/userspace-api/media/drivers/imx-uapi.rst
 delete mode 100644 drivers/staging/media/imx/TODO
 delete mode 100644 drivers/staging/media/imx/imx-media-fim.c
 delete mode 100644 include/linux/imx-media.h
 delete mode 100644 include/media/imx.h

-- 
2.53.0

