Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575238;
	b=4IQVP+9DTjUDfV25toYuVzkDc5g35WDHR7n5GKGun4Ps9u4Lp8AZnDjyVW1iGTFoKBrC
	 CjTEj0KsNE91mLAwY+JUxp47IwBkrUkOCC/5Z+iUihQ4kUM/2yHmCYsKt9BxzLKeRj5sT
	 IhFOyHXVlk4Zj3kbDY6sDAu9vWjQM+J76H5pNJHe+8VB/D4cSudZY9ZvSOTovxOl/mJYc
	 c81iRWVsKIYa7QrECaK7kTgCAGnfkz3ot6G4gnq9Kpyg2/Cjw60HoDNia0uLiKE6snWZb
	 VqiOiAqnTS7fLuoy4C9Z1q3UWLfgHmdz4sQU8zprDGM9oQ3CWVxn8D9+c05cEJemPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
	b=tuHGQ7ZKGGWPrS8KgbyDTjFKunTFUE8DS4JSgRg7jT0ITjT2SLGx7UYehGBKmbB9kMSC
	 Ef3k5NxfS2ZTXi2+sENJBKKmhJn2LfAt0Mnleuy1UArqsHYog8+A/6bK3J+Jta+BCuRuM
	 udHotp9mW+hqK0JUqoHCiQTu35BxXMFIgAa42EONOIFeq69pWafwWmXs3t5yx2tyoUNpQ
	 Jsp9LpFzsic2eUzv8iIXjoJuJsm9Esc+M4KTrCVS7NypsvKU4e+U8dBT/bKDwYHsAhLaa
	 04iptQyxgJEJRiEO7Oj2ofAXOwIJcbIPv2mJvisb9pz4l1YAP8mSh+LBF7ylf8TIj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZ0jCJrH;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ED1606A682
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 20:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ED1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZ0jCJrH
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb9fa383c0so1112056a91.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 12:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575237; x=1799180037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=MZ0jCJrHZI3rKMV7e0Zh7kZD9B5NqQpT7ClTB0u47LHYRlFKmOx389ARGPavXrl7OZ
         qfXaL1XMfqYhYSGlAMB6tWN+ec84vBdNIGRT4bcufBP3LisXdhKEpbWPI9MtatP42HTJ
         WUbaJy+BB1gmTAKsliYf4WOy+rcF9vwaeZiuSPjvtgsIENpNnhfeWbzwkyxR5EAsymYO
         uvzovuH6QUXj2qO7zx9nxt0fKxG60rP3ezFQeYKMvcGCyNc/HkLs31qxgGe1I3iMmrFI
         5SFsJUNCAEXJAzfv/Kg2CnVW7RvNhJyHiQKEgx3Dm3NZgtMdYQxALElR3aX/BNYwvbzg
         v3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575237; x=1799180037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=tPf6wd1xxqijywh9BHY3dKdgkeDxKa0V76HcLNJXH4jADI20fvhVoWGSpzA3ZcAW3Y
         xu2hufz+1x0esFbkEBDc4ObRoBJHSvA82tt2+OD5jL9BZV+ZGTjT6rBLiCzx5s1vNsBr
         MPceWcml9efViSfo5EeL9/FY3KFMrglo+BwHtQ/EDi8B2hNgWcVcLP/jo5a+zAQwNcN+
         F5CTV+SvK/4CY/FN0Glwb6tC63baMTDKO558Mxdu8g2/MwQecPe8Ew2+5LL/rHlLAqxz
         iECOD0j8VC9EQJn1O9N0ovdxt//mOBMUM10RvbDsPm9TZURSQJhr5gaglPeaY86QEg1f
         TzwA==
X-Gm-Message-State: AB4q+uHT1z7his85hzq4H//D/fhjfn0p67D7C7m/FJ8/hlD756iQgrmx
	qeuupdqMc/7GkL9YEL/Mp0494QH6Q4Oy0QMK3jJB50I5RuOPql2qR/L7x+PsjM5I
X-Gm-Gg: AZFdTZePLAVyqauIayIMICS/pc1h2+KmnOvdTlLlf23iatR8mKQymMRSwm5Tz5VcAD5
	WCByg8OK8F4RsmA8ZETmcR6m+Vno7k/a58BKYL3Mk+EH1M32E32M3pD3gKqSJWdPDR7DB6FjkHw
	NBvZgXg+yFsYbP4JVam9yEwoan15fMQ/BA0PCIiNURXtI346IYKZQMJ8h5B5HcRn9Te04iyJJzH
	Rz4AVrMr0WiVxywCjk3Ue/Gpmm0LYeyQQplRjW37vgEBAVsxK0u/sc+q8nCfyP5UsoZilJd/GSA
	+ilMutJiFZ2KYtH3s0S7bWui0rq4KvNjxOQbSCSXB4DZiI9PniGaIG1tqsD1U6hMiklvB+7Vber
	c8T5D915d66fGoi5UJ5dubyYubYn/CPvFINk7VnTJmTy15qPofTwul7Ty9AKUll8S1+DQMFTwOS
	ZArAhXYSrqfe0U/YS4UQesBfpQry+Ntje2U6fYB8MsEogMtbqtOJ8jbRq+gPCFwXROu0djxr4ZV
	D7FweReY0o4g/adgqcD5WdEHZ0AoT6u/4xRPa2VNQUpT5j12n7Pz2i7sDmZd12cg0M1hThyxrSO
	H1feYbb7WYgLRgpByBTj5LdX0R1PGNrH11qOX//cNxdiINIcK72BXsNTgt5alOBTAEENMk5rt2B
	qsu6B3zY=
X-Received: by 2002:a17:90b:1c86:b0:3bb:98ef:916c with SMTP id 98e67ed59e1d1-3bbbae4f6a8mr31821211a91.0.1798575236607;
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 0/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:33 -0700
Message-ID: <20261229201335.583822-1-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

The rkcif driver replaces any bytesperline requested by userspace with
the minimum, and doesn't align it to the 8 bytes required by the DMA.
DMA-BUF importers that need a larger stride alignment, such as the
Panfrost GPU used by the libcamera GPU ISP, then can't import the
buffers directly.

- Patch 1 adds a 'max_bytesperline' argument to the v4l2 helper
  v4l2_fill_pixfmt_mp_aligned(). If it is not 0, a larger requested
  bytesperline is aligned and kept, up to that limit. Existing callers
  are updated to pass 0 and are unchanged.

- Patch 2 uses it in rkcif, with the limit of the line width register.

Tested on a Radxa ROCK 5B+ (RK3588) with an IMX415 sensor. With
SGBRG10 at 3864x2192, a requested bytesperline of 7936 is kept
instead of the minimum 7728. With libcamera, the GPU then imports
the buffers directly. That test also needed local changes that are
not part of this series.

Changes in v3:
- Patch 1/2 of v2 was merged as commit aeb54d6577bd
  ("media: rockchip: rkcif: Filter enumerated formats by media bus code")
  and is dropped.
- New patch 1/2: Extended the v4l2 helper to add new max_bytesperline
  parameter to v4l2_fill_pixfmt_mp_aligned(), as suggested by Michael.
- Patch 2/2: Use the modified helper and drop the logic from the driver.
  Only the plane 0 request is used now, the strides of the other planes
  are derived from it.
- Link to v2: https://lore.kernel.org/r/20261118203134.315591-1-faizel.kb@gmail.com

Faizel K B (2):
  media: v4l2-common: Add max_bytesperline to
    v4l2_fill_pixfmt_mp_aligned()
  media: rockchip: rkcif: Honour the requested bytesperline

 drivers/media/platform/rockchip/rga/rga.c     |   6 +-
 .../rockchip/rkcif/rkcif-capture-dvp.c        |   4 +
 .../rockchip/rkcif/rkcif-capture-mipi.c       |   3 +
 .../platform/rockchip/rkcif/rkcif-common.h    |   1 +
 .../platform/rockchip/rkcif/rkcif-stream.c    |   5 +-
 drivers/media/v4l2-core/v4l2-common.c         | 113 ++++++++++++++----
 include/media/v4l2-common.h                   |  14 ++-
 7 files changed, 120 insertions(+), 26 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0

