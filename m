Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.82.102.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135437;
	b=askLn2w+i9epCSAaAEbeKI/iU3OccNTP2C/ykOdQZrDgqnJYEdiQ5Jk0a4OzrE7Zp1M4
	 ODcEV/0F20hHS2AnHwVyZFaLqHdHxy30ps/f0J0/wvdZAkpNcLb1Hepa+kbMcF27JObJ0
	 Na5bI+X5zojxBSLFhwhSeCuhCvEhJofDmzH0lcO/3d/uzGnz2eyK4trH8R5Y4+cqAR9rS
	 5eHnic6RwQteI1xALZsPts32XNnnCEV5J4K1UHmkS5LlhW1ovJErRDLIip/MQWVKRvItC
	 Xwpx7Nd2auqxHklZ1I+WlYSDRGO4x8o/clQknNuvoYv8KWYaGBb6blzmxMuUNsoedZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135437;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wHMhk6sKP8UDMnsuORDwspKYSL4MKcpK6igjZACMCok=;
	b=dy00yfWTUzeimFzQNunkhpl/64q/qF/sq30VFDYDP0O5qDz8Yd5uIIhN1qAk55UDszti
	 7GKQBNq/F0zRMjnyAW2d50jDQkX8NlVdOZsvSQN3xLY8UBB+/rsuk7N9zg0DnkrekiPtz
	 LID8QVHmd9CPPvRaeV7Mz9Bj39wIcJngxhTbD5MCMAp2fcWjXWox2mGGehW8hiQpPWlbi
	 RCz4klmnr93g+bvHvaI4BpwH4pf0KWsBr1EpGdNjZCmSIGZmKav80Yigj2+HhdHwU3ftu
	 LKZd1SGwUO2wbT31lgzQ/8ft2BRu+gERuMQddeAgBVWKagQct7WCdy3uG4EgoegYJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=parsaj.dev;
	spf=pass smtp.mailfrom=parsaj.dev;
	dkim=pass header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b="Qznd8v3/";
	arc=none smtp.remote-ip=35.82.102.206
Received: from hognose1.porkbun.com (hognose1.porkbun.com [35.82.102.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AB4606A31D;
	Sun, 13 Dec 2026 04:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b=Qznd8v3/
Received: from parsaj.dev (unknown [169.150.196.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	(Authenticated sender: hi@parsaj.dev)
	by hognose1.porkbun.com (Postfix) with ESMTPSA id AAC8B47D38B;
	Sun, 13 Dec 2026 04:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parsaj.dev;
	s=default; t=1797135436;
	bh=wHMhk6sKP8UDMnsuORDwspKYSL4MKcpK6igjZACMCok=;
	h=From:To:Cc:Subject:Date;
	b=Qznd8v3/pTSkXez+h/flmvrOb7g0cHJURQfzuPia2SlgpmcjX883vlRv9lNDI06D5
	 ie5In3VvymRf8OVSxiFqo3WXqxihEeEnhjggLLiNMwv1CFXW9/1Ag+cLXFj4vlnOMF
	 x5PnszwNFqFoSbTB1EqYdCxiNQLvV76HqudJA6z8=
From: Parsa Jafari <hi@parsaj.dev>
To: sakari.ailus@linux.intel.com,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	quentin.schulz@cherry.de
Subject: [PATCH] media: i2c: ov5675: Report the native size in get_selection
Date: Sat, 12 Dec 2026 22:17:03 -0600
Message-ID: <20261213041703.1861084-1-hi@parsaj.dev>
X-Mailer: git-send-email 2.56.1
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

ov5675_get_selection() handles the CROP_BOUNDS, CROP_DEFAULT and CROP
targets but returns -EINVAL for V4L2_SEL_TGT_NATIVE_SIZE:

  $ v4l2-ctl -d /dev/v4l-subdev17 --get-subdev-selection \
        pad=0,target=native_size
  VIDIOC_SUBDEV_G_SELECTION: failed: Invalid argument

Report the full 2624x2000 pixel array for it, so that userspace can
query the sensor geometry. As described in commit 221827ee2da4 ("media:
i2c: ov5675: add .get_selection support"), the array has 2592x1944
active pixels, a border of 16 dummy pixels and 24 black rows below it.
This is the rectangle the driver already returns for the crop bounds.

With this change:

  Selection: native_size, Left 0, Top 0, Width 2624, Height 2000, Flags:

Tested on the OV5675 of a Xiaomi Redmi Note 10 Pro (SM7150) with a
downstream v7.1-rc3 based kernel and device tree, in which
ov5675_get_selection() differs only by the client_info argument.
v4l2-compliance -u on the sub-device gives the same result without and
with the change: 46 tests, 45 pass, and VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT
fails as the driver has no event support. On this tree the change is
compile-tested only, as mainline has no device tree for this phone. I
have not seen an application fail because of the missing target.

An AI coding assistant (Claude) was used for this patch: it noticed the
missing target while the camera was being brought up on this phone,
drafted the change and this message, and ran the tests on my device.

Signed-off-by: Parsa Jafari <hi@parsaj.dev>
---
 drivers/media/i2c/ov5675.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/ov5675.c b/drivers/media/i2c/ov5675.c
index 47837d13c1f..4937e9bb22f 100644
--- a/drivers/media/i2c/ov5675.c
+++ b/drivers/media/i2c/ov5675.c
@@ -1083,6 +1083,7 @@ static int ov5675_get_selection(struct v4l2_subdev *sd,
 		return -EINVAL;
 
 	switch (sel->target) {
+	case V4L2_SEL_TGT_NATIVE_SIZE:
 	case V4L2_SEL_TGT_CROP_BOUNDS:
 		sel->r.top = 0;
 		sel->r.left = 0;

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

