Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991512;
	b=E7hjqXs5H1RjVWpDQWr//gQkHvn0W6C5mZF0No9AAObCmuj5HH4a8ysVTxsffuoaV8B7
	 6S1tAQ2WPUmf0LbNINGAnaulzfq48GG1wdkntUYUpm4QqYFMmb2kDlne+Y2Ys2FYzUkIr
	 XhQF0Mb92XKvmMChKDXQnhTuCV3lq3vuzsfNjm0POlAK39+EcvHuhZleHyw44LKjSWiPx
	 Hh4brrr7xfwVLkH3eJx6oml4MnUatS7jmGCfK9kMjSlo8BXaTiXNc8xBufMmR9d5/lVKf
	 GaFKRZpvIdi9dcFafS+1/MUsaTszwCXLKfuXLVwp/OufApzaW6MMVW5ErLGD/z3okDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991512;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A/DI/RM6SEfd6w4nW/J6vCHg26XRczMI9uWhQC/NYro=;
	b=MF1wKJCrYEiBPABg5LQ4BZG8ktb6EUwcf2apcMraY0GxVPTd7rFfy9yXYVPp2sF1HKXL
	 V4Qr+hiEbV3QuXta5tcIYjfkQslbmquZw12dWDjkztWtNpyauqdmSm28F1mjZ22gEsdUi
	 rh1DKvjcYgADTDbjOlaU8FwBmr8iqDbnia95I31RDVHBC3vQXW+W9G0COXlSDFoHeJ5Ng
	 ZLw1Y1g1IBNijIf7Ytr6NH9MzLNMTwNy4NNiL2ei0Q8j13QAaP2Nf5o/l0YGgXn9HiZaS
	 ndL8Ou5+Cve5vZ6A3oW+E6oODy8NFpAKfLWV+LLhBQ2zN3MLud5ykBWpMwfFU6CSKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF78606A687
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 02:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF78606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 23 Dec
 2026 10:05:02 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 23 Dec 2026 10:05:02 +0800
From: Jammy Huang <jammy_huang@aspeedtech.com>
Date: Wed, 23 Dec 2026 10:05:01 +0800
Subject: [PATCH] media: aspeed: Fix capture mode when only the refresh rate
 changes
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
Message-ID: <20261223-aspeed-video-refresh-rate-v1-1-ac67a616878a@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAEwsK2sC/x2MsQqAMAwFf0UyG9CIHfwVcSj2qVlUEhGh+O8Wx
 +O4y+QwhdNQZTLc6nrsBdq6onmL+wrWVJikkdCKCEc/gcS3JhxsWAy+scULHHoJErqE2MxU+rN
 Yff73OL3vB0vdEFFrAAAA
X-Change-ID: 20261222-aspeed-video-refresh-rate-6526263dea0c
To: Eddie James <eajames@linux.ibm.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>
CC: <linux-media@vger.kernel.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	Jammy Huang <jammy_huang@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991502; l=2355;
 i=jammy_huang@aspeedtech.com; s=20251124; h=from:subject:message-id;
 bh=ykJyJM2BSwgPn6M4+UMDiNzCTbAYuWHHj5T21lWziCg=;
 b=WT4rQ9inp+HV+lIC9afmVnqtKjvxmTvSze/lPldTe2NlCZpc/iXkz1AzfG59NkLgDyHSlg2s7
 bL4Va4baH1vBgaF6+4uioxu6e/MWEqwT9huJ1XWACf9vYagxTDJCDr6
X-Developer-Key: i=jammy_huang@aspeedtech.com; a=ed25519;
 pk=E5YwijeJZZcuDR6srvwNlXrNHvLxwipUg3Mb/xxUF9o=

aspeed_video_resolution_work() calls aspeed_video_init_regs(), which
resets VE_CTRL to its default and thereby clears VE_CTRL_DIRECT_FETCH.
The capture mode and the VE_TGS_* frame edges are only programmed again
by aspeed_video_set_resolution(), which runs when userspace calls
VIDIOC_S_DV_TIMINGS after a source change event.

If only the refresh rate changes, the frame size stays the same, no
source change event is sent and userspace has no reason to set the
timings again. The engine is then left in sync mode with stale frame
edges.

When the detected frame size matches the active one and a valid signal
is present, apply the detected timings again before restarting
streaming. The frame size is unchanged, so the format and the vb2
buffers are not affected, and size changes and signal loss are still
reported to userspace through the source change event.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Signed-off-by: Jammy Huang <jammy_huang@aspeedtech.com>
---
 drivers/media/platform/aspeed/aspeed-video.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d2f..a6f5c0b7d7c 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -1867,9 +1867,18 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 
 		v4l2_dbg(1, debug, &video->v4l2_dev, "fire source change event\n");
 		v4l2_event_queue(&video->vdev, &ev);
-	} else if (test_bit(VIDEO_STREAMING, &video->flags)) {
+	} else {
+		/*
+		 * Frame size is unchanged, but other timings (e.g. refresh rate)
+		 * may differ and aspeed_video_init_regs() has reset the capture
+		 * mode, so apply the detected timings again.
+		 */
+		if (!video->v4l2_input_status)
+			aspeed_video_update_timings(video, &video->detected_timings);
+
 		/* No resolution change so just restart streaming */
-		aspeed_video_start_frame(video);
+		if (test_bit(VIDEO_STREAMING, &video->flags))
+			aspeed_video_start_frame(video);
 	}
 
 done:

---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-aspeed-video-refresh-rate-6526263dea0c

Best regards,
-- 
Jammy Huang <jammy_huang@aspeedtech.com>

