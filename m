Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657878;
	b=YqqMKQIZEOohyEjIGC58Gr0SVhEdfIy/OQPSJ0aKWplf5tCgEdzm07NqFU15u4wk2irw
	 Z9TJM98Es0XVNTErp3zURNboOlSp9JAU8K48HMuIA2/rdg854v60fBwqG9en2tEilKoq5
	 T8ijZMD30NaMiytfLCO0rC34Pe1i7UpGzP7q3c9MgCeBivTZJPK4HJ9fmiSISXDrywr4C
	 4lijjo/cg5gK0gT8kAdYbQ6dvF5OJa7iWY1mvKMyt6FCm8VBlYxjIFCXKat60TZtfqizi
	 CGPkRlQCZAwCAHLSPfSEN68gGD3xk8CFoLfZFE5SpJztZbe71yAL+Qw9bj/dVglWW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657878;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=v3oYmJfz7rRpzb2CbPwBrTmzbMd+k0nmkRBYYi2Yn3w=;
	b=AEavDlX4odS+A13kWOlSkFo7DJ74RzrneTaprQS8za0shns6TNX4NvS480TfygJoZYFH
	 vAQD4/TIubviBL6oykUQIMeZZCYoOIXDh03BAwyeA7A/c4uhFp7SRaJMo/GG+Kw9vfkqL
	 /+SNtfcjfKVworDNlj/vTL8vg51lSqjZ6ea/YKAMHwgFcmcLvdJoHkBWz7R5ePXnfWbDj
	 HVUZZHkCKOHE5OokCAdJbUU6Ch57sqJ64dlJuY4tUjB8skPE9X0NT38kh9EPP22SFz4Sl
	 +frnIgNhsl9yxkDYNYs+XZMEWeg+7ATtRhoNvuALidCHax6+u4gz+ENmFQQpoZiPLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SIj8xKT6;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621EF606A31D;
	Mon,  7 Dec 2026 15:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SIj8xKT6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657875;
	bh=2RlvTlgQ9xFHpYaXaVQ3VItct8YLt+9uZFJA9CuXTVg=;
	h=From:Subject:Date:To:Cc:From;
	b=SIj8xKT6h/HB3ZTgbzRC9LXmuNwmG+fhMvfLzwWew0fbZnBmtcoUKSteQWho8o4vH
	 ed0FWiKQEz3Y9H6ov83blBy6BX3qxMqD2/uq1mzGKgkX4mG73VdMmv/KnPzSp48HD6
	 fVVmCgy20v3MsrjcrLkBYA1sUcJ86UoEC2W+t4BNpU8623MoeoZZyOntVt80YJx5ne
	 RPTCU1lkH7XWE0UgILpp3ru7Q33M4JQasG79i2sTM5n2dogTZ//reixhEF82Zg2M4v
	 A0gKg1cSMWe7TfTqaw7A4kYpmVUWmyUxEZ16XpxynlsQYyE7myQr81ZIwAimffi1Aa
	 wCGxTVctl8MNQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DE0B717E03CC;
	Mon, 07 Dec 2026 16:37:53 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v5 0/6] media: Add fdinfo support for v4l2 drivers
Date: Mon, 07 Dec 2026 10:37:46 -0500
Message-Id: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Ny04EIRQE0F+ZsBYDl+blyv8wLmi4OJi2MTASz
 aT/XRjjI/YsK6k6dSYVS8JK7g5nUrClmvLag7w5EH906xPSFHomwEAxxRlt0wLUhUBjSGvM1Gn
 Lokc3C7Ckr14LxvR+ER8ev3J9m5/RnwYzGsdUT7l8XC4bH71vHXZ645RRDQI4d7M3it/7vCxuz
 sXd+vxCxkODv4beG9CNANagNR6ZctcM8WtopvaGGIaUSirjozB4zZh+DM5B7o2pGxC8FtEFawX
 8N7Zt+wTfV0DskAEAAA==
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

 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 173 ++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 194 +++++++++++++++++++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    |  26 +++
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |   1 +
 drivers/media/platform/verisilicon/hantro.h        |   4 +
 drivers/media/platform/verisilicon/hantro_drv.c    |  36 +++-
 drivers/media/platform/verisilicon/hantro_hw.h     |   2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |   1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |   5 +-
 drivers/media/v4l2-core/Makefile                   |   2 +-
 drivers/media/v4l2-core/v4l2-dev.c                 |  17 ++
 drivers/media/v4l2-core/v4l2-fh.c                  |   7 +
 drivers/media/v4l2-core/v4l2-metrics.c             | 119 +++++++++++++
 include/media/v4l2-dev.h                           |   2 +
 include/media/v4l2-fh.h                            |   6 +
 include/media/v4l2-metrics.h                       |  55 ++++++
 17 files changed, 647 insertions(+), 4 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20260610-v4l2-add-fdinfo-a790fceab329

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>

