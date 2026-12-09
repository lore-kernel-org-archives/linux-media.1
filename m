Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835024;
	b=0s2Kzfv3aLj/1azahpYgkQj0KlzX2f1pbypslfMSz1mUrqRNZ6X+m7pWAYhVliZisKyh
	 yZIYwueUwWFNJ++l+6B2+NrN+BOZt+qXl5quPEISpGIUTUNh+0UHLOSN4NQmptRTGlyi8
	 3x7oVJ0Fa3f4Tg5+3IGDnzpdfQOht1pI+sCTd5BIJftX8bzDzUlwW0rDWkoXlN3jXeeJC
	 EpyEi+cWYAEvnyCJxFJ+M9azDtQCZ5CvD4JazFObgKdjwe/QF3odi2cMXzqbes6BzhEVg
	 mdQ9UQTfWhuIJb53HRLhT1ppKmlK87CX4saQTQIjfeDNmX3hPkeUc3cmP4l3He4RSag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835024;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=vlQRWghqma0oN4eELSkk5aeNISXEL2BhCVMs3E1b3mY=;
	b=osle7dmYmXBvxwjLHGKRiq2wLx8RrOb23MD0SkQa68czMm4KLucvZhk+wpoDx910mCup
	 D7lorI9NIZH8XyuCxThOvFnKQAsoodwfX9HBoReWIzyxHqTts6bmkWOeHu9eP7nka2How
	 q0WfzCXb2uU9E0/PY00IYwf97R9gCHX/j0bRpO32MvHoR9CrNuDPD3HWrILpwrqtjIw1n
	 dq4zrzz3xLjFCNUSVSZgQbIe6dIGYzpcHgPgz4vb3XXdPSWPtyztB+3Netv6a97+kLTE3
	 pXIUyVl3XHROaic6udxSqS39iHAUDm6ZLzXXUS7QJlVazMYqoC1JgsOuw0c8gnSn6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=d2UBJdGW;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DA8606A330;
	Wed,  9 Dec 2026 16:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DA8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=d2UBJdGW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835015;
	bh=hOSwkHCuskOQwtmu2OcCe6sFhKHlaTUML45yGrfeVy0=;
	h=From:Subject:Date:To:Cc:From;
	b=d2UBJdGW2yQmrFeKa9HfTcqwOBF8GBcUi9yj8QsHO+Yj1HtCcV3Q6fxYJHxi5V+3m
	 0zyiF9apKEOO27PTDIwjr++9LsGh/WlXfFIQK84R64DpZ1Sj0gxJwwhRlkhUTNrKGC
	 S4y+L/D5NDReJ2J9O8JZhj6Un8g8mn10TsIwtIP6889oElz2ZW3nXv9WPNr/u9hlYg
	 jK4gKyunlnAChgQ9DvcgIoXOHF8G2wpN/CaGC11OQL1VwiHJX4CuMkIbVcYB25fk0z
	 evlCF/zDY+p0jTNOXuzs/DzLDkk+Rui5UdjdOPRrE7fZBSi7QJo6QdqddNMommQdDh
	 dy79/cAuAjg9A==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 52DC317E0035;
	Wed, 09 Dec 2026 17:50:14 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v7 0/6] media: Add fdinfo support for v4l2 drivers
Date: Wed, 09 Dec 2026 11:50:11 -0500
Message-Id: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Qy07DMBAF0F+pvMbIHsevrvgPxMKPMTUKMXJKB
 Kry7zhF0ErO8koz52rmQmasGWdyPFxIxSXPuUwt6IcDCSc3vSLNsWUCDBRTnNFlGIG6GGmKeUq
 FOm1ZCui8AEva1kfFlL+u4vPLb54//RuG88ZsE6c8n0v9vlYufJv706HTF04Z1SCAc+eDUfwpl
 HF0vlT3GMo72RoWuDd0b0AzIliD1gRkyu0Z4mZopnpDbIaUSioTkjC4Zwz/Bucge2NoBsSgRXL
 RWgF7hrwZwHZukc1QQsb278hQ+j1D3RumN1QzkhaoQ9RS+e4f67r+AEnt6rUYAgAA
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

The V4L2 core reports the mandatory keys ("v4l2-driver",
"v4l2-driver-type" and "v4l2-client-id") for every V4L2 driver.

To ease support in drivers, a v4l2_metrics struct is added to v4l2_fh.
Drivers enable it with v4l2_fh_metrics_init() and it provides helper
functions to write per-core metrics in the fdinfo file in a standard
way.

A client-id is introduced in v4l2-core, attached to each new v4l2_fh.
This allows userspace to identify streams and avoid accounting metrics
multiple times after the streaming program forks or uses dup().
It makes pid+fd not right to identify a stream, so this field will also
be used in the ftrace and memory tracking patch sets.

An example of usage of this from userspace is implemented in v4l2top:

https://github.com/cazou/v4l2top (Check the upstream branch)

checkpatch.pl warning: The 2 arguments in the show_fdinfo callback
definition are kept unnamed to match with the rest of the struct
definition.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
Changes in v7:
- v4l2-metrics: Shrink struct v4l2_metrics in struct v4l2_fh by
  allocating the per-core counters only for drivers that enable metrics
- v4l2-metrics: Replace v4l2_metrics_set_driver_type() and
  v4l2_metrics_set_core_count() with v4l2_fh_metrics_init(), which
  returns an error, and drop V4L2_METRICS_MAX_CORES
- v4l2-metrics: Free the per-core counters in v4l2_fh_exit()
- v4l2-core: Print "v4l2-driver-type" and the per-core usage keys for
  every file handle, defaulting to "unknown" with no cores, and stop
  exporting v4l2_metrics_show()
- hantro, rkvdec: Enable metrics with v4l2_fh_metrics_init() and drop
  the v4l2_metrics_show() calls
- rkvdec: Call v4l2_fh_exit() on open() error paths
- docs: Document "v4l2-driver-type" as always provided by the core,
  with an "unknown" value
- docs: Move the cumulative and monotonic guarantee to the usage-time
  and usage-cycles keys (Nas Chung)
- docs: Treat a missing usage-cycles key as 0 when it appears in a
  later sample
- docs: Make frequency key optionality consistent, require maxfreq when
  usage-cycles is reported, and state which driver types the per-core
  keys apply to
- docs: Define the <uint> and <valstr> value types
- docs: Reference drm-usage-stats.rst by path to avoid an undefined
  label warning in media-only doc builds
- docs: Use tabs in the example output, matching the fdinfo format
- Link to v6: https://patch.msgid.link/20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com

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

 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 205 ++++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 214 +++++++++++++++++++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    |  31 ++-
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |   1 +
 drivers/media/platform/verisilicon/hantro.h        |   7 +
 drivers/media/platform/verisilicon/hantro_drv.c    |  45 ++++-
 drivers/media/platform/verisilicon/hantro_hw.h     |   2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |   1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |   8 +-
 drivers/media/v4l2-core/Makefile                   |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c                 |  32 +++
 drivers/media/v4l2-core/v4l2-fh.c                  |   7 +
 drivers/media/v4l2-core/v4l2-metrics.c             | 115 +++++++++++
 include/media/v4l2-dev.h                           |   6 +
 include/media/v4l2-fh.h                            |   6 +
 include/media/v4l2-metrics.h                       | 128 ++++++++++++
 17 files changed, 804 insertions(+), 7 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20260610-v4l2-add-fdinfo-a790fceab329

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>

