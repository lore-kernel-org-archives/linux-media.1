Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825664;
	b=WLs01oNVHd4BETxhXf22DD2NuqOzJO+COATjhMlSPkL8oz6Z22nkYwbkNSDmpbXLWDtD
	 09NpiYzBj0+u2GJ5stmC5RKz4T4X+aRprA2diptyKkna1wnno6TArAw4egYWzEEIeRjDt
	 1CfiGoYANVeFf4Lk9IgaY4tceJxWo1pVjj7IF5XYVcZ/kYQsHkJlTjI/SsJdVpSeZ5muQ
	 KejgHv8NGU2gjwOSo+x97Euk7u6G27rQajDfY0lT1MQn6GdaiTxr5eBFLE0xu+P7VCCeb
	 j6FVjcc9ywPXw8JrwPURWtqr4t0kgcgjqWi3sOYFRmf9x58n/AynR4TKN6a90gwSxmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
	b=yT8JwxAe7atFLtd5A6+v0aipMZF1xwi9ry+fMAChKfHvGbb5Jabb/eoDWr/SIO5jNiry
	 HyrUTJwC7QHHCemn3C2xKHuK8tyk3GWbjkUqnkiCSXIvX4vc/uVTsF2NwIbrmjU/k3X7t
	 r2lXfrPJOsYQi1M4mq65GCRp/flEmEi+FCM9E7o0aLF7TI8MWilQJE8mc0lDP+k0s5QUP
	 OwHLs/lfJZZmPPZYTs1JqIdshawnDzC8aegLMKVkfXSGm4xvj9iXtZayhixP1BO4NRR05
	 2tBp1tQgeQvmLieNH3DraYzN/5nAPvuAZcl8WM4Ep2IKor8QzoNQu5Mfy1FjK0etNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJyr41pZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EE6606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EE6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJyr41pZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so61347285e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825662; x=1799430462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=CJyr41pZpr2DmP3SKegGHu3TKXpYmKhVdxNlgevXipzIKr0gaueinX4/VInZKBW3EO
         MHvU5walP0MTAea5VKy0cHr1c/Rqs8PfsGDv7afIl6HI29BFAVkUUEyA2Jo72P/YuTA/
         gOpzOJEnRUVqf2hab/N/pkvdeDwJCT/5eojndwjoDosHj25QV/WTVHHXCgyT9C10+hy4
         QVsU1ROWCss77WRWgxjU5Es7EjOq6IdhAdV+fpBXlf9bSe4IiepBbpoRNfIXeoyh2yEZ
         WkYrTG/5RDu1noPmiZcwzKxJm1wmJzyUkt+NzohAAqXJTwpx6dK5d78YepDsMnScQis6
         4yjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825662; x=1799430462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=qvh3YodZ2N84fj0JplyyDQ9uRpNTC0wmLU+SUdJr7we8qcpTC7fShwy24xz1qLoh9g
         d8nWqxBC3f+nLO8lZ6j1YNCBqTL7PHNs4KWiXktag+3o34XTz8bRtk2y/NJ0n6kzTDJy
         Xi2zmY6mKYWUPlOzulxKM+UqYTRnpfpwGOlZRvFvtoGN+Huye4ADvrh5klqSOOud0SPR
         raceLaoqUqL+/NsblC+Rh96eBgKyQ3SxERHK6TZ7HZPettTrT0SMQ6IS1+MSOL+bh3kw
         O4WG+71J9xCF4WWbEgtKd1tjeyxtJ2rSoINkeXfG5x5P5bUYO+WpW/XiPgPawFRsdHNz
         YHDQ==
X-Gm-Message-State: AB4q+uFkT1gjHMGrcz7P/b78aM9Nwyw2Ymq7SAPcS1KULpiW5rAU7sPe
	tQ34t7RfjiY9iqLQaUxGOysH/FSApVQT0kucQoY8kKIBzEL7sZJK88eiUCKi3G2AjSc=
X-Gm-Gg: AZFdTZdU3RxoanzrkRBGbfkWJWkmVk7OxYmTOEEOIuVKD+mUaNNepcTMC5UpLMsZHYB
	xlRvqPW3AFtqv1fWkbsKzDTdsD+9T+rpPJlMCGFEz5D9/JJVOeUw+7l+AFgfQJlBCi3B1n3VAFa
	j2C8dCA5N9i/6nNsNV+takZYvQuHMM75epB9a8PqC/2ZBGoABJFBMeiJdympOGjbJ9NDuipD8gb
	60WZYPTb1pdsCf2bxswrgmuUYLmGy1q5vYRGte5gj6CgrXUvRejBL0NgpaYr/xHOmyblk26/Y/l
	IK0ox/5bf0pNGV7X6zW3JuYe9eT6PYClOCBE/qXrPrdYT+0PGiYtqPLnvixUxID/YbgZBHACqmM
	1sRi1GXu7BhogepW5JyAKxXP8Fq66K4R2CeBXMoI2Z3dCvufAq0ZdCnkdZySUyVzcQr8o9Wi59H
	nWpY6pan+JdSvbVL3DYGbMaQrLghRdGUZocr64YM8Rl0zbUg20mhPSu4CezXlLFpotypIbNVCP5
	RsIwQPyxkhtlbcq2EoTF6MqsqsMWP/31IZBFQd3aHz/kXR5CgYbxRspHqA7MK23ohvF4+XJarnF
	pkxlA1TOiEnl+HsJAMHgzGpsNZb7oIjCokj72o9eVWQnbgTUaA7lrzPxQ+ErUfNdGBAqagbCg61
	afDWl6kWaWXVgNzrDDWA=
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr397382025e9.1.1798825662071;
        Fri, 01 Jan 2027 09:47:42 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:41 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 06/10] media: meson: vdec: vp9: do not loop over the buffers in use
Date: Fri,  1 Jan 2027 18:46:55 +0100
Message-ID: <20270101174659.883-7-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Userspace may queue a buffer that is still a reference. When two or more
of them are queued and no other, codec_vp9_get_new_frame() swaps them
forever, in the IRQ thread. This was found by reading the code.

Look for an unused buffer once instead.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 25 +++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 5dfd44e9e..33f2a65af 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1201,31 +1201,28 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	union rpm_param *param = &vp9->rpm_param;
-	struct vb2_v4l2_buffer *vbuf;
+	struct vb2_v4l2_buffer *vbuf = NULL;
+	struct v4l2_m2m_buffer *buf, *n;
 	struct vp9_frame *new_frame;
 
 	new_frame = kzalloc_obj(*new_frame);
 	if (!new_frame)
 		return NULL;
 
-	vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
+	/* Userspace also queues buffers that are still used as references */
+	v4l2_m2m_for_each_dst_buf_safe(sess->m2m_ctx, buf, n) {
+		if (!codec_vp9_get_frame_by_idx(vp9, buf->vb.vb2_buf.index)) {
+			vbuf = &buf->vb;
+			break;
+		}
+	}
+
 	if (!vbuf) {
 		dev_err(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
-
-	while (codec_vp9_get_frame_by_idx(vp9, vbuf->vb2_buf.index)) {
-		struct vb2_v4l2_buffer *old_vbuf = vbuf;
-
-		vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
-		v4l2_m2m_buf_queue(sess->m2m_ctx, old_vbuf);
-		if (!vbuf) {
-			dev_err(sess->core->dev, "No dst buffer available\n");
-			kfree(new_frame);
-			return NULL;
-		}
-	}
+	v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 
 	new_frame->vbuf = vbuf;
 	new_frame->index = vbuf->vb2_buf.index;
-- 
2.43.0

