Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047625;
	b=4aAEt0Y4tOj5JNZn3IR8aSJYKQBZK8hWeFZKaa/nAGuGdzrAUDwwIUXmuBcrNRff6y+m
	 TYmwztwFRrlDHd1MEAYJsHphTmkFT24qwvw2t7OkwHCegv547LiTlJ56h+eZ5HxxiT3OJ
	 mHPDYSXIETEJXBtE4Gsx7kuDe4wVQro9C1lPkbxlXnm0wpCYEcEUo3wwjFpDIdCYQ8XGa
	 zAs12euipScxPHy9hruoQ0kT4fkHkEkzD86ChimO12HuduQiQKu4+7SHRqI4BHXJOeE/u
	 VYR+Wrsr61TtnxcKFvArqPHXFvxU7eqoxmUT0Lqd88fXw6vnLgMD002OucGatrXuy7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
	b=z4vtNUWAWYc8yu39uxCfSn347qDvwPAlqI2U9Q5tOHDTu0WA8soIQfRlhhdvSUHuKffo
	 cXg35/kqb86Ov7w2MjFdg7uroV+DsGRo0MUaZQV83KI2QUriEbhMRuNRQeMURjY20k3S3
	 PZDTMbhNLFtMSMN48RdL/6j8t5z6/6FwsFArlGsCc3kgO4PsS9pg4DuaM4IxWlor6vYQe
	 wKCQ/navzUrR9rlfD2p3kK4PyhKzEZ6axTGlJBVyOl1o3dB8bRG+Tf8ozurSJ2qWAYqpe
	 Sy+k7I4s+/WJekKffwDqPf/HHlSHwdjcv71AvpdCnIMTCZXeUWRglCOwcn5l9kHjNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tuf06n/Z";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDC4606A325
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 03:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDC4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuf06n/Z
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso921945ad.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047624; x=1797652424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=tuf06n/ZMYHt0HDSD1D4r7Q2K+yra/Y0Rq4u3Ee7x4yApCNo0lMJOCkslv5holhzVI
         XwJVluPTjL5EDdqCL83lnnAtxGPM09DcW0xYaYZSBfwN65PUO4onDOozxMAT5WE3nUTM
         ekKVHV/FRWGu9fnTuAjEHvOY6T37cjjELLS95eaCkED+kOYaSoY5GyOvsetm+2CTTDZc
         MBqxKWnJUfmPQMEoHHKGFRwYrCiyoLyFktB+Ehq/wHCjAKsjs4KzCbAqGbr1xA9EoDox
         WTV3DlxMt3KHB2B6OctRPffBguC2hHxL/UgvhkXKc9jBqzAywIDHE5+X/rGnZw7/qhaD
         0gSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047624; x=1797652424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=az/CDpQL6g+d8r2czGRjfhZWXF+NgZHYdEGorLjX3+dZ5tacR2a31GuLgX5cBCIXL6
         HyFpvxNBTRvbHlThUNFIdgwgwnmtmtfw1i66PXENWY5zfC4WePJnurIYU6e88Wn7yM+I
         P5sW3ZYTbSRhk2UHNoM72mqkuHrciP8QpyOHhPsjNAlRZT7mfP0m9PbWaNzrXxztUSRt
         m+izLD4ueZlUOMT1wi4rlUXpa2kR+Epbc4RXOdrfye18jpSBazpttHFu5rck1Lw0hw/E
         bs4BqYXwh0rxZoWapkTJ441IoeiNJnxBAZwULA6ns0nAFJYWopKDV2mNeyLqzRyyl7Fk
         Em4g==
X-Forwarded-Encrypted: i=1; AL+hErHGOJaSuHBidypbzbM1a+ZBkFRCij1kx7RRy0buBOMb4/PWIajp0V54+hqdZGGYW+XtF64wWv36fXI8EA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKuLaNlBprtStZaoFsqdv119EoLkGvJFMlKsTVsq9VK3CMIYvT
	257jtnUtLbJKG5kK5xf2CJJ93udYM+7e3UN/tGY7hVAhL2BP67JWkyaj
X-Gm-Gg: AZFdTZccwLTFLyMv2DBna2SVL/IiDSwhFRTifhMjtewZd+2vM+VIMo4ZJUlHADcQ2cm
	hY4fYp9XyPi7EKEHYW7dTLL0kyd403B8maWRG1MMUOn2Pezz0cgBMbrgcP8sKNYedActRYkNEnq
	WdKBJqq4pJe2uh60mgFUV7GALaHozlv+4kxBnkO98B1wq2xYTXtxTXAEbPUuyHyYnxmYFq9O8F9
	lR9DLhYm62UCwshND5tECpCikxLbmOnfPBjJJjPp/QWMAnp/m2kPz42HkgT6CXTMan2bpH4V+3L
	LwNjugsWdOTMAWEHVZ2jmqMOI2x7sLhf2SHyclS6kYdMgNuXN+5+N0c1OwNxv+lPGthCAY7Zx8C
	y+tiA/WN7kwkrUmhZPKm51kcOpGvZU36lsR8usmiBUjT4+kH8krzseuUyxlW2XvbliVVqexqvvN
	uQBwkM67m0Dri3JS/6VDrkEeoACJtBREGrYwM9r5I5wZkUic8qyZpMlbBa/27YMXbsasGA3Deo8
	UBPh93eAifEfRUt3WGq2I2xGXnO1JNp50B2O8f7FES8E69v7NGNXpuO6dps4JhqUqeizqUWV2u/
	RKjqXwyHZvC7wOyeWQhikBebN3rD8hEMG9nbxOMeLGGrrJ5oNVmnAFGQoVEiipsA
X-Received: by 2002:a17:903:1aab:b0:2ed:3eeb:b0db with SMTP id d9443c01a7336-2f49f5798a3mr4774935ad.17.1797047624153;
        Fri, 11 Dec 2026 19:53:44 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:43 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: [PATCH 0/4] media: exynos-gsc: fix selection handling and validation bugs
Date: Sat, 12 Dec 2026 12:53:19 +0900
Message-ID: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

This series fixes three selection-related bugs and one buffer setup bug
in the Exynos GSC driver.

The most serious issue applies validated selection state to a different
frame than the one that was checked. As described in a separate Exynos
IOMMU RFC patch, this can allow the scaler to access memory past the
end of the destination buffer and trigger a SysMMU PAGE fault on
Exynos5422 systems.

The patches fix:

  - selection state being applied to a different frame than the one
    validated

  - G_SELECTION always returning -EINVAL for single-planar queues

  - S_SELECTION validating scaler ratios against the wrong frame,
    causing source crop limits to be checked against destination
    dimensions

  - S_SELECTION accepting and storing read-only targets

  - a vb2 WARN caused by REQBUFS before image dimensions are configured

Testing was performed on Exynos5422 using a 6.12.55-based kernel.
The 7.4-rc1 series has been build-tested.

  - a selection test program (5 cases): all passed
  - CAPTURE crop/compose compliance tests: passed
  - vb2 WARN from REQBUFS-before-S_FMT: no longer reproduced
  - IOMMU faults: 0
  - GStreamer conversion tests: unchanged (5/9 passed)

v4l2-compliance 1.22.1 results:

  - failures without streaming: 9/46
  - failures with streaming (-s): 10/55

Compared with the driver before this series (with only an earlier
local fix for the frame selection), this series:

  - fixes S_SELECTION failures (formats.cpp:1489)
  - exposes OUTPUT crop/compose failures because G_SELECTION now works
    correctly; these failures are caused by the separate issue that the
    default OUTPUT format has zero width and height after open()
  - changes REQBUFS-before-S_FMT from a WARN to -EINVAL; the related
    reqbufs and expbuf compliance failures remain

The following known failures are unchanged by this series:

  - control event subscription
  - format description string mismatch ("Y/UV 4:2:2" vs
    "Y/CbCr 4:2:2")
  - default format width/height of zero after open()
  - ENUM_FMT handling for buftype 9
  - TRY_FMT(G_FMT) != G_FMT

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Young-Jun Hong (4):
  media: exynos-gsc: update the frame the selection was validated for
  media: exynos-gsc: use the single-planar selection types
  media: exynos-gsc: reject the read-only selection targets
  media: exynos-gsc: refuse buffers before a size is set

 .../platform/samsung/exynos-gsc/gsc-m2m.c     | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.47.3

