Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763350;
	b=bj0Ed22IkQahVD+pq3GVUo5zmWe0fN/gOhFg6DfO0s4eJTJDx/fLC0NQCb1aeBa5Z3fB
	 YIGifpbDNpfL2NVwW9AXpm3foGpUSKR4WmipaqN6K041d+zsmYJWk1rWQ4uGYaDPEzMZO
	 LrzFeStjEGMhF3wRLH+tk9l+RKLtLOODW8xFVfu9gsP1fgUYnulI3u8Gp0mlMUI7WoRYv
	 lERpwPEYBwnYZpPSFNVhCl2FA39dA2Sxo8ewA62Xtj3zOEqcnNePyVck/w05/PHQFBtko
	 1uiY8deKvg80fi3KIcwcR0sYEDcpz9auOlWY7+4YHorcmJKQU8eU5nDg0vdS07j1lkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763350;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=T4xZyc7+veWFbjSCXRW5FGrqqUcsfxOMYKVlMKv3I1M=;
	b=exkEsD79C2zV9YndV5QUvxvHsnyH/KHLgVYsm/MrfL5AGeNINnywV1iTSu+VVwfFglDG
	 Cn7HVQZqyEGZeCpQikknz6kK/sSIs+i3KeQJSd7Z/kejSTpivBIAD2Syt1xigQXIjRxrT
	 Xngy00a904Bc7f0cyOMwBluayPkz/bEsfUHacQbaKDzj8UtWU0tu39ARLn2k8E/EkcdH9
	 lggcak8LnW/4y4XjuuZmZJHikWEdRFgsjg3wtKcLXWlz+sfVxhbY2LrYc2kT2X3W8yaMt
	 PXhHHpyuswnKOett6hDRXuOc33QvKieGjGwHVRALnLyOstZ6CZ4qrHoC9MxKE1rwAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OeXjk0TT;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5CB606A330;
	Tue,  8 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5CB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OeXjk0TT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763347;
	bh=TwcgDhdp9BbWYTY3jEK3Db7QnUrVtpUmeR8Ct3Uthoo=;
	h=From:Subject:Date:To:Cc:From;
	b=OeXjk0TT5ENzXjvYaXAgB8Xc4UPVDCksOsz7hn4f5sCk62a+JE+uBWtH86/mvMA2O
	 qEuwkrH9E1kqFx4Xf0JNH9rb4qMiATQ1i6i0XfxcMIcRMBtAiwqmRc/HS+uM8BI0T2
	 vpnb0ss47zTaUVtDElqO5WqxDXJ6tR4oULsEDZdGJFhiHSYbW6VJim5RgmuvBsfymM
	 IotjYLd7V27LR3gaX6I9ykkVWskqtiUMmhoI1qUdhiWc3w5wacPm5QymzwR4KJRK9E
	 qddWAwsRekN1mM7ptA4z9ZgdDSYGnwjcoVYeIO/oBOiJW/tXgl0XmLN1YJKDyL7+Yt
	 wj8wKC+mUMlIQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4AF6E17E0CF4;
	Tue, 08 Dec 2026 21:55:46 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v6 0/6] media: Add fdinfo support for v4l2 drivers
Date: Tue, 08 Dec 2026 15:55:29 -0500
Message-Id: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Qy07DMBAF0F+pvMbIHsevrvgPxMKPMTUKMUqKB
 ary79hFUESyvNLMuZq5kAXnjAs5Hi5kxpqXXKYW1N2BhJObnpHm2DIBBoopzmgdRqAuRppinlK
 hTluWAjovwJK29TZjyh9X8fHpOy/v/gXDuTN94pSXc5k/r5WV97kfHTZ65ZRRDQI4dz4YxR9CG
 Ufny+zuQ3klvaHCX0NvDWhGBGvQmoBMuT1D3AzN1NYQ3ZBSSWVCEgb3jOHX4Bzk1hiaATFokVy
 0VsCeIW8GsJ1bZDOUkLH9OzKU/r+xrusXcQK609QBAAA=
X-Change-ID: 20260610-v4l2-add-fdinfo-a790fceab329
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, 
 Christopher Healy <healych@amazon.com>
X-Mailer: b4 0.15.2

fdinfo is useful to poll information from the driver.
Unlike the ftrace interface, it lets userspace tools get a snapshot of
the state of the driver at their own pace, instead of getting events for
each driver status change.

This works better to get information like HW usage time or clock
frequencies, as well as memory usage.
This patch set focuses on mem2mem drivers that are per-frame based and
an implementation is proposed for the Verisilicon Hantro and Rockchip
rkvdec drivers, limited to main clock frequency and HW usage time, as
well as HW cycles counting in Hantro.

Even though it is not used yet, per core fields are appended with 
`-<core_id>` to support multi-core drivers.

To ease support in drivers, a v4l2_metrics struct is added.
It stores metrics information and provides helper functions to write
the fdinfo file in a standard way.

A client-id is introduced in v4l2-core, attached to each new v4l2_fh.
This allows userspace to identify streams and avoid accounting metrics
mutliple times after the streaming program forks or uses dup().
It makes pid+fd not right to identify a stream, so this field will also
be used in the ftrace and memory tracking patch sets.

An example of usage of this from userspace is implemented in v4l2top:

https://github.com/cazou/v4l2top (Check the upstream branch)

checkpatch.pl warning: The 2 arguments in the show_fdinfo callback
definition are kept unnamed to match with the rest of the struct
definition.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
Changes in v6:
- Fix show_fdinfo kernel-doc: it is a procfs callback, not a syscall, and
  document its locking constraints
- Print "v4l2-driver" from the v4l2 core using the parent device driver
  name, falling back to v4l2_dev->name
- Hold videodev_lock while calling the driver show_fdinfo callback to
  avoid racing with device removal
- docs: Fix rendering of "\t" and "\n" in the ABI file
- docs: Document the "<key>:\t<value>\n" line format, drop "strictly"
  monotonic, mark usage-time and maxfreq keys optional in the ABI
- v4l2-metrics: Use a fixed array of up to 32 cores instead of an
  allocation, drop v4l2_metrics_exit()
- v4l2-metrics: v4l2_metrics_set_core_count() returns -EINVAL above
  V4L2_METRICS_MAX_CORES
- v4l2-metrics: Drop has_hw_usage_cycles, show cycles once the counter is
  non-zero (fixes a data race)
- v4l2-metrics: Rename v4l2_metrics_show_max_cur_freq() to
  v4l2_metrics_show_cur_max_freq()
- v4l2-metrics: Add kernel-doc for exported functions, drop unused
  includes
- hantro: Only account time while the hardware is running
- hantro: Report the encoder clock for encoder contexts on rk3066
- Link to v5: https://patch.msgid.link/20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com

Changes in v5:
- Rebase on v7.4-rc5
- Added a client-id to unikely identify streams
- Store 64 bit metrics in atomic64_t to avoid tearing in 32 bits kernels
- Introduce a v4l2_core_metrics struct to store per-core information
- Check video device registration before accessing fields in shw_fdinfo
- Replace v4l2_metrics_show_clock() by v4l2_metrics_show_max_cur_freq()
- Let drivers set core count
- Update metrics per core
- Don't use ctx after free in drivers
- rkvdec: manage possibly missing clock
- Fix a few style issues
- Link to v4: https://patch.msgid.link/20261125-v4l2-add-fdinfo-v4-0-2dc73fad9932@collabora.com

Changes in v4:
- Rebase on master branch
- Add missing documenation fields
- Fix missing indentation spaces
- Link to v3: https://patch.msgid.link/20260706-v4l2-add-fdinfo-v3-0-d556568cf38e@collabora.com

Changes in v3:
- Rename the fdinfo key prefix from "media-" to "v4l2-", and "stats" to
  "metrics"
- Restructure the documentation to have mandatory and optional keys
- Add core ID to fields
- Add HW cycles count support
- Add ABI documentation
- Link to v2: https://patch.msgid.link/20260617-v4l2-add-fdinfo-v2-0-d298e98ce06a@collabora.com

Changes in v2:
- Simplify key/value pairs by removing repeated <eng> suffix
- Add media type support
- Add v4l2_stats helpers
- Add support in rkvdec too
- Link to v1: https://patch.msgid.link/20260612-v4l2-add-fdinfo-v1-0-723211abc861@collabora.com

To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Detlev Casanova <detlev.casanova@collabora.com>
To: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
To: Heiko Stuebner <heiko@sntech.de>
Cc: kernel@collabora.com
Cc: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org

---
Christopher Healy (2):
      docs: media: add documentation for V4L2 driver usage metrics
      media: hantro: Add per-context fdinfo usage metrics

Detlev Casanova (4):
      media: v4l2: Add callback for show_fdinfo
      media: v4l2-core: Add a unique client ID to v4l2_fh
      media: v4l2-core: Add v4l2-metrics interface
      media: rkvdec: Add per-context fdinfo usage metrics

 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 182 +++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 195 +++++++++++++++++++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    |  26 +++
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |   1 +
 drivers/media/platform/verisilicon/hantro.h        |   7 +
 drivers/media/platform/verisilicon/hantro_drv.c    |  43 ++++-
 drivers/media/platform/verisilicon/hantro_hw.h     |   2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |   1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |   8 +-
 drivers/media/v4l2-core/Makefile                   |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c                 |  29 +++
 drivers/media/v4l2-core/v4l2-fh.c                  |   6 +
 drivers/media/v4l2-core/v4l2-metrics.c             | 111 ++++++++++++
 include/media/v4l2-dev.h                           |   6 +
 include/media/v4l2-fh.h                            |   6 +
 include/media/v4l2-metrics.h                       | 125 +++++++++++++
 17 files changed, 746 insertions(+), 5 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20260610-v4l2-add-fdinfo-a790fceab329

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>

