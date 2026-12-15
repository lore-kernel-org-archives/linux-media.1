Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358163;
	b=zudgFv4ubbq75PlLzhgxWPWNq+MhdJsc3X4i65WiWxcQXYf5aAFt4M/WG30+lwT7TvMs
	 FXKs0xL9tBjsBFcZIZWRlBT/0sWYpIHdyXT5WdoAnxLZtesSjTE7WT2Z/7miy2NmdmUwf
	 81l1aElQ13I6ueRQiMdHHHxPqpemtxouQauNXMP8e/FFXEO19C1Uknimek/E4WslAgTbP
	 Oa9h2ngdpNd+7DN+bvHdnlhzrreOCD7x7Lm0vU9XlOfdleOEXVlKh8J8JCc+JZCvrB0UI
	 LMrhNFae98KX9jAxE9gnwqDrdRUi6htau4cSUckvRXBVRl/WKep8J78f6DzD0g38syw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
	b=BiLX/qQUCttxW3yIMslkAXeGTiLxGJMNhHBGDLYrVqZzFzBFo2P7qXB8HxmQb7Ook2ht
	 9wV4PWlUIWXpzimdD9cXhsfQyKnJ5KUIPH+9xsNRH+KS0PXtcrWr5tuN7ARrBXv7D+pKU
	 IcIZMv669vOvhX6nygAYSSAJx/hZUnNeZIVb/80ZgWVzxrs2EF5LWqj/gMRNy3LWUYAZV
	 MtuBDcvuuWU6VdhU3oUlIS1e9J18cW9ZZYOXIyBaxSI3khlaXAFGt90QLCy2Bn2vsDmBm
	 49zxML5VH3NwMjZMNlxxuW31hICiB31CzAS1V5yG7gInvYQ4m2ff8UJhJ8TW/aCp67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h+J3le/i";
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E00B606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 18:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E00B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+J3le/i
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b76a7ecf59so12061607b3.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358162; x=1797962962; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
        b=h+J3le/iO8wT/iFjd4GgcsyFstyy5BOU91Zp487ZkLYfl5Dl9xkf5XwkFVViJo3LfL
         wR4raD11ccOSJKVIcbO56lqYOG7aWXtpLQ7ukNCY/wmaHNnS2X3lyeEyXaAUFEdZinAF
         rARb2jEjSLh9xYevQi1FxOJN1QI6EDbGcqRn2BbqFyi0nnd/BX3MGswtz6bbEZrQPKvL
         JAxQwYc8njdOsDwv75ZeNppWH+c/A0jOfRvJUKCUfnTBbAyMIN2Pe6GBjjGb4NALS9dY
         pBcK5pkOq5D6MMlQvp4lw4STsCaPpm2mkiSmGCDfL5BU26R6cAVqdEbLOz5TS3sJ8XlR
         +V2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358162; x=1797962962;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
        b=F6wrlanhEWV4NQdTaDFzp16g5djsHvWZSDhFGhj4jwA8d6PMkMEdL7hnz7uEfBTbtN
         dtCaMoE1wz329VRUdptVFhtuwsANANDwecgYjemKAjIYcBzfGKkvou5enMXwXLUF1jaO
         Mgi6MXoNHHo9LOdg0Hq/IbQlL+EwN1my1Im9VrUlkEiftVxbpmMta7Fu8grcGtAUIEGK
         bUdx4I8b+nev3F3nbBob5YlBov/GKkFGxbFjAEVuNoEltpuvIfk+CVJ28RjppXgY1RI3
         dUkSg+Teqzi0rpb3iQivIuvFwMJU/jehSIauznM+OU7yFwZlAQOqduD+Bn07p+mEYrom
         //bQ==
X-Forwarded-Encrypted: i=1; AL+hErH1UEynK1ZoeuAJwdh8ox/+aguen6HOM4IuS/3Q/17nEm36/nmD+QmE8kJh6E4IeWo/FXcE+5GfPZMmWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzNu7bYA93XeaBSdtIDLT4lnGz8249yOnS5diJpjO5+W66xIK3
	E7AAR6VS6HBdnHzzlV/rHKSKtHpDs1riyIsomytQtQzAxMegTZvVGfKJonmfFhvfwdk=
X-Gm-Gg: AZFdTZftXkn28BdBlS9AqFBOm/xjr4s19oZBsMDO4AHD/fJZ+EjH3LHsS624/vV4r+4
	hkpoOOcstw1racrf2Qc2Wh/3Jxj31doOsobtjwR6EtYr19szT6/y/QQhGauxbsnQ6QmlDFyP3nc
	fRco0VVk2C1KadvL/C2tdrmI+VF8EkESNCRATsCDyXvWJZOam5AUK8TC0+P3mPgxlPcvaEf3GFZ
	m3qEh32KnpcTCVv6KrNARzszu+g4ocvMz6wCvHlJONn0vGelJ+e2E5An7uMfjIbdYWctidmBnXe
	gQrvegeDtH/98h66AyMFAFMR5nShfEbyh7e7uzfsI9CJPxq/bUL2EkGj8z+bQRV7jXk9R/SEMwg
	3RaHK9hm3oNJsx+LcR0LIsJvX3+zqgLAfY3abMsopfpXtxbuP5DqtuJgla5HWjs43hpf8P4lOUD
	CLnvPnprhmJGCxpR6n4De0XRkp727IB1fwZsFwXWIDbUX4m257/AOr6FZOSc/x70nto2OJmqEnE
	4ABtrOARZQfCFW6FWod+bhjziuudeOMaJxpgRLEcvJKzKSLePJGnSC1W7MDnB5wDNkOjpV4trGH
	jmC0trNum9XI6OJ2VO7MfMNI6Q2VgeKKlqmXAncbGZET4Q6CPDQaEzLEINiC5eeqeAGgnhC1X58
	0Z1Fzk0BQaGS6y9nm8JCr6SXwRCdS75Un3BbZQlDBAer9g30zLkq6sbMrMHfW4kk=
X-Received: by 2002:a05:690c:39a:b0:8ac:b167:4877 with SMTP id 00721157ae682-8b7775d43aamr38116167b3.36.1797358161800;
        Tue, 15 Dec 2026 10:09:21 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a81b5460sm12660917b3.0.2026.12.15.10.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:20 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v6 0/5] drm/amdgpu: devcoredump and reset fixes
Date: Tue, 15 Dec 2026 13:09:19 -0500
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Py2rDMBAF0F8JWletNLbkKqv+R8lCj5EtqB9Ii
 UkI/veOUwqpoSEbwUXcMzNXVjAnLGy/u7KMcyppHCjolx3znR1a5ClQZiBASynfue1DO514wNm
 PGcOpn3hMZyxcVFFUNQQvLDCqTxlvH9T+PFB2tiB32Q6+W0Fy3kLuf70Bz8e11aVyHPPlts8s1
 +7PaHr+Hz1LLrgyUQNYMI02H21v09erH3u2jp7hDpLiAQQESQzKV4ih0W4LVfdQ/QCqCILGBad
 k8MrGLVQ/C9UEIZ2GEJWyQm8h9Syk1o0EOlkbE4X4c9qyLN9Wzv47CgIAAA==
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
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
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8320; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mPwH6GnXSjQYUS6VxT47JKxDNNRu6ZRLsdhEitU4ldA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVm/xnrddNrr+z1Vdj+tqFy2s0tjswLzZ2P/kr+NBJj
 oZ3gaFbOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaPS8ZGb47qgQaiT
 4t+6Xwd09T0cSItsCVrxIs3OoPM7GtcHkZsp/hn+nj1J/nZiaJfq0p43+1uvqDZMKem94PhXe2+
 8yfdPL0Tm4A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Five fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
keeping interrupts disabled while reading a large IB from CPU
invisible VRAM, dumping IBs read through MM_DATA byte swapped on
big-endian hosts, and reading VRAM of a runtime suspended device.

Patch 2 queues the devcoredump worker, which reads the IBs of the hung
job from the GPU, once the recovery from the hang is done, rather than
from the job timeout handler before any recovery is tried, and doesn't
read VRAM if that recovery failed or was left to RAS.

Patch 3 makes the devcoredump worker trylock the reservations it takes,
since amdgpu_pci_remove() flushes it with the device lock held.

Patch 4 skips reading the IBs from VRAM if another reset has started
since then, or a reset lost the VRAM holding them, and holds the reset
domain lock for read across all the reads.

Patch 5 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v6:
- Patch 1: the CP and SDMA swap IB dwords on big-endian hosts, so IBs
  are stored in host byte order. Swap only what MM_DATA returns, not
  the aperture and system memory copies (Sashiko).
- Patch 1: only read VRAM if the device is runtime active, holding a
  runtime PM reference meanwhile (Sashiko).
- Patch 1: drop Pierre-Eric's Acked-by, since the patch changed.
- Patch 2: don't read VRAM if the last reset failed or a RAS error is
  pending, as amdgpu_device_gpu_recover() then returns without a reset
  (Sashiko).
- Patch 2: take the coredump with xchg() in the worker, so queueing it
  twice is harmless (Sashiko).
- Patch 2: free a coredump that was never queued at teardown instead of
  formatting it, and don't capture or queue one once the device is
  unplugged (Sashiko).
- New patch 3: trylock the VM root PD and the IB BOs in the worker
  instead of waiting for them with drm_exec, since amdgpu_pci_remove()
  flushes it with the device lock held (Christian).
- Patch 4 (patch 3 in v5): check that an IB can be read before
  allocating its buffer, and leave out the IBs that would no longer
  fit in the dump (Sashiko).
- Patch 4: stop reading VRAM if a reset is waiting for the reset domain
  lock (Sashiko).
- Patch 4: size the XGMI peer array from the hive's device list rather
  than number_devices (Sashiko).
- Patch 4: skip IBs in the VRAM of a device outside the locked reset
  domain, as SR-IOV VFs in a hive don't share it (Sashiko).
- Patch 4: still print the IB headers if allocating the IB array
  fails (Sashiko).
- Link to v5: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com

Changes in v5:
- Patch 1: return the IBs read from VRAM in host byte order, and swap
  those copied from system memory as well, so the dump is not byte
  swapped on big-endian hosts (Sashiko).
- New patch 2: queue the coredump worker once the recovery is done,
  instead of from the job timeout handler before any recovery is tried
  (Christian).
- Patch 3 (patch 2 in v4): don't wait for the reset in the worker, which
  is now queued after it. Hold the reset domain lock for read across all
  the VRAM reads rather than per IB (Christian), taken with a trylock
  after the reservations, since a blocking down_read() can deadlock with
  amdgpu_pci_remove() (Sashiko). Record the VRAM lost counter of every
  device in the XGMI hive, which can lose its VRAM independently of the
  hung device (Sashiko).
- Patch 4 (patch 3 in v4): unmap all the temporary gfx rings through MES
  in gfx_v11_0_cp_resume(), not only the first one (Sashiko).
- Link to v4: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com

Changes in v4:
- Patch 1: read VRAM 4 KiB at a time, since the MM_INDEX/MM_DATA
  fallback keeps interrupts disabled for the whole call, and within
  drm_dev_enter() of the device the BO belongs to (Sashiko).
- New patch 2: wait for the reset to finish before reading VRAM for the
  devcoredump, skip the read if another reset started or VRAM was lost
  since the hang (Sashiko).
- Patch 3: drop the enable_mes check in gfx_v11_0_cp_resume(), since
  gfx11 always uses MES (Alex).
- Not changed: Sashiko's comment on the byte order of the dumped IB on
  big-endian hosts, which comes from amdgpu_device_vram_access()
  returning aperture reads as raw bytes and MM_INDEX/MM_DATA reads in
  host order, and affects all its callers.
- Link to v3: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com

Changes in v3:
- Patch 1: read VRAM through the device the BO belongs to, which can be
  another device in the XGMI hive (Sashiko).
- Patch 1: only kmap GTT and preemptible BOs, and system memory BOs
  whose pages are already allocated. Skip GDS, GWS, OA, doorbell and
  MMIO remap BOs, which v2 kmapped once the NO_CPU_ACCESS check was gone
  (Sashiko).
- Patch 1: drop the memcpy_fromio() path, which none of the remaining
  placements needs, and with it the __iomem cast without __force
  (Sashiko).
- Patch 2: point Fixes at f7fb9d677faf, which added the MES branch, and
  credit 11815bb0e309 for the amdgpu_gfx_disable_kgq() reset check
  (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com

Changes in v2:
- Drop "drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers", which
  Alex applied.
- Patch 1: skip IBs that aren't dword aligned and zero the IB buffer,
  since amdgpu_device_vram_access() can fail without reporting it and
  the uninitialized buffer was dumped (Sashiko).
- Patch 2: gfx_v11_0_cp_resume() also runs after a reset, so unmap its
  temporary gfx ring through MES directly instead of through
  amdgpu_gfx_disable_kgq(), which now skips the unmap during a reset
  and left the ring on an HQD meant for user queues (Sashiko).
- Add Pierre-Eric's Acked-by, which was given for v1.
- Link to v1: https://lore.kernel.org/r/20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com

To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
To: Sumit Semwal <sumit.semwal@linaro.org>
To: Philipp Stanner <phasta@kernel.org>
To: Hawking Zhang <Hawking.Zhang@amd.com>
To: Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org

---
Matt Turner (5):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: queue the devcoredump worker once the recovery is done
      drm/amdgpu: don't wait for reservations in the devcoredump worker
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 543 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  11 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  24 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  36 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |   2 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  10 +-
 8 files changed, 552 insertions(+), 94 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

