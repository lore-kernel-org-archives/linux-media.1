Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519770;
	b=vDe/0dcZzaNA3W09tNsNbmLL7GrWdDBAGhXW4aiH9RXoRQpcW7+inpLVhBehCFl2bCEB
	 pRu2/6dynAvp5vWOQm36mdn7YmlE138/vHuwzQEjp+LenIMPbSbSku89/2CIxcAGrDL3k
	 e5Lt/kfvX9J80j5Jn5nL9omYPpmKIcGoIc1doDwyaVHgrxJCgUexil3NmNZnlUru8ukHX
	 j3lniOWtbcl0A7Ig2GNwtjdhzGAV+BPvQNKxeR7t8BbcdrXgM+HmnG1l0YSv6EUbPla3z
	 Lhou7plyQ/6/egRls2EqkGBLC4Yqte/fbLNPqor5w+DaV/wN0CRF6B2zUOAeF9m1W/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
	b=j4Og4d9s/62LQOmNGZ0ZF+Jd4MgFu/a6apfYTMWokBE7a1idH+XHwTqkZDYSUak8oThO
	 1ix8vBg3QkSOY/lTRUTbo1dsx9A0g3P7p3ZaxYW7m3xr0zPxAJnA0rbJ8G0+v4F2WiDgk
	 PvxoFV5JXjxB9ZBHu/afaf4XbgLHqNXyUVEaV1hbDOPTUFli8cE2JZCEZ2KF2P4JeuITu
	 U4fAVZ8y8kfTpxJl5mHvYDuc4BWQpPTuq+SXSZT4mXoNZMLFUufejO594eix7wCQlCHkN
	 5crNvVBlDrMgGjua8I7xj4lQAsGuvLhVL2g+QC/6jNpidARNvXiAE3IgsrztMeViSrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0evzmME;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131CC606A682
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 04:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131CC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0evzmME
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so2048860b3a.2
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519769; x=1799124569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
        b=s0evzmMEt27DYgeOMvyeSuHsrbumUboWGE5T78900/CmJJoUWaHP0alrej1KexVDw5
         VQRCoDsBFaKLL63vFIP2ZbYyrkm4iThyi7IIf7FkefB/5eyxP1mBIe0BAQ6k642IS21R
         HK7RzdUHX9vLx9IJUfLQt6t97mSWXIB2E7mseKJXX6MRcmt80mAGuqoD7+zfX5bw+y3D
         yQ89P800CgP0nOLGcNL6YmnlrJK3MR0d2i6Yi+cj2GEAG1dTLxEGlAMYaHlWYfS9/jOg
         jkunMhWPwLZ1M2jQyQS4KUMIqukS7IRqUbeR+vnRwb0t2lmbTEUtTo8E1bTlWZH99qoi
         I8pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519769; x=1799124569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZu2C+p1cm6om3do2jMadQ87fXytvCxARtxPCjhS3fY=;
        b=lcGJU8Vkeiv7d0lvtLjvSSCYpZvjRrpy1qETDwvv9imn+1/K/CTdcK5Zh1xTwvMAHP
         wUvHQYsW0SzH08gSLZogRJzPm90nHyUg2jAkphkzag43vYIJ4gRjjqnWRKfKT6YB1EK6
         wt/HCcwz7tOKEqUkUycJNlD4o7l6Aj1HIUI0hFAwSkrqP8eK+yJxSPBAITwU/M9Zu5bs
         a3jhyH46h3svK45+gB0eX+9GQ+ogoVnOIIe39BOnFxI8obIt5E56ue6Wpc+g7UfaY/ww
         dxA6MNSrh8Pb6QRuJfZ0J+RvND9ZU9jvAcV33IZui6u/ZXbOgqREomLSUP238Ej170cW
         0TtQ==
X-Gm-Message-State: AB4q+uGKPP04l/N4TdVsxJgEJaOZEtPiOuHDksI4MsY90iagyoA2fWbb
	NyM3bTDxJ4gJvbOlTzX1fITupizjKrUJOauLyq0xwhPwAykALA9OpmwM
X-Gm-Gg: AZFdTZeyROgEQjDs2efmy9mhTb6VceISMky7OgRMW+z3To4NGiS3FJR5X0aYzUfNfpI
	qQZ3aGHMKd2ErJ3waKGe4MG3Ozl//jP/3eD3BBqcXJvtmCQsP2X8Lk4q6jyMPRJMbC3VVZRkn5h
	m70WSlCbsr8dewl3xvBV9JlrHPj2sON9StufYs/Zu5Dpq/C/KQHvhcwBkkNMpLXl2RIBMBYDBTu
	D9rNuB2G4cn/ZhLGITJeYNEG30QZGFlj//org/IM6iMdEFTU5sFAL7UOqJG//MK/pJN3IvstmDq
	gC+mRjSF81iBYBCX/HhxIKhTi/OWZbDJpMdIuzjc9vQarVvaVRBef/gi9oZKYPHN/bv4HmC08yw
	OCKuhTzFfsp/v1u+tI/HsIS1Reh40UpOkZgwhWS7OQ2vC2SOXMTZ/OHiUKTiwWAuX9ALdYWAHPI
	CNvL7aQmwML3P7Exf8Irf6clmZjQYfcTuBHDNjM3+CZnRyjea9jf21IqYS9loWdO0muje8CmNow
	JG5jOSXZyeBT7a3njKekg+MQDHyRnynS8G6qmnZH+vQgFQHe009r2c9BT2rvxzj91S2go9wbxUB
	oGvKXddCkgrL/8t+qso5ISWabqAgEG/vYriwi9cpTgBlHFdUAqi9HP2DmwR/3UAqZ/A6G+WYTOm
	B8KNgwFA7bbpmPs6IfI8=
X-Received: by 2002:a05:6a00:4fd6:b0:8f2:2617:d67e with SMTP id d2e1a72fcca58-8f274de81f3mr17245160b3a.24.1798519769322;
        Mon, 28 Dec 2026 20:49:29 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm21122726b3a.5.2026.12.28.20.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:29 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sti: hva: unregister video device before releasing m2m_dev
Date: Tue, 29 Dec 2026 12:49:19 +0800
Message-ID: <20261229044919.2618443-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev). Because the video device node
remains registered in between, a concurrent open() can enter hva_open()
and store the freed m2m_dev via v4l2_m2m_ctx_init(), causing a
use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before releasing hva->m2m_dev to block new
open() calls from racing with v4l2_m2m_release().

Note that this minimal fix does not cover file descriptors that were
already open prior to remove/unbind and closed afterwards; handling that
case requires converting the devm-allocated hva_dev and its resources to
a reference-counted V4L2 device release lifetime.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/hva/hva-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module with mocked MMIO, and verified
  10/10 iterations reject post-release opens cleanly with this patch
  applied. Not tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0dd..b3f0e8a1a 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1336,10 +1336,10 @@ static void hva_unregister_device(struct hva_dev *hva)
 	if (!hva)
 		return;
 
+	video_unregister_device(hva->vdev);
+
 	if (hva->m2m_dev)
 		v4l2_m2m_release(hva->m2m_dev);
-
-	video_unregister_device(hva->vdev);
 }
 
 static int hva_probe(struct platform_device *pdev)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

