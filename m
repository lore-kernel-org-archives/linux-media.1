Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141154;
	b=QJQPuOLwWmXp22fNg07JBoHGKgeGt03m+qSBBkfzdiKrAeY2V/ueMOgKd2YQ7xVY+OnQ
	 v3SK2+KgmPobG4c4a/4bIOiy2z8+vuMk8ayetbFxCC1GHekWPZ9FLJESnnpYWnJmKyLgh
	 24Cysx79bLo3iUJk31qjf2sXsSPHvdnc/xP2cdqjFSotgUWas+q+WT+gN797Xuzm3RuaC
	 bT6DM4l04K7hb2fHWc9ZVC62pctW4b5ac7xZkOBGRBOwq49YSJiU2vWe8BHRiG/CAJ4LB
	 4NtJa3R+H7HLQwb5mkXllqcC/3+QVsxSI+hGw1K1VKVlslBe2s30aOGtFDoudFjSW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141154;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qbKV/owhR49oDI3092+p5exjLdHl0fVaGPi64F9M32Y=;
	b=m1GDiArkExiL4fcZCE+3z8ZnOONXZnxCscpDW31X49hCBTPOZtVDCIUdUq2kZlIHKn/b
	 LiB2y8tJN5r80sKVm0V6LwfgymgXNZvXJskaqNDhqokQkrnttcvUWaxwVcHFREncrR2uJ
	 eZfMbz17McSXKFxdNwonMYkc+N/KuWIBvUPqotqN7IfK3zQUDoqilf6XJ0iDvP0RSj8RI
	 ow2RJFx0asORxZW5Drq/ZQ2IEi3tLIsiWZH53hQVbPqKup5zLXe2vLBdQfSpnbhzgz+bE
	 imG/uE5oyA9ZiGIeDwV5Z8uWieuIi2mVNnhictPFTUDb05n0Znh/6sdc2ynEZSoSYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jODjqXBz;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59403606A31D
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 05:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59403606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jODjqXBz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=qb
	KV/owhR49oDI3092+p5exjLdHl0fVaGPi64F9M32Y=; b=jODjqXBzmTgZ2Yurdv
	KbwBN56PMCLgqZAtafY1fx95xlpxNE9nc+tKG46FOfYXLEe7JBu807MQ/HSyfx4k
	LnyfW8QQYvIKFOMAklWSGR0YPy56aItGtRCtFf+jlzQX5QrrRB7uavihFap3my1O
	rSvbHebwa47RKzUartmrvkxKU=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3dxVIMh5r25emOQ--.5642S2;
	Sun, 13 Dec 2026 13:51:06 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: laurent.pinchart@ideasonboard.com,
	Frank.Li@nxp.com,
	martink@posteo.de,
	rmfrfs@gmail.com,
	kernel@puri.sm,
	bod@kernel.org,
	mchehab@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] media: imx7-media-csi: Fix video device leak on registration failure
Date: Sun, 13 Dec 2026 13:51:04 +0800
Message-Id: <20261213055104.940957-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3dxVIMh5r25emOQ--.5642S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF4DCrWfuFyDWrWDAFW5KFg_yoWkurgEkr
	4F9F17Xr18Grsakr1jyr4fZrySyFyDurW7JFsIqFn3C348uFZrXw4DZr12grsIg3429Fyq
	gry5KF43Gr9IkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUU8pntUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7goBoGseMkqdwAAA3V

If video_register_device() fails, the release callback is not called
and the video device allocated in imx7_csi_video_init() is leaked.

Call video_device_release() only if video_register_device() fails.
If media_create_pad_link() fails, imx7_csi_video_register() already
calls video_unregister_device().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: 05f634040c0d ("media: staging/imx7: add imx7 CSI subdev driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/media/platform/nxp/imx7-media-csi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/imx7-media-csi.c b/drivers/media/platform/nxp/imx7-media-csi.c
index c6eb4cd5b0b5..3e084f2ffff3 100644
--- a/drivers/media/platform/nxp/imx7-media-csi.c
+++ b/drivers/media/platform/nxp/imx7-media-csi.c
@@ -1615,6 +1615,7 @@ static int imx7_csi_video_register(struct imx7_csi *csi)
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		dev_err(csi->dev, "Failed to register video device\n");
+		video_device_release(vdev);
 		return ret;
 	}
 
-- 
2.25.1

