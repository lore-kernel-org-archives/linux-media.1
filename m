Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211264;
	b=Z47+nMCYtQPWiDYmCE1PrNr9eVYBLKZKIZv+A4LFb3hH13e6VPNscMfsnJ84rWdZO5BK
	 MrS15GwWhTPS7R+t7O0I4yhakS/02YqGKo67HrGgaUTyyGVIm8HoSpra8g6UJPVy53my+
	 SWu2p52MY7DGJPIe2KMrTQ3XbEYhs9cOTh+f0tKHRESD0YH7SaXNvpIbes/d7EMQJLG71
	 ZoLU8TTUgCbXBOYqO4q8/ZX4GIzBDItdTjOUGr/w3sh/P+WQ5b5l7LH5jcQe8aC0RSdvp
	 Wto4UnXhOMouw8zY7VZ4EGVvfyo+RlAD8vVOhHvK8UgxLcTZNbO7EMgypDgomE88kDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211264;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xbkgf2FyfGtYR+c+qwEc8FhmxuWFdHTHV1fLJmiwcnA=;
	b=vun6Mvk1kbR7OgFLZDdIou+XODkM9V8YPNv+xTPiQm4Sd/SB2rOup0Kk2i0kxPxK8H0C
	 YdJ3zChpuyGZ/rqaypyVFgWTbkicZy9N0O3kPxZspffnuw3OY1/IEcWx24D3SMB1Uc2Qc
	 ebxPcOWSTfCbxkrPOzrcTnql6KbJfGP3iI8bWUzDUEQNN4+ANYbF/tUcsLPeY1zpCX3f1
	 N4LvrYoxDvH6xk0P4Hd7Y6A3kcPhV4VZKVoUZawseE7j7HhugiXC22ImHcC3gkz78nJg5
	 qW2LqbOaBrNUsowzhHd4gYAfdGMWHWw1ar42aVzNt0mFQ+DYqDkkWRxFHt/La7nPboQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ypul5xxq;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AEC606A32C;
	Wed,  2 Dec 2026 11:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AEC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ypul5xxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796211262;
	bh=S7Re4baVkYTauCtLaR9GeC71c5W5oqG8l4HODG/jecQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ypul5xxqjJisZlqysN5qilFMXHLVji9pTxfa/qqYQ7NzgxaAUd5V1NsprAaixjDmE
	 Xfk/mTyrY8WD9v7z/NBiPMVLMg1vESEhSDW9xx9bla4O629EA/EUdAs8j+Opuy8pxG
	 KP0p0e/fUCJmUOb3+C3GcE9k+H0SibkHHNkbXo6ZBoijolOvLQJCa/vRquhNngEqn7
	 ZyVXnENhG/JxhZdsVxs8MSr1mmJ+R0qiG+OuBzj0/HJpDmZOTHe1DhlBaWuGpILcCa
	 06JRaqi6e9aGMpcpoEZZa2V5QeRDWxMwj8cjrg8CTfEBbY8mnZUcZhRuPvqsCivb8S
	 c38qOZFZTrMrA==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3B7B917E052D;
	Wed, 02 Dec 2026 12:34:21 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Date: Wed, 02 Dec 2026 12:34:17 +0100
Subject: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at insertion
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
Message-Id: <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
In-Reply-To: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211260; l=3357;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=S7Re4baVkYTauCtLaR9GeC71c5W5oqG8l4HODG/jecQ=;
 b=565h1nf93zHdsG33jhge7GU2vkfQM2Z9OVROURaYxwylX8DC21Z2snnrHR30Tsf9HvtiCSMIj
 f18+6goeTD7DWx0lMWNG5jP8tva8WDARMUQ2rRebjcxUQ8BwgYxBvaY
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
 drivers/gpu/drm/scheduler/sched_entity.c   |  8 +-------
 drivers/gpu/drm/scheduler/sched_internal.h | 20 ++++++++++++++++++++
 drivers/gpu/drm/scheduler/sched_main.c     |  5 +++++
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
diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/drm/scheduler/sched_internal.h
index 32d3ddb820be..b7afed36b915 100644
--- a/drivers/gpu/drm/scheduler/sched_internal.h
+++ b/drivers/gpu/drm/scheduler/sched_internal.h
@@ -122,6 +122,26 @@ drm_sched_entity_is_ready(struct drm_sched_entity *entity)
 	return true;
 }
 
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
 void drm_sched_entity_stats_release(struct kref *kref);
 
 /**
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

-- 
2.56.1

