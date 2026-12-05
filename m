Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469751;
	b=Z5gLwZbxbg8EcDzQjfpI8IRfrlCv5VbfsT6r/MH6NZiyIRFqjO5nhd8w4sY+u/Q/Wi6p
	 iS1OPgDekECd5FPiNcei3X5v3YjQCX63Vt/99RH7NsHo6LZsiV78jPMX7WecBi0Vk3Y/q
	 0MQwP7PTAH/8pMct/+5Kcw/nbP+WPCmvLLAzz0ZUIXTTik3AjDG1EynMDgGezVZHvGAkE
	 s9e+FoFNt55lTvTUUaZALUvggVOliNR625CwbHqBCuds1QPJ0z0O8cUIPwwAKnWNIHqP6
	 ew0FpBng+o68zDancYfoVRNkhajHpYX5GPlojDB9bYfTSEeEwge/8qGX5KC8uHQNTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0P/1/n10kEkqiBR6G4j+siwJf27yu2tG3UqAjSp8rF8=;
	b=iPDwVj7EiVjZB88URQTcrZaCHlpqE5PeNRHYf+jJHnGzVpn6664eHBZXfRUfSTjYNgAD
	 Htf7Y5P3Q9x77ulaAi3d55JJe8oOI5RqWlca3Yx3e9S6DjwLREnM3PlrZjiaQoF7gIJxB
	 5YNaI2yts+PV9zOkbrnmWbnYPx8RPdEGjyUDqRt6O7BbGJB5fSPPq3qw/1fAH3SoNauiS
	 1b1pWGTrPXIFyffGExS3G+MP4AZ4AyuRnuhDS2lp5myk1aBwgqVFwLCHlYx42AxWS3kqH
	 VNfE2EzATFAWF7Sizul5qJ6pUVpwDHTa9thRV/2mQrpcHgrXkoyplsD2WKzIGjANUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jxkbnxjb;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF2A606A33E
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 11:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF2A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jxkbnxjb
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1064166a91.2
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 03:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469750; x=1797074550; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P/1/n10kEkqiBR6G4j+siwJf27yu2tG3UqAjSp8rF8=;
        b=Jxkbnxjb/Nk/8VnuLnKJdrZY0BCRW2XAn23mhzCp5wQxSxK7n7sgE0vQeF2lWb+IU4
         GSWb8vJk5miau3vaIpTg+fpmOVvTCheGUsalvEWTBWDyflo9brZp7ms2yjmEn+pxjk3e
         bhnjmd3Xz2T1GBdx7S5CNMQEojmDfEWT39faq3/xjZf5PJMJpK8pXRt3rUjBB5ur/09Q
         Wh3ZvuDIbYZFKlwo0LkHiI95AOxAwM/aoYcWHHE8B4/LrqXFRoyvBUMwxABDA8rYONyr
         LOGiVaqVHyHEfKkctw1TSBSmSZ7OPfwzRU7ygD5tTA2/jKGpVXxHaT6K63CtmVEAjuoN
         6i3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469750; x=1797074550;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0P/1/n10kEkqiBR6G4j+siwJf27yu2tG3UqAjSp8rF8=;
        b=Lj/+L71W5Kn6RETc6rntqsqNOIi5SiTZ9HNWC7MFiQHfqrAQ5cvO84ATx0AIUD/pK3
         LYQYhUgJu0TqTJrNVJ+jiuPCN1YgRFShpfshBqXrKAxtdrc1h69kdv/66BMXz7xqEDDU
         lsSPqBaZbTkR7jTD/uW2/FAmfTWWzcG4p93mc3tVuE9jTE6iQbn5td9Yjee99clNRL4T
         iTfn7tKo70O3ZOwG1M8MRcOlvBbpetMBtDVwADtCceNBandQEKAKcsMpKXUTer+jhH3a
         8BKMu5zIp3U6zGfq/WgUXQoA6D7ZkbsUiFfqKkJzB3Gt1HIzDXDrxD0yt5mOO1CS0wvR
         veFA==
X-Forwarded-Encrypted: i=1; AL+hErGFMylER1cFGQ+ntSTLPnJP+Z8Br8r4Opt0UOHo48snKpbOjm1nhBfmQKchjBfI92FWem3C6GFQ9pxAXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFECXGMhSE+DZWkXs2xXJXnp1AaDeWkh9yHrH4wCjxzMPRNUTV1
	q4Uawsi+fN5SXKrku+Jz1Mc9VUbw9zB8jcWLSkauw+zyCTTPyxdZREWM
X-Gm-Gg: AZFdTZetlsNWKSO+iT2qXgZzvVMGRAnFUHI/C9S4zFssWPtO9q/aOnoHFGK29yyFu6f
	yV17xGmvJ9a1WK1GSzfdRYfXZCXFXtrwsUand2NHhUNc5m3BkkO7hgGrzpsSa9Ua52WNLTNfoRV
	newYaXeqAQz+c8tWf2NS/WzBgsBgMc5oXQNPCbPXTiLnqT9vxExBMGojKulcVeBtii7IPxSNM19
	SnWb7kr8bXiwHPVQ9mZNbR+uvNNyoIuaRDmelWd2TkIRRLYn5UgVkUqqw7nrimR4z0K31RqzHfs
	oXeKzHb2j13PcbMgJKydKJMhOXAVMuFlqxVB2hNtOBHURm0yV/8T6SXjVV9h8cQxRXVPjxE3m0t
	3Ffa4HFAYqq1hddaHCXptXGPkwBmUz1R5mr62RqHjywGJxbURmWsnph9fKEMuwj//Zbq+ZMxa86
	kxi/ikrv4QoNMQ7ugFXqEnt8mr/mYdXMUX20GCUDUaYAJnqWKEYCaGW7becY86tr7eO0SgKJTHO
	cj1sVrqwRoxGKMxzvZDo9jkliKAEver3xhh1rveLp/lHolSzsOyDNougwrnvXFR+J8WDdSU3tWf
	lBGEQxGKGQDATsQD8CLcqzuS5EAa97EShKseR/cbhQN8AI5jYF5ITDrPIiRJs6e3242vgopE+GY
	QyUxpUJKHuhN4419lrtOEB6CDNJs8RmRm9Os/Bw==
X-Received: by 2002:a17:90b:2682:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b5e047a456mr4560489a91.0.1796469750538;
        Sat, 05 Dec 2026 03:22:30 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm2052223a91.4.2026.12.05.03.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:22:30 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: [PATCH] media: ov2740: release OTP buffer after NVMEM removal
Date: Sat, 05 Dec 2026 11:22:29 +0000
Message-ID: <179646974929.118577.2587417512317364517@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: yusuhao <2025461029@korea.edu>

The OTP buffer is allocated on the first NVMEM read and retained as a
cache.  It is allocated with kzalloc(), while the containing nvm_data
structure is managed by devres, so the buffer is not released when the
sensor is removed.

Register a devres action before registering the NVMEM device.  Devres
releases actions in reverse order, so the NVMEM device is unregistered
before the cached buffer is freed.

An AI assistant found this leak and drafted the fix.

Fixes: 798f1a6b0efc ("media: ov2740: only do OTP data read on demand from user")
Cc: stable@vger.kernel.org
Signed-off-by: yusuhao <2025461029@korea.edu>
---
 drivers/media/i2c/ov2740.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index 31513d1524a3..f0e984cfd68a 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -936,6 +936,13 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 	return ret;
 }
 
+static void ov2740_free_otp_buffer(void *data)
+{
+	struct nvm_data *nvm = data;
+
+	kfree(nvm->nvm_buffer);
+}
+
 static int ov2740_start_streaming(struct ov2740 *ov2740)
 {
 	const struct ov2740_reg_list *reg_list;
@@ -1254,6 +1261,7 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	struct nvm_data *nvm;
 	struct regmap *regmap;
 	struct device *dev = ov2740->dev;
+	int ret;
 	struct nvmem_config nvmem_config = {
 		.name = dev_name(dev),
 		.dev = dev,
@@ -1279,6 +1287,10 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	nvm->regmap = regmap;
 	nvmem_config.priv = nvm;
 
+	ret = devm_add_action_or_reset(dev, ov2740_free_otp_buffer, nvm);
+	if (ret)
+		return ret;
+
 	nvm->nvmem = devm_nvmem_register(dev, &nvmem_config);
 	if (IS_ERR(nvm->nvmem))
 		return PTR_ERR(nvm->nvmem);
