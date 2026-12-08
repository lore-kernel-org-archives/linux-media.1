Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738502;
	b=ZROB+PlUt2q/Xr7PzG2RhNGeV2xrFPw/kVbzKDEtNIvu7GluF3audrdcRyGkfBBfd7yi
	 NP2weSMMvSyXgofNineeOoYPnva2I8N3V/S0e3WdBrd6rzp5Jvan1Rh9CyVgvfRR81dpt
	 WSFdyTvGq9kDTmGq7vbD9Wv5j/bOgzaM3v97D1UB+puC0e2nnP2xW4+qPZFKJgaZYbMTK
	 CUI2/1UY1u+CgBLxa9aOHAbTjD+ScpUkbZIW3OD//GM1RizLsmPmvIwVDp3MbH538VYgF
	 3QUsVpjrUcyGiD9a5FMM8qqQYtgs/OUs9DIXvU+GDK4irpYQbUum98bHoONaIf2ul4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=oGmNONXTvPpY2+vGMCkC7bI0S7IWKNXQKOsXkfqKWRA=;
	b=Zo2xQC+HoF7zitFUJYiznUkYtNVkOaLUM6eSN/iSsRDkqdkAV8fzHodWYcSJ1bVRzx5r
	 qPcqCYkVWtYeGJVgY1CrHccw5uaBseEpMhL/hx7NtL8RwcZBfYmO2IdBBA+nB1eEjLhRx
	 DL0aYsQTWG6iDPLx0NpmEN5NHUhlpYhzq3TnHFOPTmWILpE/mhCZpeYBpy/mh6COqieVS
	 QNOGnWylqsclddKXcoRIoKz9US5mRBN/7BaySZPNc/oybE9GMqe8Ml+zmcwW8NnDzE8Ra
	 kf8TarcNXcKL76Gk8zhJUBLQLiaIGZPT5RdXDR3oL6hwFiCjrKzxg2+1PjemfO4l8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wll89jc6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6118606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 14:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6118606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Wll89jc6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso3629955e9.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 06:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796738500; x=1797343300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGmNONXTvPpY2+vGMCkC7bI0S7IWKNXQKOsXkfqKWRA=;
        b=Wll89jc62HiBOS2yZiOm2PaPkQE4uvYlqiQd8Vn225JLftfDdnm0VOh/jeelMKMq36
         /FngEI9vjo6EGd7UQmiJRjlxAoQgxabfkDPVlQ0D3arOwoOYgTbt7rQ2q2mfoV7m2OCL
         2KWnQoZn77n9gsbdCAGeG8nkqXBsA0rIZdObLZUtmTlvqsxyu35Xxz4rsbf1f7Zv/eGB
         QUhaIngdAYp6kLM5Dub8QeFOJEINcc2pVi+3SyMDPxOJdN3GuUXYKC86HI/b9/dqOhKk
         OpOIV9YZYYMQNuggQ63MB4rU5jlNUembFEfJetJl+fCdGD69mGZJHyScMF491a0PGS4P
         Dn1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738500; x=1797343300;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGmNONXTvPpY2+vGMCkC7bI0S7IWKNXQKOsXkfqKWRA=;
        b=ogbROERpDnUl7RiylO2kEzLI+RKRCnx4hXL4ApSK8gB7FFZBHA6xxvW0UZs1aK2vF+
         BQbBETLPUv0Lpdw8gGdJLpuUQPr88d0GdDu7dW6MSBXkru3fKTJnsL+gipNR01OLyiIs
         LCD7IpLwtjqejl6IS0juixIlSXFKDI5az6ATJ3ipBD1RImDu2rksgG5Wg4XzUf5aKGsf
         u5SThNitkR7NGWKwA0hyKg/qAwJ/JVnwzx24na8fa5C/npG79eZHrP7eeHGuumAFiAiQ
         YN+95O0amV8nmff24c2fa8K4JM7R9/RADYRx8xTtvLNIFipG/yOIESgauywuIWl5DT26
         7LDg==
X-Forwarded-Encrypted: i=1; AL+hErFc0614JTMwhdJDZTiGDgpwK6fH3lRvm7nN3DnytHEXBEwtRWHRy2D0xBv5NWG0W2M/KPUTLNcGZ6PoLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9XL27hEd6bFOp20iSI3+megXuSYVa7Rf5QjI+wcRaswRrl9Rcs
	yDdIls6Ce9iWtfzi5xFkR9Hok124P/4Qd+Tn0KxEgL3UMap45wB/rOfjpPSGcwNBMBU=
X-Gm-Gg: AZFdTZcvRvdSL6w5QgvdWIaFFhgKOyFulVEgCBPk6s7JcTWdtDiM/bEmyQKgrVJA/KA
	d+xb8CMeQbSQZdNm/fvBWUKTsPF5jCjh6l4o41hRFb6SmsEVDQ7epEItve6e1JwK8qpTqhrMHl/
	EDIn+6/cud/rBZjx5y5Du0r8xMNpn7c1a9CHthM70G4K01CRDMSGTeSr3LSv/m37IPW7WvxcN20
	RZYpQFD+XDXn4A8i23eOM7HniPCJzUB5e4H8gBQEBP2UklHVMnVT5LBgErB3IAvBW+Gg2cZaupq
	7ar7jj6JMvjosoq7O6wmg4KMyzjuCBVqgbjgONCKdzE8oHtMToSdXY2szBweX6AN/xq4k2A9ki1
	y/VTbx4Os1PkG1I53SSiPb7nbSq9NYuE+9okV8QorShymgzLZ9fLMQk47WU+VtaEcN/PtlKhCqd
	8YlDGUPULMge5Fm44ljcOKfaDdyze21XfAnkrPQDuq23NqhNWAjvFO4EFs/b4Yahc9nsF1o1I3W
	uXsATVzDVKNscZsGkh46REBVYdlMHamCfk/JdCAvIu035k7ncpJ4pTNRlcSHIHxDu9y9o095NKd
	knktkkT/VqeOyNZK8R5kwBHxaRkhc609M+KX681bDdbU2gQX778dD/ep4QshK6dTIBVs0saTCkW
	W
X-Received: by 2002:a05:600c:c8c:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bbeb8bda06mr293226775e9.6.1796738499964;
        Tue, 08 Dec 2026 06:01:39 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06bae488sm88585645e9.4.2026.12.08.06.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:01:39 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	linux-media@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
Subject: [PATCH v2] media: firewire: Drop <linux/mod_devicetable.h> from firedtv.h
Date: Tue,  8 Dec 2026 15:01:25 +0100
Message-ID: <20261208140132.3429381-2-u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2773; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=L/MOZczRGcUmrOtbHrcdYplwsv72QxV8qSo/FUeDAaI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGA2805oLywzo8G4LJ17d9PHbjpQeCD4VW0MIQ hCbm+tUlh+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxgNvAAKCRCPgPtYfRL+ To+bCACbF2hBvtLcomrj9hyjZqvudHgey5epsH++BcvAXFtNcPOyXPEV6rTE0vefi7HjdLl32VY qe/0q11+a3cmEFngPvkR/tDREg+vf934VDe2PyzMCxjg0iT0Q/eFdHDCw4CPGvjZGBNTAx6suDQ AIDBxBfP9TDdRKIzPkJULulBlAzn+We7pFCThQ9IHi1QFYekkAaQT+/CyMwrdDXnquL5S6nicTr sBnZPUa8W21/y74d8GnUuU6nBbkKVw2tgNRF4xWjpYlHDpyRTBuqiaG4hIqwDRsVXFfDSSckvJM PFEXDeT7RWTujY5Pb3lqjhil75MMblP6AnFQpNAAUIYKRxat
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable

From: Uwe Kleine-K=C3=B6nig (The Capable Hub) <u.kleine-koenig@baylibre.com>

This header has 6 consumers:

	$ git grep firedtv.h
	drivers/media/firewire/firedtv-avc.c:#include "firedtv.h"
	drivers/media/firewire/firedtv-ci.c:#include "firedtv.h"
	drivers/media/firewire/firedtv-dvb.c:#include "firedtv.h"
	drivers/media/firewire/firedtv-fe.c:#include "firedtv.h"
	drivers/media/firewire/firedtv-fw.c:#include "firedtv.h"
	drivers/media/firewire/firedtv-rc.c:#include "firedtv.h"

In these 6 files and the header itself only a single device_id struct is
used:

	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" drivers/media/firewire/firedtv.h drivers=
/media/firewire/firedtv-{avc,ci,dvb,fe,fw,rc}.c | sort -u
	drivers/media/firewire/firedtv-fw.c:ieee1394_device_id

struct ieee1394_device_id is provided by <linux/firewire.h> which is
included by firedtv-fw.c.

So <linux/mod_devicetable.h> can be dropped from firedtv.h.

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
Hello,

changes since implicit v1 (available at
https://lore.kernel.org/all/20261112101815.2772413-2-u.kleine-koenig@baylib=
re.com):

 - Drop stray `x` in the commit log
 - rebase to next-20261204 (no changes needed, command output still
   accurate)
 - Dropped "(The Capable Hub)" from Author and S-o-b as that project
   ended :-\

Best regards
Uwe

 drivers/media/firewire/firedtv.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/media/firewire/firedtv.h b/drivers/media/firewire/fire=
dtv.h
index 190bb1a57079..428f9403fd2a 100644
--- a/drivers/media/firewire/firedtv.h
+++ b/drivers/media/firewire/firedtv.h
@@ -13,7 +13,6 @@
 #include <linux/dvb/dmx.h>
 #include <linux/dvb/frontend.h>
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
 #include <linux/mutex.h>
 #include <linux/spinlock_types.h>
 #include <linux/types.h>

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
--=20
2.56.0.rc1

