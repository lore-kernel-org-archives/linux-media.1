Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211266;
	b=gk0IqdUgaBhSwD6H+JNh29zoGUfuU5huskak3RT2/H4Q7etlqsvYq2ZDswBvYFTAYzF8
	 oFXZUWZHry9S8FYsUhOh7bj5jKr9ATP6qcB8mB5ITksDogATkbmKWcpoZaBrSo0SVmW2Q
	 3YpTsDQQfP50Pepcwm3Pf0LsSDsINvQ+SMMBQI8+gjwR35dZjanD1J4K5OCbZ5OunQ5pP
	 4ZRmTBHqjeosUjPhQRdMDWY8BMU2HMpp1j82JbHvTBSm3muaNAxmLMT+3OUYts6Xc9AsM
	 qoqrC2brMTih1Yeu3RG1qc1QUAJcaMqchkzvkohb/q7xZKLk876DTKPrlUB6a4PyRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211266;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qsefV9FFVvh1Y/nnMTyfyZkfgbSDAcMfHm0lT0vickM=;
	b=kUpEvKdSARoRHYJCB5YhywVnWzO1JQtFxMKIlg4u5+5ZHz+bL8toLR5/BOC06h/2o0+4
	 p5eskW3qxY5Hy8jFr0BVvzzMK2U2rM3av3WN9KX70yRiBMdJAopkY+mwokGbAE58ZKJcK
	 NSOIyWqWivmKicbBS56n28PsdR8YTmLmiX+L/2egpNEedWMq+TLlVGqrXDRpWlGlw/a2r
	 JJyrnQ2oTiyZFvhw3R++q8Sf5ygwFpxwMS9NJ89Os/GpvtpjSjd7ACiz1WgTLBnZmf8dY
	 d/+NTEWKdRn/lnSMDRXIZAG962SP5I7zc2GLyI9xyRRDjTlmSHS/xwtfHNMcVnFaZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=PkuULpHe;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBEA606A689;
	Wed,  2 Dec 2026 11:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBEA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=PkuULpHe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796211264;
	bh=rjFytCva9RyhXtvDMc7icQRgtuGzcMfuA/rsPZ6G508=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=PkuULpHei2zhOQpv0m/rlpMA6BHV54QCK8rn3xmAwrnARvC3luwclvLzHeH+NTEvj
	 M5vzxxou+AhBzEtsxdKbRAbJf8KdlGswmXy1+D3SHF12vF9IKpD3p1NeTaKAeCI/eG
	 EzJ03o9v2phwZIQPtCKN0j9KS6l5Aw88IMLyddf4wkNhJ8BGuPdMDoEBJ4UN20Z+1X
	 8HhlmdyQSe2QjaflGtdvLqaUewFpgJJhl8gT43/K0X9JuLZMdzDH32j75AJrcEhl9F
	 7YtqUIP2ZEuYpU47iIvIXapzKtooXMDxRRgP7baDMRGTh6d3NYChgQfd/tAGBo9CQd
	 VaCdfDtfXI0KQ==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5532317E0A61;
	Wed, 02 Dec 2026 12:34:23 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Date: Wed, 02 Dec 2026 12:34:19 +0100
Subject: [PATCH v4 3/3] drm/panthor: Explode container fences to optimize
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
Message-Id: <20261202-panhtor-dep-skip-v4-3-f84482d7a49c@collabora.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211260; l=1173;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=rjFytCva9RyhXtvDMc7icQRgtuGzcMfuA/rsPZ6G508=;
 b=XJLIQ4cE5ydR1WfnQ6qHkZ7AJkkQHcyjZkDCABK2Z1fJ0yO2A5SBJxa+7IRFluKJnXv+khfyQ
 Rc1IfWHtPTCDVOpn4HkV7FGmqEYreOdold9rMnoWcHW7nMYHw1Nx7Ay
X-Developer-Key: i=boris.brezillon@collabora.com; a=ed25519;
 pk=eN+ORdOgQY7d5U+0kA8h5bf67XdD8bhKbjD/TCHexSY=

Use drm_sched_job_add_dependency_unwrapped() to benefit from the
fence-coming-from-same-queue eviction even when fence containers
are involved. In some cases, this allows to queue jobs more
agressively and benefit from the pipelining provided by the CS
ring buffer.

Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Xianzhong Li <xianzhong.li@nxp.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index dc8d0191aef4..d84ca3701bbb 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -7,6 +7,7 @@
 #include <asm/arch_timer.h>
 #endif
 
+#include <linux/dma-fence-unwrap.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of_platform.h>
@@ -637,7 +638,7 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
 				return ret;
 		}
 
-		ret = drm_sched_job_add_dependency(job, fence);
+		ret = drm_sched_job_add_dependency_unwrapped(job, fence);
 		if (ret)
 			return ret;
 	}

-- 
2.56.1

