Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311990;
	b=nkAJ4nKxdzLNMTRhO6Cha4qqQ+p47FIuj0+u+x721/Hle6gUDvdOLJTOS286Q8UBrhWK
	 lQj43dZybhNf+6ZfGcJCGr/qxUQdL9p3H/1dh/APLXebRJnvd43auf29kTOFWIGgBgbmc
	 dKXkzR29git0v/fBPNPTsDT/qdF94PSZeN/FNtlkRafzg7WDEBY5VpCZLPWNZS0jwY7C2
	 gyiXDSdih8it/lS3URQsQPK8JkzwDkG0uewosulJddKTMh1N9mO3d0wexwl3hPO6mppoz
	 euJCqnggyQC7+ho3sQ2a2mygsdDFiG9h8oCZ/3MO6lvjv+qHedc+j+Z/rvCLEnNBKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1dRC3QMunAU1k2w73AzVh/tBFFqb3DsG70w5f7t813g=;
	b=DygRadQ5i6ud0gS3twpOY6BCrL1ARGD+XRzZZE7h3FdeFI6J3Ob2c5wXJyYenmlDxyc1
	 yCdJd4GPs7S0CdsGhr/4sx6Hd0MR/o4eFvAos/7cYy4ZFz1NEN6I1DbJprVEwhJuhWuq/
	 sw+5y4L3J/Ip6OGssscVEa2HCXJhzUFxqB+9xtux/FNgTF+runuC14fy4/SNN/MBCF1e0
	 wMI6VTtRvbsSP80ceuDYxD0YywuZU6k9H0mg0gKxvddgI7OokkLslnAo+O4Gf/brm7cIy
	 s9ZcUZPm7pkbXRZNoFfXGIhrZ9zdgK2ptJW782ePat+YTmqoVxtk/VbVBR4nhJRjY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgjko6JT;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78690606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78690606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgjko6JT
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so9822320eec.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311988; x=1798916788; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1dRC3QMunAU1k2w73AzVh/tBFFqb3DsG70w5f7t813g=;
        b=Wgjko6JTObgROY3ploFgq/n2A/+6zmdUNmQvvNaunFdp7RQBAfg7mbKUrUYmc4FHTB
         Ct1tRp/tk0IfInwN2HcUqfGwCcecOnzZgk6nZ1FnhDR9FihYLNxHhaZK8MRkcboVDEAg
         U8dP+omUko3dFJAHGWDg91lyrLyUQUfmWckNSYLB84W2/qJ93PfrT/WFd0pI792B8c28
         5e06fEzPiEGxV1LM9sNtC3T6/S95dYjhy0Tj63TUcw+XkyeWRi8GoTWJW2B3UYzbjlk1
         mRvs5aC1f1cPW1NDekg4om74QVEIeohaF8bT/jvw5MbVPnfxHV/LQmvQzjlNxVCURKL/
         tk2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311988; x=1798916788;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1dRC3QMunAU1k2w73AzVh/tBFFqb3DsG70w5f7t813g=;
        b=xnEf9w/wMjukA5e+8AplMKSBPisRl1CQk766GRDoOHVcadpKNtnR9xJCz0bmVq07Lc
         TZ8ZZPn/e5K9YEl9bCs+hAL4rlVbYgce1RJln9g2q96jT8I7iJA+i2zPDyzvu7FYWBHi
         ck9K+zW8/wnVaESSOdtkBMCfKoueM71exjvDJZTrEPbF1IbPPsoqCrdZoRdwC4r0k0qH
         ZuOVNLmvx6tHP8bBSBGPXpdLdbrdPe1B8tGl4gYcpXRE+8chzKvKHemXVhsUdWOpBALY
         myh65bvUJrFNY6PWyfLTJ9NX3eJ6zx/dVdZoK/Fj+cQhGtbab0buB4Tu2h+vC8nmrKw+
         yiQA==
X-Forwarded-Encrypted: i=1; AL+hErFtCgf9LytelvViCCxab1tcUwkjRZ1cuEi0aLPOujbFstXFggG2HOAKXorqePaVLTi2pLhrRvNurfY9MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBxQvb85NHZkOkfllMB6dhvO35ZzrKFbUq76SKBNRug8uHH5/U
	87jGlKMKf3tpW7h5UhoKZhIk2rJlhF0hj0ryUxEPmboognwsiOHaNb8q
X-Gm-Gg: AZFdTZexXcnERTiXdBaU9nJBTjA8DJ0KKkHrfdXn17UWRx89ROD+Nb/oOlO6msCQ0tN
	HnoOMTaNpWncdPgvt5TcDqOrt+QJzCj+h+xCLt9ggdSNc3/pUaoioIABzz+Of+mwc7CPtZB1Mzj
	b0bCpUYTnoIOWKex0mzQ7f6ibFqUe3p4i9s9c4p8rbL1HgrzM0SetXaIRZGLtbwCub6hkwVibdN
	Y+egZ2KyswHHeNmWVw6uWCOFD0t3nWUmL/41zotvuxvA1HBeezv58Nq9iRFtKFLuhKZx4PGONAm
	d/eZQ0678Fvi0STWbAgkqXb7sKTMSbqwfMjosqWVjYa4zb+XcGhjUnmUj6QZxQhpfmldwOm6v/J
	tkRCFhpaeqhIV+FljXqT8DuYpPiBN6ChNm+gOVAHsp9FjnJ2KDeRVrGxU9/t1ITkMaDvtLCBJr5
	MCUFXEdZ8JpcNrLDzjiCjxNoq8xVy6GG5ABuLxXihCdqKYLL5LGsKO7gDI49PdWNce3Tk+x0tQO
	lmzBw0wNFcl9UFLys0O+zzxl0Qq16yfxEYp7IjNXCX3zp34YIthGEchjfI9/31q+gILLgjVuhUc
	utV3elTqgmcHG5GUNbL/OvxaXEtue+ZEQEdseNedOtc25/BCqkKO9suJRlcpkfljfHph
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr24283760eec.3.1798311988370;
        Sat, 26 Dec 2026 11:06:28 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:27 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH v2 0/7] drm/imagination: Fix and consolidate the VM bind
 paths
Date: Sun, 27 Dec 2026 04:05:35 +0900
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAQMGsC/32Oyw6CMBBFf4V07SgtBsSV/2FY9DHAGFtIiw2G8
 O9SjFt3c27unNyFBfSEgV2zhXmMFGhwG4hDxnQvXYdAZmMmclFywWsYo4doQZEzEAsYPY6gqlK
 ZtuJlwQ3bPrewpXm33psvh5d6oJ6SKjWUDAjKS6f7FBlvwVLQp98BDucpFXsK0+Df+77Ik/D/l
 Mghh1YLec7ztsZLceuspOdRD5Y167p+AMLt+CXxAAAA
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
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Gyeyoung Baek <gye976@gmail.com>, 
 Jiwoo Kim <arpe1618@gmail.com>
X-Mailer: b4 0.15.1

This series prepares for asynchronous VM_BIND. However, it fixes bugs
that exist in the driver today, so it stands on its own and can be
reviewed and merged independently.

The current bind paths do not separate allocation, application and
release; the three are mixed together. This causes the following
problems:

- Bugs:
  - pvr_vm_unmap_all() endless loop (hang): it allocates on a path that
    cannot fail, so an allocation failure makes the unmap fail. The same
    VA is then found again, and the loop never terminates.
  - Three UAFs: a page table sync outside the lock, an MMU flush after
    release, and a VA unlink before the flush. In the last two, the GPU
    can reach freed pages through its TLB.
  - Others: a missing flush for maps that overwrite existing mappings,
    and an unlocked GPUVA list update when a map fails.
- No asynchronous VM_BIND: its upcoming run_job() is in the fence
  signalling path, so it cannot allocate, release or take a dma_resv,
  but the current apply stage is mixed with all of these.

This series moves allocation to the front and release to the end,
leaving only the application itself in the apply stage:
- init: does all the allocation up front.
- apply: updates the page tables, syncs them and flushes the MMU if
  needed.
- fini: only releases, after the flush.

Patches 1-6 separate the mixed parts on each path, fixing the bugs
above, and patch 7 makes every path share these three stages.

- Patch 1 separates the sync and the flush from the release and moves
  them under the lock. (two UAFs)
- Patches 2-3 switch the GPUVM to immediate mode, so that map and unmap
  no longer take a dma_resv. This also fixes the unlocked GPUVA list
  update. (taken from [1], which this series supersedes)
- Patch 4 defers unlinking removed VAs until after the flush (UAF), and
  flushes maps that overwrite existing mappings right away as well.
- Patch 5 splits MMU op context init and fini from allocation.
  (no functional change)
- Patch 6 turns pvr_vm_unmap_all() into a single op that does not
  allocate. (endless loop; supersedes [2])
- Patch 7 consolidates every bind path into the three stages.
  The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

The VM_BIND ioctl, the asynchronous mode and sparse mappings will be
sent separately on top.

[1] https://lore.kernel.org/r/20261011-pvr-gpuvm-immediate-v2-0-744ddc6644c3@gmail.com
[2] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com

---
Changes in v2:
- Patch 1: Move the sync and the flush after the dma_resv unlock.
  Waiting with it held could deadlock with the IRQ thread. (Sashiko)
- Patch 2: Drop a redundant deferred cleanup call, as
  pvr_vm_unmap_all() already does it. No functional change, so Luigi's
  Reviewed-by is kept.
- Patch 4: Flush only if a VA was actually removed. VM_UNMAP on a range
  with no mapping and unmap_all on an empty VM no longer flush.
  (Ryan, Sashiko)
- Patch 7:
  - Keep the op on the caller's stack instead of allocating it. Unmaps
    could fail at the memcg limit. (Sashiko)
  - Flush the MMU once per batch instead of once per op. (Sashiko)
  - Do not claim that apply meets all the rules of the signalling path:
    a failed flush leads to a GPU reset. (Sashiko)
  - Fix the pvr_vm_bind_ops_fini() doc and drop an unused include.
    (Sashiko)
  - Rename pvr_vm_bind() to pvr_vm_bind_ops_run() and make it static.
    Rename the create stage to init.
- Add Ryan's Tested-by to patches 1-6. Patch 7 does not carry it, as
  its code changed substantially since the tested v1.
- Link to v1: https://patch.msgid.link/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com

---
Gyeyoung Baek (7):
      drm/imagination: Sync and flush the MMU before releasing bind resources
      drm/imagination: Switch the GPUVM to immediate mode
      drm/imagination: Stop locking reservations around map and unmap
      drm/imagination: Fix UAF of GEMs freed before the MMU flush
      drm/imagination: Split MMU op context init and fini from allocation
      drm/imagination: Fix pvr_vm_unmap_all() hang on unmap failure
      drm/imagination: Consolidate map and unmap into one bind path

 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_mmu.c      | 165 +++-------
 drivers/gpu/drm/imagination/pvr_mmu.h      | 123 +++++++-
 drivers/gpu/drm/imagination/pvr_vm.c       | 466 +++++++++++++++++------------
 drivers/gpu/drm/imagination/pvr_vm.h       |   3 -
 6 files changed, 438 insertions(+), 331 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

