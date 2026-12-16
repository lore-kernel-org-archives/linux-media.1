Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400209;
	b=psVX9iDPU5IX4eP0nsGIDzI+7eI34oLet+pSKwsB5dCIF/nlE/Rg4Vy2f9Fw+m/TSC0e
	 qq3pGaFgzxeTKrE1mzi3/alNoTkWO3I9IG1wmtJSp3m6puiYltzjXAsB45/gVxAGq6nYb
	 wx5ADGneSpWkaeus1037FF983Sp9YTS7A4I7aKdREXyNZ3j+BjvtpCw9cZidd+kUr2H0v
	 fEgzoElxTffvwRlP4Ji4G2IYNQ7K6lhUBuLzpuPjrInNxFB18cZInNS6O67r5Vm4TlUEn
	 Xxex8Q26iqHqZkr0tcvtGSz1kdYphPo3h9c/duR7BnaOZS22RxUxWhNDwDes+IsNAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400209;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fJ863u0Eua7VHWCWryy91EzT09KjUi1usLQoUhoYZDo=;
	b=B6YQLdA+LeO1ldBr4JQPYQwsAHd99ER8OzJDS+WVd4YmLyhkApsKFKECG9ciJm6d4fza
	 Apr2GeCACdowW4Y5Rt9vxGZA2MNmDbnylXOZxvy0KhekLU3/oc9+m2K8osGc8ZLF4THrh
	 ShYQDy2TCOPqhLJYk7skMDCYvHYcmUweLkQV32R1e8GdGYFgqUMRvlZkJux8d72g6Zq0c
	 hMZ0eR8mssGQrM/3+mJw/6YuVFPsmvtrGQUs+ZyAV/xmViw2TxWmEUG2aRsqAEIP2bkRl
	 hopq/ss6WSCCFnDCc2NaaJRZs6L/RI4SU8IET5VBsXSpSQI6oGSPuqmhe4pic6UaxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U6MOw6gl;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9950C606A31D;
	Wed, 16 Dec 2026 05:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9950C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U6MOw6gl
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:2404:16aa:5fc7:5f39])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711b13175;
	Wed, 16 Dec 2026 13:50:04 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: dawei.feng@seu.edu.cn,
	hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Guanxin Li <202635561@mail.sdu.edu.cn>
Subject: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup failure
Date: Wed, 16 Dec 2026 13:50:01 +0800
Message-ID: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa27d6692a903a1kunm43fccd63218486
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTkhOVhpNHh9DHUpLHkkYHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUlPS09BSk0aGkFOHRhMQU4dSE
	JZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=U6MOw6glFDfvzZotEuELSOL+isMItNEbWKdDbHCfWMXrZU8mku95I8ii4nO6dmpzja00F9tzIx5bHWun3gvWoEElQR18BbmJy633RtyPCrqZTr4Mqv7XrFxlkSElMwJS+pdirJYzyNCUbLCNau+vYcnm5kGDePbmQDNeVwV54Fc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=fJ863u0Eua7VHWCWryy91EzT09KjUi1usLQoUhoYZDo=;
	h=date:mime-version:subject:message-id:from;

The single-output scaler descriptor is local to the video and capture
loaders. A failed allocation in the constructor leaves earlier arrays
allocated. After construction, both loaders can return on a scaler
allocation or binary lookup failure before destroying the descriptor.

Destroy a partially built descriptor in the constructor. In each loader,
route failures after construction to a common ERR label to destroy the
descriptor and clean up, and clear the capture scaler count if its
binary array could not be allocated.

Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
Changes in v2:
  - Route all three post-construction failures in each caller to a
    common cleanup label.
  - Correct the Fixes tag.

Link: https://lore.kernel.org/r/20261213082129.1503588-1-202635561@mail.sdu.edu.cn/

 drivers/staging/media/atomisp/pci/sh_css.c | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css.c b/drivers/staging/media/atomisp/pci/sh_css.c
index 4a182dc384ca..1d9be85900ac 100644
--- a/drivers/staging/media/atomisp/pci/sh_css.c
+++ b/drivers/staging/media/atomisp/pci/sh_css.c
@@ -4535,13 +4535,13 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 		if (!mycs->yuv_scaler_binary) {
 			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
-			return err;
+			goto ERR;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			return err;
+			goto ERR;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			struct ia_css_binary_descr yuv_scaler_descr;
@@ -4554,13 +4554,16 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 							     &cas_scaler_descr.vf_info[i]);
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
-			if (err) {
-				kfree(mycs->is_output_stage);
-				mycs->is_output_stage = NULL;
-				return err;
-			}
+			if (err)
+				goto ERR;
 		}
+ERR:
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
+		if (err) {
+			kfree(mycs->is_output_stage);
+			mycs->is_output_stage = NULL;
+			return err;
+		}
 	}
 
 	{
@@ -5111,16 +5114,15 @@ static int load_primary_binaries(
 		mycs->yuv_scaler_binary = kzalloc_objs(struct ia_css_binary,
 						       cas_scaler_descr.num_stage);
 		if (!mycs->yuv_scaler_binary) {
+			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
-			IA_CSS_LEAVE_ERR_PRIVATE(err);
-			return err;
+			goto ERR;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			IA_CSS_LEAVE_ERR_PRIVATE(err);
-			return err;
+			goto ERR;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			struct ia_css_binary_descr yuv_scaler_descr;
@@ -5133,12 +5135,15 @@ static int load_primary_binaries(
 							     &cas_scaler_descr.vf_info[i]);
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
-			if (err) {
-				IA_CSS_LEAVE_ERR_PRIVATE(err);
-				return err;
-			}
+			if (err)
+				goto ERR;
 		}
+ERR:
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
+		if (err) {
+			IA_CSS_LEAVE_ERR_PRIVATE(err);
+			return err;
+		}
 
 	} else {
 		capt_pp_out_info = pipe->output_info[0];
@@ -5898,6 +5903,9 @@ static int ia_css_pipe_create_cas_scaler_desc_single_output(
 		tmp_in_info = descr->internal_out_info[i];
 	}
 ERR:
+	if (err)
+		ia_css_pipe_destroy_cas_scaler_desc(descr);
+
 	ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE_PRIVATE,
 			    "ia_css_pipe_create_cas_scaler_desc() leave, err=%d\n",
 			    err);
-- 
2.43.0

