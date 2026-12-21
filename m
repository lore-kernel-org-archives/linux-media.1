Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881918;
	b=Kq7nKpSr17yAKUsULlpSULszX0tn2O+J58Ky8239AcKLErLE4kJ/nbai3kPLoKzSXtlo
	 Zkj2OCz2waByuaCtyz3Mmx9ZwkbzVZkMsptl1FAVCNXLGG4Q33GUAN8fH3d7gATcEeQye
	 AJXHpWxGrF5yga6ABBgV0GEmq+fN1jpf1s080RQCpccQsQqdKqGZizAhRES1bVYtiZM1L
	 euzgLPdXPzw6SeSRq25byrfIGuuwFPvFsGIlRhUOF8EUuJujLSM8P60IquI7+1TA9bQY1
	 +022H7+W0laLSSC4C9BwduiWkBNoo8h3FSAxMDRl/iYvH1oaIjF3mE9yCHT3RJG4WVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LcL/Ylzz+ThYwRls3whuWHJmLPY7uAzcEFgQxN9So+Y=;
	b=BG6OvlJfovEHCWlQh+AYoXxmk0240k6juLlGd5c3QGKhfAlwd6Eq6WoC84kSE2EaIIWq
	 a1lehi6sXeg1+YIhzRWwLCqEcwUnNWWz1bgcjKtQmS72moviacs0ev46gx5pHeMlBJgpk
	 eXfu8JYawR+p6j5ZxNILxICX7nil6/hen3ZSKL7qNgjw13ooEGQlnzzoc0v25ZkH5SWAo
	 v4NRqjyyXte/XfWdqWwGWP8HNrJ3MZ3WoNcYRa//S3H1E16IVWPWdpBwshiec9W9L6zGo
	 WAobxCFwi3recddeHCs/i7isuwIrO4LIEheFFKaYGDepB9/bescnJ9Ea2Tb60dfRUew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOrEWC69;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AFF606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOrEWC69
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56c646b924so17376066b.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 11:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881917; x=1798486717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcL/Ylzz+ThYwRls3whuWHJmLPY7uAzcEFgQxN9So+Y=;
        b=jOrEWC69ebsnHIUzY+7WCR0krUEq3S6zqLE6Bo5kVSVDgDUyOwoH4s6jSHwbKVI/MV
         cIqsR+jrkH6GsxYnJ+6NBJ7QLG5qnlcYUC2Fd1Ovb1DDFDnflWBGynTmb57ocbPpWX1m
         qd6wMT2hseveq6Po900ql1uvBpQ0JyUXr+P5o/UG44edidlw+g8PU5gOcUkSWfWmlYPl
         mII66S8GjiNvGw2SxaIddCKgeva+LWjxju4aO4hwcaDjhVZ8DWt3nCJoX+8VNKzBzUBJ
         rJPsMMpBrSUeCYySCDtO40kHUIExUVjF4LLMqgh40jXqJEQ8oetcYhhjY0iIb9ON1B7k
         W1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881917; x=1798486717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcL/Ylzz+ThYwRls3whuWHJmLPY7uAzcEFgQxN9So+Y=;
        b=RHavZjtp/Dw69yvEQJe620hb1KBNhapoqOKLbNswiS0567U8urWMF3fccs6n6rTOz0
         i43Bc5rTzzG9L0/QO+77J0Ige2FSVQQE0JoB8mEyDPL3XK7WfY7QaZ/6R9bwzSlAsRJZ
         8ISQswasgxEOC0Ed91EUWsR4dOMe1ulmJkqiOA6armpFRalOkp3ZxvH6UYh0jmISLsng
         7M5mhSJc/PCracyz93J9E+MgW1IZnomvXbB0h0VFj7aNFMbFBNvPApuScc7Qp0/yk0c9
         sA7p6ETA8je8nGMaQCJ6x/YGqBlunhn/KtxlQi3BLRayPz5SZW2pSACmtF8p9RuKSls+
         xv+A==
X-Forwarded-Encrypted: i=1; AL+hErEZ46v+iSvmlDgwEFJ095/ZAK3v73MJ50RLtN71HexF80ort9D2TLrxp1XSOZQT6ZHGXSIUrvt1AM/GLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHufJns52bk4WikkVvt7W4jm2FIWD6pOYhAPExvBNNk68+qzGcZ
	GJgA8+uje1occuak3hy4svUD4NzBs/zrI30QCgZou13cTft4OB35WeyF
X-Gm-Gg: AZFdTZdKS9VZle4PZ1/Cd5vWyk+lmw6qZbxAAJOphDhv/Cdr3R2npK3JfQ95d6xHAXc
	tbA0059sms3nH8rhPD1NU+u1d0xAAIwcgR6jTwb/zrFjhuFx04S+MJDVHO+UWxqTdBGpedRrj48
	owH4nAtXJBLCzt2iIjAt/DF+hGwV1NnA0AK3XX/rrca7Ebm0/nvcD3IPawUnU2cs3AwrSL07f+e
	2yxQXqgpzXeHjsDvGNK/VRki7+8AwyvkhhwijijeQ3Wtmk/ughRDQl7WJiZVse56wtAqXGgRgEj
	Dw1f76MsPh3r2n0ujLjo70FRh4oFZIRsUzkaVt00rYxdhdDJyMQj/fKEt79q29+R6btbsyooogc
	TZuRXZJdRMIYcXnZu31WzGgMZJw4nDuUsf6iGCQS3KH3usSrB+xAlo575zML2BVsCv4M4LxVdmc
	+TnMu05D/Hna+dKptnVKkzGAgrsqFO1RIFWw+4cFzVkU1t3I4N7QBV+aHFOXvOSvJjafLrIoJ3J
	FwLrZt3wSb3oYJweSd7BwcHuVBRq9EnZPzsS7pSrRAn9GbuN8FFnLLBK5WLPWJNG/nXmy2ohwTV
	Qhlndjvb1foKx7F7ZAqIYtR9Wm0UVSaTyb0XIqCLb5WHU61PiF5ABLWF4tgra7bzXRGbOngoVbn
	tfNKG/U/Shd5/3IIL3VsNUihx1JyLEhI1iS+ZKdThb0UyXCzUI4lGJNcOSVY8c9Wru1t8
X-Received: by 2002:a17:907:3daa:b0:c59:db12:1dcd with SMTP id a640c23a62f3a-c59db122741mr150941366b.24.1797881916354;
        Mon, 21 Dec 2026 11:38:36 -0800 (PST)
Received: from localhost ([178.214.243.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm186874266b.19.2026.12.21.11.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:38:35 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: alexander.deucher@amd.com,
	phasta@kernel.org,
	sumit.semwal@linaro.org,
	Chong.Li@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org
Subject: [RFC PATCH 0/2] drm/amdgpu: Prune VM TLB fences in the background
Date: Tue, 22 Dec 2026 00:38:31 +0500
Message-ID: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Christian and all,

On my RX 7900 XTX, the first UNMAP after a burst of page table updates
can take almost 20 ms. If each update hits a busy predecessor, completed
fences accumulate behind it. The next update after a pause can end up
releasing thousands of them.

I first compared commit 512bf5c2e57d
("drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4")
with its parent. Four processes each repeatedly mapped and unmapped a
4 KiB GTT BO in their own VM with amdgpu_bo_va_op_raw(), without CS.
After 200, 800 or 1700 ms they paused for 150 ms and resumed with MAP
or UNMAP. I timed the first UNMAP in either case.

  Kernel                 First UNMAP >= 1 ms     Maximum
  Parent                         0/144           0.273 ms
  With the change               94/144          17.127 ms

Patch 1 lets a caller prune completed links in batches. Patch 2 checks
every 128th update whether to queue a per-VM worker. The worker takes
a reference to the head and revisits it about 8 ms later, so a busy
new predecessor need not block cleanup of older links. The limit of
256 unlink attempts per pass cannot bound the cost of dropping a
reference. The synchronous walk stays in place.

A standalone reproducer for the second test is available at [1].
Run it on the above commit with and without both patches. Use the same
config and four cores away from the GPU IRQ. I used a Ryzen 9 7950X with
KASAN off. The test needs Python 3.8+, 4 KiB pages, libdrm_amdgpu and
render node access. It takes about a minute. Substitute your PCI address
and CPUs.

  python3 -I -S amdgpu-va-repro.py --list
  python3 -I -S amdgpu-va-repro.py --pci 0000:03:00.0 --cpus 9,8,11,12

Each burst lasts 1.7 s. The UNMAP test ends on MAP and pauses for 20,
40, 50, 55, 60, 80 or 150 ms. Separate bursts end on UNMAP and time
client teardown (VA range, BO, device and fd) after 0, 45, 55 or 150 ms.
I ran three rounds with four clients each, without tracing.

  First UNMAP            >= 1 ms        Maximum before / after
  IRQ not controlled     59/84 -> 0/84      19.111 -> 0.942 ms
  GPU IRQ on CPU 26      58/84 -> 0/84      19.627 -> 0.305 ms

With the IRQ on CPU 26, at least one client took >= 1 ms in each of
the 21 UNMAP phases before the series and none did afterwards.
Teardown after a pause went from 28/36 to 0/36 at that threshold.
Immediate teardown still hit it in 10/12 cases on each kernel.

During bursts, the longest call went from 56 to 308 ms in the runs
without IRQ control. A separate test reproduced long stalls on both
kernels when a client shared a CPU with the GPU IRQ. With the IRQ on
CPU 26, the longest calls during bursts were 27 ms before and 31 ms
after. The reproducer reports IRQ placement where available and
leaves it unchanged.

In a separate A/B/B/A test, mean VA calls/s by SDMA ring distribution
were as follows (number of bursts in parentheses).

  SDMA           Unpatched          Patched
  2+2           209116 (22)        209023 (18)
  3+1           131734 (13)        131683 (22)

In the 3+1 group, 12 calls took at least 5 ms in two patched bursts,
versus none in the unpatched group. Separate traces caught repeated
fence waits in drm_suballoc_insert() on both kernels. I don't know
whether the series affects how often this happens.

In a separate trace I measured 476 ms of aggregate elapsed time in
the worker during 3.58 million VA calls. That includes preemption
and does not measure the net change in CPU cost.

I want to preserve the ordering guarantees needed for drm/amd#6077 [2].
In QEMU, all 162 completion patterns in a reduced software fence model
matched the original sequence lookup and kept unsignaled updates
reachable. This does not exercise hardware TLB invalidation.

Five Shadow of the Tomb Raider benchmarks under Proton/DX12 completed
with this series without a reported GPUVM fault or timeout. I saw one
gfx timeout on the unmodified commit and could not reproduce it.
I tested the full game on Navi 31. The original report used Navi 10.

Is the borrowed-reference helper a reasonable interface for dma-buf?
Do you see any ordering or lifetime issue with pruning from an older
head? I'd also appreciate a test on the affected RX 5700 XT, or a
suggestion for exercising out-of-order PDE/PTE completion on Navi 31.

[1] https://gist.github.com/NTMan/caba38fed06b7e4753bd4dce3d533844
[2] https://gitlab.freedesktop.org/drm/amd/-/work_items/6077

Mikhail Gavrilov (2):
  dma-buf: Add dma_fence_chain_prune() for batched cleanup
  drm/amdgpu: Prune signaled TLB fences from a per-VM worker

 drivers/dma-buf/dma-fence-chain.c      | 64 +++++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 58 ++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h |  5 ++
 include/linux/dma-fence-chain.h        |  1 +
 4 files changed, 111 insertions(+), 17 deletions(-)

-- 
2.56.1

