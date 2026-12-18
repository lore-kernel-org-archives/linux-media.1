Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586015;
	b=gNfJ9IrugGa62TpFmyKdisQUjf+1UFyV1Cw7yAOxNpwUTm+/xAoq2A/iGFCYiI0i72n1
	 JFIJ26di+m4UUw9/IctxlgxnL8ioBjqHcP7zPFwBQrzSFRUk0JEmc/PFlaXBeSg2/EWMh
	 Gwu+Vyocg7/FLBfrjwWtMOoSbqye16e0LMquDUCHagB3LvdN8oiFsewMqJlsqDkm2tXg1
	 b54noE8qqVXKEIadDHA2ctuJhgMybVmO7qpBbxI0bjlYtTz2XOhDYVG+jsQYHpMU+zgHY
	 9X/P6+ZjF58oLala68f7pa/gcM6m+QZowOePbMUtUoS4tWzRc4ufa6drwxrDch1WISg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586015;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YK55dnrvA+gmVtRM4JZMldNLKXasFV9ndLNv6L8uLRI=;
	b=usGI5UBSd91ho2wk7cFoRTZHEr47DzPtvXxCP9+CiUQtG+WQ1BALXpDOQXZk12qtdX+w
	 Kc5bU9UPKKheq0SeK60Ei3DOe8kqYSDgassGl+GIQKcIutADlXCNMpodJc4SaGfnE7Cbf
	 d5Ayv1J7EdaGenh8OgeofOBaql+/K/c/Al2xlh6p6EJsUox4hR4urkCTqY4+qeij63hMZ
	 4fHkmqCd1A+7V/n40SqcgexK07E8AsFAYPC8lzZQn7NI25g4EXCu+sF7SJSZTaBqCYyWx
	 l8sR2ARWW87bMN2ALiNgBUJH+26ELFgtP1NQIxPL6nzmzT3t7wV4uNJt9GFcEOoC0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=CMh3eBeg;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E73606A33E;
	Fri, 18 Dec 2026 09:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E73606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=CMh3eBeg
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E8DA1208C;
	Fri, 18 Dec 2026 10:23:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585838;
	bh=Lv7EY/cKQ2ywNekBEfKX0dsvm3tt3RYbGmtEtjSbfss=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CMh3eBegLjNF96Co6aUBuwUNHScJGRH0d8qbSDYK/dqiNgYOSGbGAgAszGznqGqfH
	 vRD1HJ4Bc3yz/GB+9V5mO79Ten1ztVpwKUp9OQM1YwEZqJWHeSthkXDNnzwadbPQa7
	 tLUslOL2cUyw1HpWj8CyKSfAtxxp2Z8gOCyBr7vY=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Fri, 18 Dec 2026 09:26:24 +0000
Subject: [PATCH v2 7/7] media: rkisp1: Re-apply v4l2-isp reset buffer on
 resume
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
Message-Id: <20261218-v4l2-isp-resume-v2-7-f0b5fb6c22ca@ideasonboard.com>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
In-Reply-To: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2810;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=Lv7EY/cKQ2ywNekBEfKX0dsvm3tt3RYbGmtEtjSbfss=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJPxSsiF6Nfh394fsiuyn34Ccl3FdCWbHDIdg6
 lQx1rflNX6JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayT8UgAKCRDISVd6bEV1
 Mr35D/9qt/vP9bV2a/Yse3Oi6RxAmqErzcMuEaAcQYHEmCW1F4/ghhqMlSdY1iX6nwzuK0M0LoB
 arMSC2zqqujHGqAq1kbslhP9LYSOyTsaB78p/VQWyICV3uWctqlZ8NOmclahpAB/w0qU5seXPxb
 gPikXD74kJaoYUSaFIgnKfFjXAXCURDS4ssQ51cIuFWiSREk2mkvuR1RBVbKTrm1zWPqCIEwmK8
 bcZi7LxtZxgKry3jFB/wAFxxIBFiUV+atVxyVV/BweXk56rM4XxFR/oJfysI0SCW27g9XIY5rry
 ypiXzFxdhGCRQ/dwujWeI+YMFnJcUeL4pRgnGVJP8hsYVl26SdUyTcPQicTP9Ny6eCn6XxP4PL9
 wTxuECxAwBPpFQ0mBEeRToUyzFkV09KnbGJ+kSNaQ5MkilJhYcwyPk3NrDlltpLBbnuOZwnZuCC
 8FnF4v1stO9AkoEBGsviC3oOqsRJAYsqVBqF5lYHg7+ahWU3ZYOJzjRIIOMWMBZQ7AoXCOZ+7h3
 y/fx7KixXTQIEIrPlMKgDvtBp52FhewREqmN8yjhB4MhAEwu+dXjqM5jCFZ1xUyMrB9pHa1nsLo
 cESCaxDiRB6y8FFQ/c7uC10n9y7UMoEUy7IfvN7Dy4qqKwMY3vHvH32U9NpcURzP6RHHeY8Fna6
 9gPpzCkgfrJYdcw==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

When resuming from suspension or hibernation with an active stream
the hardware will have lost all settings. The v4l2_isp framework
defines a configuration buffer format that is extensible, meaning
userspace does not need to pass in a full set of parameters for each
frame. As userspace is unaware of suspend / resume it's very unlikely
to pass a full reconfiguration.

Use the v4l2-isp reset buffer to re-apply configuration blocks marked
as needing to be reapplied.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- Slightly re-organised rkisp1_params_reapply_config()
---
 .../media/platform/rockchip/rkisp1/rkisp1-params.c | 35 +++++++++++++++-------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 178da1f648869b7b963f634f29f5653cfb16dd77..d3f767495e0b8b1b9b1e9939c26357d5f8349a33 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2326,20 +2326,29 @@ static void rkisp1_ext_params_config(struct rkisp1_params *params,
 
 void rkisp1_params_reapply_config(struct rkisp1_params *params)
 {
-	guard(spinlock)(&params->buf.lock);
-
-	if (!params->buf.curr)
-		return;
+	struct v4l2_isp_params_buffer *buffer;
+	struct rkisp1_ext_params_cfg *cfg;
 
 	if (params->metafmt->dataformat == V4L2_META_FMT_RK_ISP1_PARAMS) {
-		rkisp1_isp_isr_other_config(params, params->buf.curr->cfg);
-		rkisp1_isp_isr_lsc_config(params, params->buf.curr->cfg);
-		rkisp1_isp_isr_meas_config(params, params->buf.curr->cfg);
-	} else {
-		rkisp1_ext_params_config(params, params->buf.curr->cfg,
-					 RKISP1_EXT_PARAMS_BLOCK_GROUP_OTHERS |
-					 RKISP1_EXT_PARAMS_BLOCK_GROUP_LSC);
+		guard(spinlock)(&params->buf.lock);
+
+		if (params->buf.curr) {
+			rkisp1_isp_isr_other_config(params, params->buf.curr->cfg);
+			rkisp1_isp_isr_lsc_config(params, params->buf.curr->cfg);
+			rkisp1_isp_isr_meas_config(params, params->buf.curr->cfg);
+		}
+
+		return;
 	}
+
+	buffer = params->v4l2_isp.params.reset_buf;
+	if (!buffer)
+		return;
+
+	cfg = (struct rkisp1_ext_params_cfg *)buffer;
+	rkisp1_ext_params_config(params, cfg,
+				 RKISP1_EXT_PARAMS_BLOCK_GROUP_OTHERS |
+				 RKISP1_EXT_PARAMS_BLOCK_GROUP_LSC);
 }
 
 static void rkisp1_params_complete_buffer(struct rkisp1_params *params,
@@ -2891,6 +2900,10 @@ int rkisp1_params_register(struct rkisp1_device *rkisp1)
 	if (ret)
 		return ret;
 
+	ret = v4l2_isp_params_init_reset_buf(&params->v4l2_isp);
+	if (ret)
+		return ret;
+
 	mutex_init(&node->vlock);
 	INIT_LIST_HEAD(&params->buf.queue);
 	spin_lock_init(&params->buf.lock);

-- 
2.43.0

