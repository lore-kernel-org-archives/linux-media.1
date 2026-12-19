Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665954;
	b=cTLENe+iaBJB30WnkZJQ7qnrfyE5QsRD3lYm6ZPbVMgfXOls+/tJn6l+aSutUdUhaQQe
	 byAD7GsmRqPSfWqJv8IjVe4r08IDZe+h3YjwCubM8L/dix37JVntVJNnQhElLWcFgY99W
	 PSSNwAvfRVubSkQCabQdxQ+T1ine6FD6J0FfL4w5ITEg01QJBZgKD5FTYmuFBZIA0eHWB
	 /1Ab+y1LzusckZMoQJAKn6j38gWR2sgkwKslmtKxvk5CF1gqsjSfyg8YUBEI0Qu+JcLQg
	 dwiuwpROadq6kK3MsX5nPhwJwDtGMbwSl3WJqVd7UwWqfqcMUD5gSBk4WgKFag+Jxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
	b=fgkohlcNaQ04ZcPD3d9MQ/yFp5iwzMsziap+ajccY8pDXwuDoE3h51sfU0eA8NYmfnSt
	 uBFSCN0Czr/fMt4czHOoVIDJlxjc8B0P7Fd+tX8v9WQ4PDloVNX7Em35/eibFsmOAlUpx
	 W10uI/aDpuSOL/94XzpYwXICphrAKRBSnxEB4bEZIQFCgr9FcjT6RkyQfs3XF/r2BmlG3
	 N53u0e8AOVyXUobJ6Rx4NptTZ52+VhLaqh+4dMtYkMfPFHMw7ot9ZwobV/hLuKofHwQSu
	 EYJiVnW3xLtp5kW2+j8YfL32GDfH6vU+Ki5/m4Q6SOf2UW0TovJRrOHA/6EWYmtcmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MS7yiQ6J;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E953C606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E953C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MS7yiQ6J
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05bc71e01so15963095ad.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665953; x=1798270753; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
        b=MS7yiQ6J3n/8y+q/4gwOcYXJ//p8K7kkJPupySe2W2t++q+quKbQOUezD3rHcgxGB9
         7eRyjVorFBHQfu0ilxM/kkitV/YkOsi+/mEXS89x01l03+27CBQ1X3Vlr4XbAImwTovW
         AC92oiTCubz/SG+ZoMHmKjQ9mg0HSP0TnqVHFs2XyWhVaw30kso+8uvTttktus4zwpZ/
         EmwL0O9MgMBl25tFhrPa6NUcWaEx/gavvgLxkxGKxkpTnNZPW2/sVIdKTxgVTYB5WnzX
         T9F5QVcK56giMZI806Qu9Rts+mI3sUyiXrWX51d2iPuSU2XN8PAnW1B1N7uVxzaPA2Lp
         xvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665953; x=1798270753;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
        b=oekE0blwjpXZ8OGzfzxBVbNfdJMU9M+VyW62qbmQTjEkeA8IQLgW3VbriblWcVvmtO
         XkI3eHEdDJYG2qaMOmGKFt2Rb6RPEd2eenIrydnLl/MPDcFLYWaURE+XYbBHGtqDfCcZ
         onm46cbSM21+TwI0W2jTi2SELk2S0PWsYOosmeTIZ4aP2XX5QFsuQwqAk1xPwZ54tAAC
         vlW8cBLbNVxusMn5iAqhX5ozVS+8e8jJU9AKq+R3ibfsk6U9YiBjN5ze39ZumNZxsi1T
         PJ5Yq7QU6NsiYiyIOCZbFLwy4ZHWTMZqvdZIGrzg1EC9g1Xz9uT8NaekpM9axRFvAdsa
         L7rA==
X-Forwarded-Encrypted: i=1; AL+hErHXTfPhY9Kt+bzEGE5Au3njuReSxy10gRQIz7iYsvx+UjPscTLJ14T//R7Dbt/k96IbEG9L/NKbL930Kw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVA1ntuIhvae3AO/r95esx0uZIz4AoaKh1/Amr7jd9yEn7SgEB
	8oG1WAWlmPFm1pXdjfKwXobJNXR0ou5uwa0Wpu+WLAHLKyqlvjc6eCtV
X-Gm-Gg: AZFdTZeoT1EQDNXnv6/e6BigUsNND7jTu6wEa07Md91N3NXXg6k0lsGqSffGUTDgVPi
	OtcBYATawhwf6usaqWmrz6k4v+EYTfwlLqptirRuCpsFfB9l9kkjLONCokuubTZtL2iZZDFstiU
	7HfCUk9CwV5sFzVLd1C1BpRlPImt5K6Y3SyrTMa+qDtUvIBZH01TQCaV4WKS987dil0vD6afKJU
	FEOvqzAfK9kSIHqHPrFcW9iHOsbZbd9AS5VoFi4S1GNNRTUtBc+noMeD2xdUJ5xTEEKxJjSNSq1
	bgwR8W0B55+8e5yQKt1YX/V+U/faehomPpMnaGz3xwCC2qlApIHkW4qMYECN8EtgRNRxQKcEEiC
	/oHTtrEwwbhuUM4K1QEY+dqDewvYEx+Pr0UxVr1tNVr7eHm+w2R+JhbkLiI9RS9YR7wg2oymkx6
	j5IBVnocHv6wN1GtXUc7mc21rgW665uEsy0+vOgRcYOpAlnyEtf3llPucaRl9VUSn0EqtHgfmM+
	PkEjK2BfmpbpTEmN0S+J/nFXNGQFC2k9lHEwBWB41KweKDH0RWEEEI3Ls0FQ5W/akSxiQID1DdT
	/b5aoVCMfBQ5e+WOFbJzrRA98qTd1Ij/OMdlmaNBOHAXOnQ=
X-Received: by 2002:a17:902:ecca:b0:2f5:96ef:d09 with SMTP id d9443c01a7336-2f596ef0e16mr4208685ad.4.1797665953254;
        Fri, 18 Dec 2026 23:39:13 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:12 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
Date: Sat, 19 Dec 2026 16:36:05 +0900
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAOUzJmsC/zWMwQrCMBBEf6Xs2UWTQor+injIJlu7QmJJ2lAo/
 XcTxdu8YebtkDkJZ7h1OyQukuUdK6hTB26y8ckovjLoizZKqyvOJWEJSBI9lh7nxDPSYMiPgzK
 98lCftRxl+1rvjx/nlV7slqZqC7KZkZKNbmqVTwGDZHf+B4y8LXAcHxpSP4WgAAAA
X-Change-ID: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Gyeyoung Baek <gye976@gmail.com>, Jiwoo Kim <arpe1618@gmail.com>
X-Mailer: b4 0.15.1

The current bind paths do not separate allocation, application and
release; the three are mixed together. This causes the following
problems:

- Bugs:
  - pvr_vm_unmap_all() endless loop (hang): it allocates on a path that
    cannot fail, so an allocation failure makes the unmap fail. The same
    VA is then found again, and the loop never terminates.
  - Three UAFs: a page table sync outside the lock, an MMU flush after
    release, and a VA unlink before the flush. The GPU can reach freed
    pages through its TLB.
  - Others: a missing flush for maps that overwrite existing mappings,
    and an unlocked GPUVA list update when a map fails.
- No asynchronous VM_BIND: its upcoming run_job() is in the fence
  signalling path, so it cannot allocate, release or take a dma_resv,
  but the current apply stage is mixed with all of these.

This series moves allocation to the front and release to the end,
leaving only the application itself in the apply stage:
- create: does all the allocation up front.
- apply: only updates the page tables, syncs them and flushes the MMU.
- fini: only releases, after the flush.

Patches 1-6 separate the mixed parts on each path, fixing the bugs
above, and patch 7 routes every path through a single pvr_vm_bind()
with these three stages.

- Patch 1 separates the sync and the flush from the release and moves
  them under the lock. (two UAFs)
- Patches 2-3 switch the GPUVM to immediate mode, so that map and unmap
  no longer take a dma_resv. This also fixes the unlocked GPUVA list
  update. They are taken unchanged from [2].
- Patch 4 defers unlinking removed VAs until after the flush (UAF), and
  flushes maps that overwrite existing mappings right away as well.
- Patch 5 splits MMU op context init and fini from allocation.
  (no functional change)
- Patch 6 turns pvr_vm_unmap_all() into a single op that does not
  allocate. (endless loop; supersedes [3])
- Patch 7 routes every bind path through pvr_vm_bind().
  The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

The VM_BIND ioctl, the asynchronous mode and sparse mappings will be
sent separately on top.

[1] https://lore.kernel.org/r/20261108-pvr-vm-bind-v2-0-730103d2cc9a@gmail.com
[2] https://lore.kernel.org/r/20261011-pvr-gpuvm-immediate-v2-0-744ddc6644c3@gmail.com
[3] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com

---
Changes since VM_BIND v2 [1]:
- Drop the VM_BIND ioctl, async and sparse patches (v2 4-6/6); keep
  only the preparatory patches.
- New patches 1 and 4: fix the bugs Sashiko reported on v2.
- New patches 5-6: fix the pvr_vm_unmap_all() endless loop (5 is
  preparation); supersede [3].
- Patch 7 (v2 3/6):
  - Move the sync and the flush into the apply stage, under the lock.
  - Route pvr_vm_unmap_all() through the same apply and fini too.
  - Drop cond_resched() from the op creation loop.
- Patches 2-3: rebased only; no logic changes; Reviewed-by tags kept.

---
Gyeyoung Baek (7):
      drm/imagination: Sync and flush the MMU before releasing bind resources
      drm/imagination: Switch the GPUVM to immediate mode
      drm/imagination: Stop locking reservations around map and unmap
      drm/imagination: Fix UAF of removed VAs before the MMU flush
      drm/imagination: Split MMU op context init and fini from allocation
      drm/imagination: Fix pvr_vm_unmap_all() hang on unmap failure
      drm/imagination: Route map and unmap through pvr_vm_bind()

 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_mmu.c      | 165 +++--------
 drivers/gpu/drm/imagination/pvr_mmu.h      | 123 +++++++-
 drivers/gpu/drm/imagination/pvr_vm.c       | 447 ++++++++++++++++-------------
 drivers/gpu/drm/imagination/pvr_vm.h       |  46 ++-
 6 files changed, 455 insertions(+), 338 deletions(-)
---
base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
change-id: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

