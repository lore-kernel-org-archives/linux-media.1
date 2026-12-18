Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634453;
	b=HVP+F7pDv63BpFEMhz6V+hpp7UYOtvYBxCWQXvUlOhTq3sh2dCWTCT7yYiLHD3LTy6Qe
	 wz2I+jTxyVaKpDwkhqlIyKA7kSd3FGmeM2p8RtTLy7hjzoWa38hS0zjLlBmCRpHCnQLS9
	 A+HVUqie1E4/39zvI1Uh5WsjldOOaU8a7fGglbNETzJS2xQ4QszORwGZPz8CR996uc04R
	 p2R9r1si7ILO/sbvQAeKyZTsew/7cETRdiUwiDtO1rhx5giWSbrknADKSTlaL7uCm2Oz+
	 9gQWhhGqFmDO6F7Ms+6ItV3Tj2wGLWp4qs1OUpd75ccEn30xKrXtXKx1LE8jVO+CmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
	b=ICDzOi6MvGlbtDSH5sO72j3PC1g/psTpRcHwKWqKBK3IMtpSs6a80LSkCUcUIHPeGnhZ
	 6mBToRRwQYlbMICX1CJ2oblO9jVLB26JU8vojJu1a6GTNln9A9kXYEMd5/BRizvP8DLjp
	 r1auEwmol1z4AN7VS69pnu3PYVQU8oO/LDQ9Z1zv0WhGpFGyig+iKTiyPz+aB7XqSeAEk
	 E95+cT0p5qlzovV5ulX5OveVaysnTHclua/clkpwYcGXif6Gr5bli3jWITkClhOh6sh03
	 ig7DKL679HS7FnPyReTh+zydLD1vI6FSeU0i5J76p6ZzJjRZeMnLwm+hHfaZsr7X7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIuWHuXe;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A786C606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 22:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A786C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIuWHuXe
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so12777545e9.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634451; x=1798239251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
        b=lIuWHuXeSHbT1uiYGFxAKCNhAKTQQ61WbrcVQ039CNTQAMRdYYc+dTUAok9OdxChwn
         jIug8gy5fkn7mjf9dkzhq44Q3AwbyGC9PTSyVuHn4ZsOiX/O4M/QwLvjX5VNcDXtpQuS
         OYptTiMD+mP0OQPCJZGw/fXes3nsT+BqVt/+o6YAyl7YdCn+D6whiM3XNgZxaX141EUQ
         U8iJZ9jDfUI6zexNZaB/Oil/TTOiiuqE1ZzIgZdXrX183CT2A2ONkTY1dp6n5luBi5C9
         hyKeHXqCk2QrL1XpNhXn78Z+O85w6TwMXW3kd15DD8LsaaSws/wpHm6zlX+DX2tiDC63
         QrrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634451; x=1798239251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
        b=pqITG99fqRKXnZbxEz3BMqG2lbr1r80OGMJVbRh1SYcz2QYFePKEpU31IIJ1rNcjyC
         E8W3eAsVDaH9+6euEbHLpr3ozIpARxt7LFzkFoWd97keOZ4XPU6D2pxrMBqQ6bIihjt3
         jDntBuP/TEUWkcA3LBD+HdbEmY0algC08FEazOOpCBwID3DBWvRUTbkaprg4V041Zdel
         slEmF+ofvdlVOoWO7QBTH0E1P0iL5skgCD42u+9yHgUYwMBlt47dT/uA0/f3QEqIELaG
         vDogxTFIAtCTxi4P/zj0geCVNDD2V38n1A6o0N7ZkPb8bSxSqOGbtUPWyQzxJ94vBgz4
         4TQQ==
X-Forwarded-Encrypted: i=1; AL+hErFAL7qkJmFEucR8fUUcWGntioHOvuUHhbUgokqlTwPxCxHW3VsxDW5G/AKqs6cvcFrvxAsSG7tVQr0ndA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGXAQMp0cDBlEQRNoZkwgZHLLmthwb2v+b5wTWZH4UE+e0HVXb
	jnsu+rjvZwVj/X/r4P7uK7UJ+ru55UMG9Gf0vjUZYpf0bCPNYdHnctJL
X-Gm-Gg: AZFdTZeLppyAVHDeB81E9ObHdYId2QZll9QvRh6zeHfN/2fDvFY1SyYPYsPmeDJL3YE
	4JEmztTrKo/dwxA7OU02sDClLV/mUJia/P6yZTe43wipTW7iNzuvgYARlfG69/PFyrlLQep5OlL
	JEwVHkHAZMCWRm1pTdA0+/e8TRagCgFGpLfega3oRliuadvoDSUaiKl0ATiN48wTUlb6sdwnc5G
	6hnSgVk0e0ZSmf21VmdcTTdltO9x3XNNDC4OBeIKZ3yPnVv57fe16CBJ14H1uyoL+Ko2fxzCqda
	3p/nzUC4qcn3UhsB8HHKXbARacbJH/iKKazCpYrDkFHDtgEq2PwHf0tTMUYMix1CWVv885t9j/t
	InVNXnI8CT+idjnsPI3dQ+aINKqwqI1tKto4EsSgfJEhZFQBRs1vl2WiPzfqNEGTJAit4W9ziEd
	pPid0fXmBfqCdwuftqi7/ScimBCeC1WeZmqjTGW8TPs4Om0Yd8T5QJ2j5ArD1jEYft8V5B+QPP9
	yIVFW6CAij5FeYl8zt4eU6AaNmS1qfOZAoimFxe0LlTTTgz3daFEfJQYUDRRh3RpgnjDABb4/gx
	AsjBRCpxlreQDLLr4bXZmb/dfbYJhTAI3VkV2gkCsCHF41TSFKpSDcxq8HHWyaUdxN8f
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bda5f4fe9amr71467095e9.17.1797634450854;
        Fri, 18 Dec 2026 14:54:10 -0800 (PST)
Received: from A-WG-LC.cubic.kz (cubic.kz. [92.38.30.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm21356291f8f.41.2026.12.18.14.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:54:10 -0800 (PST)
From: ALEXANDR USTINOV <alexandr.v.ustinov@gmail.com>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: set dummy buffer UV address for single-plane formats
Date: Sat, 19 Dec 2026 03:52:37 +0500
Message-ID: <20261218225356.592164-1-alexandr.v.ustinov@gmail.com>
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

rkcif_stream_init_buffers() derives the addresses of the additional
planes of the dummy buffer by looping over pix->num_planes. For
single-plane formats (NV12, NV16, NV21, NV61: num_planes == 1, but
cplanes == 2) the loop body never runs, so
dummy.buffer.buff_addr[RKCIF_PLANE_UV] is not written.
rkcif_stream_prepare_buffer() handles this case for regular buffers by
deriving the extra planes from fmt->cplanes; the dummy buffer does not.

struct rkcif_stream lives as long as the device, so the stale value is
whatever an earlier session left there. After a session with a
multi-planar format (e.g. NV12M) it is the UV address of that session's
dummy buffer, which was freed in rkcif_stream_return_all_buffers().
When a later single-plane session runs out of buffers and queues the
dummy buffer, the hardware writes the chroma plane of the frame into
that freed memory. Before any multi-planar session the value is 0 and
chroma goes to DMA address 0.

Seen on RK3188 (DVP, out-of-tree SoC support on top of this driver,
mainline stream code unchanged): one NV12M session followed by an NV16
1920x1080 capture with v4l2-ctl overwrote ~1.2 MiB of page cache with
chroma data (a contiguous physical range inside CMA), resulting in
segfaults of unrelated binaries and a crash of PID 1. Reproduced three
times out of three; with this patch the same sequence is clean.

Compute the plane count like rkcif_stream_prepare_buffer() does and
clear the dummy addresses before deriving them.

Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
Cc: stable@vger.kernel.org
Signed-off-by: ALEXANDR USTINOV <alexandr.v.ustinov@gmail.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -105,6 +105,17 @@
 static int rkcif_stream_init_buffers(struct rkcif_stream *stream)
 {
 	struct v4l2_pix_format_mplane *pix = &stream->pix;
+	const struct rkcif_output_fmt *fmt;
+	unsigned int planes;
+
+	/*
+	 * Single-plane formats still use separate Y and UV planes in hardware:
+	 * derive the UV address as rkcif_stream_prepare_buffer() does.
+	 */
+	fmt = rkcif_stream_find_output_fmt(stream, true, pix->pixelformat);
+	planes = pix->num_planes == 1 ? fmt->cplanes : pix->num_planes;
+	memset(stream->dummy.buffer.buff_addr, 0,
+	       sizeof(stream->dummy.buffer.buff_addr));
 
 	stream->dummy.size = pix->num_planes * pix->plane_fmt[0].sizeimage;
 	stream->dummy.vaddr =
@@ -114,7 +125,7 @@
 	if (!stream->dummy.vaddr)
 		return -ENOMEM;
 
-	for (unsigned int i = 1; i < pix->num_planes; i++)
+	for (unsigned int i = 1; i < planes; i++)
 		stream->dummy.buffer.buff_addr[i] =
 			stream->dummy.buffer.buff_addr[i - 1] +
 			pix->plane_fmt[i - 1].bytesperline * pix->height;
