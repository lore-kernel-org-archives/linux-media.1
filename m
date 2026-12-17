Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543718;
	b=cdNt7oE28NfD+QSlFQnJ9hTbeGMuOSQUcjj7sNwgY0VigODVNZpdsfOvRG68AlvQmDjb
	 6hgohg/ZhUBCwcXKJpxzVVzxVXlqgSbowgMdYscWSE74d1v39nSxRQzH5H8avpltqqJuI
	 6VKrKnD5cvYHhnwxNOga0Lt1Rfi5zoizr3YAPNqWEeeYhhNPDTY/qsxKOWcwreEg+eD59
	 OWcOWen5IHGAyELkfIeS+Kz1EuO84g/yWtzt2zJOS9oB4XsyeKzL09ki7mIdLpYGyl4SM
	 bje37dpcWDE6XuXjeTguYxaP0tDZZrF/BmCNdcTYQKK3n5WU7hCjGiMP5zD8ZXQxvfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543718;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c6k4OfRcPLeI3bM/QrxIqoi49PyT+zObPopNsP0jvd8=;
	b=A/je9fb6gAeugxJnMwPsAKVgqfW6tRNVQcZ2sRJY304jQzv8QlaN+KnEQFzrkZPI5Vz5
	 2xjaUEisWTZdXieN34Pa2pJNCrORjFEJApDarSua/0UFGWJ7HJQiGnGtuSagypz1S2C41
	 ugRIm0twUd76R7UbIhAvCh/lbLkbFmhSNIvJ9ZzyC4CFiy9/oPl8PbsfjgbSfkWF0yxsN
	 7HuuOab2epkhDURrJYoa/svab6ywR8dXsNRU5SGw4iHX5uRYRXXGDconPcltcOCCtGiKs
	 tVo+fgXJSdUUXReta5e9uEV7mo+t/6FOxWtSoOe9MeEe271oXmyXD4VgLIBbGvEvx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oui4HS4e;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC20606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oui4HS4e
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 70DEE2E9;
	Thu, 17 Dec 2026 22:38:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543537;
	bh=Dv8ZxbU2sndoHqlu8cgPaZKJsh16pUN1m8nj8N8t2yY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oui4HS4efnxKrYjjbBiH5H/na/f79UAwv8qhIL1NqZQfeo+Gl/xjmsGSNgHya+2nG
	 z/bpQsYQECTiUGZcfkyijWsMmForaVg+nauHnBU5scGS6uvn+Z5YfZ0tlvt1MxzWu4
	 DgAeWouUJyU5sUzYWJMnbQUCEQsOh2f8rOWZ0XJI=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:38 +0000
Subject: [PATCH v2 14/16] media: rkisp1: Disable resizer stream before
 capture device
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-14-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1340;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=Dv8ZxbU2sndoHqlu8cgPaZKJsh16pUN1m8nj8N8t2yY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSmb4NcpMygc2yh+9trr3zhfgaRzY6a+We8
 vlN4jeYPu2JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 MrugD/4pkFEXS45BmR2O+NatwPS52BD73rdNbi/mNZ3rM6Uq+4EK72JObmiRA78hrmAAhDISNpg
 D4GKiJoewrLyo3JPh82Mnv2peSWPTe1LwxyYHscJF4TCqNL1hyBewfNLFNuMMlQ7wonLB6qsFir
 vKq3e89e4HhjfwX+B5rL0vfHj0BdnztZD48HD0jsQx8herqqjT2V31Pn/bpLwbrpQfVf24z18cb
 F3FZeueJSUZxRyw4Jm4Bu9ikbERlFidAa0uvVKoN9xPSwH6oSpjrAjw++Jzh0t0t682iVwTx5ty
 dWsCGPsYcwvBlGd2nQ0gklKMSLQG1p03mrQ6dWl+JM9ZL4TIQyFUolGuLt177mrbWQImPixiqV9
 oNhpbyg9rF8XcvSQ5iWzbieMKfxWoiSiOawZ0aK2RZPwfohh0VZL/mJJCoUN6Ni8FeYfIZHpbC8
 v4FIOHjemQ9iWjWwC5qojY3ehN9XYETZn/rq6BIjK8cOCYwbtNtE0Qh6g67yuC3XfOTQY1XQhoB
 OeO3lN1nIgBXSuVzuCXaBPX3tNx0gBOCgsLNzp/3KsE4OAsTURqNcvhrVaVW5dG+y9RN4jkQSBB
 o8eRrmCXOKi7ACISNHE01GLQeEQ5pzWWGu0Xqp957DOcjVM4svImH1NvYUPJq6XTURwAEvRgiIr
 UtINwzYGN7NmiKA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

In rkisp1_pipeline_stream_disable() the current implementation
calls rkisp1_cap_stream_disable() before sending the stream off
signal to the resizer subdevice, which will make its way down the
chain of subdevices to the sensor. This means that much of the stop
operation happens whilst data is still being sent to the ISP. Switch
the ordering so that the stream-off call to the resizer subdevice is
made first.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 84d66da484df7cbc29700efc433b1271d594ff78..3204f5afe3bbf1a5de88d57b50a120e716b1345b 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1066,9 +1066,9 @@ static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
 {
 	struct rkisp1_device *rkisp1 = cap->rkisp1;
 
-	rkisp1_cap_stream_disable(cap);
 	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
 				    RKISP1_RSZ_PAD_SRC, BIT(0));
+	rkisp1_cap_stream_disable(cap);
 }
 
 /*

-- 
2.43.0

