Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568009;
	b=qH//5TOeE7Qyo70LYvuA0b7DlFE0z1O4DKpKUdSbQVaXIqoRDyoCf1+SzGpODXtcpk98
	 U24A2Sg8hHyL/uyIh6QE/ZqXQjSBCzj7ifncHCPxy4G4bm66HpncILM3rQfrGyoHFiBjm
	 Tnta/Nkw4IV+mqwR+a6CVwIleDtl4BlfR7o3OvdIlXqwooJgC8+zp4k9ruMLx5ImnzP+n
	 ZDzc8n6YlVA+Pn5pFIkvfK64csKvyEXA9V/L72r/3bCScGLcZ3LVWMNVV6m9VACUTkiHK
	 t3V0kqBXFWMxarAFVaFfOUXOE/Rr8Lfo1GByu55iplTK5LTBXjC3topls7cYtJsnYeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:Content-Language:References:To:Cc:From:Autocrypt:
	 In-Reply-To:X-Forwarded-Message-Id:Content-Type:
	 Content-Transfer-Encoding;
	bh=3R6GGEi9YUF1XpQ8A2qHNNcucg+KzP5q+Tg/751fPCg=;
	b=DGDekrmOflM7XiHtVHEz6d7XIK0joenniWbGdtlXP65XAAcObgSu3NeTSv9tyaOwsxbL
	 apzZyoWawskA+5OOz9v5rfi27XRcmfhOk0Zx48Hg5ou7gJtflAW/wfzZhmlb1nSbsce0K
	 SPA9Q5gSuFc/aQM+6RF9zOUPKQMGV4b1fNkJNOqrWuhOYp9FxXkGCkn5Lkq4ouO5uwhYQ
	 qrSDY+4IxDIbj4zPMhidoObGwoIgcVQ0nMmlI1f0RBMkfDBnJCuBxefkZslPreKRuwDCD
	 p5v0NaALCmLejpEqQjTwwWzGn92x0xrLP+oZK38ayxj0GBM2zSo05r2xexOtdh1+QuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=EEe0HXQh;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73420606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73420606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=EEe0HXQh
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id CA9AE240101
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 05:26:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797568006;
	bh=3R6GGEi9YUF1XpQ8A2qHNNcucg+KzP5q+Tg/751fPCg=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:From;
	b=EEe0HXQh0fs/bZgZ+RZ61K3hOx2vw8DIeJ3DM91lyHbplkt9xB17+cbDLtj0gvPiN
	 heGhwqbdRUJLjvbxJulfCzLJ9SDUahEIwLDMIMAIyppfI85vCJJaRSJ/vN+nwCTtA2
	 9tfytifYRQRcQQ+pMBdlVMbmfmCHl4hEJTcdEYvwuQrPM7qktZwKf9zcN6QKWp9vvK
	 KvhtWvJWyCEml95lzh6+KXqowLKKYxYA8IOAEjmvNjf4hUTd6/STOH5O2jIXUHIiwc
	 SVBfGntL8/slMHeWeLL2lF2a3jCa3wyx/UD+mtzKGFG4xh7LTcGwxuIf3N8FOS/1a5
	 evjKMqhh2yu0g==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jrF3V06RTz9rxG;
	Fri, 18 Dec 2026 05:26:45 +0100 (CET)
Message-ID: <0df96e27-1c96-4297-9e8e-bfbd7a126b5f@posteo.net>
Date: Fri, 18 Dec 2026 04:26:46 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Fwd: [PATCH] bttv and saa6588 module fixes Author: Sam Harry Tzavaras
 <fantomsam@posteo.net>
Content-Language: en-US
References: <fef6d386-a31c-4002-8439-d9e4ec1d7631@posteo.net>
To: mchehab@kernel.org
Cc: linux-media@vger.kernel.org
From: Sam Harry Tzavaras <fantomsam@posteo.net>
Autocrypt: addr=fantomsam@posteo.net; keydata=
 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
In-Reply-To: <fef6d386-a31c-4002-8439-d9e4ec1d7631@posteo.net>
X-Forwarded-Message-Id: <fef6d386-a31c-4002-8439-d9e4ec1d7631@posteo.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit




-------- Forwarded Message --------
Subject: 	[PATCH] bttv and saa6588 module fixes Author: Sam Harry 
Tzavaras <fantomsam@posteo.net>
Date: 	Fri, 18 Dec 2026 06:24:30 +0200
From: 	Sam Harry Tzavaras <fantomsam@posteo.net>
To: 	hverkuil@xs4all.nl
CC: 	mchehab@kernel.org



Hi.
I start a hobby project, with target to add RDS reception capability to 
an old PCI card (Hauppauge 38074).
However I notice that the module (bttv) of Linux kernel have some bugs 
that need to be fixed.
One of them is that the bttv module have a parameter called 'saa6588' in 
the info list, but it's not exposed out.
And also that the saa6588 module configure (aka reset the decoder) the 
RDS IC only at get tuner info only,
and not on any tuner's frequency change.
I make some changes on both modules files, that correct those issues.

My project repo: https://gitlab.com/fantomsam/saa6588_addon

-- 
BR
Sam Harry Tzavaras

Following the kernel patch:

 From 26b2dd4cd37a70564f079afe1fd9ad7e5b8f706a Mon Sep 17 00:00:00 2001
From: Sam Harry Tzavaras <fantomsam@posteo.net>
Date: Fri, 18 Dec 2026 03:05:48 +0200
Subject: [PATCH]  Author:    Sam Harry Tzavaras <fantomsam@posteo.net>

Add some modification for make saa6588 module available to be force loaded.
The following modification done:
bttv module's revision increased by one.
saa6588 parameter of bttv module exposed.
Add version to saa6588 module.
Made a helper function on saa6588 module that reconfigure the IC in every frequency change.

  On branch saa6588_fix
     modified:   drivers/media/i2c/saa6588.c
     modified:   drivers/media/pci/bt8xx/bttv-cards.c
     modified:   drivers/media/pci/bt8xx/bttv-driver.c
---
  drivers/media/i2c/saa6588.c           | 9 ++++++++-
  drivers/media/pci/bt8xx/bttv-cards.c  | 1 +
  drivers/media/pci/bt8xx/bttv-driver.c | 2 +-
  3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/saa6588.c b/drivers/media/i2c/saa6588.c
index ecb491d5f2ab..bb2c54b51fed 100644
--- a/drivers/media/i2c/saa6588.c
+++ b/drivers/media/i2c/saa6588.c
@@ -5,7 +5,7 @@
      (c) 2005 Hans J. Koch

  */
-
+#define SAA6588_VERSION "0.1.1"

  #include <linux/module.h>
  #include <linux/kernel.h>
@@ -45,6 +45,7 @@ MODULE_DESCRIPTION("v4l2 driver module for SAA6588 RDS decoder");
  MODULE_AUTHOR("Hans J. Koch <koch@hjk-az.de>");

  MODULE_LICENSE("GPL");
+MODULE_VERSION(SAA6588_VERSION);

  /* ---------------------------------------------------------------------- */

@@ -430,6 +431,11 @@ static int saa6588_s_tuner(struct v4l2_subdev *sd, const struct v4l2_tuner *vt)
      return 0;
  }

+static int saa6588_s_frequency(struct v4l2_subdev *sd, const struct v4l2_frequency *freq)
+{
+    return saa6588_s_tuner(sd, NULL);
+}
+
  /* ----------------------------------------------------------------------- */

  static const struct v4l2_subdev_core_ops saa6588_core_ops = {
@@ -437,6 +443,7 @@ static const struct v4l2_subdev_core_ops saa6588_core_ops = {
  };

  static const struct v4l2_subdev_tuner_ops saa6588_tuner_ops = {
+    .s_frequency = saa6588_s_frequency,
      .g_tuner = saa6588_g_tuner,
      .s_tuner = saa6588_s_tuner,
  };
diff --git a/drivers/media/pci/bt8xx/bttv-cards.c b/drivers/media/pci/bt8xx/bttv-cards.c
index 16148802dabb..37b368795682 100644
--- a/drivers/media/pci/bt8xx/bttv-cards.c
+++ b/drivers/media/pci/bt8xx/bttv-cards.c
@@ -110,6 +110,7 @@ module_param_array(pll,      int, NULL, 0444);
  module_param_array(tuner,    int, NULL, 0444);
  module_param_array(svhs,     int, NULL, 0444);
  module_param_array(remote,   int, NULL, 0444);
+module_param_array(saa6588,  int, NULL, 0444);
  module_param_array(audiodev, int, NULL, 0444);
  module_param_array(audiomux, int, NULL, 0444);

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8824dd0fb331..be37ccbc9a92 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -48,7 +48,7 @@

  #include <media/i2c/saa6588.h>

-#define BTTV_VERSION "0.9.19"
+#define BTTV_VERSION "0.9.20"

  unsigned int bttv_num;            /* number of Bt848s in use */
  struct bttv *bttvs[BTTV_MAX];
--
2.55.0

