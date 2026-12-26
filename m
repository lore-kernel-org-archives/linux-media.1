Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301057;
	b=1Ps6S4sZ+HKpfumxDVz3c2v7O9QkCdV6BtfNrqssR308XzLdw3uWtkpr8go22UqxKmJb
	 Wu99c/vIGgOZhWCgf5EndgKxYf9H6P8+kKphdeZrecaW5L2RO6tu5ZMFz4T08M4os2yhI
	 /NSWBFM2oLzerPOg+Z2/0UQNQl9UVHMt2uLxsUSwIuu++gMd5ibGgVv44iFfNjl8jcfQC
	 ahhUSMoRrpAp1o86OD4zKyM+6MMVkNf52K+t3UbvW/ZPM1Az4bYZBaZQl4C9h/CfgcDav
	 Q9BfHYHb1sUKxyBJ6jLlE9LpQi6g5BK4rPUE8xnIFWwiOSsk5nLxMuqmjyiccuFpu0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301057;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Xg8dVou79OhqSKpyifQK1tSuH5Ts371T0dTZybvsKdI=;
	b=xGyHNPAskGkY+iOIvnnKubCGbmb7cEKNY5p08urkhxGIK8qZ/ElpJRBbQKfvmMEUo2SZ
	 CnHMLcEqW/1r/ElYKQ3YIfaw2KWcS7oSNEhK38W29VgglSLvstFWx6a/Js8jHz71lQibj
	 7l6qwRJklnyiODq47M0548qVGDC2BCI67XHS09eB9S8e96W3Y1yobrQ/Qxsme4rYjJu4D
	 J6oqEyQI/l66LUsUFPMFmCAw7+l4gfANe8cUtnQaCrplW4yA740euNZSxNNzDC/d2mPld
	 jwRP/alf+H/R4NNjPKcqWmOIy7gD8C7/JSO06sadxMnTELVxLNlaLgrugGOUrz03TPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 213E2606A31A;
	Sat, 26 Dec 2026 16:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Xg8dVou79O
	hqSKpyifQK1tSuH5Ts371T0dTZybvsKdI=; b=ec3zSdQy9M/ZM9qchR8mOrMxtH
	Lq7bSxUiLxyex+YmmWc/lQI7rB2GH3ssPLXZ+qNuqL+FLxoPFqpwk+mU44aewg4p
	Lw9DhcLhsy+p+ev5XrvlREJKQDpZ5E0gvQXn5AwSAjIK6y3Gz7t0n5MfYdUst+eb
	hO1Yu2ytbErrbavk0=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:8311:2379:c859:1c33:82b7:984c])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkC2VuNm5S9rVLxHAA--.4560S2;
	Sun, 27 Dec 2026 00:03:51 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: hverkuil@kernel.org,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+22410cdef2f649f80393@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] media: vivid: update bytesperline on capture crop selection
Date: Sun, 27 Dec 2026 00:03:47 +0800
Message-Id: <20261226160347.21266-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkC2VuNm5S9rVLxHAA--.4560S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWry8JFykCw4fCF1rtr4rGrg_yoW5uw4fpa
	s7ta4aka4xJr4jvrsFya1UZF15Wr95tFWxGayfCa4rur98A3y7AFWYkF90yrWUCF1j934U
	Zw1DArsrC3W8uFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU90b7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Jr0_Gr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE824l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIda
	VFxhVjvjDU0xZFpf9x07jIwZ7UUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUTEWsv1WMcXgAAs1

In vivid_vid_cap_s_selection(), handling V4L2_SEL_TGT_CROP when the
capture queue is not busy can enlarge dev->fmt_cap_rect.width and
dev->compose_cap.width without calling tpg_s_bytesperline(). The
subsequent tpg_s_crop_compose() propagates the wider compose rectangle
to tpg, while vid_cap_queue_setup() and vid_cap_buf_prepare() still
compute plane sizes using the stale tpg->bytesperline[]. During
streaming, tpg_fill_plane_buffer() writes the wider rows with the stale
stride, triggering a vmalloc-out-of-bounds write in
tpg_fill_plane_pattern().

Raise each buffer plane's bytesperline via tpg_s_bytesperline() after
updating dev->fmt_cap_rect in V4L2_SEL_TGT_CROP when it is smaller than
the minimum required for the new width, while preserving larger custom
bytesperline values.

Fixes: ef834f7836ec ("[media] vivid: add the video capture and output parts")
Reported-by: syzbot+22410cdef2f649f80393@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=22410cdef2f649f80393
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/media/test-drivers/vivid/vivid-vid-cap.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b077..f4d1e8556c6d 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -932,6 +932,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct v4l2_rect *crop = &dev->crop_cap;
 	struct v4l2_rect *compose = &dev->compose_cap;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
+	unsigned int p;
 	int ret;
 
 	if (!dev->has_crop_cap && !dev->has_compose_cap)
@@ -978,7 +979,6 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			}
 			v4l2_rect_map_inside(compose, &fmt);
 			dev->fmt_cap_rect = fmt;
-			tpg_s_buf_height(&dev->tpg, fmt.height);
 		} else if (dev->has_compose_cap) {
 			struct v4l2_rect fmt = dev->fmt_cap_rect;
 
@@ -987,8 +987,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			if (!v4l2_rect_same_size(&dev->fmt_cap_rect, &fmt) &&
 			    vb2_is_busy(&dev->vb_vid_cap_q))
 				return -EBUSY;
 			dev->fmt_cap_rect = fmt;
-			tpg_s_buf_height(&dev->tpg, fmt.height);
 			v4l2_rect_set_size_to(compose, &s->r);
 			v4l2_rect_map_inside(compose, &dev->fmt_cap_rect);
 		} else {
@@ -997,9 +996,17 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			v4l2_rect_set_size_to(&dev->fmt_cap_rect, &s->r);
 			v4l2_rect_set_size_to(compose, &s->r);
 			v4l2_rect_map_inside(compose, &dev->fmt_cap_rect);
-			tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+		}
+		tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+		for (p = 0; p < tpg_g_buffers(&dev->tpg); p++) {
+			unsigned int min_bpl =
+				(dev->fmt_cap_rect.width *
+				 dev->fmt_cap->bit_depth[p]) >> 3;
+
+			if (tpg_g_bytesperline(&dev->tpg, p) < min_bpl)
+				tpg_s_bytesperline(&dev->tpg, p, min_bpl);
 		}
 		s->r.top *= factor;
 		s->r.height *= factor;
 		*crop = s->r;
 		break;
-- 
2.34.1

