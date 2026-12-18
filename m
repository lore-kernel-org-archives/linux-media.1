Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633723;
	b=n2kxTmYisjjny/s/4t9MfPBBu1GsCYn/I1c+lXu62zxeaCReqp2Fvak/s0TMLh3lVoJ4
	 kaCgnUaouOsqkiJTGyj8EwENMahSwr1OeeBsX4g4jM198lJ4RRQ3TlxC7Y/9RUfY6eFzj
	 e3gTrzGo6WuSQ0tiHPu/PwZBkuHxCupMx8fjTNYfAOe+0Qqr1wzDgS1/PnZz1RUv6dBk4
	 WDMFSfH2TdMRBwfWaXwzAZAFtyy6hpaDNDrmXxrNzBTN4j+c+px5VYBXFNqJps1xZ3/Gh
	 ZV9VdIUMXYgTYpiEVWBcrmEzL7/bjOEHnp6mJLILA2l/rV723Ze3cXiPbZRAH4zhzJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:Content-Language:References:To:Cc:From:Autocrypt:
	 In-Reply-To:X-Forwarded-Message-Id:Content-Type:
	 Content-Transfer-Encoding;
	bh=UrXK5gwqMDhMmFjRcbTDcwmn9+zyNc7KOgWJuq+smq0=;
	b=QUhe9q6PI6w5kh2B9wc1pRdb1n6nzfL+IrAIz6QTdru707eGR4Yk2t2AsRF4LdAUjzku
	 G103K/icp6zYWTO/EhqKNkHhlRVa5dwOaqQGrI4k8G3BAEVBMz3nYa97QLbigPWC1Knr9
	 g6aPp3D/SbamP6UryAn6skSXoTy2xvvJ6qzWVRP55JdNiOydztRjEAAd0ERHwETnYLbmU
	 rFoCkTCGIu2K92oMaAP2PqoYDlVAzl6SOQd2wP8N+XOqeH2tu7VhAmpVoP8ZkZ6ncFDNC
	 EkRLh4wLHT4E+Tv4eOE9fmlB6kz28rXh1NUwDFbx3xhMSnNfacftarV/53ltURNx/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=krfKyLr0;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F198606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 22:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F198606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=krfKyLr0
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 1EDCF240104
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:41:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797633714;
	bh=UrXK5gwqMDhMmFjRcbTDcwmn9+zyNc7KOgWJuq+smq0=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:From;
	b=krfKyLr03SSBqQruqTHtbT3XOCCsgOzLkLp8Nvu0kuLtKMF27PVSsrqeITLR+3ajQ
	 SjyVJ/E/JMvG6I0IiXlpzW9oQt8zcWQ/uAMIyN7AmicNuFRp7bhrnUE2lgCBoUvH0h
	 /SGX59Axe1YEcHgzyUG9e0KwotbhAiBrfNzPwgG4J9gBPOgS7HXVdk3UdV3zgc7Ovo
	 ogo9gchbPrr7JKKGg8bp4rPAa1f595L6VxQovYQraZbg14rnr2mieUBVOmONS2ARAY
	 iHNj3sKBWFxkz+dtsyaD7VGAre0WDt4VandHzoG8pLC6k9pmmt0b7Slp2EQyg/fnCr
	 4Y/WQHrNOIYlA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jrjM51W35z9rxF;
	Fri, 18 Dec 2026 23:41:53 +0100 (CET)
Message-ID: <5ada58f9-2118-4ffd-9b1f-2679fef950fa@posteo.net>
Date: Fri, 18 Dec 2026 22:41:53 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: [PATCH] bttv and saa6588 module fixes. Fixed patch, second send
 attempt.
Content-Language: en-US
References: <fef6d386-a31c-4002-8439-d9e4ec1d7631@posteo.net>
To: hverkuil@xs4all.nl
Cc: mchehab@kernel.org, linux-media@vger.kernel.org
From: Sam Harry Tzavaras <fantomsam@posteo.net>
Autocrypt: addr=fantomsam@posteo.net; keydata=
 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
In-Reply-To: <fef6d386-a31c-4002-8439-d9e4ec1d7631@posteo.net>
X-Forwarded-Message-Id: <fef6d386-a31c-4002-8439-d9e4ec1d7631@posteo.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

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
Subject: [PATCH]  Author:    Sam Harry Tzavaras <fantomsam@posteo.net>

Add some modification for make saa6588 module available to be force loaded.
	The following modification done:
	bttv module's revision increased by one.
	saa6588 parameter of bttv module exposed.
	Add version to saa6588 module.
	Made a helper function on saa6588 module that reconfigure the IC
	in every frequency change.

  On branch saa6588_fix
	modified:   drivers/media/i2c/saa6588.c
	modified:   drivers/media/pci/bt8xx/bttv-cards.c
	modified:   drivers/media/pci/bt8xx/bttv-driver.c
Signed-off-by: Sam Harry Tzavaras <fantomsam@posteo.net>

---
  drivers/media/i2c/saa6588.c           | 9 ++++++++-
  drivers/media/pci/bt8xx/bttv-cards.c  | 1 +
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
+	return saa6588_s_tuner(sd, NULL);
+}
+
  /* ----------------------------------------------------------------------- */

  static const struct v4l2_subdev_core_ops saa6588_core_ops = {
@@ -437,6 +443,7 @@ static const struct v4l2_subdev_core_ops saa6588_core_ops = {
  };

  static const struct v4l2_subdev_tuner_ops saa6588_tuner_ops = {
+	.s_frequency = saa6588_s_frequency,
  	.g_tuner = saa6588_g_tuner,
  	.s_tuner = saa6588_s_tuner,
  };
diff --git a/drivers/media/pci/bt8xx/bttv-cards.c b/drivers/media/pci/bt8xx/bttv-cards.c
index 16148802dabb..37b368795682 100644
--- a/drivers/media/pci/bt8xx/bttv-cards.c
+++ b/drivers/media/pci/bt8xx/bttv-cards.c
@@ -110,6 +110,7 @@ module_param_array(pll,      int, NULL, 0444);
  module_param_array(tuner,    int, NULL, 0444);
  module_param_array(svhs,     int, NULL, 0444);
  module_param_array(remote,   int, NULL, 0444);
+module_param_array(saa6588,  int, NULL, 0444);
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

  unsigned int bttv_num;			/* number of Bt848s in use */
  struct bttv *bttvs[BTTV_MAX];
--
2.55.0

