Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268720;
	b=kSkm8CIbja4UMcqsSwsKmmDJ1P0Daz1ntR7t1X2HVyl3Xtq1W2mXnVH5vBI7Qo78sYce
	 pvenw6aWOUWh2nxBYcDplRWLYlO8Ul/Ojw1Hjwq2i4tiMOx8NLByCaBdz37LfjR1ZW/Wx
	 OpF2TIx8ojWwV5pReeHsBV9x6qorAr7yN/DFiLIoHbsBQGPef5b2GBkRMBiZyYpLnmWu4
	 OVmMHdYHVVi1KqYNQq6cEh9bZnooY3e8GoAL0hFyFgOZtdt/Ntnh+Qh2IPLa6lt/EzLWv
	 b3ntpv6P086VzunOkaQXovPK4eisLchO7Wp5asELykcsLMAU6xxIGOpYJYAKL/tsWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
	b=klObLZ/c5xd9y85doXgyZak3Lh/A+wN4I+VKgdYwzGlaeWsJrIc6ITWjc6YxtFj7T2aF
	 wIOYBS+u2uTglI63UQId/JQwj9LOJeXXPHrVWB2wLAbsYFbwJUnpyY4aJoPdmigek4Pkk
	 hWoqPrpxH5dqxHHGbV82VQE9FUCDNAbGZyfnQAoaKEW2DlHpGJXO1fpTN8oGaGQG+OE4S
	 ZvszDljJIdr9hVWKCbp945UhT48Apco8JZE0xL/n6uuMj25xJB3yURtliSx4qLXVxMS9e
	 H90u+xE+kwMkLVt07DIFjQ5UCnajZ38jrvtKRVT6I/uFkyG0A8LVqFPa2r7CGIhZAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0b3nraz/";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C255606A682
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 17:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C255606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b3nraz/
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2693887b3a.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268719; x=1797873519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
        b=0b3nraz/AJ1A6I8g2hlDaGWlcqhD4rIeo+AKThGeHXVGsW2KzjYgSDdXpUxIFSOKDr
         9NaD6naUPj34a2w2VBoAZACA4gTrpVXXpNiWNLr+if/gZd7z4XTZtR8zcRT1/drAQam6
         h/zxAdQyusjNAT+H7eAEDrQ6RBuK4D9h9Drt78sqGKZq4nvFqO9U9SLAD+B46GNlVRW0
         L68vw4Auzjx7xCbrybHUaKxUiMWcUCY70FHEqkGzOIBndmV3EO5opRYZ+ZMB+Z9BmMiP
         xd9UsRlCnkQh2Jpail1JydyLp88sTF1ZrgY+vLY5NgPKeKKhR1HSiGHa8tMKVo16rlKH
         ThyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268719; x=1797873519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
        b=PJOBhlHc6xfSOcDTZnk/wRRubp+zavMtwIt1KeGcXayZW0hCLV2IfRlmxOtJQ3c2SU
         nmH/MsH66V2nrT+jLLShtlm9N0BqwOqbUeVSpE+Y411a7Ng2rzUKNsDpNjy4f7HIv55t
         271+UXotUAzFeWPZRfaq/xEdyS3uhpTJNviABxcGqxl9TS+M3kafrp5S2oDjqfQ3tAQy
         Nzc5ycWS5+/rn1xLZ4Q9Su+zkghxkZNlaf4lit6Si/+E9zKiPqCGvGfMR2gbxUDhy61v
         Zh5s75ryzW8frAlAe6fJsgocbiNs2Qum6LMf+90WEZqF60D3pV9dk9uoZVtC5xu+xkre
         vjkA==
X-Forwarded-Encrypted: i=1; AL+hErHc1GPnU5RWeFi1wj1YtevCVAKDoPaeVr9cljk2YYTn7Vkm+Y2EFWQiktnMsmaV6yln9Zv848OU3m4wgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbAZJHNlQCX0CEdrFnXZhbhqsLx5jd3t7+tKmrlYyk9D4E3pbc
	aimHOb+ikzHvAOSmjtQCn3GCYZpUDvWvlr+4e38Y8YbdedNt1CXnmc7m
X-Gm-Gg: AZFdTZevonp/gY1nJz0HArG4jPk1WVzRT1VZ2zkFIl+VlKBdPF8+udkJXMGh9OIHtin
	hiXxRRf+wUHcnMxLzzbBQRp7hzlgyCE61xX3W8gcBHuIvn3YpVaEWI9eNgbReR3JFLh5VeY9ou5
	nye3BdHos5sBzQFNafMkYUkUy0aUFMxOaNfI9PtTUHgAh9a6pOh/BbYQ5IPMlftzoQeUquLtNks
	FZVIuzrMU+UfIrHQDeR3QqgkzJ0JSGxq/dvaaAh1cKNW8zR4HQgcnhMnknPM8JU2Grg2km7kzio
	YVpUcaPB6J9hJhDH+9nyIQFeaHKmUUq/nxrFZeNeIwIB/judMoOYkgz43V1nIrP5EsFcj1t6Tm4
	JctghkXe+arwumiYCCaVBx+ftcmmqjJrOIfNBg4J1vkhCydBUl5Qknelq6je+hsaLFw768+OE16
	4aSBmJkpD5w/vzQ+f04t+Q4do5yuDWfn4ddp6r5sh8RJ4ez1c+JBIUg6ydGjcczmvwfW90aYjLI
	4uJuYtyFtx2uSHruegL5bsfjmeZJD3N4Zaoa4F+E+j0HOERVUso7yScRgO6BDbqOKU4WiMknKrn
	uYNT69DDeyx7kOwq
X-Received: by 2002:a05:6a00:2993:b0:8a0:70ff:ab2c with SMTP id d2e1a72fcca58-8e9eb095543mr4702763b3a.57.1797268719426;
        Mon, 14 Dec 2026 09:18:39 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad753sm4013877b3a.9.2026.12.14.09.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double DMA free
Date: Tue, 15 Dec 2026 01:18:34 +0800
Message-ID: <20261214171834.68328-1-0xbeac@gmail.com>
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

unicam_async_complete() does not take a reference on struct unicam_device,
yet its unregister error path calls unicam_put(unicam) after
unicam_unregister_nodes(). Dropping the baseline reference acquired in
unicam_probe() frees unicam prematurely while the async notifier and
platform device remain active, causing immediate use-after-free accesses
in async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

In addition, both unicam_register_node() on video registration failure and
unicam_unregister_nodes() call dma_free_coherent() on
node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
free when unicam_unregister_nodes() or unicam_remove() runs:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

An earlier unmerged patch addressed only the dummy buffer double-free;
this patch retains that fix and also removes the extra unicam_put() on
the unicam_async_complete() error path.

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
  (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
  QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
  and verified 10/10 iterations pass cleanly with this fix.
 drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708cdd7f..2832fce0ff5 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
@@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0

