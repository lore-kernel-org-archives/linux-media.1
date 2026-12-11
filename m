Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002486;
	b=Z0kA8wmbIAok5zdglp/EkfHz7SE/597s7VgRvf7BW2H2FpDSdihW7TWn8f3oSR8egAW3
	 msLl2Zv6b5GMex1ySW7YbaHJIqVcOcVtcmND3eahta/q/mN2/Ml/A/lQtEYf9lICZNLk3
	 loAJ4nv5mfUG5lCihDOsuXo8pVUmZS/ScPALk36vc1bjDEH5Gt4aya7ojlB9xAUZRKWqJ
	 INZGeX3k6cue7lo1Yu395gmZUFU2bEppKUAMRc+/TV79YhM2lp8EgDHHcvgy2cE/r+pVO
	 G2jdKCkv+mqlJS0dHcSzvFiExTNbeoxv3IgiBQo2N00ywfgAy96gSa9Bq2HQqPO/7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2IszIx7uNKTexT2r0F/0qu/CdTbGNWPv5W/v0eSE0Nc=;
	b=Vh4zW872JKtds6weoqoQ9wX9KI2uV8aYIDrIHPHvTi5pdToCvAFZsEbLnf19klJvKdf2
	 /qWEmLOgOPayfYURjmzgVwfyLhMqSPxofWneX/rfS6UHqJWJ/BDYqibo42r937UAqKwc/
	 L3smP3r9Rvnnf0km0uDCk5szvG/6Js4J/NFLaREjIwBDdh4HOkxZHuvGu5jzy5Bj9JNxh
	 hVb/Gwvm/h//ZriSeFJJbfTv0ThTtcb2NdbcQl//ggNNTF5ajDELv4scSwQomn7BJR63a
	 6trTliyJe1vtoVVlmPlqCgn071TZ5gXRVKrWkHcyNbomqD6gVvKOOMvbmejoDttrQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fcKnz2IF;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2A8606A331
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 15:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2A8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fcKnz2IF
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f18088;
	Fri, 11 Dec 2026 23:21:21 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	mkaricheri@gmail.com,
	hvaibhav@ti.com
Subject: [PATCH] media: omap_vout: set drvdata before registering the video device
Date: Fri, 11 Dec 2026 23:21:19 +0800
Message-ID: <20261211152120.1712166-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa265b1d07a03a1kunm04255154e3c56
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQkkeVh8ZHUhPSUNKH0geTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=fcKnz2IF9GxdeRA9PQJbueetuxyG8IK5wjTt6jSCKDJL7O9g2hPpqn8n6Gm4xt3/y0IjNUKYd87V87mOHL96YWd7MDk8KCfVIb14wa6qs3wpqGyP/YifTS5Xpfe77rNKQ9isuex903270EGdjWUCF/jchqYyjHlIHPCugwqNjnU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=2IszIx7uNKTexT2r0F/0qu/CdTbGNWPv5W/v0eSE0Nc=;
	h=date:mime-version:subject:message-id:from;

omap_vout_create_video_devices() calls video_set_drvdata(vfd, vout)
only after video_register_device() has returned.  video_register_device()
publishes /dev/videoN to userspace before it returns: it adds the
character device and registers the device, and by the time it releases
videodev_lock the node is fully usable.  A userspace task that opens the
new node and issues VIDIOC_QUERYCAP in that window reaches
vidioc_querycap(), which does video_drvdata(file) and dereferences the
result without a check.  Because the drvdata is not yet set,
video_drvdata() returns NULL and the driver dereferences vout->vfd,
crashing the kernel with a NULL pointer dereference.

Move video_set_drvdata(vfd, vout) in front of video_register_device().
The assignment only depends on vout and vfd, both of which are already
available at that point, and on the error path the video device is
released with video_device_release(), so no stale drvdata is left
behind.

Seen on Linux 7.3.0 with KASAN on the unmodified driver, while a test
held probe inside video_register_device() and another task opened the
freshly published node and issued VIDIOC_QUERYCAP:

 BUG: KASAN: null-ptr-deref in vidioc_querycap+0x46/0xa0 [omap_vout]
 Read of size 8 at addr 0000000000000028 by task vidcap/85

 Call Trace:
  <TASK>
  kasan_report+0x96/0xd0
  ? vidioc_querycap+0x46/0xa0 [omap_vout]
  vidioc_querycap+0x46/0xa0 [omap_vout]
  v4l_querycap+0xf2/0x230
  __video_do_ioctl+0x317/0x650
  video_usercopy+0x3a2/0xa00
  v4l2_ioctl+0xd6/0xf0
  __x64_sys_ioctl+0xc6/0x110
  </TASK>

Fixes: 5c7ab6348e7b ("V4L/DVB: V4L2: Add support for OMAP2/3 V4L2 display driver on top of DSS2")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

 drivers/media/platform/ti/omap/omap_vout.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested on the shared forensic kernel (Linux 7.3, KASAN + LOCKDEP) with
the driver built as an out-of-tree x86_64 module.  Probe was driven by
a stub module registering a fake omap_vout platform device; further
stub modules supplied the missing OMAP DSS symbols, and a kretprobe on
__video_register_device() held the probe thread for 3000 ms to widen
the window; the natural window was not tried.  With the unpatched
module, a second task opening /dev/video0 and issuing VIDIOC_QUERYCAP
inside the window hit "BUG: KASAN: null-ptr-deref in
vidioc_querycap+0x46/0xa0 [omap_vout]" on 3 of 3 runs; with the patched
module the same trigger completed inside the window with no report
(one negative-control run).  Applied to the local master snapshot
b83b037f934ea2bc (2026-12-08) with git am; checkpatch --strict reports
no issues apart from the missing Signed-off-by.

diff --git a/drivers/media/platform/ti/omap/omap_vout.c b/drivers/media/platform/ti/omap/omap_vout.c
index 8d0319a37ba8..714c425af93e 100644
--- a/drivers/media/platform/ti/omap/omap_vout.c
+++ b/drivers/media/platform/ti/omap/omap_vout.c
@@ -1501,6 +1501,7 @@ static int __init omap_vout_create_video_devices(struct platform_device *pdev)
 		/* Register the Video device with V4L2
 		 */
 		vfd = vout->vfd;
+		video_set_drvdata(vfd, vout);
 		if (video_register_device(vfd, VFL_TYPE_VIDEO, -1) < 0) {
 			dev_err(&pdev->dev,
 				": Could not register Video for Linux device\n");
@@ -1508,7 +1509,6 @@ static int __init omap_vout_create_video_devices(struct platform_device *pdev)
 			ret = -ENODEV;
 			goto error2;
 		}
-		video_set_drvdata(vfd, vout);
 
 		dev_info(&pdev->dev,
 			 ": registered and initialized video device %d\n",
-- 
2.43.0

