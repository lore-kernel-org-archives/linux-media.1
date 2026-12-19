Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687730;
	b=I/foQmpD7tFi1RoHiRiQ97NDTu/k2x3BZcde52E22zUr3hJ55qI+FTsPLF0EScbYxWr8
	 YIGgtNA4zo5HQlEQCCF2Qfo0kJpnHwf6F+oBBxYnUrKfMl+82w7luJgt6Nja1TD5xpokX
	 6kwvkT/5x+FMUL3ggvi58DNOoQr9tsah6N1W2kh8namiSYyfRa1gfVBzTTn55pui2D6rV
	 nrGp2k+nyVyK3bb294z9XDMYPpwpabHWGu1qCDleoqAwa4QxbqPYk/gz04g4W7wNDQHcL
	 wMZhiHwpnfQU3ZS548dLMgwIJe2Il7221RmHa9sblkOobpJWOYWsDTwkVmLgiSHkStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Reply-To:Message-ID;
	bh=6opxBR2+iNlliP1AenoFRlHsmnE/F3iwzPwRwzw1ajo=;
	b=vBW5Lt9SwlUJprt+Uy7aAi2yJp2WbphPTZ3bPafTiz0jEAdiqLxUl5rU8q+uccW+ADk1
	 bqLv/+bfLxdfKsLkrC8zZl7BSYb0FXViFPwTG7k3zc4zF29leHm5/eBfTUAR3S/f7qV+g
	 RN/UH3R+xstSUfJUpRDIy8UP7eu7Xltxuzo7boiYJ+U1MXzk4whQsEJBz6staQ6mYjmRA
	 /fmjADXauau1OV/mPx+AeeIiBAV0xbAB6PzskAvYXeMfbJfeMbW4vLUvdZ0fYr0/Mx29K
	 6lUV3/SbVJo9dqWPSZOPFq4Q75GgyKiB49KgTx3ooI7Xnf1KBItiadZLloZXHuRvlCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6BcTeIi;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78186606A332
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 13:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78186606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6BcTeIi
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so6826515ad.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 05:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687730; x=1798292530; darn=vger.kernel.org;
        h=message-id:reply-to:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6opxBR2+iNlliP1AenoFRlHsmnE/F3iwzPwRwzw1ajo=;
        b=g6BcTeIioY4ivOUqJJTum3e9/dNbiwr8zF767X8YbKTQtXqPkBkxrfityXF28utTr1
         XrLuGfrrwL8Cwis3gf4LeRJU+3zon667BuNH9D3FMBhpBKLkCJv3lLqwx697smfZTGrZ
         AAEZW5ZZk29cIEQ23UsWvydsleUAtqMKoLpk/al7+P8nfzzQbFRPMKif85PmcyYGY+yr
         J5FeIoo4dEcHky0ADB8P9xPFBr3kGczE/4yxnHCEmgS45tLigQxe0JuXbvZhOCbka673
         ptnip/6kNTthLlJhJpQ88vHDfBMHVO4LAXJsonQI32GTe1FRO9o3G7kOuf5WyvDTHR6P
         d3zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687730; x=1798292530;
        h=message-id:reply-to:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6opxBR2+iNlliP1AenoFRlHsmnE/F3iwzPwRwzw1ajo=;
        b=02GBxoHIpd0tjHQ0b2NQx5LXEvPu0xAqlYexVGBR2Ubmj4KZw4D1+J861XictVNoYm
         xTLzZgV4477TKOcteIzEDImjShBtirC9WAo1YPfiKdFmnEu4GIJfqhCzYOEeeTgxBAak
         lxAc+nDs+y4vXOF3UAUmxo4PH0MpT2F64i10exznAT9DuwrQMmbrWFpJOsgSecX+t6WJ
         c8cPFl7tiDnDOyw/3WYLi6h1ulglVvtewwIt2qlfFsNfstJwqVkeZ39KSgWrvTrYYkWT
         itnXR4NYb/iYHPHBnCZ3lFqYdArMY+T+8Gs2GBVDawEH3y/p0FM18chac06oAM8bW8Uv
         jexA==
X-Gm-Message-State: AB4q+uH+bmu0BwWV7cJH4VRydUOSu7VzvRhgzS+FthimBC48HxGg0ifT
	flnxXuZNi3QekNpqVaGGcyCJN9Lt8UA8Ev4gNACtHyTB5cLDDwOOt/gsqqUjiClv4iCK4kA8
X-Gm-Gg: AZFdTZe0m+mnUSSrNwv5muhpEiCmkLHtsnRfZxBbbrtYy4ntGUHOjeFdhFRpp+YBQNR
	keIxwRHB2VWQJj8Np6nTU6vh0Gu1Gvg9oeHm/vamdOO7/w3DYtzt0jOOoVLseEXwvw+P7wSrlrm
	bZ1wjZCxX2dk7chpUa5cKnIVDVkdZJ5pjP0DhrcaTs110HgiLQdTjWxyn5i6WyzL6v3z90oLizk
	tfpd1XSAttPEfWz1y389am6nWBeeHgJ6++OWkqMsnovO17rMR+WFrMBOdX5SS0QSxiD6cPd6i8o
	GHa2unn2dBBv9Ula9aaMWExd2UaqEJRTYX/PEwYu4x0Win1eedXZLIiSyhjsTBP9KMo08i6y+6O
	m1eDxdi/zcR8yxD6pGkYsxfGiyDcf0ls9xEKbHAwmHGqVbLF+9MaYfAspcbxpClN3x54eyalXeF
	3o+MVq21dIRFjlQC0dv6GqRs+1Gmqp2w18XdqZ25ist+t0y82a53in1QquyhdpsgrB0v4QLoSut
	CQFXksK/3E+xdMPG/Xd1SF+3OQ5srMjbP3jnvCfGgmprAaXmpOjQCelVpks6L0QtrnjI74P9P6G
	6qB9LI1uTP+dUT3WWjaFBxSxGGHmAHHL
X-Received: by 2002:a17:903:22ca:b0:2ed:4c7a:31e4 with SMTP id d9443c01a7336-2f58cb3219fmr16079965ad.1.1797687729777;
        Sat, 19 Dec 2026 05:42:09 -0800 (PST)
Received: from [10.31.1.2] ([2408:824e:4509:a8f0::34e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f4acsm12069975ad.44.2026.12.19.05.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:42:09 -0800 (PST)
From: Alex Ray <rayalexs@gmail.com>
Date: Sat, 19 Dec 2026 21:39:28 +0800
Subject: [PATCH] media: iris: fix runtime-PM deadlock and unbalanced PM
 references
To: mchehab@kernel.org, vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Reply-To: Alex Ray <knightac@live.com>
Message-ID: <3e55fbec-e620-419b-9c92-5589a680b98a@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

iris_vb2_buf_queue() and the HFI command path can call
pm_runtime_resume_and_get() while holding inst->lock or core->lock.
The runtime-suspend path in turn waits for the HFI IRQ thread, which
needs inst->lock to dispatch responses. When system suspend races with
an active decode session, resume waits for suspend to finish and
suspend waits for the lock held by the resuming thread, producing
hung task warnings and a wedged video device.

Resume the device before taking inst->lock in the vb2 buffer queue
path and drop the runtime-PM reference after releasing the lock.

In iris_hfi_queue_cmd_write(), a failed pm_runtime_resume_and_get()
jumps to the exit path which calls pm_runtime_put_sync(), dropping a
reference that was never acquired. Return the error directly instead.
Use pm_runtime_put_autosuspend() on the write error path so a failed
command does not force a synchronous power-down.

Tested on a Lenovo TB710FU (SM8650): repeated suspend/resume cycles
with active VAAPI decode no longer produce hung tasks.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ray <rayalexs@gmail.com>
---

Note: this patch was developed with the assistance of an AI coding
agent (root-cause analysis and patch preparation) under my direction.
I reviewed the code, cross-built it and verified the fix on my own
Lenovo TB710FU (SM8650) hardware as described above.
 drivers/media/platform/qcom/iris/iris_hfi_queue.c |  8 ++------
 drivers/media/platform/qcom/iris/iris_vb2.c       | 10 ++++++++++
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index bf6db23b5..e6f3eab21 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -132,7 +132,7 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 	if (ret < 0)
-		goto exit;
+		return ret;
 
 	mutex_lock(&core->lock);
 	ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);
@@ -142,12 +142,8 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 	}
 	mutex_unlock(&core->lock);
 
-	pm_runtime_put_autosuspend(core->dev);
-
-	return 0;
-
 exit:
-	pm_runtime_put_sync(core->dev);
+	pm_runtime_put_autosuspend(core->dev);
 
 	return ret;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c2..dcd4a361b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -6,6 +6,7 @@
 #include <media/videobuf2-dma-contig.h>
 #include <media/v4l2-event.h>
 #include <media/v4l2-mem2mem.h>
+#include <linux/pm_runtime.h>
 
 #include "iris_common.h"
 #include "iris_instance.h"
@@ -295,9 +296,17 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 	struct v4l2_m2m_ctx *m2m_ctx;
 	struct iris_inst *inst;
 	int ret = 0;
+	int pm_ret;
 
 	inst = vb2_get_drv_priv(vb2->vb2_queue);
 
+	/* Runtime suspend waits for the IRQ thread, which may need inst->lock. */
+	pm_ret = pm_runtime_resume_and_get(inst->core->dev);
+	if (pm_ret < 0) {
+		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
+		return;
+	}
+
 	mutex_lock(&inst->lock);
 	if (inst->state == IRIS_INST_ERROR) {
 		ret = -EBUSY;
@@ -346,4 +355,5 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 	}
 	mutex_unlock(&inst->lock);
+	pm_runtime_put_autosuspend(inst->core->dev);
 }
-- 
2.56.1

