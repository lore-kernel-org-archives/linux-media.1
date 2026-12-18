Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612477;
	b=DxBxunXWRidWcqqxtnJZK51qHIadTduV8C+Ya5M7a5Gs6fP4LaQyjszrwVR4T+1YRRZP
	 9RjyNICmJO/HvTKjdXCyWXRrA1lswvSQ47YZWhyTmE6dBUAazetsRgB6p2vRPAFJPlYeO
	 mxyBYl8NfdHJ/vIzqyykNTfemTpBvMS5a0agSHhn5cc8z20cfw0VQyMNuMAtlC/0NEfbY
	 36KgpiWKBxl0E2c/uuf3oFyn4DkUKh4wFvyXh8I0v7KuuozhWY35i0lvq8CEapPNgRgE8
	 GwMD2SUdNc7UThk4TIRUFSGiJyG9VSV3j82bq3IkMyk6wXA8yxBWXsutCmJ9BMO0FYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AplYu9L9DlPOGiMO0MGE79LjRyWmrMXAyzlV+tZ4atw=;
	b=IRre4r8hisWmudYoWF4uPsJDRR8yf1ENLbIgP/sw5ABGgl7L3Uo601R/8aCna23bUg1r
	 /bzdZgSfbfkbAJ1+vXugzV/W2NwH88ai2C0J6+KLk78bZnT+PxPOzi4+VvqsumKv6PxTp
	 ldVyLgtEWmVMWMqgCfM4MEsjiTpphPObl5r7VFsfbhrl4iUE4P55BYa0Dcu4qeT2bUUUj
	 FA1xTQxNuTpApeEJzJFJ6bO39Ev3zWGsoVhzZFSlkaAK+9LU99S8s5BCKLYZrxA8/z7xI
	 CHpwnhfOomnhmfheSNbvusoyuHviFnPz0CDOSWBniQABJgkML3f6434vIN8iyrqn9Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIxPX89E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BFB606A682
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 16:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIxPX89E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D4D1F000DB;
	Fri, 18 Dec 2026 16:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612477;
	bh=AplYu9L9DlPOGiMO0MGE79LjRyWmrMXAyzlV+tZ4atw=;
	h=From:To:Cc:Subject:Date;
	b=DIxPX89Enymev+2rjhv4mgbL7XSQgIsxse4pG4WrlvWjgdVrywS+RlzbyrAdfaO9P
	 B1hHJRfmLypG5mkeoa1x37KAROTExPhBOfBnE7Z9CpiggYvTrSKcLDhFpNa7U5cYj0
	 y6D7GqkEhNuMBiG99Gq0vujzAsIGMkvqaQ3wwzwce8HKK7/y+tRq2qkmqj+eI4NcKd
	 4Z38P4LznnpnoFad7sapsox1s0/DRmdpwbUvGqCH1BZW2B1vkFOMe7nqAKK4PAEeuO
	 ooCcGtLsHvc9QR0/rwHVRAWjCA52e0j7RlTyP6L32gSKNmrmuvXzdE5TJ7VO4+ThL7
	 1I7ls1/doNi4A==
From: Sasha Levin <sashal@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: omap3isp: don't take graph_mutex in isp_pipeline_enable()
Date: Fri, 18 Dec 2026 11:47:55 -0500
Message-ID: <20261218164755.3544165-1-sashal@kernel.org>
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

The preview and resizer interrupt handlers call
omap3isp_pipeline_set_stream() in single-shot mode once a memory-to-memory
pipeline is ready for the next frame. That calls isp_pipeline_enable(),
which takes media_dev.graph_mutex, so it can sleep in hard IRQ context,
and it can schedule while atomic or hang if a media ioctl holds the mutex
at that moment.

Drop the mutex. isp_pipeline_enable() only walks a started pipeline,
whose links the media core refuses to change, and isp_pipeline_disable()
already walks the same links without it.

Found with slockdep.

Fixes: ba689d933361 ("media: omap3isp: Acquire graph mutex for graph traversal")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/platform/ti/omap3isp/isp.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/media/platform/ti/omap3isp/isp.c b/drivers/media/platform/ti/omap3isp/isp.c
index 8214f8ef2da87..d256ec0a2a113 100644
--- a/drivers/media/platform/ti/omap3isp/isp.c
+++ b/drivers/media/platform/ti/omap3isp/isp.c
@@ -692,8 +692,6 @@ static int isp_pipeline_enable(struct isp_pipeline *pipe,
 
 	pipe->do_propagation = false;
 
-	mutex_lock(&isp->media_dev.graph_mutex);
-
 	entity = &pipe->output->video.entity;
 	while (1) {
 		pad = &entity->pads[0];
@@ -708,10 +706,8 @@ static int isp_pipeline_enable(struct isp_pipeline *pipe,
 		subdev = media_entity_to_v4l2_subdev(entity);
 
 		ret = v4l2_subdev_call(subdev, video, s_stream, mode);
-		if (ret < 0 && ret != -ENOIOCTLCMD) {
-			mutex_unlock(&isp->media_dev.graph_mutex);
+		if (ret < 0 && ret != -ENOIOCTLCMD)
 			return ret;
-		}
 
 		if (subdev == &isp->isp_ccdc.subdev) {
 			v4l2_subdev_call(&isp->isp_aewb.subdev, video,
@@ -728,8 +724,6 @@ static int isp_pipeline_enable(struct isp_pipeline *pipe,
 			break;
 	}
 
-	mutex_unlock(&isp->media_dev.graph_mutex);
-
 	return 0;
 }
 
-- 
2.53.0

