Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358172;
	b=zMaMyVkVDXkxUk7jArpmhCLFjdmLE/AmS6J0ovTAih1aqWruk4T3HDPFqvQibKubWMHL
	 +OkUTiiCa9gAR1I9vNB7Kz9HjRMXNl2CNjHljbe8keDzxZio7KxIHjatigZByf0mRDNIq
	 uHl+OoOxLiqlPgRT5SoJIWQSTRibuWUZF+qy//yD9/rPlTOhm58Us6AqQ2vAZfMQNc2VK
	 x5VkW9jBrcCaDcvuU+ytPP2U7OSG4+HBUmTTso0i0c7/wXvCaUJP6AqTaG/RJ/FF9OCHm
	 MGBJY6wzmYqCelAhTVJQifgdp1b67NQUCFERgh7JnD/2AWu9jC+hM7rzwYGOitUF/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
	b=y5Q0rb8uZiZkQkLaQ7tqGshp6BypgWmIeP1L/4sugkhXuJUS0cEPqma1brKCbIt0BFVT
	 B0nxTFh/X8eDnKW9p/gwjUEI0Fy8bHTP/u+NoKBPz+t4En5cEXGRQCzg7TakpoXVIggwB
	 2krpbBgmsL8Zc86CNp0vcL6uiq3IpoKX419q1AuWeJCw5NAUhb0lLEHT19Axl+Z86zgMZ
	 g6jAuXW9ODipCBT6ZAHSrhmcprv+YnX3EEpWHmiZTpwRF4PNPaPnnzwMXpLY7VB+NftpY
	 9++d1bcM7JNgvsCnZDMMcmdIO+B8GMyi2pD6A70jX6OoaNR725E2vejeRBpZ/IAIjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZeUg1rR;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973B8606A68B
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 18:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973B8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZeUg1rR
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da564d9f2so1167683d50.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358171; x=1797962971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
        b=cZeUg1rRki2w2nP6TCWvUVi5lh4KVsAkay7fPLXYTSsl2PDJjpXLN981lFDBRsnY0i
         kXPOr5nUC7SAT/GGpMnJZ2IeE5BY6f9WB1xHUcGj3tkwM92PR7Z9byRaV5IBsK8OvSo0
         N3dFfLLWAQ5VK6rzeugl6W1ZTAmLDdGfSdStmczCJ5ngx+gHZ+FbE5coUcFuydHFwGsf
         1KR568AG6zag95WFULMa4Zhlpbh5W4SdgbtDaMEjQdWTo2EVEO2Ldgf5hOe3NyCfxnY3
         nQz/ROQLjy8CznFJ62BOWqPp9aOS6n2bAFaTEd6wvBfe4vEfFJURHNKrxNIVBvxFBK7E
         8m2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358171; x=1797962971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
        b=nOWYC+p/y0yyOqTrC3T0q8RXcFCgIHkUBSHD6emr4swTa86GYDXI7U0AzVMd742bJu
         FwukPvrFlr6vkvufJ3uDYAiLrig2DXCSBLusYLRDpQ6sE0hKG9ReImZsu4QwrD+qD2N3
         87Re1mjfUtSah87qkJVqnB4PzVZL8RqAkO3sMoroes1KIBhsR0p1lTjsUgv0o9xu2660
         OEgvj5K9cT+k0szVIL3rQ/VZLsisxyavX3gKG9DatzYuBO/zmPRDj8ZqwKP2xNYEwdJ2
         aisEvjypfztaFOr0CecAf9tanO3HlP42XOjxQ4Qq+Ad4WyThLmFbEJU4K/xqUaL71ivG
         46MQ==
X-Forwarded-Encrypted: i=1; AL+hErGBdB9IbMlYc+Dwjfub2eY3m+6cYrbUpMiNuf2TOWW7UDhKcATfzyAYmp9RPCQQSsjWUamdxt3nWEzbiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAJMlf+gGHAYC9VdBppXydT0PpP+jg11dP5cNjFpGHVelDE56z
	Q3V4QRcvweDwYyT3zvJN4543js1raU+J992ESoN/pSBgLj6fQ7DAg78y
X-Gm-Gg: AZFdTZcjy6LbWNrSepKF4KZJl4fjNlIWyq52xqPJMQR5dw1R54HulTEWmRtqk0H/QQ/
	HkioBjZka8oF/roDRle2uy935j1n3boKLs7Uq+H0+U03wAzI8u79TyikQe7L7rtvqWNlixWeZc5
	FEZObrc2YkNN+tRfdWTbapeYAoW+WL+4j3c/oTtnBtVy7fJn3HqLErX/uJXNl9zA3hn5xXPg7wD
	1hL+c7FPuOjdgsel/+Oi2fWNCf/TcK0L80wfJxy4zIa0h7fhjKsC2fWupLfb2N6VqSlElkJZQpc
	Ru6F3HsP1+qL2KpPzdHZkPrKS5mhbEN7KrEsF7vy0qaHYphWtLRBFiN88h8S7c7Hfnmglxgg8Fv
	aMxZuY+HJYVD8n5eioQckfsAsbpKgIxE4jRwHz5aplOSCUnnVfBfq4UrrzxZQFVzfxTWbgdIaiG
	XuBIAu5efZarPO6EIYy+9tsQSYOatO90oOORJKjDgfJghkBuURRiLY6wOIyOg64f7747BMMknRD
	dY+yuUPB91khBZNJ5ooT78ZGEK9gyrqO5yBsCjQEPKtlfe88jSt/oicFav0w+9dcSy/wTowRPgc
	nM4VJnb/bg614hxLi/95zR5GfdJnvtfdHIsp9rJzYvunPRywRze6DWM2bDsktqSX62TDmVeGDIK
	a5htRpVmibwFSnjQmInnUvzdi0+Xqn7EBlMP6y3cofk+BCJgOsj1yNcRXWRH8v6g=
X-Received: by 2002:a05:690e:c8a:b0:67d:b34c:9f08 with SMTP id 956f58d0204a3-68067e20aecmr4549655d50.50.1797358170577;
        Tue, 15 Dec 2026 10:09:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095382792sm979227d50.10.2026.12.15.10.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:24 -0500
Subject: [PATCH v6 5/5] drm/amdgpu: don't unmap legacy queues through MES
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
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-5-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3534; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=A7anqQ0uYOmfYW0SgW5O0kZJgv4F3VxeGcAFNF3p8Kc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLyEysk27mdPVpOR24/ob5AlDVLpeiDy4OyOF89G
 ed9p2o6PrIwiHExzBRTZIlbr8gyq23HUp/T0r9g5rAygQyRFmlgAAIWBr7cxLxSIx0jPVNtQz1D
 IEPHKB4ip8egkVlcXJpapJtWUOSQl1+SWJKZn1esl1+QmleQXqCXlplWkpGRX1ScCjRCLy+1xNT
 V0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0pyBi1MA5prjcxj+ZxtrbHVZbJ
 1ZU3lWavrGM/Lp+y8UVfzVZ2jKl/tYavb5OsM/q0ilvrqp89vLmt6/t5rwlrmkyiRrSbIZ49R7E
 S4aeQK8AA==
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
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. That runs after a reset too, when MES is
back up, and has to happen then as well, so do it through MES directly,
which gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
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
index 570f0f3a2ea5..49058043544f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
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

