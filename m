Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202049;
	b=0Xlxo/Z4d/CVcm8w9sQXR4buxcbZoTL9Qpgu4JyF0je0ywEz2Qh6Nd3goBskQ5gspI0D
	 cbCv1PEFPECF/UfgcxvxpnXP8RfUWp6fZuqJORlmY1hmqD/XIz8dqhOzTy6k+x3K7f7eJ
	 opa/CbOYuA62dtyzcKrcnxRqw0ZaHa9OsnGhtlJ33c06AyTuYMOB2DYlbqFCxRMGhIsfI
	 4wWU2sFtGVekf2CVF4ARuCupfafJdBbZDJReYE7nolC4qEc7dlrAcirP6p+lSiicczi/3
	 7iYsUyb+8YfU/9NhEo/jyjLxsWobBDroQwkzJ3r01TDdW50kEYOU/B7izrnIITTwFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202049;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=384UMp6DFcVhSd+427hA6oEg0xtkqeNhKNHGMPeXMCc=;
	b=PH7k8sRMX9GfUkw8wUKm5LBez0iwIA+sybUw9zZ2ten7+QqBCDkwkp8y0T8k08btSyvB
	 dU4uEBgMUo5Ab4STnT04LMpFXFJrSELkHcJdKX1ynJgpk2j5yAU/d6cxzU6FHJnfWM7iV
	 WvpSv29WNKtdeOqLN0YaSUIBp3D9tubuzBNEGCLefsX81Xsn186HXn24uQEB06AWt6xyf
	 I2KFnzSHy8xzjDp3U37qJtvtx4QHpL5AtgtkhWHO4Hnql6ariC2cR4Mw0BSu8E5qHymSt
	 GQ9pF9c+bfvvzVE/M6pMST9lxPPhmd2fT2qgSnjhgerdLi+ad1ssu6M/Z24/Y00dWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hP2jVTTA;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F462606A323;
	Wed,  2 Dec 2026 09:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F462606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hP2jVTTA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796202046;
	bh=Qgb1cvpmi4rr4B0UCC5HFLxYnFPjdTmQL2/rq7zQMn8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hP2jVTTAo+aZfd+WPYIWJnOM8v4Fm67n8Gc6aiyaA+y9J5j70k2EW3GMT2/6zQkwc
	 OsoOjsix9QT+EQtv2PU97FlwckWmwpXFUTYCWSyoaGn7lB6hTlFpcPimMM10AOkiEi
	 oacoi85bhcjGB2t5XuDvGSr0yOna1n6+WNWGtofCCFV4PlvLqYpHpKLA3gsWNlpALt
	 DmkYIPBFmZ+U2qrY0/Sc1jEEpp+kMpBOH7sk/voqPBWxCCnY/E0eB2BjgA1/70SbeY
	 cREZDrdLLKO1T04WGaru9xWojo3byEE/ag+YRWDQCxpDmm8L+BwFQl7t41JK5hme56
	 9FviFFqJStXFg==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0AB7A17E05F2;
	Wed, 02 Dec 2026 10:00:46 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Date: Wed, 02 Dec 2026 10:00:41 +0100
Subject: [PATCH v3 1/2] drm/panthor: Explode container fences to optimize
 pipelining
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
Message-Id: <20261202-panhtor-dep-skip-v3-1-81c141ee0461@collabora.com>
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
In-Reply-To: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202044; l=2052;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=Qgb1cvpmi4rr4B0UCC5HFLxYnFPjdTmQL2/rq7zQMn8=;
 b=q/8f2GuFOfcGDp3FBCXVxaya9I7LUUOgHPjFJBTl3VKxnFQgmAoeeIchTvfkK779JVZzfUMSE
 PgpMGWBEvV8DUEad76Y5nZa8SKC8cutUsy76ERledybHAj8nEwCi9ld
X-Developer-Key: i=boris.brezillon@collabora.com; a=ed25519;
 pk=eN+ORdOgQY7d5U+0kA8h5bf67XdD8bhKbjD/TCHexSY=

If a job is passed a dependency that's coming from the same queue the
job is targeting, we can get rid of the dependency because of the
implicit serialization provided by the queue. This will allow us
benefit from the pipelining provided by the ring buffer (no extra
MCU <-> CPU round-trip to have the job pushed to the ring buffer).

drm_sched_entity_add_dependency_cb() already has this optimization in
place, all we need to do is explode the chain/array containers with a
dma_fence_unwrap_for_each() when we add job dependencies.

Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Xianzhong Li <xianzhong.li@nxp.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index dc8d0191aef4..79c994aa1b3a 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -7,6 +7,7 @@
 #include <asm/arch_timer.h>
 #endif
 
+#include <linux/dma-fence-unwrap.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of_platform.h>
@@ -612,8 +613,8 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
 	int ret = 0;
 
 	for (u32 i = 0; i < sync_op_count; i++) {
+		struct dma_fence *fence, *inner_fence;
 		struct panthor_sync_signal *sig_sync;
-		struct dma_fence *fence;
 
 		if (!sync_op_is_wait(&sync_ops[i]))
 			continue;
@@ -637,7 +638,16 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
 				return ret;
 		}
 
-		ret = drm_sched_job_add_dependency(job, fence);
+		/* Explode containers so that drm_sched_job_add_dependency() can
+		 * eliminate fences that are coming from the same queue.
+		 */
+		dma_fence_unwrap_for_each(inner_fence, fence) {
+			ret = drm_sched_job_add_dependency(job, dma_fence_get(inner_fence));
+			if (ret)
+				break;
+		}
+		dma_fence_put(fence);
+
 		if (ret)
 			return ret;
 	}

-- 
2.56.1

