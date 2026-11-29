Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975674;
	b=sdQtBQbAIT9W7CcdAfndiiQhXdb27ln+bLtaHWMUEv/xbw1n7Kmgs1wvpYwtsrL8FdA/
	 eMXohi1TAG7eV7ARQT2IKCwckJ6OYc/2s5Y/dpu0zro5mmtAxg3AN0jVpmM5GKTdHDxU3
	 hen3Wf2BwIC3l3/R9Q9LXaEXtijfMWtx2WE9OZoe2d0enr7iZLhwXxXP57DLi1DhSrzm/
	 T7SN6qgamBFCA/ZOQYS5DcyhgGVB/gy2tTKtfrcRpKtFDKCmMN5x/DSRQ6G+R3NJ7V6w6
	 CCLwnwfnuTFy6VDe0CcPwI5biaicgOQgET6IFOWCeiAjTQTrFkNgdyoHGrlrznmkocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
	b=FfNVjdlkIx7jv1iD868zVr6e3RdV1c/gIFmITElrVeXysDHfj5mTnX3/raIfERDjE7sg
	 VfPMHzeDrfBZQ5Zk2q7Jbg4Ahg7Xvx9PQ9EebB9sOpZxftRca4xo+dpkiSqKrm6rA1SCC
	 tyB3mQdS+8fg352uBzWN+0HDbVPZdlBmzeaAZLDxRVRZRU7w2Sv0xPLgIZh+t+ZAMOJUi
	 JsleKPuRU6u/ZZlL6lmFXiGuVr4sNvhuGEhomoyJs109lPEwLLiX+TkGvRK65i4o1ymH1
	 7ezjvF513w/Y0RtI0WgBYG77CDjPNhQtdYMlqdI8p7LkWSKn0iFX3BRSKznP6EkCBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB7X7LYV;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E827606A6B8
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E827606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB7X7LYV
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5118deebcfso1454467366b.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975672; x=1796580472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=GB7X7LYVf5jfcligf1iO2AGpmOn9Wy+8Yf8mQX+TnwI+t4c/c/0+JzKveUWifJTgmA
         2ozxdKuLNWqboifROvZy9VcQFeck6tMmK/1Axtzxve4bQSyE3xssaV6m6DICa5oMVEoP
         t+p31snw5DSDgVnsxSbPzBsoMlnVghrvOB1Xc4pqcackj1GyWDkSVHPKvtvU564MGclZ
         NgmP317QWwXXoACUyXRhN9y52j4gqswblLUIodayUSLFvpGmaAejO7iOOzfCVya5d0y/
         zXSP8Jm4mOktXuVMBlFbVbvubsuPkSt0lBV6rQimi0yLmIg2oU37yBPzmlOyRnRnmCag
         XgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975672; x=1796580472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=ctbtLfjeP/fAbxizxwdvazQmdUyaSjNgzQeSvWgzqGjpuQ+odz+1UNvb9IRiAuiC7x
         vTWYgETqNk46vNP7ppCw9FoxjuHOtetf+ThQUusxYO8I+BcAd7uAUmMC1cn0SadUYGXR
         fYJy3W+e+XMUGnVXr/+cn2wmV0kNViMtM9JeV29Q3Ix4SUlcFpokC9zzvJSTYVZVX6X1
         +fwX4gBDGBdLXuXG38n+qL7KTZxz0s83RH6PhrlaGB35dOxg3wYribJ/Z2aiHWJvcqj4
         tkfSC1ghWjQZYljsUNklX0iLrJHpIotYCtJ35ihmKY4wTjlC38UowqnscIEKqrXshBsy
         p6Bw==
X-Forwarded-Encrypted: i=1; AL+hErEZCAQ3tC47Bfq9oobXSNlg8FfzQ3Sg78vvvkAQKseLzYYjKzvdiI6U8IsytVRSpBhA5C1aat5zcRWfnQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/kLGwV7qHqU1SLLdaiyNg4LnP1ndQrJcVqm8KzusAvZHYWusl0
	1j2pHCibM4cdE3IOTbOA+EzryTwp+xkfX5P6R5UAzYrot/WpiYtMEgQ+
X-Gm-Gg: AZFdTZd9EWk60s1SiSjeBKGNkLpZQhyQMzPvDisFzrHExMCo+k3skZv4uB+SG4/9E6T
	/RliUq2825KoxU+hhQjIEDKUlyc4LlDoKj5zIPV8Ln7JSQB96hn0j5ZIDI7UWJpoXyDF95EyCP8
	Y3ELHOfl85rcZulZlHdAFyV/++8npyT6HWXrOUTUcnQWhumC8JIUcNZRhMhqnsMPAWmBQQsCikC
	ANZ4NeR+5SkJlhuCVyd+9sbInTNC4b+AkYiuUN6bU23YY71Xv/p3VxYsuopZbZqWMx40rJvuEhT
	zEHaSjv7CLd4nEJnRSAVX/96wA6Hxp0gxuZlOVwLEO20GEQI8pEPReSzMYEuV2ZA3YhhoGsVnxU
	t2si9vnG4xCj1fKgyO5Mgz6rtmst5YgF1RzYR173rqSopT++mMDgJydtilexhxm6Yr8XZ9UE9MY
	XoMxoknEKjo/huTORQYqSV7XGnS1Or6zV9sUIl77982ySx+wbsVf1132RtM0a0WWG2D7R+9eSNl
	dGNs66sA6byiLrvRF3ZlJuntKcI1ccpdpDS2neVwLsTEQNXe9Lr23WcI+miOx6eC/azyOzH4m6g
	Oz1dKiU2E3kdqFzDe6IyH8tdC0QOLfZtPhloLUq5nffl9W5pMK0lipm9fLJcj0RnHcqyxs5/c1x
	0Vr9XN8G3Ng==
X-Received: by 2002:a17:906:38c4:b0:c49:a571:c4f9 with SMTP id a640c23a62f3a-c513a88af1fmr1764980766b.13.1795975672443;
        Sun, 29 Nov 2026 10:07:52 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:51 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 08/15] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Sun, 29 Nov 2026 20:07:15 +0200
Message-ID: <20261129180722.142186-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 15f05ca19c752..b41158760f007 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0

