Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452250;
	b=zX5RsdgPi0BOVxreaFtK2OEkqJ1FrcfOs/pNr0sm2Y6KKq3Z3n5OUMQZbsvb5lEXGflz
	 S7JFJnMsye8tgELIzIwdV5omKEOu3IO4wow7kynuBSPZHKBLOpnOW9L6NesMCAhEExMUC
	 0xxZqzvA0iBLI183V++B5NQy+MZp8LAnaTm7WtNSgM+H1+BcmxdkuipLR8YEvlpAdFc8e
	 V5+I9ajbhHvQT8UPGzrNhqIuA3388770VZP5jx0CHNwLT7ZRVmUUoJl9sYthqMZZleNFC
	 pPuZjDWv13m0B7B8S9VTv2jhUX+jzNwQzHDACogyA836nifghzBWdkoYPSVe352AJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
	b=LZEJvQ/IDOdvL1/Q9z6mrz/+TizrqpgR93JQvSVqEUKAW67Jihc/NmbpB0edcdVgn6vz
	 QI6liHZux2ED5tntgSAC5hiQ+F581rHgV2Q0yUmWYOE0BqhmNOvaTcu5FOplJ1fVlQYwT
	 2UeN7HKdERdDT9sSLSMrkmd6Hnsv1e2zgSSWiLhGcqSsTMxX0hG6KuVG6a0DkrqXyPeja
	 c+KQUkkGcRlDWUXXvRtOe0cL5ConxcYfNiczN/wMoa/hlooaB21u59LgdGoVsJOJTqgra
	 kM+jmzIp39D/zALVDTVSIVT1MqSHqhGbwlTMvuoHTu3q9yOL168itttsAA+uHI7rzEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hp3Np7Qs;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8571660A3839
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 20:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8571660A3839
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hp3Np7Qs
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b503e2a87bso29607877b3.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 12:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452247; x=1798057047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
        b=hp3Np7QsHmRkpo7fVFshb5lXd7Sr/KnhAEWEp31ulMt85ZfJ7SKJj7VMAnPN1rEK5B
         u5sdXw3H13ZeRH0h62R+L1ieEQUEtN2C5FVQ0qp0s8pndG+6/ZJgJbJZRADKxlhyAxuI
         EH5gYOegzGwVCNTvvi/rdvF2xLB14/B64P9wnBj0Jh++P+4q9zN/12c3p3QbpcRy73Qd
         zAo3SKVlGyd/z4UW4MAHX1MF+MrIy2ORH24sSr5sgqYsoN1+E0J9EhtAtVxumYW30c3+
         q0cvH3wYrslffaApEzsTuKtm6yKy2hKEX7SdSotBd1iCjJIXkKsRYSFcqXlTS2UgsqGl
         Vlgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452247; x=1798057047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
        b=GzUUFDRh8J82FjJiqWhlFbhJesixwCDZMzWuttRVFWg5pJIPGleaCPdnMo6QVdwUqw
         +VY2667A8CkF8jPFwtS/jBFVFEoscMev2XeP4vgL4+WIRpxdNVOc5GMVXcwyrKROOxhl
         bUJ8wZUuyw3/PW++A0yARI3vQ8ROSYkbuO5o5eDPBtCE/s+UmLtv65a/gyKBh1rbJzLv
         AMLE3UTJS0Fwx8aUTm+pqUlW2XMIaP0uxVvxX5XTMKNjTzGUZEsd1CYIWEtTyqjeKAy7
         D48OHynnOrYssWRDBhG2WXwhl2SPuGAzB64vO9vpbG9jDLPnDpgSRkNIPaJoYScYUk65
         y0Dw==
X-Forwarded-Encrypted: i=1; AL+hErEqd38Y/KE8cf902gIyCeVuzEfQTUn+fp7PEPoUF6GVGxRsYAJMcEGHCHQllJBxT/e/AmZ5BNEvvJEfog==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWfFNA7ORKNseGZ1km/Ibs/QyPXjlMvmW7GIAeJ3b4Y0Q7nP7I
	xUFRSIQyUXPWF6hSWbyX6a422T2pQ2H9mXRgkmb+Qn8OIS+EeIVHb73wc4pobJ9FMYTpVg==
X-Gm-Gg: AZFdTZe1Aj5kzV/JkcAptYBK4xqXNMppbDzWgPDDzOyvcQ3nLAY4QjNdwfim7WdBUTg
	/eWFHei+/j40r2KbzZsb/rCjlTKDHqgIBpK0cvQzL3jjwdFRV25y+C3B7Pl74Ui/TiyZciWgMqm
	zMb9zkKIzDt9SNDTVfs0jmX9LxLP8ccUmeM4iOYCktt1rIrZiVIjdcto4adwSsupiwL///vlyQv
	zTwyqDPvFXvHszGybErWcZQZwqXLX8/gZIOSISvaom8iQxWgVNLufwuxZj0dH98wgZgDvYFzrrh
	1B/HjueQFANpNQz7WBIPmkqCwYdzL0b3YUcmyU3bhnNDa1DfQRurlxnsqK2eoqchgR2OqGTLgjU
	cSsQug+tqmXSI4LZQblaQjnEayBztorz1shgvVo0FxDxXtzcsNdpYuqwT42lDvdAuU8v/Ypy2BV
	PrizH+7i581TTZ0BCRx7qRGZgeBJtmun4/lYkaIyLMxgNOnwuaUeHcDjk8sJbrQgM5y7/H7zibj
	KC2EdRN78ZiRk5yZY9RVeKNxE+DQHXrFbDAk9T6gu6Ytziby5vVHhrfPN/pRNhQdnQ11m6KstAs
	3GfzdYaDRvq4wk2+u/dmnqXl235uGQWLa557KQwy3nIHUPtdXPWhq0ZScC9eXuw2zj4RdHs5Cb2
	uMr4pOR/d2FPznHqV9bs0fNLqFREnpQLg+PIh4t0doQZ3cJm4NlgVUgwK3Dd1W8Mn4EzaBgMaE+
	+MuQhZmx2y
X-Received: by 2002:a05:690c:74c5:b0:8ae:a9c6:2740 with SMTP id 00721157ae682-8b7bb31d285mr16058887b3.48.1797452246984;
        Wed, 16 Dec 2026 12:17:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482551sm29330987b3.38.2026.12.16.12.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:26 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:25 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:15 -0500
Subject: [PATCH v7 8/8] drm/amdgpu: don't unmap legacy queues through MES
 during reset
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-8-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3404; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MmWVHgSE/w7tqVwFXxQbIcmnIMpj1dVcVg5HtEGXXjY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh79a+C2iitgTuk3ueXLTtcfnymrva7+PIN12tPlx
 1VPKL6p65jIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPXNekaGL+xHpSWLU844bP9+bpZu66apFWqhJVcS5HWCn/Sz803cxPCHK/HHue9
 pCmzrPfl+TZPkPWU6x53j+cYv0ma3mTfbp0xhAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got one.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, stalling recovery by that much per queue.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. This also runs after a reset, when MES
is back up, so unmap them through MES directly; gfx11 always uses MES.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..975ae534c4c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 8a63c68e445a..fd4815df417c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4666,7 +4666,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQDs belong to the user queues.
+		 */
+		for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[i],
+						      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

