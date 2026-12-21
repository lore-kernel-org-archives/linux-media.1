Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816182;
	b=WfB4F7sMikauExjaYD55gEnBvOlMXCjY2FkG9DAYkBWozgg/AikryvaMn0QAiqa3GYNp
	 oCdNokpLH/VDFD+roHo6VollyFWXMc66J+1THX3T6LhQL/QAeUiFf7kLHy8xSSNuV/KdX
	 xmcieXugnihBoBNJ9nB9uCH829UwYCA97rAaSi/IUG/5HXoYNTa4nzxcZlHuvl630FJ3u
	 AqvNu1WBRKkYNCxH4B3s+Z2JXGb8gC7krJGQEVgWpRC/+DMn62h3aoJTEHbRhqIsq5nZe
	 R3oqxlYrj2bSSVCMRZR9u8IZnzkQy9IDzEK2n6096wJR0IE1KTybJNLhUJmzl+g9aFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
	b=n5Ch2lEjWaf7hoNGCf7ndjg8ehIn81l12HlpxfoZ8+ZZI9UBaLRav3V/v2nQLtLlp7xD
	 EgKgwZgVMGa9t+P1Y10ACrAWPriR//TYeutYvJy+rF4g9vfnB3lXPSJbbST6GGaLB0gUi
	 tPF98u6IDJZeAbvgeq+Ljk9TW7mKXnxcxZMQQTZAT4l/XGAvt5VEpf/vG7kmPzx/fuo+Z
	 vIhyHrIUNKZCMmXcM7Er1dRIpqLkz4x7Q6Co+D2v0CV/wbyEsqE1hMgOmL++dMX2OuIdl
	 H4NpxqB7j7CflEKudItwxWbEFqsxugoOHkhEBh8fL7dx1C9LZNCI0tWezJda46wQ4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWj6xmO6;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EE1606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWj6xmO6
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5361e313e63so42800881cf.3
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816181; x=1798420981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
        b=jWj6xmO6ONh0s6rusnVLnhso79AEk7AfcyXKOFB2xXdIgYZSO8XFcSszTDlaulDfiz
         KRRNg0XDo5X4QqUfJCl2DbFfcCLHA9IduCLO1g9aqbsTAWKtdmiryBKwcmgL0hRRlP4S
         rflBMr4GTzbpYdyRO8jeUCwIf+BbZ01+PPSsSulRCCnm2GuqORHp+GQ9xkD6ml61RbXn
         IOBBuzwQXJ28bX8QaHCydvA3FlMb8ljSAon4oB2BcroORfBoomG3dbCMmdcXXV1P6UpD
         kVND4t9irrQ9scwWsR19GtftfRzRSkyXbrIGDIylXnQQpny0miw0RZJRMmOj8wgxevWE
         sc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816181; x=1798420981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
        b=NrEeX7J4R+ifipq/06BX7vlkFEKNMfQ9uYfmU+dcBmGZh2VbPaQD4WfWAiw/k0X670
         J0DsY8Ibk9es5vOHstZwcUG37PcpzhUp8d/NUiYTnQckYX5O/am7pgntgY201igABw1D
         RsBC0X/zl5whu7Sm6Tkl9PnJXoO3M0iftsDcRv/IRvCQsoaNMp8I/avqakeWT6kChopG
         oPwPgRUco7OT66klut2LTBeIOcB8R4+pEOezClwzZLPG4rvUTeF+/nJmUbVR1qDetpgx
         BKikbQTYs9mJhacI9GYzl+HlxCQY6PT1rlM9lDxVR40x2JiC+fRy/4Ww/0H72kaAoBzI
         JZTA==
X-Gm-Message-State: AB4q+uEoQC0BTpqq2RiFFbvPs92pbz9SGUlXywKcWCy2UNGYThjhaKXl
	Vm3ah0CbtHnY5IDtvdg4j0f4Jw9SzZEmvX7GC13NIF9eOzcyw4GLQlAS
X-Gm-Gg: AZFdTZcagtOKKjHem9r8DIRUT0oQ+dWx7ksDKNKp7M0xynN2Qn8xc9WMCShQArXbODy
	cq2hgoOhwDzIhRQhkB0j0724ZaqQWM9l0LkztdNtxcRW3tonXVFWynavwHoOuWwSy3uTygt4Tod
	mqI6vQ1GQnY2vf+xDbk6E1INr0zF7PvVudk5JivRJP29lOPRnc6+wQqHcnsEW1syiUL8Fq1BQcD
	Jt01wTjXtD5VJPJJ9E7oW/1K5sc1wee9r3GB7XujWcYvp8AUW0UgKBd8c6KwQawx9xGrVuLNf1P
	b4AKChhzm9KeqU1iwwrBKVOQUmwTwrotHHhIbgO49x+5i8+fbMmyrTIsFY/rARNEbn4Nt9vKHP5
	DOWjDqbmrG3LPCg9r4BjAlZdgqGb9N0LIa54BugxjqkcteI5lbteJjy/WRlcHG/6KGseazjv5b0
	ghNapiMqkEIEP8dw3I+nb7N6QIb/sb0TOm/nUdBfOKjGkViaOZiYIoiNRqP/iA54O2xVtdQWq8N
	ll9ejwvFQsLL22xc5IvUZ7I4tB5k4gIHUM2X00pwzvtPwe18oUdiQXNLW7w+SSagnsG8f5xx9h0
	DB6YmgkX0VOjFW6lBwSZgj9EFPBY9sLJJBcAlXOKw3aqM2gvYdEDfYotjNOEzfSVaGChShfO19D
	hi29WinHJwToTbqkibghAsDnLDNkO1A==
X-Received: by 2002:a05:622a:874f:20b0:55e:299d:411b with SMTP id d75a77b69052e-5606a51c612mr78332791cf.43.1797816181354;
        Sun, 20 Dec 2026 17:23:01 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm49543991cf.23.2026.12.20.17.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:01 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: tegra-vde: Fix m2m device use-after-free on unbind
Date: Mon, 21 Dec 2026 01:22:52 +0000
Message-ID: <20261221012253.23359-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tegra_vde_v4l2_deinit() frees vde->m2m before it unregisters the device
nodes and destroys vde->wq. A decode in flight at unbind keeps running
on vde->wq, and tegra_decode_complete() then finishes the job on the
freed m2m device. The probe error path likewise frees vde->m2m while
/dev/videoN is still registered.

Unregister the device nodes first, suspend the m2m device so that no
new job is started, drain vde->wq, and only then release vde->m2m.

Found by static analysis.

Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Depends on "media: tegra-vde: init m2m before registering the video device"
(https://lore.kernel.org/all/20261211152409.1718101-1-yuanfuxie@stu.pku.edu.cn/),
not yet merged.
The m2m core can still run job_work after v4l2_m2m_release(); that is a
core issue and not addressed here.
Compile-tested only.

 .../media/platform/nvidia/tegra-vde/v4l2.c    | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index f74b356be..0c54e782c 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -978,7 +978,7 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 						 MEDIA_ENT_F_PROC_VIDEO_DECODER);
 	if (err) {
 		dev_err(dev, "failed to register media controller: %d\n", err);
-		goto release_m2m;
+		goto unreg_video_device;
 	}
 
 	v4l2_info(&vde->v4l2_dev, "v4l2 device registered as /dev/video%d\n",
@@ -986,9 +986,9 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 	return 0;
 
-release_m2m:
-	v4l2_m2m_release(vde->m2m);
+unreg_video_device:
 	video_unregister_device(&vde->vdev);
+	v4l2_m2m_release(vde->m2m);
 unreg_v4l2:
 	v4l2_device_unregister(&vde->v4l2_dev);
 unreg_media_device:
@@ -1003,14 +1003,18 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 void tegra_vde_v4l2_deinit(struct tegra_vde *vde)
 {
+	media_device_unregister(&vde->mdev);
 	v4l2_m2m_unregister_media_controller(vde->m2m);
+	video_unregister_device(&vde->vdev);
+
+	/*
+	 * Stop new jobs from being started and wait for the running one,
+	 * whose completion work uses vde->m2m, before releasing it.
+	 */
+	v4l2_m2m_suspend(vde->m2m);
+	destroy_workqueue(vde->wq);
 	v4l2_m2m_release(vde->m2m);
 
-	video_unregister_device(&vde->vdev);
 	v4l2_device_unregister(&vde->v4l2_dev);
-
-	media_device_unregister(&vde->mdev);
 	media_device_cleanup(&vde->mdev);
-
-	destroy_workqueue(vde->wq);
 }
-- 
2.34.1

