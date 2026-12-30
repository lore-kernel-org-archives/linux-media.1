Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622988;
	b=nc8uycMNz0MGcsp9QWItGQOgB67uogs+qPhRzWpXCCosWx1iUkM9V3hq3TQ3VAhrOCFr
	 py4FKHBKI5SXKg02Y5Wd5dlewC4/7yduDmu0iQznPLtVtZbIOeWTX960WKfcYnkBPaepB
	 uPhm8R36xlFqgm484iSd0ehw3+fGRehVzcoeJIMTUUfJYuhHaHqIps6nJLnNW7k7MaFYc
	 m0KHkGxATdgmC1u98BpIghuhED9WOUKt5i+ngub0MpyOGkAeNYhaJR+tz3N1r3FK9aHaJ
	 BlKsMKyw/Z5z7Np0wgbGXTk1IVOW0H1uXxY7lKo3+RRZAQL73Okc0GvrzOfra6tPHyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XQJa5Wyeb8Vy3LSgkCYVu/B8oHPMTDV52UTYon2Qr9Q=;
	b=ZoJMM5rwFZXopJW9UtJunXZXejFhEKMEZcB1W9OFglLb8BLs86hNrqb+S21j5JKj5Nln
	 yafO1G1c/g6l3YLu/ITGVGqjqlemarcal+yLGv8CYEc5o2/9Juy0G55BqYYGG0JmkkSYH
	 TO5kbqR5+HmCKtcaGhUp5UwGhJQ22PJQnbhH+Io/BdClkUMpibOJlVHhJVx2jkTlZZdBQ
	 4DYsC+EMAL9DrowiaVO+vRvnwuITLW99ZCmHk9HScpzjJ6+IGm5J6DMQCAtkSySeRjJ2k
	 MfhcM3P1nvNRcZVkxvZ6XvcB/p1l/sKeTnsTItmkoPsDyYmYTKMja1mh+sMVHhHJcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLZNi9Zr;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C214606A335
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 09:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C214606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLZNi9Zr
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1912821a12.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 01:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622988; x=1799227788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQJa5Wyeb8Vy3LSgkCYVu/B8oHPMTDV52UTYon2Qr9Q=;
        b=YLZNi9Zr5H1N84jZ2nb5Nldgp1ey/d1oBJWBQvW63fcwyfvGpNJ6y9sgwhwEdy8pPh
         D9ICCWuUTgKYcjYfAAkCK/ncK84gxrEii03I54rBfc0kK24ooyvmSgR+qq5erfkGELaT
         rZImrBCYse0Zg/w2bgCeisBmvvBCxDWDL8hicwqgTP+DZMR6/ZD7HAormVtPgqQJQy+0
         aNfptJPoY67Fio1LJ1eLGxqUjjGQjnYdYOQVdR8Whi0ddQoScSusFddKepUf/7clLhUj
         Ixz0CLrrxMJqA26cLC5NmJNZpLqHeYbEZxv1o0mHR754MnyhiDOHLkJOvz52vw1D7uE6
         gktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622988; x=1799227788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQJa5Wyeb8Vy3LSgkCYVu/B8oHPMTDV52UTYon2Qr9Q=;
        b=2XVJF8DOFQuAxv0T/dmjUSQyjUQtNft7cBGiXO0B7lOt3/GPQPKL52dhGBS9WoLsFV
         lf+ebYSoVg1xzOgN31waycL8ERZJyWyCNxovmsXJ74AQSNz9/lO8kRE2tCiGD5Twn80c
         5oe9UNzilJSfIeivdiTVi0bXzeTHruSOmYbfYky46JwFmOECKVfh15zSOSNBumgWc8yB
         3DqZJQ0/MPUZAsQgcTpvnmk2Hn0wGhHhnLBU9/zUuE3AmYJQ3zJuTKb8LboZleB1O/9t
         jct+RDac4hk+lGLpdx4V5Q9/gH6R8zxXR8fkOdHoK/O+OSySTVZxzFhhM+o4Oinxe8fV
         lJMg==
X-Gm-Message-State: AB4q+uHse0dokwOx+jrvoMH/Dz9B9otRbebnvysgLgnCSWhdzYv7HhAE
	9PIbOB4lPrBHmtwLoQX3PfONyuHWL0W1Rq/7KI0d6cIA3euLWeICuYXx
X-Gm-Gg: AZFdTZcrzkqBfqVrg0kVUFpES/AisjdkB9G8K/3ujG9bML71T8PMddLH5bqBFrrGJLn
	d4ToKtBeMff6LmngVSReVJHnXfJ5Nw2F0YfYsblQFOggb4CxfsjoER4hrpIR3xTZHCne59EIJjS
	l5UewDPBlMYEhxKTnYoVMfNS57TPimSmEY8kkDvHyE4PKeKg1ZAsGQPcm2ZZzLaKR4gu67zk5Qh
	qJLSgL9hU/zYJRN7NPnzy0OgFG9N4U+govdLNquPQPS8zfvku6HcKpglMEM2swyaSs5tRSnTEr2
	Z9YGV7TbWtgN5eXa8tJ/qvuAJtMqfK/XixGp2elLaeSlQTajDt1VW7Otj9/g6W3+ahuh7L5BAeK
	HScwTvqwjEeqcuGsw0NUPgUmU+uX8s1Ve4QENLPys/uUQoQap5C7rwoeO9TaaOTlFwtyxn7MX6J
	8CIcX/aa5GqM7YgRjIVlsqkCetR3WLfbET3POOnDAc1ofHAtrSQaG3+ZhUW1ahn43iQemnDhfXd
	FSm08AXMnFUrFIKFppc5CUzN3N9S+MiTgZ42nLR9w4G3Z//g+/VauYTg7+TWe1cD3vJHriSEinT
	jGy35RQ6fhsZDFsTj7ictgXc82rxU8VSiP4=
X-Received: by 2002:a05:6a20:e212:b0:3fa:c74c:7564 with SMTP id adf61e73a8af0-430dd41b1famr21658785637.44.1798622987752;
        Wed, 30 Dec 2026 01:29:47 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm23429809a12.30.2026.12.30.01.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:47 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: sti: delta: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 17:29:42 +0800
Message-ID: <20261230092942.1506724-1-0xbeac@gmail.com>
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev) and without holding delta->lock. A
concurrent open() can enter delta_open() and pass the freed m2m_dev to
v4l2_m2m_ctx_init(), causing a use-after-free when subsequent m2m
operations (such as v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before tearing down delta->m2m_dev, detach
and clear delta->m2m_dev under delta->lock, and check
video_is_registered() and delta->m2m_dev under delta->lock in
delta_open() so in-flight open() calls past v4l2_open() cannot bind to a
released m2m_dev.

In addition, delta_remove() destroyed delta->work_queue only after
delta_unregister_device() had released delta->m2m_dev. delta_device_run()
queues ctx->run_work on delta->work_queue, and delta_run_work() finishes
with v4l2_m2m_job_finish(delta->m2m_dev, ...), reading delta->m2m_dev
without delta->lock. A job that is still queued or running when the
device is removed could therefore see the NULL delta->m2m_dev or use the
freed m2m_dev. Pause m2m scheduling with v4l2_m2m_suspend() and destroy
delta->work_queue after unregistering the video device and before
releasing m2m_dev, so no new run_work can be queued and any in-flight
delta_run_work() completes while m2m_dev is still valid.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
delta_dev) still require converting driver state to a reference-counted
V4L2 release callback, which is left for a separate patch.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Suspend m2m scheduling via v4l2_m2m_suspend() and destroy
  delta->work_queue in delta_unregister_device() after
  video_unregister_device() and before delta->m2m_dev is cleared and
  released, instead of destroying the workqueue in delta_remove() after
  delta_unregister_device(), so no new run_work can be queued and an
  in-flight delta_run_work() cannot pass a NULL or freed m2m_dev to
  v4l2_m2m_job_finish(). Reported by Sashiko.
- v2: https://lore.kernel.org/r/20261230064446.1396012-1-0xbeac@gmail.com

Changes in v2:
- Detach and clear delta->m2m_dev under delta->lock in
  delta_unregister_device(), and check video_is_registered() and
  delta->m2m_dev under delta->lock in delta_open() to close the race
  with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044934.2618673-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 on x86_64 with COMPILE_TEST (0 warnings) and
  re-verified under KASAN in QEMU (10/10 iterations, 0 KASAN errors).
  Not tested on physical STi hardware.

 .../media/platform/st/sti/delta/delta-v4l2.c  | 29 ++++++++++++++++---
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6..23cb683 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1628,6 +1628,10 @@ static int delta_open(struct file *file)
 	int ret = 0;
 
 	mutex_lock(&delta->lock);
+	if (!video_is_registered(video_devdata(file)) || !delta->m2m_dev) {
+		ret = -ENODEV;
+		goto err;
+	}
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx) {
@@ -1796,13 +1800,32 @@ err:
 
 static void delta_unregister_device(struct delta_dev *delta)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!delta)
 		return;
 
+	video_unregister_device(delta->vdev);
+
+	/*
+	 * Pause m2m scheduling and wait for any running job to finish before
+	 * destroying the workqueue and releasing m2m_dev, so no new run_work
+	 * can be queued and no in-flight delta_run_work() can pass a NULL or
+	 * freed m2m_dev to v4l2_m2m_job_finish().
+	 */
 	if (delta->m2m_dev)
-		v4l2_m2m_release(delta->m2m_dev);
+		v4l2_m2m_suspend(delta->m2m_dev);
 
-	video_unregister_device(delta->vdev);
+	destroy_workqueue(delta->work_queue);
+	delta->work_queue = NULL;
+
+	mutex_lock(&delta->lock);
+	m2m_dev = delta->m2m_dev;
+	delta->m2m_dev = NULL;
+	mutex_unlock(&delta->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int delta_probe(struct platform_device *pdev)
@@ -1907,8 +1930,6 @@ static void delta_remove(struct platform_device *pdev)
 
 	delta_unregister_device(delta);
 
-	destroy_workqueue(delta->work_queue);
-
 	pm_runtime_put_autosuspend(delta->dev);
 	pm_runtime_disable(delta->dev);
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

