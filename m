Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734339;
	b=B6LVEkR+qYNnKt/OX7O4hc8wY2V3d/RYdSMnNg/HanppNzJlxUtqPEUTKAttCYbHhICA
	 I10apHsKwJD1bjKF0Hmz8GClYB4Wksm0gCVDRxQPywulZ4PAbgWEJeABjiN+lJxCE15i4
	 J1JwlaDEA6gRew9Zs2hsbt3U4opm3MraD87ojxuBGcyUHvrvm98QvWzOn0rGW99SYyZ7s
	 g0eBOYBpbREwwoAVdqqSYbVE5XXbLx4QjxakP3o0KAQWNaAOhPcvMCEB1sr7k7PgPDjOs
	 rljvPhRjXD7TO0SdzcHirutAPW0Jm0sWo4u2TSCfiFRrZa354CQACLC7uQSKsz1UhFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
	b=vJOtO2MSp0FsaEVMkaFrhM4SOk2Z9GLBDF5lvE7AY3r2yeyq2enpyqkZIGvk6FXJ6/Tn
	 anb+kVjtr+e7d7MpaFGT7Um/JUEWPB1PyebJBJucjdvZWGzBSh4zPDGBJzhEbDIQnTyqV
	 07VwPXF/yCRVzoQJzoQG+/pD8ixcECY+3tppZOA18amuZDcbTyovn9SLhXUusVCzqH8Zl
	 b/npUixhGw8z8QVlzRlAEmVNkkvzN88y++GtDkNWX/TJt0PhdSbhLkwsrkeNMi3XaUmM3
	 9uFxAbiE+ghRIEnEwk5sGB228dzw+hodt7CsqSRL+jyGsrmYyllOgi3jzihKkTTLdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB5JBnEX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03EC606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB5JBnEX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so74993995e9.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734337; x=1799339137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=hB5JBnEXc/WOGeOgrWDjTT3oMBMQ+8MFgVshLSpRKz1wDoGN/cUMdY3EA7U3iQjOEF
         Lcq8qkAZ8qVC4G41CE1rO6COL6rgOL9fGAUcrzeTx4ZduKB57ztxJazSmQnehIWApYW/
         2Z4BVOpoa3GskvKcCnO9Id79y7lOS0dFhp4Kb4nu1mV8XAaG53wMQndzsbHKJMgbfu/r
         ZIrgtu1NYiDfYazzxytDtkx/3JRDiAyAHt9radLLt1Xtz70A0HkYneUIIUY8nLjvqjrR
         n9gIWDZWO1w5zwICtCy07C9nCAmx0vTmQaaWbMsyXJXK8o+ztNqslE9TjtRaPNM5DRxd
         lt7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734337; x=1799339137;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=Qfby3qfaCXISC00fj/tn7MpQtwDq2z0BvFJQ+R4AxxU79lRczXkOOjjn7nAv3Hc9HA
         bS+PUzw8SAtjeVf7IvOrwp00lb53j8b6e2MacSaxKIxmePLEB8Lj1JmzxlEnXsrahcw9
         mvv5JfoOGHjF5VRuiqNYe1E522pxq5vJBxTviJgrfPj+zTg+gw/J6mz+PnzN+q+6K371
         eF5Q+Ybml6hh28O9ntKBGDkJmwGXOXEhsqzk8MIVqTvOPWO8ItDaKkRt9bHqCjBDKkdg
         xgrCtki8z6Fg5NPqNI7Qfn0xyfgKEO4EZLMV0NW2OoWH3PBw4xPqPm4cmmmhaCzQENT1
         B+tw==
X-Gm-Message-State: AB4q+uFq1RJ4/GA1HMD4Sg3ly0HGNzNTusnLaNx2kn6GmJ0hUzamavG+
	e+26+OXG++VxsZItUBF4Z30jA6UWuxwaCz5iLQDnEcvsQKTjuynYO1ozeE/Bh5GR
X-Gm-Gg: AZFdTZd3Ao2svB3yMm/fkmFHNE1GXstAOMcWyVwW4g8rr0GpMnhwG0NVYEDCIOrVC9B
	GCv102jaZ2AHpSpNbsm5VmOj8r1Jh9UOcdFLEWQR05s1DwIOFMX67PUMgUQ/gZlYRcvES2BylBk
	qXKKRlywSw+Atc0UWRpOl3P0KnzhPBm4v0r3G5OdNwPg5kvQ0KnNiBhXW8DWt/WHaqM6tCN/vBQ
	SwOr6ppmPhyLWbaZcQS0nTvWzuZ008uDcP9bRf6ngEsLjX+/UvC3v+DWi/C24tzhM8K85Vx4464
	+WNRWPkL/VESWf/CruSWrvyBmYC3mggaa+OjXBZ/Uyjqto1BxiFGClXU+slv+Gm6XAt5uBQ3lep
	1kHBtHMDBgsx2fpEEVVYVpoV2tXDsQlldtz+ujDMyN+ziWDPHsD2YTgHqrtNmKpEtpYA9Z2k+kD
	foKnHRbWs1jrJjP8YBclAQGChmgXZkWJA57pzybEP9ot83o0/d7T1FsxLNsClm5CVzYKJhp2DXk
	BwtzxXyi2LLp2xCKxR3vUzJ6ciSoet7quY+6rbPZU0wTBlB/1cUP7BmMkAua3yZ9i5nh2XhCz/s
	BXFKdlSceaRtu4WyWhieyNqv6CT6WKRBRB22yaZcykEeBrN5I6BkHgDN5Bi9fUB69+6rE9vAd2M
	rDd9ujF9UqhXSG5HZdzs=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr439517565e9.11.1798734336931;
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm655819285e9.4.2026.12.31.08.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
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
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH] media: meson: vdec: vp9: fix NULL dereference of prev_frame
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-ID: <20261231162520.4873-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

codec_vp9_set_mpred_mv() reads vp9->prev_frame without checking that there
is one. It is NULL when the stream starts on an inter frame, as after two
seeks in a row, or when the last frame found no CAPTURE buffer. The IRQ
thread then oopses:

  codec_vp9_sync_ref: couldn't find VP9 ref -1
  Unable to handle kernel read from unreadable memory at virtual address 000000000000002c

0x2c is the offset of vp9_frame.width.

Only use the previous motion vectors if there is a previous frame. Give the
read registers the address of the current buffer otherwise, and still
program the write registers.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    Doruk Tan Ozturk reported this bug from static analysis in June, then
    dropped the patch because it skipped the write registers. It had not been
    tested, for lack of hardware:
    https://lkml.iu.edu/2606.3/06331.html
    
    Tested on 6.12.122 with local meson-vdec patches (seek fixes and the HEVC
    codec), where codec_vp9_set_mpred_mv() was the same as in mainline. The oops
    happened once in a stress run. With this patch, 3 min of seeks 50 to 300 ms
    apart in a 1080p VP9 file reached the condition 7 times: no oops, and playback
    went on each time.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    I have the hardware and can test other meson-vdec patches.

 drivers/staging/media/meson/vdec/codec_vp9.c | 28 +++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 8e80ecf84..a1d3508a9 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -983,13 +983,21 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 				   struct codec_vp9 *vp9)
 {
 	int mpred_mv_rd_end_addr;
-	int use_prev_frame_mvs = vp9->prev_frame->width ==
-					vp9->cur_frame->width &&
-				 vp9->prev_frame->height ==
-					vp9->cur_frame->height &&
-				 !vp9->prev_frame->intra_only &&
-				 vp9->prev_frame->show &&
-				 vp9->prev_frame->type != KEY_FRAME;
+	struct vp9_frame *prev = vp9->prev_frame;
+	int use_prev_frame_mvs = prev &&
+				 prev->width == vp9->cur_frame->width &&
+				 prev->height == vp9->cur_frame->height &&
+				 !prev->intra_only &&
+				 prev->show &&
+				 prev->type != KEY_FRAME;
+
+	/*
+	 * No previous frame if the stream starts on an inter frame, or if the
+	 * last one had no buffer. Its vectors are unused then, but the hardware
+	 * still wants a valid address.
+	 */
+	if (!prev)
+		prev = vp9->cur_frame;
 
 	amvdec_write_dos(core, HEVC_MPRED_CTRL3, 0x24122412);
 	amvdec_write_dos(core, HEVC_MPRED_ABV_START_ADDR,
@@ -1005,12 +1013,12 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 			 codec_vp9_get_frame_mv_paddr(vp9, vp9->cur_frame));
 
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_START_ADDR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 	amvdec_write_dos(core, HEVC_MPRED_MV_RPTR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 
 	mpred_mv_rd_end_addr =
-			codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame) +
+			codec_vp9_get_frame_mv_paddr(vp9, prev) +
 			(vp9->lcu_total * MV_MEM_UNIT);
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_END_ADDR, mpred_mv_rd_end_addr);
 }

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

