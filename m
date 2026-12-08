Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756838;
	b=cvG5Fh6mM2Xhzzuu0lfboIsvWlwtuW6vzY4cJJwhg1Lk/HSyTLcMqWZnpC4N080p/nyi
	 v5HXr3nx+DbXmyp3hJZezJRcRJWcCZjihCJI9aJZ+pBRcXrZakMhqqHST4WyLbnzTjxmF
	 a3MmGL+zJ3BTpI1Em3Pa91JDFNrY6DMuGbOSgCIFdGmMEIbL/LCcg4HYo1O2kyWsRY/1e
	 B1K1V8q6+XQXmEds0B0e0Radgp8hoUyU2STj4ex9fP/MIi00X4i4hkHSaNbNtO9nrFFDA
	 ZjXHcVeD3HUBnc4iiPihLmvyj1bgIJ1vFB0sy8qiPzu32Jx/oUO7CTZYqaS8nWcdGGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
	b=r81zDXiQymokSMV29QjNhP52O95zYUZ8A5oE0XRD/vd5KCjz68bNENdNsUZhShGee/er
	 QatGtJ/LC6FzeZ5+t8JUYaksXYH/hoEvTSL4h6UM9R+NCXDRCyY+NhajqMe3KMlSTFqOV
	 kwJLc2SBWIB5ZKjUG4ilrwjfiyf+h8dywG71gajGJ84ClZ1XBHi819q6W9ejLV0KTxBQs
	 kIXPH0nqcM2QemtVPpgU5bnRkktHLZOiwkrW/tC/wa88yJVZgf3KwQAVSYSc8fUkE2Fvv
	 wZ+mhSoBFUpZX+3COdqSeFF4e1CLyz12yjbhlBbsAFznwjB4W/nePSSfL7JlF5OiIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsxP95FE;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3A7606B4DA
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3A7606B4DA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsxP95FE
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c52640e8b95so11215766b.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756836; x=1797361636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=OsxP95FEZ+AtbPBEqIubdu0OSmNIe5ley09pnNONfLeXWM/IQ/xkrGlJsx6qc1VJhZ
         Ake0/ALOQLSB1zA6stI3Sx0lTlcJt6p2vf56cp138Z+UC+BP/bXCeNnMqc147CUWZGet
         RwJ32LT+bTYIEvwjZVEycexpP5rCcaBsS8cxrPauPjWf6DSBDy8jZwTaeZ7cz/WlEfo8
         Emr9ber0QhShMYWYwImukh/EQaaBJOTQitdPWlvqbrjeJ1m11+PR3RJU061yu/tSKUGj
         5Cbtu2aZlcS0a+FyIqsa49XmcBL6eMZD/PGhmOdEwZZnbC7RldoJn+atMRCOzEqBFBmO
         H8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756836; x=1797361636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=okJlRwEEbKX7OD0nKHnmw7V+2rF+hyHtmTRk85+1HX7u0OnQphOwf9jvc9zj8tHGTk
         naLjQfxM5Zn1rZoIGWm2Rw8jlVGCaR3acaw9yEVp/ih77o//idfMWJv88CEU1g6mFacv
         pCnosfRRpH/ne0mgnZmUJV9Ul1QFIkj4d+yTTtxYta1+LPAAe7wDbvOJg0NZYgEYxR2X
         GNw9tTtJTOA4rskWwenYsHz2te7oi2676zNvxFfpX3F6zOiJJ9DdZ07km1uMZ1yqP/Dm
         CP8uscd6LzxN/PNxF1OQFzRlwEtWfZ8oRRTtXx8rDMQdid6t1kytKNJ/aWLRjGM9UVz4
         P6gg==
X-Forwarded-Encrypted: i=1; AL+hErE9BfaBxkv0tguVGEujITky2D+LPbW+JsRZ3edkAENZ0x2De8m8BgKPiwR5sfO5D/IyM+BrhIZlPj0q8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4iqppsQg6CJi1Qw5M7ra2IBOtIUnK5Wf6I3yB0GQvaKV/oqy7
	XNPAK7K7DPx8MgKGi336aYEUynk5aFeX8/QiL4SixPvhNpl5kfK0Iyp5
X-Gm-Gg: AZFdTZekCZFNFWzG9YlEQzr+xYG1oyDXasRtUEc34vPuqID1b5uYIUG64QNUT0C/Lmd
	7zlZPhBdaosUmjgtdxeTgQxkDZcsNLgmOxxFxB0MQYMAfoRSh0Nm2dsZTRjxq5gRdYjUD0apTan
	MBTqo0wilfupqShECrqrLagTyNpYd8Qt+zHtb2F6HYmANmBqMwk3swuZmGxuKbkAQ4RhK7dpfJG
	BdL3vmocZ34hs8LAkupdsP90FzF+H4i/aQpql/DwJQlf3VHawt+RL4UdgI46YT6QZiDPVNxQBW3
	/0k0wooh3noUnoQEdwWeCPuCSS8fHILcUFQioVSn9O+RAh2ekS5aFVNs/XTUHv9HcXoTW1Rii2v
	WJls2uE5Oh3Fw0Cv3G0eCRUozs9lt8JFBJhQ0QmhS9c29ytSiMhjliyUn3pz5E8Y8F8t9S9KJ7R
	9z94JdU0sGUvJ2rRpNnV5zRBvzGYIfzHDRh1xPLTu/6kvxjqeA9HbkbZZdb3OOGrkXH4Bi3cYfs
	A9krG519rpa/xNqb0JukE5K4ZfMX2f0d7ztIy9Wshx9AzSpAVbLvok1fwl79pHCQqWd4/5tI+tW
	w0yszFgvbYM8TWTAVrTPOkhKRN+Ax/qBCfVDuuZa5wU4hgMyWZbFnP+pL239LozbsiEDhDgzKox
	8ik+oiU1HSw==
X-Received: by 2002:a17:907:7b87:b0:c52:7640:3e69 with SMTP id a640c23a62f3a-c55961fde97mr43002566b.33.1796756835566;
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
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
Subject: [PATCH v3 05/16] media: tegra-video: vi: Build bitmap of formats compatible with CSI/VIP instead of source
Date: Tue,  8 Dec 2026 21:06:34 +0200
Message-ID: <20261208190645.69219-6-clamor95@gmail.com>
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

Tegra VI supports media bus formats that map to the same pixel format
entry (mostly YUV formats). This is required for supporting both CSI and
VIP. Since vidioc_enum_fmt_vid_cap() exposes pixel formats, it cannot
expose the same format for multiple media bus codes. Enumerate pixel
formats matching those supported by the attached CSI or VIP bridge.

Remove tegra_channel_set_subdev_active_fmt() so channel format
enumeration no longer depends on subdevice media bus enumeration during
graph completion.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 40 ++-----------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index af66002541f0c..1abb05518c536 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -504,39 +504,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	return 0;
 }
 
-static int tegra_channel_set_subdev_active_fmt(struct tegra_vi_channel *chan)
-{
-	int ret, index;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-
-	/*
-	 * Initialize channel format to the sub-device active format if there
-	 * is corresponding match in the Tegra supported video formats.
-	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
-	if (ret)
-		return ret;
-
-	index = tegra_get_format_idx_by_code(chan->vi, fmt.format.code, 0);
-	if (index < 0)
-		return -EINVAL;
-
-	chan->fmtinfo = &chan->vi->soc->video_formats[index];
-	v4l2_fill_pix_format(&chan->format, &fmt.format);
-	chan->format.pixelformat = chan->fmtinfo->fourcc;
-	chan->format.bytesperline = chan->format.width * chan->fmtinfo->bpp;
-	chan->format.sizeimage = chan->format.bytesperline *
-				 chan->format.height;
-	chan->vi->ops->vi_fmt_align(&chan->format, chan->fmtinfo->bpp);
-	tegra_channel_update_gangports(chan);
-
-	return 0;
-}
-
 static int
 tegra_channel_subscribe_event(struct v4l2_fh *fh,
 			      const struct v4l2_event_subscription *sub)
@@ -752,7 +719,7 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 	 * available media bus formats of sub-device and the pre-defined Tegra
 	 * supported video formats.
 	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
+	subdev = tegra_channel_get_remote_bridge_subdev(chan);
 	while (1) {
 		ret = v4l2_subdev_call(subdev, pad, enum_mbus_code,
 				       NULL, &code);
@@ -786,9 +753,6 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 		bitmap_set(chan->fmts_bitmap, index, 1);
 	}
 
-	/* initialize channel format to the sub-device active format */
-	tegra_channel_set_subdev_active_fmt(chan);
-
 	return 0;
 }
 
@@ -843,6 +807,8 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 	if (ret)
 		return ret;
 
+	tegra_channel_update_gangports(chan);
+
 	/* initialize the media entity */
 	chan->pad.flags = MEDIA_PAD_FL_SINK;
 	ret = media_entity_pads_init(&chan->video.entity, 1, &chan->pad);
-- 
2.53.0

