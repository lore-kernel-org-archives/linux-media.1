Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612503;
	b=duVEXZJZPozdPiQz5hnwcyNcR5Y/W2Ye+2B7Au8d+jEA6Blcs6+1DKEtxiRqPk4D1YGF
	 vGWL8cAJl6sMkgJTvAcfuT/AfV0niU0NrySiuaMSADm54IdD5gPt40PhgzcwVqE3eyjmU
	 1vYZSimHgPQUH/r78jhN9vpg+NKIo8x1rpbNVaTSYQypfgjpfmYXICN/tYM6Y/923FX/J
	 StPvqCYwNW5PH+gbn9t8+GBkrV1vXmSowGj7m5HJYyYMYWeajsTOBtam3sm0ieEiofzwO
	 68a/HSuZtBpyjnRwBy8SXNqaltF1J3F0oj72v+bSoR9qWEqaQ9zGI7APwoOHYs3G8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zQ4r+yFMrBtxUyfjfkxiii+TAWsrUfkMCZvriWFFtU=;
	b=qmOvamLEOgKNEByC4EDdDM+GXJTV8XRkUszbewMiCWmUeGSa53giEUG9lY2y+RW5qWtg
	 y9jjVqboI3ITMqV7jg70s1xotYAplDBqoSYmH+NHhE2zsT2n/uY18Mb7firdiv+a2q4SL
	 /2KWurRXkt0yiT01iXdAE63Pp+L/zLOnglSiGBH+j9fFlbsi049Y5B0UJqyGO75L9mfKJ
	 Pt6NiZ70+nNUZxvb+JlYLJOwXWOfD04IzyfgvcGk7u1P5W+J+zlvE41bip+lbQBrHYUzq
	 0r7UH9HnHIwPIPpP56OVUwCT2cARxAdievmsCYY03Sa9CwaikE1pYRI4JMZXQZDLcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7obQbJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2371B606A685
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 16:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7obQbJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6571F000DB;
	Fri, 18 Dec 2026 16:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612503;
	bh=5zQ4r+yFMrBtxUyfjfkxiii+TAWsrUfkMCZvriWFFtU=;
	h=From:To:Cc:Subject:Date;
	b=J7obQbJzyc5ITpmzUzmbZuq7D012lj4s5gkBbiEDLeA8vtM5OGzshN20Ja3mHfw7G
	 JoH8UiiEMwGbWy9wQa5hTkqTgw73vjg3C/55qOXJzYiXF3Mc1+kgeMT0aZhbKvxTY8
	 Rd0Y7eHISneSjUdnYQLAICOGbz4QHCimHsOuvf7QhMKBioDSCG3e4kIKTZ5E6frYTU
	 BwZLZrVRmIlKcqe9AHoJSdgFbK8uHMgr7ai2swlT8ptsr8Q0aIk2L39iUa9RRk8vxg
	 krvvwL5d+eEoecn43z+m0/xRz8fk1JoKOmLRBHyYOBBGFLGocYFFxgP9zNEluhHJIo
	 t6t2OgnnY8O4g==
From: Sasha Levin <sashal@kernel.org>
To: Andy Walls <awalls@md.metrocast.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ivtv: keep serialize_lock held in ivtv_s_std_dec()
Date: Fri, 18 Dec 2026 11:48:21 -0500
Message-ID: <20261218164821.3544546-1-sashal@kernel.org>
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

ivtv_firmware_restart() takes udma.lock with serialize_lock held and
then calls ivtv_s_std_dec(), which drops serialize_lock around the
vsync wait and takes it back while udma.lock is still held. Lockdep
reports a circular dependency when a PVR-350 firmware is restarted.
A second opener that gets serialize_lock in that window and also has
to restart the firmware blocks on udma.lock, and both tasks hang.

Keep serialize_lock held across the wait, which is at most 4 x 25 ms.

Found with slockdep.

Fixes: cdc037817cc1 ("[media] ivtv: switch to the v4l core lock")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/pci/ivtv/ivtv-ioctl.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/pci/ivtv/ivtv-ioctl.c b/drivers/media/pci/ivtv/ivtv-ioctl.c
index aba55fcc1e220..77448db1c3f33 100644
--- a/drivers/media/pci/ivtv/ivtv-ioctl.c
+++ b/drivers/media/pci/ivtv/ivtv-ioctl.c
@@ -1135,7 +1135,6 @@ void ivtv_s_std_dec(struct ivtv *itv, v4l2_std_id std)
 	 * happens within the first 100 lines of the top field.
 	 * Make 4 attempts to sync to the decoder before giving up.
 	 */
-	mutex_unlock(&itv->serialize_lock);
 	for (f = 0; f < 4; f++) {
 		prepare_to_wait(&itv->vsync_waitq, &wait,
 				TASK_UNINTERRUPTIBLE);
@@ -1144,7 +1143,6 @@ void ivtv_s_std_dec(struct ivtv *itv, v4l2_std_id std)
 		schedule_timeout(msecs_to_jiffies(25));
 	}
 	finish_wait(&itv->vsync_waitq, &wait);
-	mutex_lock(&itv->serialize_lock);
 
 	if (f == 4)
 		IVTV_WARN("Mode change failed to sync to decoder\n");
-- 
2.53.0

