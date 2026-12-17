Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543703;
	b=AuO1QXJtmTxQbhioRavAs6L1BM4aAKIm9uBZ5xZEfMREYgMBxZCBHntISs907R7PtHbk
	 M79tbB0nviBbTzP0hNVWz2wEWBFsUOxTHOi/Tb1x2doRvdxD1WuT2rM7yO4rGniQ+pocv
	 VW62IPySLHE24c6Ji6qJhR3OUuEu6grMTX/qqHATI1tqXvtqeWe0vJulmgYWx+Ja9hlgI
	 s52hK8lMMv6zou2yvwzI8mKuIcYqbB1NYvmmkeOBbjpA+mhhf5X3G1xE8EWj0NlAuEJyz
	 nq1pzmFR/RaNWoYcqt8r5frK+qk3+NoJJFuY4pIJRvFOldDYzwaNWLQ1rdUlHI8fwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543703;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fy0epbEhJBJgLo8EEl9roA1kiZEKr1KGJJmZLcJ7SbQ=;
	b=ws8d+khmby+QGTji8HNTHpuz6GWcyt9tMha1YcF3tjqtWw073ENW9WzuRdxCgM8AsKjr
	 adILc3egXLUzIcE1B4EZON75JK9R030MW4kcdW4VF3Ja/AjXcPh10W+AKSMV6XrFRm8FS
	 QkFwJG9dN1QekLx7toTQirbuT01FFlRLK9IW7LJ+QxCmnNY3mOXzNJk1t5fOZI+XRlpzx
	 MaBmGXftVRdhfnP7s4pnqEUINRlpC5xXlc6toURB/h/9tbYlpHQ/yTCEv5BWSO5GkPUDd
	 JMD+rSO2zjHRayUS4BqHeKfWL0khfom6J9hwt+MM2n1CupssmkTKb4TsTS8+YHBrpOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sBJOAlPB;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8FC606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8FC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sBJOAlPB
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B0FDF2E9;
	Thu, 17 Dec 2026 22:38:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543530;
	bh=7hWWmfyQxM9tUg6idOy/bX3t1MSqmpVo6H36FUPxIWE=;
	h=From:Subject:Date:To:Cc:From;
	b=sBJOAlPB1pJsX76sOQZ/rur0PDh8K1udnYkPqbFBN31dQBuULyCExPWW4HEPbG2yv
	 8YgxF28jS+HVOZgx3pV/wOwen1sbxl+6FxS6EPKTurnt/gZsTWlGvrQKAwdYxepkJe
	 wPlsi6JGsLM3wi7GmlwUco2Pjf93gKij0gqHR+J8=
From: Daniel Scally <dan.scally@ideasonboard.com>
Subject: [PATCH v2 00/16] Allow a running stream to survive suspend and
 resume in rkisp1
Date: Thu, 17 Dec 2026 21:41:24 +0000
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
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
X-B4-Tracking: v=1; b=H4sIAARXJGsC/32NwQ6CMBBEf4X07Jq2aK2e/A/DodCtbAwt6QrRE
 P7dincPc3iTzJtFMGZCFpdqERlnYkqxgN5VoutdvCOQLyy01EZJbSE/iEcFPPGI0YMrycjTgHD
 yh1Bb687OKFH2Y8ZAr819awr3xM+U39vVrL7tz6pk/cc6K5AgbbCmbk3w3fFKHh2n2CaX/b5Lg
 2jWdf0AqLAexskAAAA=
X-Change-ID: 20261028-rkisp1-suspend-and-resume-7d4f388a9a61
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3609;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=7hWWmfyQxM9tUg6idOy/bX3t1MSqmpVo6H36FUPxIWE=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcPeCbJvvz0J7vFMXsoThCn7cj9lO7d8EdeZ
 bRVpMMQXmiJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXDwAKCRDISVd6bEV1
 MqdmD/94BhORy8eRmD8Xh1mMiG/+n6+q8i5GiaYwXgl1T6CDuH1WruYSfB4lk82dk5nme3UZKBk
 4NSiFiQ1NuyO1A0fBZhiG13eXYb8QiDeaQ48qeLwAhBj5ipIgEZMBNeXR4gHAHv+gdCQTk8bo76
 l1mwYaxHqID+qnB6MSmAK0GbCwp7wzgcqraSEnrDXwdWiMoIeVKbrx2SJN4kVgTLtCz65u+yXOO
 iRjJzJbdYQX5UWXJDBU2oRNurafEJJc500BX29QOoqoP1GoGSiVFqe3Lg48MHjVCeFiYFFXJggz
 1Uc9w0/5vQjH05HIb5JbhRKlQsDwOHBzVfMVBC8ekyC7NczaDFtrRvwzS9nvORiM7QChrpj0FzY
 IlmGBlaB342YHcSvJJBMcvvpc3e22rh1cg2H++gPe755vfv9ImDK2NZScXwzwYN3gQzEFHHjsIt
 fYzHZY4QrE9aVkYi4g0y8CsxUpeaYyimweD4o1X5YzGfVE4P7SUll2hxU6j01Ly0ciYBBEWOT9R
 g8oyMtq2V6ITylMQYSxhrO8GOJeHRB7aJYjonJAAIDJFWxeEjb/zhdDJ/TEz+fiCrH8CnK+/5sH
 3Xihya1t55p01GyV8xy5XcyO7W9UaXbYmTQEYoO8FmjnOdgkUH8UaQB3XsWGoOY847NkR3D9W72
 pcTlBGz/BG1geew==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Hello all

At the moment a stream that's running from the rkisp1 when the device
is suspended to RAM or disk is dead when the device is resumed. This
series is an attempt to make the stream survive that event so that if
it was running before the device is suspended, it will continue
running once it is resumed. 

To acheieve that this series:

1. Creates device links between the notifer and subdevices in v4l2
   async. This is to ensure that the Power Management .suspend() and
   .resume() operations happen in the right order. I think this is a
   universally applicable change so it's in core rather than the
   driver specific .bound() callbacks.
2. Updates the rkisp1 driver to cleanly stop stream across the pipe
   line on .suspend() and resume it (assuming it was running before
   the device was suspended) on .resume()
3. Updates the rkisp1 driver to store and re-apply the last of the
   params buffers on resume.

There's also a change to videobuf2 core without which I found it more
complicated to do the "was a stream running" check. There are also a
number of commits that do some tidying and preparatory work to make
the later commits cleaner.

Thanks
Dan

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:
- Fixes when creating the device links, so that they're flagged as
  being stateless and so that the removal code functions properly.
- Link to v1: https://lore.kernel.org/r/20261103-rkisp1-suspend-and-resume-v1-0-08f863b6fdc5@ideasonboard.com

---
Daniel Scally (16):
      media: videobuf2: Set start_streaming_called after it's called
      media: v4l2-device: Add struct v4l2_device.flags
      media: v4l2-async: Add devlinks between notifier and async subdevices
      media: rkisp1: Drop an unnecessary variable
      media: rkisp1: Store the current params buffer
      media: rkisp1: Modernise the locking
      media: rkisp1: Power down after subdev initialisation
      media: rkisp1: Switch to calling .enable/disable_streams() in CSI subdev
      media: rkisp1: Switch to calling .enable/disable_streams() in ISP subdev
      media: rkisp1: Call .enable_streams() / .disable_streams()
      media: rkisp1: Switch resizer subdevice to .enable/disable_streams()
      media: rkisp1: Switch ISP subdevice to .enable/disable_streams()
      media: rkisp1: Control ISP streams from resizer ops
      media: rkisp1: Disable resizer stream before capture device
      media: rkisp1: Expose startup and shutdown functions
      media: rkisp1: Allow a live stream to suspend and resume

 drivers/media/common/videobuf2/videobuf2-core.c    |   5 +-
 .../platform/rockchip/rkisp1/rkisp1-capture.c      | 134 +++++++++------------
 .../media/platform/rockchip/rkisp1/rkisp1-common.h |  26 +++-
 .../media/platform/rockchip/rkisp1/rkisp1-csi.c    |  24 ++--
 .../media/platform/rockchip/rkisp1/rkisp1-dev.c    |  51 ++++++--
 .../media/platform/rockchip/rkisp1/rkisp1-isp.c    |  88 +++++++-------
 .../media/platform/rockchip/rkisp1/rkisp1-params.c | 111 +++++++++--------
 .../platform/rockchip/rkisp1/rkisp1-resizer.c      |  78 +++++++-----
 .../media/platform/rockchip/rkisp1/rkisp1-stats.c  |  33 +++--
 drivers/media/v4l2-core/v4l2-async.c               | 112 +++++++++++++++++
 include/media/v4l2-device.h                        |  10 ++
 11 files changed, 429 insertions(+), 243 deletions(-)
---
base-commit: 5de9509c0a10bbeb1e6a45aeaa5e0e60f1db43cb
change-id: 20261028-rkisp1-suspend-and-resume-7d4f388a9a61

Best regards,
-- 
Daniel Scally <dan.scally@ideasonboard.com>

