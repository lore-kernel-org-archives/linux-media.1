Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604595;
	b=r67OCtwhP8piOQeFdmDBVbaTtEb4WXTSn3G5wGig49drCuf/L1J54lnZvchp24foMwVr
	 UT8bwKNA9fHxkaoH8zhdsQmMF70HqCptZ/nqgV6YnWszl96GAT6VdUhnEDzMAQ9X1H4JN
	 hVTI42BQ7UlbN0JDSXUFHDpV5zCBTEZ/5GqA2e0X0HN3uUVjoaFbEcqnhXLQICt6qkHZU
	 xapKq3G2SMyJ2ToSYmYoF9zcS2o+gZt8fe+P6bsAmrvLsQQ2Vw0xh0ukwCZxuFtP8b9+l
	 EmalrhHN1/m51qzmlqo+Kz5+YJiiQM8MzudNb/lxMZLhehwwJJG+RyQ4f9tCH81TD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xeCdzZWf8oFNnFs8o8l6cyhu2LptNrm/tzZ2BsJgv/s=;
	b=XintBrzdQpg2zYaq1WM539Kml6AipzGkADYYbQvD1j1qxCAToluMfxkO/veXysY5d6yn
	 8+QqmR0JO8EJ+S969K7LhESQgReTdT0h6UbPR+0WLfAlqikV7sjmAut/s9OlQKTLNc89P
	 j4AaieNsdK/WYcFIr1LA7/DW/yRrZMsdQjkEdef4RQbiMSXMUNVo/IUwnyZAbABKZTBQ6
	 o7j3q2wxlplV49cOHcnyYbB6a5M3wLW7W/TN02qBLLxZHfTv0Ukm7YyCY7EgsVFkEX5dE
	 oabip82HzJQQRwXT8QIy3KyXF5NoaND7kMTRCNTwv67D3BtiJLtOAlsfYGD9UI7ho8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prHZphVT;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50019606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50019606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prHZphVT
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so3051770c88.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604594; x=1798209394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xeCdzZWf8oFNnFs8o8l6cyhu2LptNrm/tzZ2BsJgv/s=;
        b=prHZphVT0ng2NYPVrJPmc/IUHP8T1/uW6ARZkAy7Blw+wbSgMVzhalHtqSqYMBBYKO
         NBdQ42ALYOYecPSPJQYLJW1BVMGdJgTDWDd6zwFRXfWYs0o4b0/2+egVa1XV4cgBvjrU
         oM4jw0MQkTTJG4SzccWc2X/jxn9LSwPRnDPxJk+42dz5WoyTYiBBXtMh9g2p+NrdJyp5
         +6XBMYnz+adelMW7Q84oEPnlKx2Yu9lvcq60J54ziJVv6ahURts87sMNWoRuSjPT14Hn
         kxBSqO3h45vJ28VfjZcAj/zn9TS658zipmrORcs+BFinGZFkOtinMS9CKDDn4c0YJjgi
         jjvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604594; x=1798209394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xeCdzZWf8oFNnFs8o8l6cyhu2LptNrm/tzZ2BsJgv/s=;
        b=y+n30jaIhH7PcT49z3VvaoqmP2T593EXfwbiZ5XqGOtiOLI18J0BD/4GpH4kpJS7uy
         sVQER6rnTDKt6S3ZJ3s30TPLN7p6Ds/1goCcGoitJuS3Ub/CIE7WTjOhQ+CajyvOULxb
         q/qcUI2+uyMPS3dpGU9rkd5OA3Z1TAAY9Ta91mhna3CZO3yUbVvNLscM5CjmRJZhRf+y
         xzPsbk/MER/+gTfiJmmJPgn0qEyxFtZCGBC0kFVAmAzR87g1vsuS1lRRbCHjgaE+rTNX
         N8jfcsg4zK9epb5a7fUNjJWD4Pf1INKxjtqdenaUzPOqIM4TSWgiwA6zxxGiOwEVu84N
         gShA==
X-Forwarded-Encrypted: i=1; AL+hErHdiHvwuZCOTUho8LOysM2Y92dHlavBDfRMXVCB1uCwS6xIPLDLrQgzbtbkUeZMpuutKhmYH5awDZkndw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXLAS36l+je7UHjO3YlFr7MXULLAC8V835iyrOOhCN3Fdpyr28
	PfvAxtbIJWqM+ARaM1KysWo305bMe6k6yRW/2H2c1UbIW0YQMIAis9JR
X-Gm-Gg: AZFdTZf1Dwc1kZrTy1IvQe5fX7Q3W1W6Lf480zWZBg0zX+1S6JmdbSLBNPz5kITyuIt
	W2UHKM1uT6jGO1jZaHlrFCzQToIJ3taqWHAnf1ZPl4RBcsOTfTA7tXNt0iRZahC0DcoI9w78Jkp
	fgMkrcmP7hdTabgkVOMEzV1Q/hpEfvPxVZ+Id2je7B6A9d76Fsb7RA4FULlSoiflds7b7oVCyUp
	xkQxLD6wacB5CNK3A5qEE3+wG3ZOgEg8KH367+x7/afWOQpABDV7JBNC1iHlh/f7w1GJoLymYhO
	2a3n2SMNNwr7c+mtgyEBBX0YBLa23DTXNCJQt/l8PK1AnHdBB5wqVRqK7TFmR0Gjdbszt72vF3L
	TfPoWPLIQL/9ZNMo6b6zUkch+EY+amo9YMye+z6agv8FL00yP6Spe4VgC8lXt9Ay5YrBaddH38v
	HjvNtq75k7/yehjjNvqguVkChkiiGjdmjQalC0CVcIg5R8cuTooBy2qbdIS4optX2WJibUxHzmj
	smLyNjbS9XOluyTSmUKYok8DUtwnE27ejIAQZjb+W51/v9HcqFHbNkvb6VkQn/xXEeIUoqclnzl
	h/9LYvxj4U9C4mBuSzzDqftlUTBhudK2Ar0CuHAIuRe00o1BZ0YzUHDVZTdRd7FIQZmyezML
X-Received: by 2002:a05:701a:cc5c:10b0:1b6:aa23:a352 with SMTP id a92af1059eb24-1be94258208mr2165351c88.3.1797604594237;
        Fri, 18 Dec 2026 06:36:34 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm27251171c88.14.2026.12.18.06.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:36:33 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: mchehab@kernel.org,
	linux-media@vger.kernel.org
Cc: obi@linuxtv.org,
	rwarwatkar@gmail.com,
	Prapti Patra <prpatra1782@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-core: dmxdev: release started TS feeds when PES filter start fails
Date: Fri, 18 Dec 2026 14:36:03 +0000
Message-ID: <20261218143603.95763-1-prpatra1782@gmail.com>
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

dvb_dmxdev_filter_start() starts one TS feed per PID of a PES filter.
If starting one of them fails, it calls dvb_dmxdev_filter_stop() to undo
the feeds that were already started. That call does nothing, because
dvb_dmxdev_filter_stop() returns early unless the filter is in
DMXDEV_STATE_GO, and the filter is only moved to that state after all
feeds have started.

The feeds started before the failing one are therefore left allocated
and filtering in the demux. Closing the file does not release them
either, as dvb_demux_release() also goes through
dvb_dmxdev_filter_stop() while the filter is still in
DMXDEV_STATE_SET. dvb_dmxdev_filter_reset() then frees the dmxdev_feed
entries, so the demux feeds are lost until the driver is unloaded.

If the leaked feed is a decoder feed, it also keeps its
demux->pesfilter[] slot. Every later attempt to start a filter with that
pes_type on the adapter then fails with -EINVAL. This can be triggered
from userspace with a single PES filter: set output DMX_OUT_TSDEMUX_TAP
and pes_type DMX_PES_VIDEO0, add a second PID with DMX_ADD_PID, and call
DMX_START. The second feed fails because the first one already holds
pesfilter[DMX_PES_VIDEO0], and the first one is leaked.

On failure, stop and release only the feeds that were started before the
failing one, walking back from it with
list_for_each_entry_continue_reverse(). dvb_dmxdev_start_feed() has
already released the demux feed of the failing entry itself.

Tested in QEMU (virtme-ng) with the vidtv test driver, using a small
program that does the sequence above and then tries to start a fresh
single-PID DMX_PES_VIDEO0 filter. Without this patch the fresh filter
fails with -EINVAL every time; with it, it starts normally.

Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Cc: stable@vger.kernel.org
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/media/dvb-core/dmxdev.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9bae43..bc2406b7c979 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -767,10 +767,8 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
 	case DMXDEV_TYPE_PES:
 		list_for_each_entry(feed, &filter->feed.ts, next) {
 			ret = dvb_dmxdev_start_feed(dmxdev, filter, feed);
-			if (ret < 0) {
-				dvb_dmxdev_filter_stop(filter);
-				return ret;
-			}
+			if (ret < 0)
+				goto err_unwind_ts;
 		}
 		break;
 	default:
@@ -779,6 +777,20 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
 
 	dvb_dmxdev_filter_state_set(filter, DMXDEV_STATE_GO);
 	return 0;
+
+err_unwind_ts:
+	/*
+	 * dvb_dmxdev_filter_stop() can't be used here: the filter is not in
+	 * DMXDEV_STATE_GO yet, so it would return without doing anything.
+	 * Stop and release the feeds that were started before the failing
+	 * one; dvb_dmxdev_start_feed() has already released that one.
+	 */
+	list_for_each_entry_continue_reverse(feed, &filter->feed.ts, next) {
+		feed->ts->stop_filtering(feed->ts);
+		dmxdev->demux->release_ts_feed(dmxdev->demux, feed->ts);
+		feed->ts = NULL;
+	}
+	return ret;
 }
 
 static int dvb_demux_open(struct inode *inode, struct file *file)
-- 
2.43.0

