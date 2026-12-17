Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543710;
	b=KR6w9PzXQcIW+syipCdm08BcTXxf2Z8b1XV4DfMFuHmywJzEZW/q5vOn19N4cuEJZovp
	 Wi1OL0ExZT1fkjkYWqTdd8NocR3TmGUrLqFFs/PDYlr9O+Do6qh5wrFa/YstM5XAvC5dm
	 eFSBqsJ5dj+bbOosOQ9x39/Vb0ZwRoEYIXKBBsP3HfDMnFMj6AksyTgcnWnfDvqa+q2sc
	 2gu74kpooZZtyB+At3SUVnGByjQZYsTNJfP0l5Iq1IUOE6zqsRJvsuFTa3Y5pPLyXQQ+o
	 QBaRJ+xv498Muho4GZiphjuBgy2IQEZukdv2xFQX28SdcR1eXr/kBttBfHeXnXhGOzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543710;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gxhULxPIWUn4wVS8g5k1A5H2h/ucc4F/xRQbreOJmOg=;
	b=0DoXNygFNQOuhj6A/qiL6+8Nt90a7C9Rlgh3QTV721dwHuikYXTDEtbXNmjpfqDrxOwM
	 OfhfFkUTgwFs3ZFk2T1YhOCSmwBKFz/ScjIfUUi2ovv8HWd1GZMRHWgB3cKrpiib9iP3V
	 T/omdxgKQhSpOvXc5MoETf/j1Zy8Zg+xHIaVIRLFKjttvtRckvO1pkUU7HhkhoTeFAAab
	 CvCHYxxLLvwRvovLHrAgL0YzSKxYn8zGoRksodeSX+Jv3uMLD5uJGYnTdG/6CRE/WoNEE
	 unvc4eU4+Ki74Y4qk3h6yBDF0KqqRSwVhzHzfZ7zNO1Gkg2H58sUwl3M+VOHEhY9yLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=VkX6WIxh;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E8E606A32F
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E8E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=VkX6WIxh
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9E6971F1A;
	Thu, 17 Dec 2026 22:38:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543534;
	bh=t5DI/4copH5egKxWe6X2WZhpWpBJPWbomxbbSpHp+gE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VkX6WIxhOrW4ARHbsaRTZtI+cN3YEY8yEj353Gkukfj822+mBNkaqmE9u0GF4dwp5
	 1dPit6JW7KXQA+mF0RFjMGWVuHMjiW4dkuHrt3hUVz17TxNmd9+I7urqRYPzzfAbgV
	 bgFiUeXjIJxZW0nIFUjQ1ofMvCupgbNY1TyOUHgU=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:31 +0000
Subject: [PATCH v2 07/16] media: rkisp1: Power down after subdev
 initialisation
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-7-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1463;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=t5DI/4copH5egKxWe6X2WZhpWpBJPWbomxbbSpHp+gE=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcRXk1ywYFMKIPnycHuAsEaimbH3fy1lOfJy
 l27WYqd4KSJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEQAKCRDISVd6bEV1
 Mu7EEAC5+6y+tSU4OqAsYBy32nY9Gaqk+JRjMXB3s2L27iyHXprdIp+dL4yI5VTRcVUmbuVP01a
 AoGZKs7P7zJ8kxHr6QJXAuKp7x8YK2Y4MgVYWXwhbX1F9/8QF9YlvfRHxTUQNTnkUELpeponB4/
 hqLz3G/Dk02+/5ZzCUrTI+vTa8vOmUsCKiSzWqM/PhvDpsmPm/e+8Qzba5xm4BUXlJaL1PcnD3L
 ejITyJDdKDP/1n81vRWOOAPr/AfoUan3VY+93Tjy/JLexhtsh//1snfLDzMIr0dSHDCWizNV54N
 wBVtdC70I3mVEVF9MkOHWEhj/a88yd9yQXME9hwUP09E2n2yqXhahQmKz9fEWHw8FrilFDJKnEJ
 gmGkQMP7B7g3ppeAEIluHNPR98/sTgz0bwxrCmiz4JemlTGo1zrdSujbNzBf/osftCRkULRB4Zg
 sOcYvixvgwhrinzmN7K+8IDXDlH9W+XBgq9tmAJZ1T0jboOqGGwmRsJg1dTUp8egfpyL1MSMWNv
 YAmCDhrAq9zyGMIONGJjQGCm0mwxR02Q+scct2+niuVYMfxNoSfHP+vYQ3gg09pYpiNWk+zN+L8
 sxxT9QufdRtzjIMVetPbk3Zp2n+En1CeD85cDNtMQAH/kz443N7r1v/aRLNTxlCfbk/FpMS839u
 flV9cj6P99oQhHA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

We will shortly need to reference the ISP's subdevice in the PM
.runtime_suspend() callback - make sure we don't call it until
after the subdevice has been registered.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
index e31be143d6db5397c2b19dd8a91f409b0c3ed531..2b1430d057bb17fa34167034ae0cea6e008837de 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
@@ -728,11 +728,6 @@ static int rkisp1_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_pm_runtime_disable;
 
-	cif_id = rkisp1_read(rkisp1, RKISP1_CIF_VI_ID);
-	dev_dbg(rkisp1->dev, "CIF_ID 0x%08x\n", cif_id);
-
-	pm_runtime_put(&pdev->dev);
-
 	rkisp1->media_dev.hw_revision = info->isp_ver;
 	strscpy(rkisp1->media_dev.model, RKISP1_DRIVER_NAME,
 		sizeof(rkisp1->media_dev.model));
@@ -769,6 +764,11 @@ static int rkisp1_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_unreg_entities;
 
+	cif_id = rkisp1_read(rkisp1, RKISP1_CIF_VI_ID);
+	dev_dbg(rkisp1->dev, "CIF_ID 0x%08x\n", cif_id);
+
+	pm_runtime_put(&pdev->dev);
+
 	rkisp1_debug_init(rkisp1);
 
 	return 0;

-- 
2.43.0

