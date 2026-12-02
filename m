Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211263;
	b=zZGFHRvNa7mKtisTLM0DobY7kA3J4FUEWSTdd1zT9qgSL6SAmjnhppO+0VdKA/bDMaQE
	 AHyxrjR48gNOpfiplHfUwKYXL2GBDWuDRbmhutnBg5BiZmgEII+q3AW69wtsD7FETZhp1
	 SNUc5XOUD2GEOYQuXVGJQqXzhNmBV952C7r7/B93NosH7hDN+dVOtDjkYn1LzJAHAs45g
	 xAznluQmwBrOfpXXWMBnddbbVbHhl3q9TfWJWTDfP9sduYYXHKg1Y89lt5pFAkJz4e+fa
	 eL3K8Bn2s1khYJcSuCgmoVsx2Ia/WjhPuiYb1P8BCQvpEZGbn1lpQG3jXYiTBlgU5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211263;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B46EN2hPMsXa8dFrQN/KAUw2ce6OJPiUOA4nJ+CCsps=;
	b=4pv3FmbuXtCxCJWk1cEvvBLx+CDEBUFvrJ6/SEOjWfUfd4TkgkGCXOlTnwfe8JxOBZ1q
	 kU9Z1dEhwEAoS679JkgHZI10uY0u2Xb6wdE9sLANxqvQ3wgTZRep8uR1LRJprIABipYnu
	 +XG2Dh2gTBCrSMPA+u9ErLjPFW/XwJY9rtgtnyqdUgBaewErxCGzs0eQWqR539fhotVe0
	 aijS7RJVQ2PFcqnt+axxfcxRdw89URHBr5mqgr5YUt0Dq7WcM0xLtooXtZFiffnlcvCZ0
	 qWcEfJ8kiRii68tyY67d+alohm2KLmVu/9TpI35hcq8ev2797aL8io8GchbK8uZQ5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ioyx6br3;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A23606A31A;
	Wed,  2 Dec 2026 11:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ioyx6br3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796211261;
	bh=0w/68gRpwR0li8UWuiuPW8uelgt3wAaqNhv5oNlWQn8=;
	h=From:Subject:Date:To:Cc:From;
	b=ioyx6br3Cxf3oQbrfB1eOShXsbYh+85uDmHQgeiEUVrF1zxjBs5bqR8Uu9JaWvCHJ
	 iS8XssH+wkNMSTfsnWD/zHEwdLxdjvpvXlFrrebsYZZ98ACcMp0ZXFb/ciDMUxudnD
	 cqBg7jv1R5ksLWCa17qfcMN4tF5Nf7jArp1vp90EmIy5bMSFc3IAueHmQ389Pw+xpJ
	 YobrnE46BxMETwXWHFfCom0PHujcpsu6L0k36v08SvR4qVFPi+XfO1Nxz3SePAhbBn
	 d85Qv6iCqBiK+CnyDsfuRnlvEBjaSdvp9PYOPs44F5b7ecjYg3SIYzNI7EfA95m1Zg
	 NxQM1BWLUMUug==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2B20917E03F1;
	Wed, 02 Dec 2026 12:34:20 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Subject: [PATCH v4 0/3] drm/panthor: Improve job pipelining
Date: Wed, 02 Dec 2026 12:34:16 +0100
Message-Id: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XQQWrDMBAF0KuIWWeCRnIc24SSe5QsZGkUi8SWK
 7mmJeTuxQ6FUkK7ncX78/8NMqfAGRpxg8RzyCEO0IhiI8B2ZjgzBgeNACVVSUoSjmboppjQ8Yj
 5EkasbWk0K7+3dg8bAWNiHz5W8vW0EdCFPMX0uSbMtFz/wGZCwkIrr0k7NtIfbbxeTRuT2drYw
 wLO6j9EISG1umLvTGWke4bon4h6gmiUWJGlgphlUdJv5P7omvjtPeQwPQpDazKjjX0fpkaoyqu
 qbKXzpl6m6Tlns07aiMP3/1TuSim3dUE7JLRdCnkKZtheIg/hfDS9W/Je4HS/fwGM4oCtrgEAA
 A==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211260; l=2191;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=0w/68gRpwR0li8UWuiuPW8uelgt3wAaqNhv5oNlWQn8=;
 b=qw1QGE9N1OF8Esu9+DEwVh9LRS57dth1zWYuHh1HcZ2Y2IymhBNXZPD1vxR9Oe+6BXzEom7s8
 2LCHT4VC9z7BxZofL6fMzyUl6Gug3AGjtxmLcgrSOh8f4gavA0cjgzM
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
Changes in v4:
- Add drm_sched_job_add_dependency_unwrapped() and use it in panthor
- Move drm_sched_entity_can_skip_dependency() to sched_internal.h
- Link to v3: https://lore.kernel.org/r/20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com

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
Boris Brezillon (3):
      drm/sched: Eliminate NOP dependencies at insertion time
      drm/sched: Add a drm_sched_job_add_dependency_unwrapped() helper
      drm/panthor: Explode container fences to optimize pipelining

 drivers/gpu/drm/panthor/panthor_drv.c      |  3 ++-
 drivers/gpu/drm/scheduler/sched_entity.c   |  8 +------
 drivers/gpu/drm/scheduler/sched_internal.h | 20 ++++++++++++++++++
 drivers/gpu/drm/scheduler/sched_main.c     | 34 ++++++++++++++++++++++++++++++
 include/drm/gpu_scheduler.h                |  2 ++
 5 files changed, 59 insertions(+), 8 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
prerequisite-message-id: <20261201165600.9415-1-christian.koenig@amd.com>
prerequisite-patch-id: d44ba41cc1e717a9618004c360c92dfd22f42a4a

Best regards,
-- 
Boris Brezillon <boris.brezillon@collabora.com>

