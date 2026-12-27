Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352891;
	b=OxoLB2+SnNQZ2i0Ed5VyhQRL59JhJsIwTg0hq/pVTruO5917icbP5swbWIMm7vjna/tT
	 4l3k1LOM3/NtauDPGe0ZyOtD+l5uH2DgE7HFUW2yp0G5NfSNGtOvZHDGPibnQm00VnghT
	 BAXtRk9DQwrMluXC9KeMUuKiLfkM/qKU90PRRYQ+mE4fpdeguJsgOAbt1no2tjLytcpZ6
	 +PnXMEGEDefA96MRFKNTalvaqLAX3n5th75wsFyH1tC5c7x/CxaVXWypbYPvArlks0uij
	 lxIeHJh60MQ9L4F308pUq7Y0qz/JRT70qU6wMajZkHvGLPMdj9eXmv2qpSrJFVLoZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y7BKlJjzwCCK0TXNFNwgbfHySPSHn178xZ5fO4j4be8=;
	b=Hrdjez3ZSbTNZxnRHMXsZDZInkwgdy3tyRVP9kr9nw45wzNnW9P+4UR6B8OzghjFmKVH
	 k1J2H8/d0E5Ga8hoq6jO9DqeVyxG3hc6ewpR/UcAdhjzh5UGzXV+FtTKnK4ctuiz6LEOA
	 UiELjUYQ7qaLo526uMm7GZKwnHPtx46QoeWzeQnT6qDjbbtNqlthOsokVqiOre1jYe1sg
	 ObhpxXR+PeIHNNnn/lMoETf14Plh0+afOcBu9b3SVYAI4wD2nr/1wVTVQLoazQNYnypll
	 4iVbjC2pZyMTu51aEhQWkw4jITsDJtM60m8y/wgdIKxDMXCHmi4CUqseHF4vtVOGksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MRdM/R1w";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED16E606A31F
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 06:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED16E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRdM/R1w
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so5891001eec.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 22:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352890; x=1798957690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y7BKlJjzwCCK0TXNFNwgbfHySPSHn178xZ5fO4j4be8=;
        b=MRdM/R1w+K/WbKl+Zmf0mGQdRrKNwtNViDPcwJO5N/Dsn15JAWnNQ0VbKUOhsiAz0W
         8FLj3yy9hw3YfQzwuhE/j6i0m0kiXr8TU8+E+izfQ7KOTXoz7bFDjBpjORBdclyMFdII
         vKbbRvNurgSz6WPHTWsaiahxVTS1fGiBFTfnsA0L2C1RURUjbIjmc3FpKJQpdiff1B41
         j2EM9YGbAsLJowef4RdlzQLcEB2UM9EiQZ8X0MrgZsuqiYM6VNwpRUbv8e59fWQFA2N1
         e7RbKp1x7r0H4lwRffvHyltoLHnoHA+HfAnYPLfviWOFjT0zOwel+lMdzeT1MluKMn6C
         4hOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352890; x=1798957690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7BKlJjzwCCK0TXNFNwgbfHySPSHn178xZ5fO4j4be8=;
        b=PnCIPzFP7NuVGAOsSVB/qEvviadXU8OQXH6lTbQdF12UOCyuhzfN577C0TCyRqxba9
         iKYifBalgK8ngr9ie5uPdoKuKzaGQAe/K0HXdHeBtC/Xsi7W0/7dcaNoIF8kUuBED56x
         ewqYFJgkMJ070Af1//HcHeNFyaJlrrnyKYO1AbkvbxUeoSXjcpceQ5cbSerQ5yAo7M6y
         G0PbC8MHmkJjZW+eYu7TwgpUydjoqpjdnzYCoUcNLbNk35ycmHRD2mEAm+YX3ryNUZau
         3AjcKjlOqpTl7pevyjNWJLNSJb3egKTd82g1hhjM0Dvn9YkJ1KN9AoiUIbNMssCS4nfG
         oKNg==
X-Gm-Message-State: AB4q+uGq7glEN/ri2e1JMmApCaZvxxxhXsZR+5B/w7lCceCEc9wQ2dzy
	Bz0rOF/Vt2ynMq9uU1m2PxkaBucYOI4PCyGkSysWjnHRmQSodnoXjA7VROr7lxrvvURguHje
X-Gm-Gg: AZFdTZf9c0+Nw0FeK7zQHyYl2JnKimeAmgZOME0g9YHuNHpfOAT4VtGa9iOyyXJ2XEz
	kaF4nkDN/1uAwdF9r3FXP3UiGJcL0tojyrv0rcd9FUVb4ICG0K6KxakcvY2BJDu3j7Y2JXfnBvH
	zK9gPSWnzfLhsHMFAVVcXXNMPMZp3yOC8VH8ltDXzit79WbFdZyoeTP01CEP+bjZICU+0oFtZH4
	Od15zZCSYyocR0T19LROS6zqT7V4gWamXz5T82amHRGxbbRywcRNRsitNVEsfbW6sgQ38RK46k6
	AL1rXy75HWQqqq8XdebToSF2drQ+lCvOsf0A5c5cVrazG2s6yb+683RXYbhDwT7x9WAhOv7nufJ
	rbmVW0eVGwk1YBhwDlmtzc6ffi7q4+fjCfyLNf6A+dHKKns/8haHUSjdCibz6E3OcsJE1hc47v2
	CQ8w5W9xwJy+/LPNWJ/WleYJKzuevsnvywETrj8uxdcDLdkw10q77ykPSoHoFAhoOv6vrpVLi1o
	D1T76fNLsjPYHmk+UwuUoVC6ezFxZRDxyRXUu9iEgmPiyIaP8rg6I5EjJQ7HpD4t6ntd5YIrxg0
	S20SXwsSPs1sc9aMkkiCeC0e4gbJ2D/Lk0/itQtCoAtrcD0ZoBe/VhxPfFe113dKk25WzLu3Y0D
	Ydr3R+/VXZTc=
X-Received: by 2002:a05:7300:bb04:b0:376:6530:248f with SMTP id 5a478bee46e88-38b278d5298mr23823573eec.24.1798352889795;
        Sat, 26 Dec 2026 22:28:09 -0800 (PST)
Received: from navy ([38.114.93.92])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm76556822c88.10.2026.12.26.22.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:28:09 -0800 (PST)
From: fl <navyi0206@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@xs4all.nl,
	linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: [PATCH v2] media: vivid: round the height down in the selection/crop path
Date: Sun, 27 Dec 2026 14:28:04 +0800
Message-ID: <20261227062804.1903-1-navyi0206@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.3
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

The capture buffer size is derived from fmt_cap_rect.height by a truncating
division by the vertical subsampling factor:

	sizes[p] = (tpg_g_line_width(&dev->tpg, p) * h) /
		   dev->fmt_cap->vdownsampling[p] +
		   dev->fmt_cap->data_offset[p];

while tpg_fill_plane_buffer() emits DIV_ROUND_UP() chroma lines.
Commit a2ec28dd2a8 ("media: vivid: round the height down to the vertical
subsampling factor") fixed this for the TRY_FMT/S_FMT path, but the
selection/crop path can still make the height odd.

vivid_vid_cap_s_selection() computes min_rect.height from
s->r.height / MAX_ZOOM (4) and raises fmt_cap_rect.height to it.  A crop
height of 68 therefore results in fmt_cap_rect.height = 17.  For NV12 the
buffer is allocated for 16 chroma lines (8160 bytes in total) while the TPG
writes 9 chroma lines of 320 bytes (8320 bytes in total).

Reproducer on vivid-000 (single planar, NV12):

	ioctl(fd, VIDIOC_S_INPUT, 3 /* HDMI */);
	ioctl(fd, VIDIOC_S_FMT, 320x16 NV12);
	ioctl(fd, VIDIOC_S_CROP, { 0, 0, 320, 68 });
	poll(fd, ...);

triggers:

	BUG: KASAN: vmalloc-out-of-bounds in tpg_fill_plane_pattern+0x5c4/0x13f0
	Write of size 320 at addr ffffc9000206ff40 by task vivid-000-vid-c/5189
	The buggy address belongs to a 2-page vmalloc region starting at 0xffffc9000206e000

The same path is reachable via VIDIOC_S_SELECTION with
V4L2_SEL_TGT_CROP.

Round fmt_cap_rect.height and compose_cap.height down to the vertical
subsampling factor at the end of vivid_vid_cap_s_selection(), before
updating the TPG, matching what vivid_try_fmt_vid_cap() does.

The media-ci review of a2ec28dd2a8 already flagged this as a pre-existing
issue ("dev->fmt_cap_rect.height can still be mutated to an odd value via
VIDIOC_S_SELECTION"); a2ec28dd2a8 is the fix for CVE-2026-139027, so this is
a bypass of that fix.

Tested on v7.4-rc6: the reproducer above triggers the KASAN splat in 3/3
cold-boot runs on the unpatched kernel.  With this patch the C reproducer
runs twice, G_FMT reports 320x16 instead of 320x17 after the S_CROP call,
and no KASAN report is produced.

Fixes: ddcaee9dd4c0 ("[media] vivid: add support for single buffer planar formats")
Cc: stable@kernel.org
Signed-off-by: fl <navyi0206@gmail.com>
---
Changes in v2:
- Resend via git send-email: v1 was line-wrapped and had tabs converted by
  the webmail client, so it could not be applied.

 .../media/test-drivers/vivid/vivid-vid-cap.c    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b07..fc94f113441 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -931,6 +931,8 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct vivid_dev *dev = video_drvdata(file);
 	struct v4l2_rect *crop = &dev->crop_cap;
 	struct v4l2_rect *compose = &dev->compose_cap;
+	unsigned int vdiv = 1;
+	unsigned int p;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
 	int ret;
 
@@ -1054,6 +1056,21 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		return -EINVAL;
 	}
 
+	/*
+	 * The chroma planes of vertically subsampled formats hold
+	 * height / vdownsampling lines.  The buffer size calculation
+	 * truncates the height while the test pattern generator emits
+	 * DIV_ROUND_UP() chroma lines, so an odd height writes one line
+	 * past the end of the buffer.  Round the height down to the
+	 * subsampling factor, like vivid_try_fmt_vid_cap() does.
+	 */
+	for (p = 0; p < dev->fmt_cap->planes; p++)
+		vdiv = max(vdiv, dev->fmt_cap->vdownsampling[p]);
+	dev->fmt_cap_rect.height = rounddown(dev->fmt_cap_rect.height, vdiv);
+	dev->compose_cap.height = rounddown(dev->compose_cap.height, vdiv);
+	v4l2_rect_map_inside(&dev->compose_cap, &dev->fmt_cap_rect);
+	tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+
 	tpg_s_crop_compose(&dev->tpg, crop, compose);
 	return 0;
 }
-- 
2.34.1

