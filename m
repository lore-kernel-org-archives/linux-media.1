Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975678;
	b=HTWPRHLe6I7nQM4azvGhWrIf2FCuI9G/+u+oi+s8GX+sTtcmq8NAVSjyj5AVYeSV0Uex
	 9p3pZ4fEUGeqKk1pAnPmCw0pzpUgxcGgpjOuClXErFiAT2LMmug3mtx8yagt5Not5Fsps
	 2dgx/4QZiuVMtuPEIa8kT1DkY18wUDHQYwNDa+GeO1c5s3HVmotm8APTOZfi68+AjlGqi
	 ZqnXYRSFGEsbhbUn6Igrs7xNQMg1HkFkVVUwZPqJ9EDcAiw8tSZU8rtCodMmBv1UDwUAL
	 sdYLFVWEX9a3L3/XHB9qDZLPv6N7QxIx4B+hq81dzuhPDtwmwYyUI6shPRjujlCnmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
	b=mQAj4CWYz1JdQM3rGibemqqRpJtJod7WNfTqFxgRaI8lnF17DLnw+ySH9W+PSuwzZJ/K
	 KtAk0rE5a6fdHUGCyiFaJVfeTbBF3eXas5tKMnlJT2qsabQJN5Tdu5IJyLsqZAoj8Z+ny
	 fVJeWQpEcF+7vJZuPZ4lBVDMwlrYTtZty/0ot4NKireeFEuPlokMaNjrXxux53tYZP375
	 X1tmp5DUT1tYbpbw1MWnDKOEFW35rfRLUA9VVET69fGrmnZn/tcgbVaVNeogsd1ONxRLo
	 SKQrijUKXzfeayIm+XpzPaHx1P5Erbw/uxOF/mbcRaGBAfCTQW5r02+cHpYT+Iiq2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GajSbS2p;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7897606A681
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7897606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GajSbS2p
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51a14bd405so591494166b.2
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975676; x=1796580476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
        b=GajSbS2p87GrsS7hKzMH3IXlKyHKPuzPb6tNBQX7eHwjk0mtbXEHYvi4gWuipdK93b
         aK8k6JjHX//PS99Wk2Sa49VWiP7mfAMnfdCi8HZA8EFW3MNOQiYmkC9nl6T78YURcM5Q
         OmATUQGp3s6zVb+REUjALvf084Sx80FUJOhmGtrWC8xTPpi04K5yGEB+x6d5okiZ3Wof
         zupSYbGJ4etynbz5ZWuovdJ4sM0pdjio9l0nzy3euD8xWLTG1SZkcP5yE+ex9/2ygONc
         x88jdEuw74AdANW9IZYp3oP8AcjcvzCl+TpsCAaQuwSK3WdgV68WkIdaIbfuTO5LaXqw
         hOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975676; x=1796580476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
        b=AJ73jzVJfXyeSFE5ilwyzLpMszPcDXh9GpsduTlSlZ3rB7cFfMSmDzUx3YuwJApl4W
         9GaVV4Kw+4rUZRTJU75ERIIq+SHMvzl46YDqSe3Sskan/ndMmlGYqj3r0Yg1/mvXwwjT
         CouT9eDstp3XWFQ8CUmbaSzthMfH5bsnnb7/S4Er1ndWcRLX5+UW/CkoXxo0QIyPZ1Sw
         WSMjjuk6bEDDqaEBjFqaYneX6eMYeDA5atTRXlhg7EMpJ4G9BlaY1E6649ELba5qBasS
         UBozffjqP+Nxm/LAId64dgz0AJTyxB3eQ8vZ6jktTr568RxLFuOMPbuQBkwOEvI3PaMW
         U6KA==
X-Forwarded-Encrypted: i=1; AL+hErHzgIgmM1LDJhEw/rAoiK5I75ojcV63wyroxuJ6ZO/6CdZ5XOsxmVbACIbulF2/9KAoVUaLKVyy2NiWYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9xdu1uisk0J2UwaLQtDfco9YyuS+KOiuxuBbv8hhOIoJ4DpyHx
	t+Utt2SPIVES5paAGtyGEOohT0uBaRpHmloB1aEMmYSbUQDVw+dGEu2V
X-Gm-Gg: AZFdTZdQTL/iFK9m8+vx5syrXoOeyE18596yX3yHlJpFzsjX3DcLXmIeXv/MluSg7rV
	rXSNVJnsPsZbBxP/3LZX7q4v/n9yqXNIdSCU+xn2YM4ltdeKoSn7l5pPPpQbJNn0zcHlx0krrDr
	TJER24qYoC9VI67j/AASe0tdt+blkSQcD7aZEikSC52QxgMrdgiL8zh0Zl7ynCNX0GpUKlnTs39
	llsx50E1D5OgzMQILTkioi609boRLNymBzCnocomOvnlfFdMULCaX5PalT3XibDfAhuP/kZch15
	dDPz0UbdF/0MK2N5wokJUE5OsLX6do/+ZX4q9USN8Lir+bvVixHi8QaOAAbYP4wcdH+OLZT1+P5
	UmPQN3x/tVJcyarDm3wbB33Y2UzCR52aSHyA3IbDA0yBm6C5Vu4ZQlSj+Tm2KUi395gyt9jEBlt
	x2s59daJ+/qyfpiAdNGC6fFfTz88St/U2aDwY/GB42yJvoyI4dld0KN0sUVwWFbOOG4SRNA0RTY
	tCrWu+RCCoiZ7wogGColNZyhlLmyFDAOS4UXj/3HJqXd2ld7uaI7bO72/y6Fb2p01xl6LtC3U/W
	EtCOUbdh07JiqS6Ymm5Q6Ap1Xwtm/YWFdyyppFnrh3nQRS8aoE2hFM52UV5AnaI8AZoU7g1X35i
	6UnOqvyGDlg==
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c516adc890cmr1889930466b.0.1795975676308;
        Sun, 29 Nov 2026 10:07:56 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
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
Subject: [PATCH v2 10/15] media: tegra-video: vi: Implement link_validate for video entity
Date: Sun, 29 Nov 2026 20:07:17 +0200
Message-ID: <20261129180722.142186-11-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index c292443783b14..f9d50d7571e10 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -485,6 +485,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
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
@@ -764,6 +804,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0

