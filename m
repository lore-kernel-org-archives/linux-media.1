Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575325;
	b=tl7qarEUrUa4+huyn/fvLqn2GN7JFAiRBv0DBHPS+BD3oJ2ch+F6MuCGdNCTMN/tiSYb
	 nFqV+Xfk+YCNNYxMgjK1LPHfOdpHgR7qFaTSi3+1UX6sphZGB52pvummvEoKhX4xDwavr
	 p4Vk3PU7HIiaWR+pp4O3QgXyG2fk9mtelNo0T948q7zlyTR50YI/a/geocpzD+LKnqluK
	 /NvJlkestGqP0H7HtfxQNrW+yB+FqhpClIWRATSEwUQok67+A+O81/debkypz2LasM5qK
	 rKpr0L5UeyyrpeAESq87cSfz6WeJaDhjCmUgdr42Z+LSi9YOtrid4R8OZ+qH9H5D1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575325;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZaBdRImSih9v8huvpBDiQWQHw00HDuiNdHhu4BAqchk=;
	b=FSy3uXFUoItGPnvkFGnmAxWdV916tu4yY6oz/PetabfzpJmhWCN/UlW2Q+DW9WX9g+Lx
	 ozUIDmA2/qp4roKDeuzX0ENfSQuczPPEvzLpG3kLp12c+e21nWdSBOZNLPgYtQ+w5UMBZ
	 1nQeNoZsq9XTRLSHj6DBVh7Qhk4xj451xNq/RMGKE6gzMV+W8vv6m8qgfiI87yc9FZHOJ
	 q61puJWgVIdr3IFpwr3fIlGZ9so6T8RIlpcxj0J1ohSecieNcQa7TEdoJNtflr44fMHdW
	 ErJeHn1jQpVzbYf4tVqB06HV5HgDxQR76LbLqPWvVyCWLK+37fJ1QwqvEB2gvgEh8uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Wesnbb3z;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67068606A32E;
	Fri, 18 Dec 2026 06:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67068606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Wesnbb3z
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c31:3f3e:cf6e:7423:f24d:a1ef])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E671A7E1;
	Fri, 18 Dec 2026 07:25:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797575153;
	bh=XnLt1mW/W2s9VJguasm3M3Q2WecMt1jNa6/Ch+KR4xI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Wesnbb3z3Tjd3iQkawTWfBSMwDwh9ztXn26Lpw4EE4mp6LVS3n3y5Z79ieJ0K4Apk
	 6CICVbt/egCU6otQBQjHspHNoim2urIxCPsRo25bqNJHcspaZdZt/AUZC3as5XG9de
	 XXyJEH6pO9Q+lNpSjSNbkmAsZznK3ZRWcbrFcaw4=
From: Jai Luthra <jai.luthra@ideasonboard.com>
Date: Fri, 18 Dec 2026 11:56:26 +0530
Subject: [PATCH v8 5/5] platform/raspberrypi: vchiq: Load bcm2835_isp
 driver from vchiq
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
Message-Id: <20261218-b4-vchiq-isp-v8-5-0d3c6d1cefc5@ideasonboard.com>
References: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
In-Reply-To: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hans@jjverkuil.nl>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Paul Elder <paul.elder@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952;
 i=jai.luthra@ideasonboard.com; h=from:subject:message-id;
 bh=icS9s0pHCKEtDxlcziYnn9X39oWoZsXyHI9cxEAW930=;
 b=owEBbQKS/ZANAwAKAUPekfkkmnFFAcsmYgBrJNJ2F1GH48Am6R1ZomEj8csqtu7GcV6rl0qGP
 GASNWTRtfSJAjMEAAEKAB0WIQRN4NgY5dV16NRar8VD3pH5JJpxRQUCayTSdgAKCRBD3pH5JJpx
 RQfhEACG6W2dtuf2PqSg4fn9qCRDHUJdhFyWcvJNovpYkxG7zwUjx2JodvtloVkY/oxX3hSlSFy
 StNxv5n5QGInl1NqbT5kErEGactp6jXKz/EntHspyKaOVFcUiPow6NHQnAKT6G29vMuMZMwfUBk
 8S1y4F5CnqZq31ExedtMNyBbHwqquOaWaldLzHc2TdkQ0RKUfF9JA9u7QxTBZ84VVym0WZlvem8
 tvMxLMTW1IvPN5V/HejqLa9jffv8rsY+DG15I4kEV58Bsa7t5NYIsHPPGdP6DuRnZNiWeGMR9Bz
 4Fcf07ckmYs6PMqMt2LFvGqROfqRPaBRbjJiIay7v/hjSC6My/UMpsVGcN1Wo1oZCzKTzVEKsST
 ysYYYOGmbw9Szdctvz71w7+4DlHXmMLaoYdHPDz+ysfwZOvWHVe4ZYQ8h1jB6F604btAikdyQyz
 xD9koax16v1SFP4edo483csHJ/4KSHcIZfbsF0X5jDvFhWiMk1J0t28rLqPF1sL5sHTzsvVHn+n
 p7vXJbow1da5XfqNWVsth4VdGl+mJXQ5InE4TSXcvA1tdTJ/lm7MYRGsm6flnr99+g+7cpcrzhd
 LSETmhSl7bUBbjsM6NDIlgoyd43yjq29M/Ile5nQUeD+bJfz8hJpL773989rMgWg+JNpQWCYAZS
 GNUW4utASNGAsJw==
X-Developer-Key: i=jai.luthra@ideasonboard.com; a=openpgp;
 fpr=4DE0D818E5D575E8D45AAFC543DE91F9249A7145

From: Naushir Patuck <naush@raspberrypi.com>

Broadcom BCM2835 ISP driver is managed through the VCHIQ interface, so
register it to the VCHIQ driver, similar to the audio and shared memory
drivers.

Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
Tested-by: Paul Elder <paul.elder@ideasonboard.com>
Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c | 2 ++
 include/linux/raspberrypi/vchiq_arm.h                    | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
index ec951ab19d67..f35b40bdd963 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
@@ -1415,6 +1415,7 @@ static int vchiq_probe(struct platform_device *pdev)
 
 	mgmt->audio_dev = vchiq_device_register(&pdev->dev, "bcm2835-audio");
 	mgmt->vcsm_cma_dev = vchiq_device_register(&pdev->dev, "vcsm-cma");
+	mgmt->isp_dev = vchiq_device_register(&pdev->dev, "bcm2835-isp");
 
 	return 0;
 }
@@ -1423,6 +1424,7 @@ static void vchiq_remove(struct platform_device *pdev)
 {
 	struct vchiq_drv_mgmt *mgmt = dev_get_drvdata(&pdev->dev);
 
+	vchiq_device_unregister(mgmt->isp_dev);
 	vchiq_device_unregister(mgmt->vcsm_cma_dev);
 	vchiq_device_unregister(mgmt->audio_dev);
 	vchiq_debugfs_deinit();
diff --git a/include/linux/raspberrypi/vchiq_arm.h b/include/linux/raspberrypi/vchiq_arm.h
index d59837eaaa8c..ea1bd419e471 100644
--- a/include/linux/raspberrypi/vchiq_arm.h
+++ b/include/linux/raspberrypi/vchiq_arm.h
@@ -63,6 +63,7 @@ struct vchiq_drv_mgmt {
 	 */
 	struct vchiq_device *audio_dev;
 	struct vchiq_device *vcsm_cma_dev;
+	struct vchiq_device *isp_dev;
 };
 
 struct user_service {

-- 
2.56.1

