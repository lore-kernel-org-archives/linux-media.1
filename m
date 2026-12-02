Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202050;
	b=CnFhZsfCWUQzygwKnNDzv0HkArWj04IKxfb0/vPkwzeIzlcSkcsK0DuvnSW09oBkXrNQ
	 4+vB55NhaNJHwL4ywPnWVdZqu/5x4cEuiOT5xwvR+UxSmhh8S13F8L/ZwgEzPBMS+AU2m
	 c0V3GNXki0N8MYEwlds9+MYY/MU71lXaPLKY+/o9difbsyNY5I7yfmg9Z89t1RGWaCkqz
	 VqCudU/J0Az5dD0NJZYgxtMfH+16pYxuE7uEYNrlNAJBcFdydgpPy1StKDEFs9nqtu7zm
	 DOTiF95zQYiylaxEWS67/2bICZ/JCin5htOJzXuH5CETuRUuNgeL7N6SoB0MbJjvt1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202050;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FGqr83gtpt+tKkFSVXgKqdN3B+VZEzR+FfouB6BzhW0=;
	b=iNeMpcJh/e2ao3jXh6Dd9ox0tlQ4f4OzRORmetzf75nFD/ri/mNH1uhun5I7o8++MYyq
	 hzLcAZxuCHhqIKKe1+BFCkmgqzHu4lOzwbcyndKbuyEWdlIO1rF8Viib8gZ3zZI7cKFAC
	 LLChQDFmYFkR7X2RQ022BEUKSKQtWfminlM3Xydi4RGND1OFXYEpodnw57kpdqYUNkDCz
	 xQAostiTJyYHTWVENzNN0uJfDRqBvSEhJzEPqhlAUXvEicM6Nyt9cfg2c1mGaV/omaXD2
	 57saaiDEVEUO5RHJxsB6XeNuCmg2J6r6Bn9N6Ip0NCxtfwkER2268QDfGFzHFm8nTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YBO3RmTs;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA86F606A336;
	Wed,  2 Dec 2026 09:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA86F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YBO3RmTs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796202048;
	bh=RIbCy8L1MKpDC1ZyPBuIh39/y4rBdQaW0IvPIwYdhAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=YBO3RmTsPS10s5sQVdKZ9Z0LNiVNmmEsOXG1qXZofucEH8Yd9dKs98Dp4RwK4c/2U
	 d2kXSfRiOXOls1NluPxaii9sVIP1AYfrYDN1nnCyEwVLNekem2fU2ZjhMLPl+3fEjZ
	 8FBpaFB/Jnol4+suWCC/Y597O76VOmypNLTq1BsEqg75UN2ML+YEuvg6H+//MMOlze
	 20XCuEvwi/vV52gdZfSxb+qkBGUYjd3L9mNkiR3HGx+Kgw0JgHsGeW7R6lWgPUP495
	 TFup5dTEaBuuzRAQ7HrFLGz+EseTClcZGq8ngF+wphlt+uHX5DUOiCvRurA9v+OOj4
	 vr9t7zxNklkTA==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1A0D417E08C6;
	Wed, 02 Dec 2026 10:00:47 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Date: Wed, 02 Dec 2026 10:00:42 +0100
Subject: [PATCH v3 2/2] drm/sched: Eliminate NOP dependencies at insertion
 time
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
Message-Id: <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202044; l=3452;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=RIbCy8L1MKpDC1ZyPBuIh39/y4rBdQaW0IvPIwYdhAU=;
 b=RZiVvjNpWDFuL/7Ce8ojjj3uXFl30MU+vqZ3musJyLVWnAJCv07hGdNW9uUSEjFggd7KzJrU6
 bpib2Ejq1HHASCISG30KUlXvLQgQSXL/ohMxgK9bHMe9h7KP+eGrE89
X-Developer-Key: i=boris.brezillon@collabora.com; a=ed25519;
 pk=eN+ORdOgQY7d5U+0kA8h5bf67XdD8bhKbjD/TCHexSY=

All dependencies get added through drm_sched_job_add_dependency() or
variants that call drm_sched_job_add_dependency() internally. At this
point, the job is already attached an entity, and we can do the
same-entity check there, so we don't insert the fence in the XArray in
the first place.

Note that we keep the elimination logic in
drm_sched_entity_add_dependency_cb() too, because dependencies returned
by ::prepare_job() could also potentially be coming from the same
entity.

Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
 drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
 include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
 3 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b4102d5..39419b3ac552 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -473,13 +473,7 @@ static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
 	struct dma_fence *fence = entity->dependency;
 	struct drm_sched_fence *s_fence;
 
-	if (fence->context == entity->fence_context ||
-	    fence->context == entity->fence_context + 1) {
-		/*
-		 * Fence is a scheduled/finished fence from a job
-		 * which belongs to the same entity, we can ignore
-		 * fences from ourself
-		 */
+	if (drm_sched_entity_can_skip_dependency(entity, fence)) {
 		dma_fence_put(entity->dependency);
 		return false;
 	}
diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 85a49e219837..5f123a5e39ff 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_job *job,
 	if (!fence)
 		return 0;
 
+	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
+		dma_fence_put(fence);
+		return 0;
+	}
+
 	/* Deduplicate if we already depend on a fence from the same context.
 	 * This lets the size of the array of deps scale with the number of
 	 * engines involved, rather than the number of BOs.
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 3b0978fa8cf0..b2e9f6df68e6 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -734,6 +734,26 @@ void drm_sched_entity_modify_sched(struct drm_sched_entity *entity,
 				   struct drm_gpu_scheduler **sched_list,
 				   unsigned int num_sched_list);
 
+/**
+ * drm_sched_entity_can_skip_dependency() - Check if a dependency can be skipped.
+ * @entity: entity the dependency will be waited on
+ * @fence: fence representing the dependency
+ *
+ * Returns true if the dependency can be skipped, false if it can't.
+ */
+static inline bool
+drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
+				     struct dma_fence *fence)
+{
+	/*
+	 * Fence is a scheduled/finished fence from a job
+	 * which belongs to the same entity, we can ignore
+	 * fences from ourself
+	 */
+	return fence->context == entity->fence_context ||
+	       fence->context == entity->fence_context + 1;
+}
+
 /**
  * struct drm_sched_pending_job_iter - DRM scheduler pending job iterator state
  * @sched: DRM scheduler associated with pending job iterator

-- 
2.56.1

