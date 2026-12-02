Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202048;
	b=5s12o69AnaaX94TxH8hA4NTNBYXSj3k0K8vtXw4lQQfeaYelqiqd0nYy3sZeX3wY9sLA
	 d/UYAg3iDsPUbqj7ykr3bt8XCXWGWlbVxK2A2lcJ0psNlX+y1xWIZS0Sxwb7tGw/Px7P1
	 CZeDeH1N+CYW/7mBqIqnW/G65o40fXlueu9fpIw37Zgsn2reCShrlS3CC+6iu6RAUj3an
	 XC7OgIw25QKE7SvrTdiVQ0H3B9NE2W2ByjFVGgtRUGFhS/t3/oJbmNswNjDyXJVZp+boC
	 yBM50Ew0UaQ6/XHATIb7rsJNckSHSnROsKrzB4Oe8iDvf8Aq2kA6yIxUr8vY4fYYbhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202048;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PYrDZ1Wll2HwxIlRNwoEZUXOsNd8ybXXYEzHCiRei6U=;
	b=cbJFL4UY6u7QporZMDHZ3A0GjsvdigMqvxvVqRj5KhIQZMt5s8VYgj8VBQiFRTFXvqIa
	 zBCJexHgoSvVpot8AXkoNx4s3K6eazagE0LqAczJg63KPQ53cs2OnCWvG3/9MICT3TKJH
	 +w0fniY60bH8f8uTjsZK9AdRYVrVZZVrvyykOHAt8ilVWbagGTYXX+aCybHg8IyVzr9QM
	 aMEo0a46C6t6jX/DuNclWGKEBCNK4FFv1cRt6gps7azD9hFVzLpTW41Emyc9+WQaLdycG
	 asr0/nuXenQ3D+zLEXz+uT2QCHzDm89riNKcOBhFCEaUYuH/RPngeXino/TOHvz5+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jJNA8Vax;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1331A606A322;
	Wed,  2 Dec 2026 09:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1331A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jJNA8Vax
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796202045;
	bh=WPb2H0yvGsvnVGw5oH6WQzBa6s7qwAXcULQHgRuYt/I=;
	h=From:Subject:Date:To:Cc:From;
	b=jJNA8VaxEN4AdA3LEFUlCIH5eb4itbYL5zY59BEK7EK2Q1KU25tK21uY2hac7wt1P
	 iSbvNz6kSQnsxCQiyW72iUgQyR+Scl9l+CAYSe/zSjQpG/cDpxLpW/v4ojyWRIL1YG
	 tmHZzMbPAB7qel81ferKHFpq7NoZIBdA7IP/8ALsJw3wl8ge7LIKGixjO40QEpBdU2
	 qHTAfs5rEzSOg8sHSw3QrirOTumZT16KoyRNUxo81KSv+EWzP4UtPh1GSXquCqPi+A
	 kcBHzjb4bBRobWleD1Aw062EAsE0q8sBfiqLWgPkYfrDrV7vzfcp5xeppfjDotKend
	 hEc6Z9S/I9h6Q==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E9CCC17E054F;
	Wed, 02 Dec 2026 10:00:44 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Subject: [PATCH v3 0/2] drm/panthor: Improve job pipelining
Date: Wed, 02 Dec 2026 10:00:40 +0100
Message-Id: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WQzW6DMBCEX8XaM0b+SQigqsp7VDks9jqsEjC1K
 WoV8e4VRL300F7n8H0z84BMiSlDKx6QaOHMcYRW2EKA63G8kmQPrQCjTKWN0nLCsZ9jkp4mmW8
 8ycZVaMmEk3MnKARMiQJ/7si3SyGg5zzH9LUbFr2lf8AWLbU8WBOstp5QhbOL9zt2MWHp4gAbc
 DH/QYzUUne2puCxRuV/Q9ZnzUTvH5x5fnaFDjNJF4eB51aYOpi66pQP2GyrBsoZ9zda8fKj1tW
 xUqpsDvootXR94jwzjuUt0sjXMw5+873CZV2/AXqHT7xpAQAA
X-Change-ID: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
To: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202044; l=1793;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=WPb2H0yvGsvnVGw5oH6WQzBa6s7qwAXcULQHgRuYt/I=;
 b=WZaMafTU9ltG7ezzTu7cN7HK+5T/CU9rTPkzRi70/6AIEAhJ0jH1+F2FJ/pmEMFVUmuon1WAE
 U4aB7nPH3l6AtAFIQY9kUgv2lzq47sUwnzfYJmq83IDc/hvU1bwDrD3
X-Developer-Key: i=boris.brezillon@collabora.com; a=ed25519;
 pk=eN+ORdOgQY7d5U+0kA8h5bf67XdD8bhKbjD/TCHexSY=

Some recent effort to improve job pipelining [1] showed that the
MCU <-> CPU round-trip that lets us signal job fences adds a
non-negligible overhead, and this problem seems to be easier and
more systematically fixed if it's addressed at the KMD side, so
here's a patch doing exactly that.

[1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172

Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
---
Changes in v3:
- Fix UAF and leak
- Add a patch to move the dep-coming-from-same-entity eviction from
  drm_sched_entity_add_dependency_cb() to drm_sched_job_add_dependency()
- Base things on top of the dma_fence_unwrap_for_each() refactor
- Add a patch to evict NOP deps at insertion time
- Link to v2: https://lore.kernel.org/r/20261201-panhtor-dep-skip-v2-1-1b38efda8a0d@collabora.com

Changes in v2:
- Explode container fences with dma_fence_unwrap_for_each() instead of
  and rely on drm_sched_entity_add_dependency_cb() elimination instead
  of open-coding it

---
Boris Brezillon (2):
      drm/panthor: Explode container fences to optimize pipelining
      drm/sched: Eliminate NOP dependencies at insertion time

 drivers/gpu/drm/panthor/panthor_drv.c    | 14 ++++++++++++--
 drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
 drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
 include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
 4 files changed, 38 insertions(+), 9 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
prerequisite-message-id: <20261201165600.9415-1-christian.koenig@amd.com>
prerequisite-patch-id: d44ba41cc1e717a9618004c360c92dfd22f42a4a

Best regards,
-- 
Boris Brezillon <boris.brezillon@collabora.com>

