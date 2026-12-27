Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351288;
	b=5ajI4Oc8FORYPhID+ASCx3oVuqC9FDKZxuoQLLF4rHFqDolxu2GgZlb5dfB8hpvnHXxr
	 MXEDy1bqnt+EP5L5+OHjZpVqJRObddNQEXU/AhfPXPoDk8fZyxFkE0in7gnoG98TPiqHt
	 zPBLvUXeE73fXnqLDA7xDsQFQSBhYbALAmaXDGP7St1ikZzMMTkund9/P6wAFERoSKWgw
	 tEbUpaMxSXbLok/ViqHb0dlTzUx+hutlUiFk29RfG2yDin/Y6VgQ9hUx4HevlOIdXc2pw
	 cbh+wn+KlBqcPzhlCOuEJUlIZl8YCySQH8YgFCy8GaDemPCScZZtPNdhdOS6YrL+Nyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
	b=Wn0Z9LbcXYl7sYBZ5S1zibFsPcvtJAZlXZ/g23xdMKpdSCKDLAX7cmfZeLBH2pUXO8xy
	 KgwZDATzZWqi2IiqHzibM/RCFMRM4HtBgSzCscxlQdWJEIqkoYqrQfrb3wcCCaMqG25YW
	 gs30rwKqHqOYgoNFxe0+jjhEmViPS6KmmcId52/y9qUR2rSUqkV5RS3mMDiVboVLFk235
	 4SY+3upzv2HK2hdMWzmaC1Omo1S5KVEoe51bQmIXm2kDpX2giK4+PWQL3qdhGn8Gu4dAM
	 HfOkjpSR22MDnPX0WE4XO5lh3DKAypqEz9RDgnCisC1baT5S+c06D/QOK1GL5iAB4gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzBls0k1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E8E606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 06:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzBls0k1
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681df432936so1845019d50.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 22:01:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798351287; cv=none;
        d=google.com; s=arc-20260327;
        b=tBNptMtqiLF4NQ2nNZi13L+4iZwf0atHw/+HDTNEf5O9ruxM077ZbXr7V0lOLgsGBs
         w8tdHBUYkVXF19/ANSTymlfeJLRHaw3VPHiJ8dfoTQb6yqQZUx4za5+R3af2PiuRKeYS
         guhF8wTHcSWUn4XxKK0AwgnnHzZoGMtt0fdlDpxw6brQductdVtRgNMwHLOgqbkMlTXy
         HjRi5HVJLX73QSEneM0Ek3aNgZ3Ttng1RgX8E+/mISNZ/bAjLGnn8YdtA/24jQI4HdnX
         gAe3Bf/jVft2psXZXW2jJ0ovHGzap16CtvHqwXix7Qiw1fv85vKhB0py4vvmAtYVj1wE
         Pjbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
        fh=aJ7sqX2rWsnOJ1RDG7ury1J9+VJaJpd/vJtnJd8oFGA=;
        b=nDb8uxJmc7jkFT38+/ms7S28Jn8ja0R3kDzVIRIBvvNx6oRvEXVvyBZzjmaW9Jc+MG
         D/j8D0dxAm/lc3bHu7+xFPzXXAuUmw8sVTGfUvmwUPrQNrptFdoOoKiIVyN4JzFzokDC
         V/E6f2lJ0e1/tmFDMkSOZR/j+yfuygryQs6ZxSfXfYBcjDE/eDdE+z0Smr31l2RLJfLl
         9rGTh2rWjQhAkS/5vk965kIfwajEYwwf6BuTrFIs99nq3JqgXnvfM1tnGMhwuJApSC6t
         unvBYaFXhY0pyaGGviv5PXfP71HaI2RXAHGsxoceeZGePz9U4qtlNXdA/GJrtgXU2q9q
         qjBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351287; x=1798956087; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
        b=gzBls0k1c++lUZF+No4ScsNkAAOZaPS3jhfYS2e9GHI1aJFo9sPA5WbiAFb8fz6KWM
         94ZS6Zbksmtf/AxG44WwJJfXTk9fYi3Ik43qi/RdqVG35E46AOELI94rHesu+0Dr2h9u
         XDBuf6XED3ZEYYaDD5pcok8uXy0OxuIlzqpe2C1bb3XG6tZ+cQApzTOmiz/OrdKIlZ+K
         TmH/ZcEQ89Whw5NTuLqkXwJt2hH86JiWRobKsd5qk8KdTQP+3s0L3wznpi2nqPDIuNo/
         LfqQhnslLCUjN5lKvfEyJhVQHVgnCaQlKqxZ7K+aG546E1TkP5O1GIcU3JCPmFLuK7BD
         0viw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351287; x=1798956087;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
        b=W7n10e02qBAND5Ho9UG38RK9WTtgHjecS6obJT9Numrz+vZncBq1xOLTvjJ+ky1int
         Vwi1X0vz3au8UmCtzdnHvxPs+sNIyv6dRqftHKr1GttQr34i3nB1G6ZqKwBmh4U4itCX
         EwVK0jYQkdKZWErk/ujN/aEsOPbOZ+PbPJpVxO3HHrPBS15xh2eIAleeCzI2IpbtxTod
         k842eVeWhXQJhdZ91LLTT+13UVI+m+AYLChmSSx9dZQmDCwAo4EYTbu0RfJKmjOb+5aS
         F5m3HsKeofxWq63cJDKT4HlrL+4ZJIOhhFQIAt6QouxU6wb+/HcBDtvctGVQRQQlpwa8
         23Vw==
X-Gm-Message-State: AB4q+uGJzYaat3IyU1r3HiOkEHT6e9H8djgoUWKVK24z+28MlDG6dz7f
	zMnfvaJyhIxflyBY/VHjm/LipOQWAyMf3SFFPvTLnL6/JYX7fwadAuH6XpPHD8MU9VWkFRhVAuB
	M+HGxcdMD5w0PkC0n7x57XguvgbY8fYPeZYFdjrfDQutKu9cx/NrA
X-Gm-Gg: AZFdTZcpN5szuvPItqH4zG4dIBrv3MreU1W4odlB2N4PsQi/459BWwIOhnRjz6wLd/v
	EWaDCj79zyGQT3hwzjda3TtevmUF/AwzbjrrxeQ0RfF4fm2lElUEH4Q1DMTuuAC9hbuVNoT0xXn
	td0BeO2Pyu7u8XqNSzivW9OizdHAze5J1hGzPNCrIYCFkYXe4p/R5q7etn1gAnDzMdwy6ERj8gC
	XvUs/SrDV6wL0928sVXqgx/+R8EL9TAzYuimLTgaK1bumqdi8Lcj8Af8/OkBzaXBTSYz7Ab9IM3
	7FInXW/k3VBxa5ar6RZ27uFnlX3FRCGtPfmQ7BvSU7NGNc21NAF6XioGrLR7VQq4IuAWL+ooEsX
	UmgRo6DUuSVM+wJIaSlhdrYcWfQSxZvRCGaoRpg3Y5K8N61wwtn1CsOl8WFMAmIPAc6V3ElP0XP
	yqEStrBoUxOCXEeWcx
X-Received: by 2002:a05:690e:138e:b0:681:ee41:e7a3 with SMTP id
 956f58d0204a3-6820ebb4527mr5029788d50.92.1798351286991; Sat, 26 Dec 2026
 22:01:26 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: 1 1 <navyi0206@gmail.com>
Date: Sun, 27 Dec 2026 14:01:15 +0800
X-Gm-Features: Aa3M54rW59GjwJsr24ZN2IztX6WRyuUgmw6OFXFa_M2I1le2Nol6FgmqYd4SzyQ
Message-ID: <CABk0K2k+0snjH-f0JAB87dWZkmWSZj26OpMuaiWgqKYMDFh+tQ@mail.gmail.com>
Subject: [PATCH] media: vivid: round the height down in the selection/crop path
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, hverkuil@xs4all.nl, linux-kernel@vger.kernel.org, 
	stable@kernel.org
Content-Type: text/plain; charset="UTF-8"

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
The buggy address belongs to a 2-page vmalloc region starting at
0xffffc9000206e000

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

Fixes: ddcaee9dd4c0 ("[media] vivid: add support for single buffer
planar formats")
Cc: stable@kernel.org
Signed-off-by: fulei <navyi0206@gmail.com>
---
 .../media/test-drivers/vivid/vivid-vid-cap.c    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b07..fc94f113441 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -931,6 +931,8 @@ int vivid_vid_cap_s_selection(struct file *file,
void *priv, struct v4l2_selecti
  struct vivid_dev *dev = video_drvdata(file);
  struct v4l2_rect *crop = &dev->crop_cap;
  struct v4l2_rect *compose = &dev->compose_cap;
+ unsigned int vdiv = 1;
+ unsigned int p;
  unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
  int ret;

@@ -1054,6 +1056,21 @@ int vivid_vid_cap_s_selection(struct file
*file, void *priv, struct v4l2_selecti
  return -EINVAL;
  }

+ /*
+ * The chroma planes of vertically subsampled formats hold
+ * height / vdownsampling lines.  The buffer size calculation
+ * truncates the height while the test pattern generator emits
+ * DIV_ROUND_UP() chroma lines, so an odd height writes one line
+ * past the end of the buffer.  Round the height down to the
+ * subsampling factor, like vivid_try_fmt_vid_cap() does.
+ */
+ for (p = 0; p < dev->fmt_cap->planes; p++)
+ vdiv = max(vdiv, dev->fmt_cap->vdownsampling[p]);
+ dev->fmt_cap_rect.height = rounddown(dev->fmt_cap_rect.height, vdiv);
+ dev->compose_cap.height = rounddown(dev->compose_cap.height, vdiv);
+ v4l2_rect_map_inside(&dev->compose_cap, &dev->fmt_cap_rect);
+ tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+
  tpg_s_crop_compose(&dev->tpg, crop, compose);
  return 0;
 }
--
2.34.1
