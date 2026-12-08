Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772782;
	b=HBF4ruPhuHU+IISNtlY5XLwYMTBus7L5qj/DTqf0IW0ngwSw3aJO18cnU6UVADWXFDej
	 9i/olbI3yBDC0KIGLdOU8x52L2EyGHtFWPGr0Zm8fmE1JQLAEHgjpR1IHy4//kfBrFYnX
	 /m/lCTX3ISoF/sPDc0A7B3AePOenuGnWObBFtAgH4M9h2z5rXHJ8WYkpkD6puy8PKq3Xc
	 DnqSwaZAJot+HdeaYSPGeefGsDl5oyfLKF33h0Q35C6u5Y+1sXWPwEPW1p67rIr/IsC0W
	 /scvcoG6U5Tw0+Y6I0dVl84kzD37yCw8b5N6UT8clspGFFR9T1PZrr7YSqaU8y6KEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
	b=tb3yWn8765EKlYmyOKeFk9l2r8c/4Kjiez1jmj5UYhrFUgbn/vPQ+8EXet70DHW5Jile
	 +xU+K5uYMiPUArtrIhuh5+YZqpqUB0T/wI4e6AHS4tMXG/RkK3rGUX7uEth0SCw4gsb/v
	 tpcGX5TlN1fG5QlVDSjvfeehUZdY4VTI0dGJkD5PvwbUixEPkXPahCkqiDmT6rw9oejPB
	 FmHMWfwreORXgj7k7VusTHOLbno95KpDdKPNn3q21PhfByGibV1QXMmCQfzz5jEVjPiRs
	 SaH+j5xaaELZ2Y2ZlaJO4F6lXeboItl96Y+0DzlsIoRmAZ2AXwLyEsCkn8cIhYv+7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxMzJqHA;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B625D606A681
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 23:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B625D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxMzJqHA
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so626105eec.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 15:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772781; x=1797377581; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
        b=VxMzJqHA1t7V1ADC9ciRkiTtTdiY+NUjPOQwW8FkHKY5YzFdL/pvYmF0JGTzKDjftM
         mtT1JYapy1oZRbc95XVa0hAGF/5DyQBzlEDHMBUL5Oi1jUxN3dg3F8ukv5855zRafoo4
         JaWBVeO7jtIe/fsFPOWjVt0feGp7JaVsENFgoWqF9sR/YaszyLZHUvr4YU4nUnozAL60
         NOTOJ6j16zbd4bIch+RsG6dk9JiMhv4QhIZg8cwPbOwJkMjXZCXFrjO15dGcS63rHuFd
         GhLMRAhJUUyCr5H/phn9Sm10lFMocncA4jem4W3n1IEyM8Y7+xMOdUMNi4GEcg21CpvL
         YDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772781; x=1797377581;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
        b=XJSTiJUg+swleshCnV0DfF/jmjlksVYZDEWadVkHIhTQBroqatUfQbcbZDZFEDgw4+
         gdwscUFx07oW3a01l8LsX5YwlUX5OuxajqsT4rPQ+Ke4tRkAgsKtToHd9pfSDg05OXFw
         /lBG5dtDG4valkLIZBi1WWhAwmxjMvwnuL5/f/EjLE3GpK28U0RsxT93HJRiPGRMYZqg
         8iTzKDRuIM0NgFn4U/kVdaRYoUqin37muyCzaOr/p+uMHL9WtYtG6+PLthMv4ByfAAKQ
         IsLhsi1bCapNC5p5kl7ByHmhFZjpOkeCL7berJTVyXr4oCLpaLGYKGlGE6PcN6LKfaqm
         oFHQ==
X-Gm-Message-State: AB4q+uGW/YmVWnTgrWWUA+GUUl9+qgu0n3CkJsGF/FrOoE9WyHtc0Fv1
	u+ElgH1Om2UdP54c+AVnlov9qUwTZ4oNI2rX/E9KSNdu/N8u0G1AOjNMEumIfrF8r6TRx06KgaT
	YWA==
X-Received: from dybmn5.prod.google.com ([2002:a05:7300:d205:b0:387:484b:dc7d])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ea16:b0:386:5adb:ac29
 with SMTP id 5a478bee46e88-389bc360596mr934074eec.7.1796772780637; Tue, 08
 Dec 2026 15:33:00 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:54 +0000
In-Reply-To: <20261208233254.1891985-1-elkin@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208233254.1891985-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208233254.1891985-3-elkin@google.com>
Subject: [PATCH v2 2/2] media: s2255: advance marker pointer and use unaligned
 reads in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In save_frame(), pdword was initialized once from transfer_buffer before
the marker-search loop and never updated as jj incremented, repeatedly
inspecting offset 0 instead of scanning through the transfer buffer.

Derive pdata from pipe_info->transfer_buffer + jj on each iteration and
read the 32-bit little-endian marker and header fields via get_unaligned()
and get_unaligned_le32() since jj advances one byte at a time.

Fixes: 3fa0060526ea ("V4L/DVB: s2255drv: fixes for big endian arch")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/usb/s2255/s2255drv.c | 32 ++++++++++++++++--------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/media/usb/s2255/s2255drv.c b/drivers/media/usb/s2255/s2255drv.c
index 9efe368b7015..f191cf35d66f 100644
--- a/drivers/media/usb/s2255/s2255drv.c
+++ b/drivers/media/usb/s2255/s2255drv.c
@@ -31,6 +31,7 @@
 #include <linux/videodev2.h>
 #include <linux/mm.h>
 #include <linux/vmalloc.h>
+#include <linux/unaligned.h>
 #include <linux/usb.h>
 #include <media/videobuf2-v4l2.h>
 #include <media/videobuf2-vmalloc.h>
@@ -1721,7 +1722,6 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 	if (frm->state == S2255_READ_IDLE) {
 		u32 jj, max_jj;
 		unsigned int cc;
-		__le32 *pdword; /*data from dsp is little endian */
 		u32 payload;
 
 		if (pipe_info->cur_transfer_size < S2255_MARKER_HDR_SIZE)
@@ -1729,16 +1729,18 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 
 		max_jj = pipe_info->cur_transfer_size - S2255_MARKER_HDR_SIZE;
 		/* search for marker codes */
-		pdata = pipe_info->transfer_buffer;
-		pdword = (__le32 *)pdata;
 		for (jj = 0; jj <= max_jj; jj++) {
-			switch (*pdword) {
+			__le32 marker, resp;
+
+			pdata = pipe_info->transfer_buffer + jj;
+			marker = get_unaligned((__le32 *)pdata);
+			switch (marker) {
 			case S2255_MARKER_FRAME:
 				dprintk(dev, 4, "marker @ offset: %u [%x %x]\n",
 					jj, pdata[0], pdata[1]);
 				offset = jj + PREFIX_SIZE;
 				bframe = 1;
-				cc = le32_to_cpu(pdword[1]);
+				cc = get_unaligned_le32(pdata + 4);
 				if (cc >= MAX_CHANNELS) {
 					dprintk(dev, 0,
 						"bad channel\n");
@@ -1747,7 +1749,7 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 				/* reverse it */
 				dev->cc = G_chnmap[cc];
 				vc = &dev->vc[dev->cc];
-				payload = le32_to_cpu(pdword[3]);
+				payload = get_unaligned_le32(pdata + 12);
 				if (payload < PREFIX_SIZE ||
 				    payload > vc->req_image_size) {
 					vc->bad_payload++;
@@ -1755,21 +1757,22 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 					return -EINVAL;
 				}
 				vc->pkt_size = payload;
-				vc->jpg_size = le32_to_cpu(pdword[4]);
+				vc->jpg_size = get_unaligned_le32(pdata + 16);
 				break;
 			case S2255_MARKER_RESPONSE:
 				if (max_jj - jj < DEF_USB_BLOCK)
 					jj = max_jj;
 				else
 					jj += DEF_USB_BLOCK;
-				pdata = pipe_info->transfer_buffer + jj;
-				if (le32_to_cpu(pdword[1]) >= MAX_CHANNELS)
+				cc = get_unaligned_le32(pdata + 4);
+				if (cc >= MAX_CHANNELS)
 					break;
-				cc = G_chnmap[le32_to_cpu(pdword[1])];
+				cc = G_chnmap[cc];
 				if (cc >= MAX_CHANNELS)
 					break;
 				vc = &dev->vc[cc];
-				switch (pdword[2]) {
+				resp = get_unaligned((__le32 *)(pdata + 8));
+				switch (resp) {
 				case S2255_RESPONSE_SETMODE:
 					/* check if channel valid */
 					/* set mode ready */
@@ -1788,19 +1791,18 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 					wake_up(&dev->fw_data->wait_fw);
 					break;
 				case S2255_RESPONSE_STATUS:
-					vc->vidstatus = le32_to_cpu(pdword[3]);
+					vc->vidstatus =
+						get_unaligned_le32(pdata + 12);
 					vc->vidstatus_ready = 1;
 					wake_up(&vc->wait_vidstatus);
 					dprintk(dev, 5, "vstat %x chan %d\n",
-						le32_to_cpu(pdword[3]), cc);
+						vc->vidstatus, cc);
 					break;
 				default:
 					pr_info("s2255 unknown resp\n");
 				}
-				pdata++;
 				break;
 			default:
-				pdata++;
 				break;
 			}
 			if (bframe)
-- 
2.56.1.987.g2ec0ab4260-goog

