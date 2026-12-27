Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367388;
	b=1EBkRt1y0WQ9nb0/vV19wtd4g7VmCYbPJqT+MdB7l9K5DGjKTZQCH7ASAv3wph7saBx6
	 H32ZsY62u3rnpG6ESpFxA+SvSzBcn8X3LebP6ovqQ30ILAQzR2vOJ9CDO+PJcoTsrcujc
	 G9S+xjOIxTF5brmWqJleeF6gMf07y00XmcpXOCGQsBLWRH9zszNsD+Eykf7Y+LlT/PI1x
	 vjyaGPHBnw5Pk0/dkLz/e271KuqiIT4Fdv+tfmldp5AOqHll1XZ4j1O4T/V8/iMF4nRfU
	 HimceW2tnG731hQRQ0dQvu+dJWKsDrazEkzGt5oC3aAKGlw+MhwOnx7V22CZu1weXfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367388;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XJJN6sL6hCCXf6Ik0ty7n0jSvyVdRM/+n2Y+2h6CPGE=;
	b=3W4PUw4NJDpuMAfQ74TE5i9NfKrFCFqiRwDetuqolCK00/GbSajtBmIwnWKan84EZO1V
	 okuFn8RCL/AH2H6A6Uf2DMhwKNW57gsk1N537dtyuq+9SnIsCSR+dxpSvOu/ED6MFFNnC
	 steNSmIJ7DqCiwxMkT2wjZC9+37TymrG8fVXFxgh2x01V838cPxcWQ4uVG/vuuTvOpNcL
	 1swNMigG9Vyo6FwyQ8KLBlj6xkqAL2JpDuQO3An4tDkPl92T6NBkmRq/irtvLe5OY/zs8
	 I7Hk6e8eKMzlzk+UTOiiAlcIR0wwZ9A/kIUOcyNAewU585fl4/cmNgcOztFMbjor9rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NgdR07a+;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED25606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 10:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NgdR07a+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798367388; x=1829903388;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XJJN6sL6hCCXf6Ik0ty7n0jSvyVdRM/+n2Y+2h6CPGE=;
  b=NgdR07a+SGclyzR9dxFjij5hOJutkJv7PrA30UmJtTSqkRJ/l8tNhy9j
   qmJaZLXt8HbRa7fyVamGT3NjaquXuClbSO0xPxP9G0RPFqk6sj1flzUZn
   YwP3EfzM6YKBUVJoj3gN91S0IsBzBiUEWFj2ezqeijrnQJk9xoHRtFUPH
   fGV1NefPcvFsKjaouxrtv1yQ4LJJ73wO6S4syZ6fytUF8TcGW0HBxK+Sr
   0OSQ7d8ox1w8JxNU2CBT6hSZgwnZo1eUP7bYzoLDiHnQtCY7xqGL9Yj7d
   dQIjHl2Vg2fzmwiyfpJGUc1L4Dg0lO4Nl8RoWBCMxRlv7SET0mnyRdRpa
   A==;
X-CSE-ConnectionGUID: QE36bt5BR+2C4I8PsMK+bw==
X-CSE-MsgGUID: 9EXulTzvRJKsrs3Fj7KehQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7275229"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7275229"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 02:29:47 -0800
X-CSE-ConnectionGUID: Gcyy03TIRMuZHEs+8mptTQ==
X-CSE-MsgGUID: 12v3EliOQ6mg01tUoAxK+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="17831124"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 02:29:46 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id A1276121B10;
	Sun, 27 Dec 2026 12:29:51 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xhlVe-00000001Fjn-34yF;
	Sun, 27 Dec 2026 12:29:50 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Subject: [PATCH 1/1] media: ds90ub913: Drop OF dependency
Date: Sun, 27 Dec 2026 12:29:50 +0200
Message-ID: <20261227102950.298816-1-sakari.ailus@linux.intel.com>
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
Content-Transfer-Encoding: 8bit

The ds90ub913 driver only depends on OF in assigning OF specific struct
gpio_chip fields. Put the assignments behind #ifdefs and drop the driver's
OF dependency and so allow compiling and using it without CONFIG_OF
set.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/i2c/Kconfig     | 2 +-
 drivers/media/i2c/ds90ub913.c | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 25fca08fcaab..3a512b528daa 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -1869,7 +1869,7 @@ menu "Video serializers and deserializers"
 
 config VIDEO_DS90UB913
 	tristate "TI DS90UB913 FPD-Link III Serializer"
-	depends on OF && I2C && VIDEO_DEV && COMMON_CLK
+	depends on I2C && VIDEO_DEV && COMMON_CLK
 	select I2C_ATR
 	select MEDIA_CONTROLLER
 	select GPIOLIB
diff --git a/drivers/media/i2c/ds90ub913.c b/drivers/media/i2c/ds90ub913.c
index 09dff471c46f..04654e9d4f1a 100644
--- a/drivers/media/i2c/ds90ub913.c
+++ b/drivers/media/i2c/ds90ub913.c
@@ -208,6 +208,7 @@ static int ub913_gpio_set(struct gpio_chip *gc, unsigned int offset, int value)
 	return ub913_gpio_direction_out(gc, offset, value);
 }
 
+#ifdef CONFIG_OF
 static int ub913_gpio_of_xlate(struct gpio_chip *gc,
 			       const struct of_phandle_args *gpiospec,
 			       u32 *flags)
@@ -217,6 +218,7 @@ static int ub913_gpio_of_xlate(struct gpio_chip *gc,
 
 	return gpiospec->args[0];
 }
+#endif /* CONFIG_OF */
 
 static int ub913_gpiochip_probe(struct ub913_data *priv)
 {
@@ -236,8 +238,10 @@ static int ub913_gpiochip_probe(struct ub913_data *priv)
 	gc->get_direction = ub913_gpio_get_direction;
 	gc->direction_output = ub913_gpio_direction_out;
 	gc->set = ub913_gpio_set;
+#ifdef CONFIG_OF
 	gc->of_xlate = ub913_gpio_of_xlate;
 	gc->of_gpio_n_cells = 2;
+#endif /* CONFIG_OF */
 
 	ret = gpiochip_add_data(gc, priv);
 	if (ret) {
-- 
2.47.3

