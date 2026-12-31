Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737884;
	b=vetLtfDm12bk3hgttsyRmzX2gbgHzc9L/CMZWWWcpB7gsl0tUXaplMVguUQ5oHcYbK9a
	 oZLaqLRL9aItnrFAqxK9IlcaZKMOxVm+npgF8jvK/wOy/CFfucdqRBdLS0x+JjxR6Uiq9
	 WoJx9EqPc0iXhiWRczqmzNO50vVMe4ANXtRsSbuWujVJWGmrIQkoFNDKHtis0RgsUIf+e
	 Iv5EGuM0oNPJu7MVUnT+hW2At7jdvOj5gcpj7CBewWZS0SwBQvGyFIZUQc8x3uxtuYmu/
	 mZf2NzjURhg7c4vNDaN4rgk2WTktO8n2xma3f4uhmOOvAYqzkxkrblYBZHYrFWNq99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KUwD5qpecrQTShl39/608eP5v+JTVhKnqscg6nNZQ/I=;
	b=isohU0JduZez06ZwL2wAp4++DI1prbgB7LDQ1QRIJQXFXD6pvaS9PMQx12xknJcdJWKF
	 192M45M7Mh4+augibbqYrc2jVeOLNpI8n+3lH3602i6NDtyO7WUkoORuvQDu3SaJVoQHM
	 MKVl4nQdSQjfuru9u1Hz5/aYWKC3iQ5ygevXmTA4O2PZ7bax0X8+QleZIYUh2JwcOxShC
	 TzKitdDHP4SRWo+G8hqe4yrjjTLOs9qCAmtNQ8mXHx9oQPB5jyUVgpaRDbl78pDwD3djW
	 x9/0ZM9hK81eB+ORRfzkb84DMVIxGqe8Vacrn3CgL6Lqi1ADrx8SALU5Gurj/Eg2vIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rVSy1Ph;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BD3606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 17:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rVSy1Ph
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c36fa0so7204624a34.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 09:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737883; x=1799342683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUwD5qpecrQTShl39/608eP5v+JTVhKnqscg6nNZQ/I=;
        b=0rVSy1PhYzrnnvyPLvgWtR3K3eS0vCRJBdNawWUVUb0AQvHfkpYyoBCf/Pbm52gPN6
         0RjvE9UKKbLqT5cLcwLmsc8sZzOs74msNsBiKKqVDhZDmXhWs9Mkz3lqBVEQQrMZonNH
         km3mT3HT6/9TGUlDq3jYWGV4beISuRzsMDROENZXGqdz10rGR330g3X2UurchxtRfsnC
         QQ79KLHpbZ+i+FTBGgwgrK5rRJrLdNnIAe1//FgELwMymmreO2cxUlmqER7XPwo2khnB
         o5uU6p6KeoiAiCC1hYLVcPEPnTLp5pbQ58GnPTzMwXDpFOwKHW+kzqgBtUK+ZFSyWpix
         3iag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737883; x=1799342683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUwD5qpecrQTShl39/608eP5v+JTVhKnqscg6nNZQ/I=;
        b=oH/bO8hc4D45gm2dw4UTuU+4FPiDTjDr8axb9Kc1L+hXOc1S0LiItvSoNMuUH3SF89
         xvAzNhiWZ7RxiX4MyG1h8C0G0JOKHND7lEokvkJOb5ZweO9IFGQwU+IgxgmUO8AGSnNi
         SPve+upwEKCngzPPVwlj7nzSr47/mBDozS56qDAO2h/KrniEdv2TlrQTUt7KC6ucBrXK
         3erAtMcYwPSO3345feUh3f4QhAPfna3N72/sWZwGZv6BTx4p9vbu6BlhQAF8aKR4PhY7
         xrdWjhbL4M0ZPXls9q8aHZrf64KcJmdWcXpcbWe3jb5BesvSAirnkhwnYk4lvKOFtYe9
         f02Q==
X-Forwarded-Encrypted: i=1; AL+hErFH+MYXKrUd6Mopjv5Wm+yc4Cvy1X9wqgPDwYDs6guRjZuA87JV5zg4NLSRI039E5amcHaJGJu5Oi05vw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMCrZPnj9Bd3DLxL/Ns3oaP1YsAW/cUqefFwggvQRqiec+b8AT
	YRVyvJaF5NJ+AZhb9XF9U6CPskQUBRaYGt82j8w1ypgMtnR3uSAac9Mj
X-Gm-Gg: AZFdTZeNGFCMnbwcIZ8fcGaRdobaUJfxeR2vn1DC3CPpmsPKwD2+bZa2e0WSknd/9XB
	3Ynaauz+U16xS/caZtmth53V0Sr0+YrXP+AL/nX0eijaAW1eiiU9qMLS4F6LpDN/43QFO7vQFrS
	K87bT8qr07n49W8j9sX97Wk44tsl6XMWrXIK6BdiWHGAANIJ7N+3HIYs3qofqmRu5NA/W8JANxR
	14J2NqlenBAz9pG4IfdvR6PFNTttqSmrUIdQc8+I6+90waKCaRAHSG3732AKSQTh/Te9RL4wQpg
	v5lqW1Gy2bBogo4Df7HqQSjn7UEBhNNbAwHkfVg+5hjTChkrsWHKQnNiKrZEpyYzvXGNvzzj1Py
	Rj0CvCUL6ixohpJ9jQgHJ4wyIhhS2dr5cOI+0F2n7YdCSTyH1BZV+LT70J/Nyavf/tPMpNZpmHP
	/bmpw1/OdQDhoGNSsw7N1K57tBIWCODWWWzQv+AyDZ5sF8Eq4/lB15lp6P49QeCUTRuTgCZP8s+
	KK5xLsHmVSFILxCuPRSV6AxafV64YtdOvIP1LpU1GaYicAxAQFMuV4UbqiqYk+QP5QYawA1A4pQ
	2T3+MayIL/hMyAGgkGDTUuLroj02gNMddOYY/mhRMs09E/oAHQITh2KTRREV6BVq
X-Received: by 2002:a05:6830:6414:b0:866:78a9:d719 with SMTP id 46e09a7af769-8668404d7f2mr18625333a34.13.1798737883188;
        Thu, 31 Dec 2026 09:24:43 -0800 (PST)
Received: from PANARCH.guest.local ([173.240.86.229])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm35516052a34.4.2026.12.31.09.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:24:42 -0800 (PST)
From: Jacob Robertson <jdrober98@gmail.com>
To: dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: int3472: Add board data for Panasonic CF-33 Mk1
Date: Thu, 31 Dec 2026 11:24:41 -0600
Message-ID: <20261231172441.3932-1-jdrober98@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Panasonic CF-33 Mk1 is missing board data for the TPS68470 PMIC. This is required to power the OV8858 rear camera sensor and DW9714 VCM. Add table entries to configure the regulators and GPIOs.

Signed-off-by: Jacob Robertson <jdrober98@gmail.com>
---
 .../x86/intel/int3472/tps68470_board_data.c   | 108 ++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/tps68470_board_data.c b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
index 3710b485e0f0..4e8b94df199c 100644
--- a/drivers/platform/x86/intel/int3472/tps68470_board_data.c
+++ b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
@@ -364,6 +364,88 @@ static const struct tps68470_regulator_platform_data intel_nvl_tps68470_pdata =
 	},
 };
 
+/* Settings for Panasonic CF-33-1 Rugged Tablet */
+
+static struct regulator_consumer_supply int3477_core_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dvdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply int3477_ana_consumer_supplies[] = {
+	REGULATOR_SUPPLY("avdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply int3477_vcm_consumer_supplies[] = {
+	REGULATOR_SUPPLY("vcc", "i2c-INT3477:00-VCM"),
+};
+
+static struct regulator_consumer_supply int3477_vsio_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dovdd", "i2c-INT3477:00"),
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_core_reg_init_data = {
+	.constraints = {
+		.min_uV = 1200000,
+		.max_uV = 1200000,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_core_consumer_supplies),
+	.consumer_supplies = int3477_core_consumer_supplies,
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_ana_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_ana_consumer_supplies),
+	.consumer_supplies = int3477_ana_consumer_supplies,
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_vcm_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_vcm_consumer_supplies),
+	.consumer_supplies = int3477_vcm_consumer_supplies,
+
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
+	.constraints = {
+		.min_uV = 1800600,
+		.max_uV = 1800600,
+		.apply_uV = true,
+		.always_on = true,
+	},
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_vsio_reg_init_data = {
+	.constraints = {
+		.min_uV = 1800600,
+		.max_uV = 1800600,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_vsio_consumer_supplies),
+	.consumer_supplies = int3477_vsio_consumer_supplies,	
+};
+
+static const struct tps68470_regulator_platform_data panasonic_cf33_1_pdata = {
+	.reg_init_data = {
+		[TPS68470_CORE] = &panasonic_cf33_1_tps68470_core_reg_init_data,
+		[TPS68470_ANA] = &panasonic_cf33_1_tps68470_ana_reg_init_data,
+		[TPS68470_VCM] = &panasonic_cf33_1_tps68470_vcm_reg_init_data,
+		[TPS68470_VIO] = &common_tps68470_vio_reg_init_data,
+		[TPS68470_VSIO] = &panasonic_cf33_1_tps68470_vsio_reg_init_data,
+	},
+};
+
 static struct gpiod_lookup_table surface_go_int347a_gpios = {
 	.dev_id = "i2c-INT347A:00",
 	.table = {
@@ -406,6 +488,15 @@ static struct gpiod_lookup_table intel_nvl_tps68470_gpios = {
 	}
 };
 
+static struct gpiod_lookup_table panasonic_cf33_1_int3477_gpios = {
+	.dev_id = "i2c-INT3477:00",
+	.table = {
+		GPIO_LOOKUP("tps68470-gpio", 9, "reset", GPIO_ACTIVE_LOW),
+		GPIO_LOOKUP("tps68470-gpio", 7, "powerdown", GPIO_ACTIVE_LOW),
+		{}
+	}
+};
+
 static const struct property_entry int3472_tps68470_daisy_chain_gpio_props[] = {
 	PROPERTY_ENTRY_BOOL("daisy-chain-enable"),
 	{ }
@@ -464,6 +555,15 @@ static const struct int3472_tps68470_board_data intel_nvl_tps68470_board_data =
 	},
 };
 
+static const struct int3472_tps68470_board_data panasonic_cf33_1_tps68470_board_data = {
+	.dev_name = "i2c-INT3472:05",
+	.tps68470_regulator_pdata = &panasonic_cf33_1_pdata,
+	.n_gpiod_lookups = 1,
+	.tps68470_gpio_lookup_tables ={
+		&panasonic_cf33_1_int3477_gpios,
+	},
+};
+
 /* Settings for Dell Latitude 5285 2-in-1 */
 
 /*
@@ -692,6 +792,14 @@ static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 		},
 		.driver_data = (void *)&dell_5285_tps68470_board_data,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Panasonic Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME,"CF-33-1"),
+		},
+		.driver_data = (void *)&panasonic_cf33_1_tps68470_board_data,
+
+	},
 	{ }
 };
 
-- 
2.98.0

