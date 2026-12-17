Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543704;
	b=m6DUvwAGZWDYzlrYBMNxO0wjDF/TdO3N9FU4TCrg/2K0ocrF6r1kvELd3QUVXAWEqCfN
	 ueRS7Azfpk8LJB3LTMslLDWqnj9Sr2vP+76Ao2KTnTXoRMMrUqtcJLPMpn5uadglCsJU6
	 H30XEQgAhM2fxOupMdtKagR1bptPg+GHZKUdgWszBCrjZlBf1dUJaSAI6EGZWmloBR320
	 2DXOqO1bm+Pu5s6NKoBIZSnhKOFORI7GMmsptQuaiPias6BL0mcpuD8M7Uh6JyswmOvYo
	 VJClx0n8Y0MCnRHj1h4gEy5gMasFbZm8gNpnTJZ7upddk29h2sNcYTRrmLMFroN+5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543704;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gyzeo1uGL1rouBL5M+7ZvpcYor60dGyV3JLLDPsTZZM=;
	b=A9+qbl8ernQIYAtsjOkWZI2FH24N+YGbsm/FSYXqagIfWorCE4xpmTaKN4ftQo5E4cug
	 yAwaR+ib+Hw7XydEfqqBla7YFu04a3gPl+x19FV7zA9+PfVW2w9P0SQ21oUgljCMEJiTM
	 hNMfxFucYn/8Ns23onOw7xscSR9gvsn9gMjVoRNJf/kowydNQz3BFkvRtJ7QvN20kHU56
	 tMS6pY/4d1cBrfoG2bxbZz4Pc93h4jA7kDh32Kx/JtVg1MN4kjTgNdqO8MgGrpoYSSMlr
	 cg12JV426A2D7JiEIZGke7gj0bwf7GOSQan+gX6E4o1KdYic+YXfKQWGgpsN1XW8qkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dD+U8wQw;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8E1606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dD+U8wQw
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 446DBC59;
	Thu, 17 Dec 2026 22:38:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543530;
	bh=lE9L83Sv/V/wUxv9aKENWrjC2qw4eWbedo8cB+60MaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dD+U8wQwHZFV17d0uq4tKk0+V29BjTG7F1hwexc2vdNUb/TMOPl+4GatyoCNIOq/c
	 yrVjUbWcWO1GYJnTW19ge1D67zTWgjbmIexF89BlPSeMVZ19mPfJ7xhDwiLxxEu7Bg
	 dB0u/D0ZR7Az4q52xZC+Z8vxqSjzf885ja6/wK2Q=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:25 +0000
Subject: [PATCH v2 01/16] media: videobuf2: Set start_streaming_called
 after it's called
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-1-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1548;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=lE9L83Sv/V/wUxv9aKENWrjC2qw4eWbedo8cB+60MaQ=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcPPlZEGm6PcVlkmgGGCObvN5nDPfDCZzx9M
 5mGz5ITq52JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXDwAKCRDISVd6bEV1
 MlYEEACbLWb0cKWpaTulKoHGUp4DMms3/IlKEDe2y37XXsjst21Rfxnmb2o0IByabIACjIZAviY
 1v6zH6EU32nOuSu7ANxAyr05Qmci/HTmSBwyyLy1gi4O+/DOwJMj66DErkoR/j8PVGeGcwEo22Z
 PBauOqCUblm9XmAyvvBS3VZ/kPBBJLko05OoZdfCzqAFHxIqik55L3mDcUyy7FnlFFJpaBcaY1L
 SfXg6NQweyJJH9w7NnPGbAf8FpHO0NVByijO6q9dFCaE0w77BYCixB2okZEDix34Zl/VYdhxSwy
 HgCowvWEK8lBmSBWcAw1QqaNAtWSV8QXDel6Ar7/G/HWBm8eoHlPMIhas2ni3QE/m+jON0iKw9J
 ErfCpxLqDxmd2lfvc5Aym58iEZfi/arU9SAaIMT4vOstQ4DkTma2iqX2VyXp/xiDWE+AyylV6nb
 4Mi/ZrA9usOSivlAul1OPOwb9ggenH1eKvLfsrcKKV5F/5H9eHNgGqjGm8JB1q2UiL7gaLqbyLX
 B3yW5jcUddkvUCnGLstorkHChHYtV9OWbWbcvaCEq7aLDfvtsHtIWMon8njkQD7ECc1b4YNBIW7
 2N8hGrJ8V/FZ0m5OUjIUEAEyjikNj8oQlqJ9dCJU3nny0Xl+xCH1nLqYlBAus5ecUocWID0/NG1
 eTa5UwOS9VmznIQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Currently videobuf2 sets start_streaming_called immediately before it
actually calls that operation in the queue's driver. We want to be
able to check in a runtime_resume callback whether a queue is already
streaming or not, but most .start_streaming() operations will call
pm_runtime_resume() themselves to guarantee that the hardware is
active. Setting start_streaming_called before it is actually called
therefore means we can't use vb2_start_streaming_called() to make
that check.

Instead, set start_streaming_called = 1 after actually calling the
operation, and only if it's successful.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- None
---
 drivers/media/common/videobuf2/videobuf2-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index b0a6084f175733ddd0d8d399538f949266c8966d..cb4b5e818553a8007d000147843778e72d3753e7 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1779,11 +1779,12 @@ static int vb2_start_streaming(struct vb2_queue *q)
 		__enqueue_in_driver(vb);
 
 	/* Tell the driver to start streaming */
-	q->start_streaming_called = 1;
 	ret = call_qop(q, start_streaming, q,
 		       atomic_read(&q->owned_by_drv_count));
-	if (!ret)
+	if (!ret) {
+		q->start_streaming_called = 1;
 		return 0;
+	}
 
 	q->start_streaming_called = 0;
 

-- 
2.43.0

