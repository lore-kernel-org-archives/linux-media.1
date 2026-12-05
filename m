Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458899;
	b=Cl1kTIo6oIkH/dSC/5PxpGjD1mHXZQ/gRKVVhP5L2SG9FmIuK7UVhXMYVrj5eNf1fv5e
	 jnkPy66eiE/VjiP1NINUqVOZ1Svpp5ZZRI+m+UKOOuhIbdzrRrmzji/UsW5o3Ps8Yg9cK
	 hORHAjZfG5J5v/uDtaOfA5f9W3HUNJTG5nbkQ8/PK2+/AaGed+VC0MImaigZEaO6fAHmQ
	 RU+lj+BnmrTS4lcNSaHBUnfsi3Bnu8e0RSGfjAgLuqUTwk4LYiddQAwQP3rpf08bwa4WA
	 gnHSemLNTYhtdtU30HXMy636D1s4gcv5VgnI6Na6advMsCbld+Tj0tr+JGrGsSwAc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458899;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=9BVXT6qlcUwOoScCZY4Nw/H/gN3IJstMp9+7g7IBfHQ=;
	b=icX3XIzEnpp7CiHd5GCVpMzvm/t6jwpxxeTjesH1GzVaWgtWnhE3gnzaSmgz488/9MOi
	 B8krU9vEW0o4rpLuOsq/RIP2jBra1d6v0J9bU5kq9x0sArs0x/jTuTlbBfBT0Yl2GxYNN
	 eRHctQcqucU0+ckE4u7kGgXfwN/fptH/t2us2ziufAXJc8cynpSlVphMYG/H4uXL8g0HL
	 XtSMLraB90bJhOuOxwv0GYexylgl2J76srba1sSM66IgwkrjhZVXhKyeeZlsMI84/6Omj
	 gfx68WqkIWchNbn+KMAAwEtIc6Pi8uavQNCODclfIFTD7Sf7Kb6Lnmu3lcRmn5pPJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XePiOGY5;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A978606A322;
	Sat,  5 Dec 2026 08:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A978606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XePiOGY5
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd31311d;
	Sat, 5 Dec 2026 16:21:29 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: crope@iki.fi,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cx23885: Fix potential stale I2C data after probe failure
Date: Sat,  5 Dec 2026 16:21:27 +0800
Message-Id: <20261205082127.3036928-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2454b417103a2kunmca12efc9716c1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThgYVk1ITk0eGElPThpPHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=XePiOGY57tIKrNBYsl6z37G+78UL15pSoxmD4f/hitrxld7da7FiZItHd/JRwRUXQ3+o6WzACsXWd+Z4hpFzMYhzbCkYJuN9dhP46jIyOTM6p/vJyhqyY2BKHIvxrgB7kV7tPdoe2RfE4tvQfA8zjv5YN4CgbUB0CIo7gI+jnp4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=9BVXT6qlcUwOoScCZY4Nw/H/gN3IJstMp9+7g7IBfHQ=;
	h=date:mime-version:subject:message-id:from;

I2C client creation can succeed even when its driver fails to bind. The
DVB setup error paths then lose the local client before recording it in
the port. Its platform data may point at configuration on the expired
setup stack, which a later reprobe can access.

Unregister each unbound demodulator, tuner or SEC client before unwinding.

This issue was found by our static analysis tool under development.

Fixes: a4569507039b ("[media] cx23885: Hauppauge WinTV-HVR4400/HVR5500 bind I2C demod and SEC")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/pci/cx23885/cx23885-dvb.c | 89 +++++++++++++++++++------
 1 file changed, 68 insertions(+), 21 deletions(-)

diff --git a/drivers/media/pci/cx23885/cx23885-dvb.c b/drivers/media/pci/cx23885/cx23885-dvb.c
index f240ccda40ed..d193a56b41ab 100644
--- a/drivers/media/pci/cx23885/cx23885-dvb.c
+++ b/drivers/media/pci/cx23885/cx23885-dvb.c
@@ -1825,8 +1825,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &tda10071_pdata;
 			request_module("tda10071");
 			client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-			if (!i2c_client_has_driver(client_demod))
+			if (!i2c_client_has_driver(client_demod)) {
+				i2c_unregister_device(client_demod);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_demod->dev.driver->owner)) {
 				i2c_unregister_device(client_demod);
 				goto frontend_detach;
@@ -1842,8 +1844,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &a8293_pdata;
 			request_module("a8293");
 			client_sec = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-			if (!i2c_client_has_driver(client_sec))
+			if (!i2c_client_has_driver(client_sec)) {
+				i2c_unregister_device(client_sec);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_sec->dev.driver->owner)) {
 				i2c_unregister_device(client_sec);
 				goto frontend_detach;
@@ -1863,8 +1867,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2165_pdata;
 			request_module(info.type);
 			client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-			if (!i2c_client_has_driver(client_demod))
+			if (!i2c_client_has_driver(client_demod)) {
+				i2c_unregister_device(client_demod);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_demod->dev.driver->owner)) {
 				i2c_unregister_device(client_demod);
 				goto frontend_detach;
@@ -1896,8 +1902,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &tda10071_pdata;
 		request_module("tda10071");
 		client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-		if (!i2c_client_has_driver(client_demod))
+		if (!i2c_client_has_driver(client_demod)) {
+			i2c_unregister_device(client_demod);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_demod->dev.driver->owner)) {
 			i2c_unregister_device(client_demod);
 			goto frontend_detach;
@@ -1913,8 +1921,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &a8293_pdata;
 		request_module("a8293");
 		client_sec = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-		if (!i2c_client_has_driver(client_sec))
+		if (!i2c_client_has_driver(client_sec)) {
+			i2c_unregister_device(client_sec);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_sec->dev.driver->owner)) {
 			i2c_unregister_device(client_sec);
 			goto frontend_detach;
@@ -1946,8 +1956,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &ts2020_config;
 			request_module(info.type);
 			client_tuner = i2c_new_client_device(adapter, &info);
-			if (!i2c_client_has_driver(client_tuner))
+			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_tuner->dev.driver->owner)) {
 				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
@@ -1982,8 +1994,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2168_config;
 			request_module(info.type);
 			client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-			if (!i2c_client_has_driver(client_demod))
+			if (!i2c_client_has_driver(client_demod)) {
+				i2c_unregister_device(client_demod);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_demod->dev.driver->owner)) {
 				i2c_unregister_device(client_demod);
 				goto frontend_detach;
@@ -2000,8 +2014,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2157_config;
 			request_module(info.type);
 			client_tuner = i2c_new_client_device(adapter, &info);
-			if (!i2c_client_has_driver(client_tuner))
+			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
+			}
 
 			if (!try_module_get(client_tuner->dev.driver->owner)) {
 				i2c_unregister_device(client_tuner);
@@ -2027,8 +2043,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &si2168_config;
 		request_module(info.type);
 		client_demod = i2c_new_client_device(&i2c_bus2->i2c_adap, &info);
-		if (!i2c_client_has_driver(client_demod))
+		if (!i2c_client_has_driver(client_demod)) {
+			i2c_unregister_device(client_demod);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_demod->dev.driver->owner)) {
 			i2c_unregister_device(client_demod);
 			goto frontend_detach;
@@ -2045,8 +2063,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &si2157_config;
 		request_module(info.type);
 		client_tuner = i2c_new_client_device(adapter, &info);
-		if (!i2c_client_has_driver(client_tuner))
+		if (!i2c_client_has_driver(client_tuner)) {
+			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_tuner->dev.driver->owner)) {
 			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
@@ -2074,8 +2094,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &ts2020_config;
 		request_module(info.type);
 		client_tuner = i2c_new_client_device(adapter, &info);
-		if (!i2c_client_has_driver(client_tuner))
+		if (!i2c_client_has_driver(client_tuner)) {
+			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_tuner->dev.driver->owner)) {
 			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
@@ -2123,8 +2145,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &m88ds3103_pdata;
 		request_module(info.type);
 		client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-		if (!i2c_client_has_driver(client_demod))
+		if (!i2c_client_has_driver(client_demod)) {
+			i2c_unregister_device(client_demod);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_demod->dev.driver->owner)) {
 			i2c_unregister_device(client_demod);
 			goto frontend_detach;
@@ -2143,8 +2167,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &ts2020_config;
 		request_module(info.type);
 		client_tuner = i2c_new_client_device(adapter, &info);
-		if (!i2c_client_has_driver(client_tuner))
+		if (!i2c_client_has_driver(client_tuner)) {
+			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_tuner->dev.driver->owner)) {
 			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
@@ -2188,8 +2214,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &si2168_config;
 		request_module(info.type);
 		client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-		if (!i2c_client_has_driver(client_demod))
+		if (!i2c_client_has_driver(client_demod)) {
+			i2c_unregister_device(client_demod);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_demod->dev.driver->owner)) {
 			i2c_unregister_device(client_demod);
 			goto frontend_detach;
@@ -2206,8 +2234,10 @@ static int dvb_register(struct cx23885_tsport *port)
 		info.platform_data = &si2157_config;
 		request_module(info.type);
 		client_tuner = i2c_new_client_device(adapter, &info);
-		if (!i2c_client_has_driver(client_tuner))
+		if (!i2c_client_has_driver(client_tuner)) {
+			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
+		}
 		if (!try_module_get(client_tuner->dev.driver->owner)) {
 			i2c_unregister_device(client_tuner);
 			goto frontend_detach;
@@ -2238,8 +2268,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &a8293_pdata;
 			request_module("a8293");
 			client_sec = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-			if (!i2c_client_has_driver(client_sec))
+			if (!i2c_client_has_driver(client_sec)) {
+				i2c_unregister_device(client_sec);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_sec->dev.driver->owner)) {
 				i2c_unregister_device(client_sec);
 				goto frontend_detach;
@@ -2255,8 +2287,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &m88rs6000t_config;
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(adapter, &info);
-			if (!i2c_client_has_driver(client_tuner))
+			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_tuner->dev.driver->owner)) {
 				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
@@ -2280,8 +2314,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2168_config;
 			request_module("%s", info.type);
 			client_demod = i2c_new_client_device(&i2c_bus->i2c_adap, &info);
-			if (!i2c_client_has_driver(client_demod))
+			if (!i2c_client_has_driver(client_demod)) {
+				i2c_unregister_device(client_demod);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_demod->dev.driver->owner)) {
 				i2c_unregister_device(client_demod);
 				goto frontend_detach;
@@ -2299,6 +2335,7 @@ static int dvb_register(struct cx23885_tsport *port)
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(&i2c_bus2->i2c_adap, &info);
 			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				module_put(client_demod->dev.driver->owner);
 				i2c_unregister_device(client_demod);
 				port->i2c_client_demod = NULL;
@@ -2339,8 +2376,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2168_config;
 			request_module("%s", info.type);
 			client_demod = i2c_new_client_device(&dev->i2c_bus[0].i2c_adap, &info);
-			if (!i2c_client_has_driver(client_demod))
+			if (!i2c_client_has_driver(client_demod)) {
+				i2c_unregister_device(client_demod);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_demod->dev.driver->owner)) {
 				i2c_unregister_device(client_demod);
 				goto frontend_detach;
@@ -2358,6 +2397,7 @@ static int dvb_register(struct cx23885_tsport *port)
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(&dev->i2c_bus[1].i2c_adap, &info);
 			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				module_put(client_demod->dev.driver->owner);
 				i2c_unregister_device(client_demod);
 				port->i2c_client_demod = NULL;
@@ -2397,8 +2437,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2168_config;
 			request_module("%s", info.type);
 			client_demod = i2c_new_client_device(&dev->i2c_bus[0].i2c_adap, &info);
-			if (!i2c_client_has_driver(client_demod))
+			if (!i2c_client_has_driver(client_demod)) {
+				i2c_unregister_device(client_demod);
 				goto frontend_detach;
+			}
 			if (!try_module_get(client_demod->dev.driver->owner)) {
 				i2c_unregister_device(client_demod);
 				goto frontend_detach;
@@ -2416,6 +2458,7 @@ static int dvb_register(struct cx23885_tsport *port)
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(&dev->i2c_bus[1].i2c_adap, &info);
 			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				module_put(client_demod->dev.driver->owner);
 				i2c_unregister_device(client_demod);
 				port->i2c_client_demod = NULL;
@@ -2458,6 +2501,7 @@ static int dvb_register(struct cx23885_tsport *port)
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(&dev->i2c_bus[1].i2c_adap, &info);
 			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
 			}
 			if (!try_module_get(client_tuner->dev.driver->owner)) {
@@ -2499,6 +2543,7 @@ static int dvb_register(struct cx23885_tsport *port)
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(&dev->i2c_bus[1].i2c_adap, &info);
 			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
 			}
 			if (!try_module_get(client_tuner->dev.driver->owner)) {
@@ -2532,8 +2577,10 @@ static int dvb_register(struct cx23885_tsport *port)
 			info.platform_data = &si2157_config;
 			request_module("%s", info.type);
 			client_tuner = i2c_new_client_device(&dev->i2c_bus[1].i2c_adap, &info);
-			if (!i2c_client_has_driver(client_tuner))
+			if (!i2c_client_has_driver(client_tuner)) {
+				i2c_unregister_device(client_tuner);
 				goto frontend_detach;
+			}
 
 			if (!try_module_get(client_tuner->dev.driver->owner)) {
 				i2c_unregister_device(client_tuner);

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
