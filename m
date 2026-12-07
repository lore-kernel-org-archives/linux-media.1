Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654924;
	b=an4D7J+i9Kc2HW88nxwGuzzAq2pTnNuScIZTYgcJzXt+p4Pcwgi/DNgXIAlm538x69Ju
	 YJwKitASpWmW9wnvtJJ7toY/qfglfLgUJ9Qy+MNlSTnrrrp9aKjot/PsfIxNGfZuPkobh
	 vCokXy/6iOW9rPZsym0khba1v87daL4gVwGZzL6fXr8lIVCVsLQhaobAS8/fQVZPqia/S
	 DNIh0ryY4ouDPCrhRVPhU2D7AM9RfAkb7wJu0KxcHnUvShjmreHiDC81dc1Z8XOuujOXv
	 3Uhc7OtsVcAstKhQiHV8X6RTx+jATkxbntmZgIiBGIQVBlVijn7iHG6UwNui8nB24rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Hy7/lT08YbzBc588BuGDHklj/KXIIBG1EhANHK5lEDk=;
	b=fgaz4xRfOZK9HSjGn+7tc4BeJzUJf0igygqigRxLwzEP2PLq9I3wd+tG3R2Cf0SJDHaa
	 c0KKatOtcaiqtlsgGxOIlf+D78/06TV3aTybanj0bltQQc/xmpHiGwZ6EncEyOURvh6oY
	 1D/boh8hnc3Dq5lH6FX4n+bDmrO16O9cCUAIf50uez9fRs3w1als8AIVjiVSQUDHgh9WB
	 ac70/lfWqysvGejNFjLtDui1AbIG9Cy07NhMwK7OmbjcKkTwUFUl+6sJDymqLTSNAUi+W
	 Abuz3liBj/irlU8Yy3pWhH0Qhrgx6gcJ3aYUneea0CbhQyPsV6ijH/rHCQ4UBqJ7BWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lLPg2qeC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF81606A68B
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 14:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF81606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lLPg2qeC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2151249f8f.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 06:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796654918; x=1797259718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hy7/lT08YbzBc588BuGDHklj/KXIIBG1EhANHK5lEDk=;
        b=lLPg2qeCT+6nnMf+ACG/Oa2lI/QmW+524jyat4gCilCAgtqXzrKIg4TvZ0dl485JsF
         1/H4FrJLIRqKXbJXcsHH46amkdIikG5u3Uvvtvcl+sCeV8Wph0IEj3vMtyEXytRPKoIG
         WCgbIspI8M9H5P738kjAFHhO8jvd+pPrNENI522agD1+GT3kymYcMLmGDTP027fvZG4W
         HpHrP9tdP3SlXeEc3vA0gLvqS37HxpHt293Ltlez1ezObhmVGtwXahO2xqhDAWRojgoa
         CjWUu8yW7PEk9SZ9/FyXZyNOln8k2FKZs+vX8qmqthQqefQR4ykmL5W8C+sphouLfhO3
         2cfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654918; x=1797259718;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hy7/lT08YbzBc588BuGDHklj/KXIIBG1EhANHK5lEDk=;
        b=1ebqqxzDMlR26DHSXe6pFL8+ihCLdGxJaU56RPt+EsB6oMtiAolv6F+qse8+2ry4nL
         KrSH6LEsqEGYPKkuxECOtvPMFscpIG8x++ie6krvjJLIHtSVnpYSWOh0X/qUFY1GWpmy
         7LPUGDNiBQqdInBp/+WNpQqrhCcofsvH/JLK+Fo6jZKNhloSKa0b2y5aQr8Q3GyVZiCy
         SX/94unE0B3YtpnsJnKKtmiX1kY9TDRUdqpn7SjDotXW35htTHyBJT3qEMQzOooUe3SM
         rKRwvLCtVYtwaVH485y/r5qQ6HS9Xum0d2+vRxbUx7akK4NYKyF+gCui1guwfM9pZgzg
         gSqg==
X-Forwarded-Encrypted: i=1; AL+hErGojPlcKOEDraPqsSUQnpdCWJ30/LU0TGcHH/gyaL7dS7gPDKxPc0vI7rfADbRmoxSBh9ziI12nN8xg4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhcnNxZJ13+UBIoRNnHcEYbBYfnek3cez8QL2QkO0h3VNL5vtZ
	+AaAwDUEXJk8miHqF/CD6Vr3XcN+ipqoOYl/2gq5AAwki7/lhxDxSzDFT3OGT52+sOE=
X-Gm-Gg: AZFdTZf3eJTm9xnPVKdhwfrTwHqpKFUqvisY47s/EbcKhdoJhCB9211md9HMLSfo4O+
	i+hY0pPO6ve38/NUKgQ8SIJxxfZ4UvSXRZFFgySh82/GGhUCp0sEdP7nSD4Eq8AmPDT39ySHcwC
	eMqk+bj7ad/ipx4f2iveJL8a0s2SIvR1ztiMxnLiMzsWOGkpfHfKP2/oETEIEXGzmygZMMNeYsZ
	+xAAbV3p83HPmbpoFhoUnR0dbG5eNWt9ZPLOC5DltIRO+kaMlzDPiuZKkHdCWLkapEbDs/riPXB
	0yRSsiX+NrIOC9ZYVGGaIQslzwerKTvbYd43RvWbVfCPSAC/nxdIH4EZH+244Z0MEcwiC/i8k7/
	2Hn+I9JtCVIDa87tIcclKvy3ixwEZZ751SmbhWhCBROnaOieluLav4fbVqAQUKTyDI9JUQ2HRXS
	P48kTsi9BU4l7/vW0E61aHNNgPrNRthCZBafdakGI/1l+MBb88ZiDIJfngdD0o4lNMwmR1RXFua
	JqENPwjEiUboLGevNncmTXgfmDgJ5MMbUIy/ILfz2P+PzViyVGXgTZjX2g2DQlVJtHmwkejBDDR
	t/ldmKo+9h0PNojc5BDPZtbsOO/ckqxsDyx90GHu0qS1/0zSZFoEuy++RI3yZK2mhzLieqb1cCY
	=
X-Received: by 2002:a05:6000:2503:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4d1eb030bc9mr23367456f8f.34.1796654918302;
        Mon, 07 Dec 2026 06:48:38 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4dbf82ff3adsm4045049f8f.19.2026.12.07.06.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:48:37 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Dan Scally <dan.scally@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ipu-bridge: Don't include <linux/mod_devicetable.h> in ipu-bridge.h
Date: Mon,  7 Dec 2026 15:48:30 +0100
Message-ID: <20261207144830.711745-2-u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3223; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=ptKZU1onlTMbwNOsOYzzgeGx/hU2r7zHxhwi49XIN7o=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFsc/jYNikBgj4hKDOTM0pP7AAxH3PpaPWtCL5 IWj/qDYJO+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbHPwAKCRCPgPtYfRL+ TgG7B/0dlEn6DjzhOIw9PeGQBN3Bc/H2lqWwdWEkXQ1skZFkHNXn84KKhfN8YdBWCIg9rprJ4rx aavDQgPzoWwwW+nO6SoeaHzmkYeLd1AA+QEYmUrnTfsfn2UKjo0wflx+Lj8BklfKx180ArJC2FQ V2aja9vqkV5UZAJ9e/6emptPycGPi2C8K6chXAQBa1beC2HPwwGS1aZAjdilVEhHHXBXYj9Plp0 WP30j+eeVeiJuwNR/v/zA4ZGJcn2yzQk0IU+BthKrptbp1wcZ5A5YZ9lsEkOjq2Sw0DRl6sUmrW KNS4v2Kz9GN66kKYYCKK2yGaXBtgL1Fcoc3iLoOLC2qrXYRy
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The consumers of <media/ipu-bridge.h> don't need all the *_device_id
that are provided by <linux/mod_devicetable.h> but only a handful of
them:

	$ grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" include/media/ipu-bridge.h $(git grep -l ipu-bridge.h) | sort -u
	drivers/media/i2c/cvs/core.c:acpi_device_id
	drivers/media/i2c/cvs/core.c:pci_device_id
	drivers/media/pci/intel/ipu3/ipu3-cio2.c:pci_device_id
	drivers/media/pci/intel/ipu6/ipu6.c:pci_device_id
	drivers/media/pci/intel/ipu6/ipu6-isys.c:auxiliary_device_id
	drivers/media/pci/intel/ipu-bridge.c:acpi_device_id
	drivers/media/pci/intel/ipu-bridge.c:dmi_system_id
	drivers/media/pci/intel/ivsc/mei_csi.c:mei_cl_device_id
	drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c:acpi_device_id
	drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c:dmi_system_id
	drivers/staging/media/ipu7/ipu7.c:pci_device_id
	drivers/staging/media/ipu7/ipu7-isys.c:auxiliary_device_id

All these get the structs they use via other headers:

	drivers/media/i2c/cvs/core.c: <linux/pci.h>
	drivers/media/pci/intel/ipu-bridge.c: <linux/dmi.h>
	drivers/media/pci/intel/ipu3/ipu3-cio2.c: <linux/pci.h>
	drivers/media/pci/intel/ipu6/ipu6-isys.c: <linux/auxiliary_bus.h>
	drivers/media/pci/intel/ipu6/ipu6.c: linux/pci-ats.h
	drivers/media/pci/intel/ivsc/mei_csi.c: <linux/mei_cl_bus.h>
	drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c: <linux/dmi.h> + <linux/acpi.h>
	drivers/staging/media/ipu7/ipu7-isys.c: <linux/auxiliary_bus.h>
	drivers/staging/media/ipu7/ipu7.c: <linux/pci.h> (via "ipu7.h")

So the include for <linux/mod_devicetable.h> can just be dropped. This
drops a bunch of build dependencies and gets us one step closer to
remove <linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 include/media/ipu-bridge.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/media/ipu-bridge.h b/include/media/ipu-bridge.h
index 3ef94c2b7678..c50e43bf8b07 100644
--- a/include/media/ipu-bridge.h
+++ b/include/media/ipu-bridge.h
@@ -3,7 +3,6 @@
 #ifndef __IPU_BRIDGE_H
 #define __IPU_BRIDGE_H
 
-#include <linux/mod_devicetable.h>
 #include <linux/property.h>
 #include <linux/types.h>
 #include <media/v4l2-fwnode.h>

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.0.rc1

