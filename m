Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665200;
	b=pihA0AskS041263uH2lO8+C8UDUcxUKG1h5gz614aQmwtUhHCYVqQHbrBQfO3VceD4Wg
	 OWjc3BMomY22d+PlQ7Dhjnrr0KIrv1VzGIw7LcJ8CCACT6V2FC3OW3GLhX1v2hMOthxr0
	 VeYcA1rOu5P9qSHuUflcujp1UcZNoY1+yEN0WaJ2q8+T2e/9G0zQLu0IOZtNzWMhok8Xw
	 +saVPvxhilWUCB7pSy8GdIiXq0MxjaKa/pE23r/0qVIa0Mh6xFKrBpwcsEWJEYEllwAex
	 95sYe04m1ih2OGA8ISD65UYy6WbqWmBlCuEohkjg+LYCP+unt0NI+tO1NxUP7rUmONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=YbHRamhSNrYXsmlWUiG3UMnFKLI0orHyzk5hzfO/XXs=;
	b=iyptgASWez5qTN6PUArwIwyg56h2seKZHsYINeuNNK5u5DIYUgHi4wTOK4swJROTAhC5
	 OLCntgekRm/QzRBRnSO8bcjVBVRbwONqGEBjY4Rt0UZm7W0ZR22DkRUYQSSFmr0EMNZkF
	 SJrjLBVreOCckyqKLJWnNnGxOwq2HlRFzSHj9FjDU7NF5A4T3EZ1lZGl7CqR/tQefiw+b
	 kEtMK5gO5d3g/RctJqt8ePYpgeCOMr6hmXtMnF46By0VPnJ8xMtAPpYtPDfO3DfuDTAPj
	 N4ahNFdOJOwKTXkEC/UWQMkrs2RvKfNzCIcQ1+5Imr1Pl+9j7/7AnBXl7xERbRcALuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lxh7pA1r;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3FB606A333
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 17:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lxh7pA1r
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so30488215e9.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 09:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796665198; x=1797269998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbHRamhSNrYXsmlWUiG3UMnFKLI0orHyzk5hzfO/XXs=;
        b=lxh7pA1r0ibY21G9WJnTS7gPzjROBiBcZCDJ8g3ZlG8JzDDkcqePRF+/1vqVx88a7v
         i7xLfZvEu9E/Wb6vfEGdk4i7Z8gVHgY9HkUeYKmFSv5aTUD2fROvlCH7/nCnvRn8L6IN
         LmpTNQjeDNJptA86BSMiueRNqlk+/Wif+EZR142jqD2T9fn5sDATMGQ7eQqt7HrDHGn5
         ympTHD6aNkgqD8Xws3DVU15eJWUq/uRxGxK0x+xglaiRmP0R5+4opfZZwazMui0G38fc
         EgnAbh09B0h4t5afDSQLsGZhtUJPxtkqnyhTgBkGT6dJqTgttn/OIygiRoY2EQDWepbm
         Pz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665198; x=1797269998;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YbHRamhSNrYXsmlWUiG3UMnFKLI0orHyzk5hzfO/XXs=;
        b=f+ZvodSywmHLFZ2tVnzfMt+K0zJOU7qgTqkmw7O15ouOKH/ewwTzDBep93BDRUfhGD
         x0bc7Dk5rHys7X5rBxSGi51IULiWokxADgdH5snhPWFKx5uIzLU+GRcUPYmpto1uw4v3
         ODuS1yATGCv02u6nPGZghVcikzhy+TeTyN7/fIThvbwk8tMvQfcvV7NoHo7t7gwqKj76
         Ct6lxvlNzzFvE59PW5Cmw2p2AveXtwAdi6fGCUGotSb6rZDQ/vize/4WqRLj8azYXjUa
         DXpXclt95LgEQrg6Qsdwzmhc2+13ohI/Bw4qLjIyqiZ9zq3nRcqTW0WVGc9F8kC0LNSX
         eiow==
X-Gm-Message-State: APuU4Z/F18vdZAYdLB5UDZ3qM6DrUNrsyYNi2/f2jIb98aQSsjvA7329
	EXbj/izD9YMsp975KogxtGSqgy3weeJTc9D0FJUQKE1qU5LlWRcK1snFzrif4SM6FbA=
X-Gm-Gg: AZFdTZd1y7YRzYPxyjIpui54RQ9z3DJjopwGARP+aT17ypf9s4Jp+6e5OzUmRuS0GDI
	ifWzPQNwqMbkf3WOOP6pD4fnXzTMPgLgazruz0cIhKdw0o9DDzMIo12IOW25hf8licQD6HqNTFJ
	8Ohprbjoys741aJvJWFOZtQlg6qcQSjAIdnlOhX5NmhXKW073Ctc/L+VLW0V8/QXwKBj/3RhSzY
	SmX1FUFfWlV3YsFEJjEQ0ys9A9oNKiTTtTxTOpKTF1sKTXvT6xo+nTH2rTUB7qpfCUv5OA9Gy6W
	FveiBFc4vGEIsHo7/ssawP5xfn4nVXAwihqSxHLqt0qdx+XP1D+Y8kQrE8X0DkwquZb0cEzsR2w
	7KeCQw7x9kSpoFVtFqTObijiBvqFVkzQNAPvNBhirjE+lhuJ/ZGGJBEflhPYslj8I8ZLuonMbst
	E3DvN6e4o9zaUTyqKBzUeubCYO/aEqxT3v90AX9gOjvPCgIoCAM/XwPKS/dRHWzhk3lVu/9ZBjV
	GjSdC9snaKTbVmLmww4uppxXbUeeULBbcONcmC1DHOQ3/lagI/1gm4XoHyvPViGcPEOw397vhtA
	n2bJU6PDe6kOG8Vu80AafbHY0IG7VI2SM/ANO1S4EOUQxOSVdst0qN3vf2PQzRtmhfCLdN/hOTq
	wWqrIcPI638Chyd13YsUM
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bbeb8b91d1mr220798695e9.24.1796665198585;
        Mon, 07 Dec 2026 09:39:58 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06c3af6dsm3883015e9.8.2026.12.07.09.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:58 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Mike Isely <isely@pobox.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH] media: pvrusb2: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 18:39:50 +0100
Message-ID: <20261207173952.1162232-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2449; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=qeEz5wB1qpprkkxFOLOPVsiu4RK7IUNXGzDGR00gMTE=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFu9pM+xXdO0NI4sAyIQGe6Sk4GmFRKo9U5eMx f24OcGKaaGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbvaQAKCRCPgPtYfRL+ TtILCACYEcpx2bE1ByhgGPPek66O4FJjDvhJxv/9aF3Ao4WkTYBl7a0QjbPgnFF6kUEEza0BwJ8 PcZwNQ1c55OBV24hFBlMya7cjU9VGCfVF7W68n22nUx3Jq4C5ALG6sMz+rm3uxOfGmSqL7Gf7sl Jd3aZv0OyMCFqyrirr+hRAnLafullW4+19xzCSuy+IggEqeS6Veu4YTkPrB5MhWVbPRpJ+/7KY+ fQtHkWIDYxhgKhJpDvY1V51tZkyUiltXja1QynMoUoyoquSU+t53lfVB/RSOAMMBWPvTHbz57cd mG7yBD25vv4+HmxH4dbhVjKyComxskvx+W+lfXW9G7MVk1jv
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Among the various *_device_id structs provided by
<linux/mod_devicetable.h> the files below drivers/media/usb/pvrusb2 only
use usb_device_id:

	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" drivers/media/usb/pvrusb2 | sort -u
	drivers/media/usb/pvrusb2/pvrusb2-context.c:usb_device_id
	drivers/media/usb/pvrusb2/pvrusb2-context.h:usb_device_id
	drivers/media/usb/pvrusb2/pvrusb2-devattr.c:usb_device_id
	drivers/media/usb/pvrusb2/pvrusb2-devattr.h:usb_device_id
	drivers/media/usb/pvrusb2/pvrusb2-hdw.c:usb_device_id
	drivers/media/usb/pvrusb2/pvrusb2-hdw.h:usb_device_id
	drivers/media/usb/pvrusb2/pvrusb2-main.c:usb_device_id

So it's enough to include <linux/device-id/usb.h> instead of
<linux/mod_devicetable.h>.

This change brings us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/media/usb/pvrusb2/pvrusb2-devattr.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-devattr.h b/drivers/media/usb/pvrusb2/pvrusb2-devattr.h
index 2a6483956cbd..780a6e7bab0e 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-devattr.h
+++ b/drivers/media/usb/pvrusb2/pvrusb2-devattr.h
@@ -6,7 +6,7 @@
 #ifndef __PVRUSB2_DEVATTR_H
 #define __PVRUSB2_DEVATTR_H
 
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/usb.h>
 #include <linux/videodev2.h>
 #ifdef CONFIG_VIDEO_PVRUSB2_DVB
 #include "pvrusb2-dvb.h"

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.47.3

