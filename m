Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543716;
	b=0tcripOnS7X5eOEI9dE7ZW0EOmLhvxZFoP3Ov07EaZpHxtgFhsisK+32FuMfQ4Rl6ulv
	 HPXA/kes7IXVqreU2WCBqMkgJojdAC3ykmGggv0esUg9gqXD7kf324neI64yOisFZy3/Y
	 FsB/gYVOR0e+bqhKaMuR8/s5FbMsPwdYf0SgEp6t4XqD/MDkQYRt7ZhYcopuNBgj3+7j4
	 O4P9bmDFJZVUBuly0S2JNErjCNS/1gQXFMgxfrgmE0bJ5Xm0m22G6ZnhBs8pTjb8nazZa
	 44lZ0h0GUuwf7kl8477mH6T+jp0GZEFTbgmMji0aTTnYyv5kdwZky1u2ApWQZgtJjmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543716;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dbg6Z0P5HpDnFe+3TCFSoH08cZzvBXMuTOAQfNo7sr8=;
	b=OdmD5ioDWrZppxurQt0Ue3xFajT4V//yhAKKWp0Bs4Rdik5FBrIaWfXCcLgECF2ktm5W
	 aNvWvT64WdZh5OTmMJ6+EKKV7RrNntfD9s6wxmbnnBZMKiGYEic4WnV3r6dc1fzChic1j
	 ZfDN5FfTEeJGK90hkruPG2EcqDBFUxxw+7XhRQcbUWNBswZIR67XNX12vWUDYlsVF9qLo
	 KaxI1dvc1YiPI7gtEDvzQxlIKTQ3aITOIF+WIgedXI5ryjWAi3bQuH3ojn9vcUz4L39qt
	 0ebUhkY1SSHN4Z01z2uIWmFtFiAEzDTNDOkFaT1LllFEhtZ+B+qZl0ywBBtQHKZnlwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gt5DwbM2;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCFC606A32E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCFC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gt5DwbM2
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D478DC59;
	Thu, 17 Dec 2026 22:38:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543537;
	bh=cIJuGhFzE+C1p7jdzvoKuwo94G7eoa4L5+ZWltPxFXY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gt5DwbM2GJm0S26EsylhgTvBowgKQu6e2SNZm115L8EvomgzoTqGpt8imsLe5ONJU
	 bxa8opeOM+NY1xEO6uJFnSJnUQVM1NxlfiXjJNJC04GOhoyVCH31U2SJyjwtDOSqdF
	 /WYyed9QH0Y2nUCy3UqkgR/MThzsRg/GsIyJiQSE=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:37 +0000
Subject: [PATCH v2 13/16] media: rkisp1: Control ISP streams from resizer
 ops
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-13-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3744;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=cIJuGhFzE+C1p7jdzvoKuwo94G7eoa4L5+ZWltPxFXY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSRCWDEs6Zjxa9ArXkACrTtPbW8/cyK00Y2
 ddfXuRX/OuJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 MlNAD/9l7Cixf1GvXYQI6ZzXmLbQInbKBWlqPHXhcI1FZZ5gBJXuCrMPYr3n+i0k241ODIpCZ8c
 XskkbpGifloSUoUFJZjaqbKS2McBfFw1oBf7mKU7/JdKrzGJY2vcivXzDSwREhrhu5V5QZzsf1E
 VS7vB+WMNCqC438DCtiLmDrkrYY47qFYsw9TJGBe3+RAD7H2dWwa4bVTb4+F/FOKQ4knQXMg21E
 q9Y5seLwvj7G+QVCojkZjFA4LEPi5/l0fA0IMj+K39yPjdKxToKPy7zY2Hl07pKDU/JE38I956B
 gDA2HCEBdea3MIiVwGZNRt/87wgbc8Rvh1y5/vVrUU69aZoXfavNd0joOekYSi2oIUE6GthIYIb
 0JFFgJNUX4cv2jePUG7vG90ooA2QIlKtm66sCRLOEjQM8x6QG/h4g4Mp/4A7bsiSHnu0BCmbH4N
 zQZOhQfdxcfIRwutg8y0QWHsD2f9mKSihMJnbbAiudEHDpa43S+wKrLfQbr4IykWuEnTfCM62cg
 mh62EgG/INuA6FtuGEJrnTrf9tNCJ8FUlCP3q6F2aOrjd/tWfOA95+BGO1BPyCyGXItXAG9q7H+
 aegb4+ocm7Ykp+huo8qgh3dkPeU0TqMfKBTTv0N9ED6MTkXRcyBJZXk6s5arcQ4Y3KL9JIPOliR
 3u9IVLq++B5G/HQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Currently the rkisp1 driver enables or disables streams for both the
ISP and resizer subdevices in the call-chain of its VB2 queue start
and stop streaming operations. We generally want to start only the
direct provider's streams, so keep control of the resizer streams in
the VB2 queue operations but move handling of the ISP's streams to
the resizer's .enable_streams() and .disable_streams() operations.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../platform/rockchip/rkisp1/rkisp1-capture.c      | 24 ----------------------
 .../platform/rockchip/rkisp1/rkisp1-resizer.c      | 18 +++++++++++++++-
 2 files changed, 17 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index fcc6f06437e182c0510fab7df5a50dfe7d0cb48a..84d66da484df7cbc29700efc433b1271d594ff78 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1067,15 +1067,6 @@ static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
 	struct rkisp1_device *rkisp1 = cap->rkisp1;
 
 	rkisp1_cap_stream_disable(cap);
-
-	/*
-	 * If the other capture is streaming, isp and sensor nodes shouldn't
-	 * be disabled, skip them.
-	 */
-	if (rkisp1->pipe.start_count < 2)
-		v4l2_subdev_disable_streams(&rkisp1->isp.sd,
-					    RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
-
 	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
 				    RKISP1_RSZ_PAD_SRC, BIT(0));
 }
@@ -1099,23 +1090,8 @@ static int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap)
 	if (ret)
 		goto err_disable_cap;
 
-	/*
-	 * If the other capture is streaming, isp and sensor nodes are already
-	 * enabled, skip them.
-	 */
-	if (rkisp1->pipe.start_count > 1)
-		return 0;
-
-	ret = v4l2_subdev_enable_streams(&rkisp1->isp.sd,
-					 RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
-	if (ret)
-		goto err_disable_rsz;
-
 	return 0;
 
-err_disable_rsz:
-	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
-				    RKISP1_RSZ_PAD_SRC, BIT(0));
 err_disable_cap:
 	rkisp1_cap_stream_disable(cap);
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
index ce0b2c68cf826992ed07c453a611a7cab7dfb96a..cc7695c1267fc75b6e9a9518786e79c82daaa435 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
@@ -633,7 +633,15 @@ static int rkisp1_rsz_enable_streams(struct v4l2_subdev *sd,
 	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
 		rkisp1_dcrop_config(rsz, state);
 
-	return 0;
+	/*
+	 * If the other capture is streaming, isp and sensor nodes are already
+	 * enabled, skip them.
+	 */
+	if (rkisp1->pipe.start_count > 1)
+		return 0;
+
+	return v4l2_subdev_enable_streams(&rkisp1->isp.sd,
+					  RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
 }
 
 static int rkisp1_rsz_disable_streams(struct v4l2_subdev *sd,
@@ -644,6 +652,14 @@ static int rkisp1_rsz_disable_streams(struct v4l2_subdev *sd,
 		container_of(sd, struct rkisp1_resizer, sd);
 	struct rkisp1_device *rkisp1 = rsz->rkisp1;
 
+	/*
+	 * If the other capture is streaming, isp and sensor nodes shouldn't
+	 * be disabled, skip them.
+	 */
+	if (rkisp1->pipe.start_count < 2)
+		v4l2_subdev_disable_streams(&rkisp1->isp.sd,
+					    RKISP1_ISP_PAD_SOURCE_VIDEO, BIT(0));
+
 	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
 		rkisp1_dcrop_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
 	rkisp1_rsz_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);

-- 
2.43.0

