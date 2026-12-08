Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756846;
	b=McdMO3vfmWKjte18n8UjDdWa2Nxbrw1QBJADM2eCwNbTP43iG5GtOxENxU1T7YHINlYg
	 TY6bVv6zOdG8OCLBAzJ/f0paNGzHm7Y2uWUYb2ZMOMhOr8jz9CjYljwcULTuiNjX091GU
	 PutBJta7Sh3jP1OvG1f9C97GlNHuT4RsgRcP+Ykw9FOYYT3bGeDMNUMIY9ABU8cLggU5n
	 AWbfsVvK5tZiISZV9Oq+C5WVuJNpNLxD4AGUY0S4mkGmfAYoib/kHMy/RVsU97fjgVXPb
	 GEzMg5BJrR5iZAEXhEPPyaYmIDE4I0phfvmGPZh/reHfGEqMDd55a9ZPhkiqNYqJeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
	b=Sw882aoqH5iTeBDAYgSKAP4zjwABzzbwDX1dVGqz76Ngykg61Y0aF+VshD2naVx74C99
	 4SiPIhhZR8Cf9m4492TPx4EeXILySlz7mtJzcqZBXRKdPWMAjG9c8bgh7j6cwc2ULznjU
	 4ata6BpO+jpqVS7htHOU64BCT8YazBv76tTDerMTjYNsOH9hTXxtX/Y9VPomIs97OI1ja
	 Gej90N65QgYokeqd6IGR3XHOIIHG2tlsq00hoXTquM4bpCtJ2NjrGi07u2CvLJcvu3PwE
	 4lmauDV/Rxt8v+lxqruA6l08U0NF33jPBxZjI+mbIbAttFpGDOGMwNw0pRdE/oYEQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SutcX2ri;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DFB60A3804
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DFB60A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SutcX2ri
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so8156966b.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756844; x=1797361644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=SutcX2rik9/XlHIk0WSQtjpt1t6okgRFJeWrEx7EaK2hCSiEUc6C1ktj7gV18eKKmP
         5RDGRImUTYdc0/ouL4zhbyAQnFKe3YfBjtaBOdqHIkWTRCLv7sMlfD2YFmuc6HukOg4R
         UzH2RyVT0C4Ui9GmgLRyfXCmiCHVxJZbYKEL8nQNqwzS1oOOdL6ucpkltsOAmYu36rb6
         rQSIJEH2pKYlTIPcGATIjb7X1NaOBdFPpONNIwf32KEmxZES3ANI7HSBdwiq7dLx/m/O
         4l5SwfdyM8HkAdtyTqrm0yy2awoCmEtCYZWh0f6UpmtgekmopNWTDaboSEU8IZq4TRgD
         o6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756844; x=1797361644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=bw34fPxi101l7fwRMf01aEHRiojmbpMxP4DTH+8erOses2ZeMicQTM8hAF82wYXnIH
         1lxUikm0k1GfbVXA4Q7s5guQVzBNXTKuMGkrFOwg771AdUcpTC0CHgRGe9wC46OOLk3R
         nZCXYyRkaclUh88FNV5iGflQpaHNo0ZU5LOg1/NXw9HmOjmxpKsoy8qYAjbn8OGABYzz
         bxq94fzP8i+0LXkwL+YOJXccuyRPUAums9ehvNYd5XxPgu6yDlHlPglC8EJ7Ae8nUeLQ
         5N4zG9YSMs1HC1Ibr5FKLOouFShJvdBKGpgpH+nq0xupyyMQnNhhcPnryW6JUN7btD6b
         WJGw==
X-Forwarded-Encrypted: i=1; AL+hErGwx+IpekRCZPVHx4mFDndLmAM2OCC+1zkg86mMVRiPWWkGNlKUoMMotz9c2FWmazWW2cYbl23ukKa/9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9icjW7mViP515grOcVsa7uGqd00b5YpO0lteSg6gufXAuGsy4N
	sbZ/SZPcUxDvlg4njdQdf9eofbfMyYr05NEkqJ9wCkpkfU1uzCl0ZMdtVO1FPw==
X-Gm-Gg: AZFdTZcmy0KLX0vOd+C7kPWjad+Pd+J63UG6esR3f6j3jxHn9kKrO81h1nRf7QP5xCK
	/30KfGhttAaqkIyMGecrLxkwZYOS6NcyJTENxV2eutZ15fk+qT9iljQ6ZOGUokOfpnS50n9BC2j
	MeYkYFZWRyw9279fD1qaJwIusCBDEcF2m4xHe4tpkL2d6eWesCFqG0fWcSnKKYPB0RQM0MglVfd
	YosUZO1dg91PhTAoHbyc0+6rpmLPWhr7VxGw8UVS7UIvnRsAZjLNQhCDNqKrB0on82u8tnUN/E+
	uKgNBixOeiLGmq+UkgFmOGp4QJSj2NFWl3t/YH9M/TUvAcS4l7iEkZWNJ/WncdXR43sEVvpt371
	HPDBS6QX6X2kgizF7ZkX8GQqRjx+ewGAR6NgcYRF05zd4tzsfwNJ77da2CZdAiEWsW3DZPC2J2p
	VVaW1ffbSFyRiKCAH7/zrRhTi9IEaFCGG2laj5QVtvO1SzMTWjkkTUBJN6RWOTmDfEqjY/NoMve
	jPosWTLAaUi3NKFEb4oQOdSXSpUTy3iyIP+eH+oJmMJO3yrM7uSJitsH48DEmrFgBvQ5EMTHbRy
	dfm8YccULetT46leEG076cH2jfms2L1u/+bEwh5kvt1tnSPVs5DGF/RNGlv0WFqWU090wwgnikI
	Y4ZESK+xAUw==
X-Received: by 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55965d256cmr34405866b.42.1796756843614;
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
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
Subject: [PATCH v3 11/16] media: tegra-video: vi: Implement link_validate for video entity
Date: Tue,  8 Dec 2026 21:06:40 +0200
Message-ID: <20261208190645.69219-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index f9bc328ff79ac..b8be1d1c4c47d 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -500,6 +500,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
 	return 0;
 }
 
+static int tegra_channel_link_validate(struct media_link *link)
+{
+	struct video_device *video =
+		media_entity_to_video_device(link->sink->entity);
+	struct v4l2_subdev *subdev =
+		media_entity_to_v4l2_subdev(link->source->entity);
+	struct tegra_vi_channel *chan = video_get_drvdata(video);
+	struct v4l2_subdev_format fmt = {
+		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
+		.pad = link->source->index,
+	};
+	int ret;
+
+	if (!chan->fmtinfo)
+		return -EPIPE;
+
+	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
+	if (ret)
+		return ret;
+
+	if (fmt.format.height != chan->format.height ||
+	    fmt.format.width != chan->format.width ||
+	    fmt.format.code != chan->fmtinfo->code) {
+		dev_dbg(chan->vi->dev,
+			"link '%s':%u -> '%s':%u not valid: 0x%04x/%ux%u != 0x%04x/%ux%u\n",
+			link->source->entity->name, link->source->index,
+			link->sink->entity->name, link->sink->index,
+			fmt.format.code, fmt.format.width, fmt.format.height,
+			chan->fmtinfo->code, chan->format.width,
+			chan->format.height);
+		return -EPIPE;
+	}
+
+	return 0;
+}
+
+static const struct media_entity_operations tegra_channel_media_ops = {
+	.link_validate = tegra_channel_link_validate,
+};
+
 static const struct v4l2_ioctl_ops tegra_channel_ioctl_ops = {
 	.vidioc_querycap		= tegra_channel_querycap,
 	.vidioc_enum_framesizes		= tegra_channel_enum_framesizes,
@@ -780,6 +820,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0

