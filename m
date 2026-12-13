Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150097;
	b=HdqKInCQjQBln4E+1H5EFHuUubmsnVDf/bgtSSWkUKajNbweZw+FusIXL+Rbwd823/+J
	 31du4SGzUeZ8I3OAe6x1cIe6ztnS0Og9V7dCQJRvMDed+E8acXvx8qvWSNjOMkk8MJTHf
	 O9xMlswCFH1vKl2PHQJtIqYo2Lh6Kjtr2XMtP6AbL2prd79B7/jUIFtZqWWiti9dTTNwm
	 KbWoy4S3LrmGYuG81PEFfVlUPiCyvsLlFg56kOb/JJNEk30tSn8A7jeII48EplIkqGdim
	 cp7Ho/RL3wXEQyxhqlsXYVKR7hl3/AqGjz2uTTxvPJm8qqi6KanjcuHU599E5s0XC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150097;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=r+/LDVC5lx4IPP7vN1JAIMIGO6nhZsO48icSmPja3fY=;
	b=jMeFEEPBCmRrWHvWf2v+DJ0ocDADd21D+ntQjYgDNIaj6iZxWRLQQl3gSDywtGP0Lvjp
	 QDHPV5wDZ34GpeomfEXcLz6zg3ab1yTHxAPX6Vk5xegpV3Pxly6G/Y/v0irO30uNZbUXH
	 vWujs6lSsixLIV4Q2BqNXBTtSCdrWdsefdM83/Hem5TVv3Sd4jkvoiU1PAL5R/WNmgT3R
	 QUvTPzVR+yNY5y0HyD+pCstWCeSU6b7X09wuY1EKY1zNAoM8dg2FxW0chL7WusoPLMtyY
	 9F7Rl2A5uF+d53lY0Heqb/Iv//OXQ248F4KT1Xh5moM42CfdSu2u+hIY4MiIiytUMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=I6Gt4cps;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B51606A685;
	Sun, 13 Dec 2026 08:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B51606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=I6Gt4cps
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:fccc:93e3:ece6:15e4])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b8445aa;
	Sun, 13 Dec 2026 16:21:32 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guanxin Li <202635561@mail.sdu.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] media: atomisp: Fix scaler descriptor leaks on setup failure
Date: Sun, 13 Dec 2026 16:21:29 +0800
Message-ID: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26e7e2bb203a1kunm200eae8714b000
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGU1PVhgaSE8fTk5LHxkeSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR0YGBhBQkgeSEEeGB5NQUpOHk
	9ZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=I6Gt4cps3e0qZXwgxZC4xRwz3iXTEGPMWUc/YOxRjsbO0MZjidCXWLzLQVPBkg6zKVh/KXSSU2Z+6Xaw6n4NziAc7qPz8HYCF8Xx96JkojkKtroJgd+C1Qk8pLz14v1RtNfruZWKn42gP6fgOR21iT4QtgI2yfOQnBtcjQbsjHA=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=r+/LDVC5lx4IPP7vN1JAIMIGO6nhZsO48icSmPja3fY=;
	h=date:mime-version:subject:message-id:from;

The single-output scaler descriptor owns five arrays. If an allocation
fails, the constructor leaks the arrays it has already allocated. After
successful construction, load_video_binaries() and load_primary_binaries()
also leak the descriptor's arrays if a scaler allocation or binary lookup
fails.

Destroy the partial descriptor on construction failure and the complete
descriptor on the affected error paths in both callers. Clear
num_yuv_scaler when the capture scaler binary array allocation fails so
that unload_capture_binaries() does not index a NULL array.

Fixes: ad85094b293e ("Revert "media: staging: atomisp: Remove driver"")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
 drivers/staging/media/atomisp/pci/sh_css.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/staging/media/atomisp/pci/sh_css.c b/drivers/staging/media/atomisp/pci/sh_css.c
index 4a182dc384ca..164070532146 100644
--- a/drivers/staging/media/atomisp/pci/sh_css.c
+++ b/drivers/staging/media/atomisp/pci/sh_css.c
@@ -4535,12 +4535,14 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 		if (!mycs->yuv_scaler_binary) {
 			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
+			ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 			return err;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
+			ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 			return err;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
@@ -4557,6 +4559,7 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 			if (err) {
 				kfree(mycs->is_output_stage);
 				mycs->is_output_stage = NULL;
+				ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 				return err;
 			}
 		}
@@ -5111,7 +5114,9 @@ static int load_primary_binaries(
 		mycs->yuv_scaler_binary = kzalloc_objs(struct ia_css_binary,
 						       cas_scaler_descr.num_stage);
 		if (!mycs->yuv_scaler_binary) {
+			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
+			ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 			IA_CSS_LEAVE_ERR_PRIVATE(err);
 			return err;
 		}
@@ -5119,6 +5124,7 @@ static int load_primary_binaries(
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
+			ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 			IA_CSS_LEAVE_ERR_PRIVATE(err);
 			return err;
 		}
@@ -5134,6 +5140,7 @@ static int load_primary_binaries(
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
 			if (err) {
+				ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 				IA_CSS_LEAVE_ERR_PRIVATE(err);
 				return err;
 			}
@@ -5898,6 +5905,9 @@ static int ia_css_pipe_create_cas_scaler_desc_single_output(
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

