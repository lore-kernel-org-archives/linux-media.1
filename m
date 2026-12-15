Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374448;
	b=aNhcj4MB4jcFnJ+Qk9Q1IxngRUKs/HZf4//Jp+kDehzF2zYNngEGYgyZhlEX0L1UB3x9
	 LKVQwss7zs02at17SfXkYfug3U32vmjxv8+sR3BJRXuehfl4YhB9ovbjtmTLumYBL+Sk5
	 o+PCt6807H/lnaY3a9zBVkkHqk6Xr/jOEUfAeqiyM7oHuSm23pfAC8VRKaOFlJSvN4PEy
	 VX0QXTt/u7MmcVO5w4TYsvAZK5cVRNaREVzimhsvHHGtdImh407BgdxhwGyBZHalQXI7w
	 C0QpXaTG5bvHlE0cNx/VGTg/2DO5YxmKdBcD3BUGY9JOdC+FKlXJvKS/cl+U8wIblsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=whOok1hFNTqQlTuIvNK4+rUQsK3V7YahE+Lo0klehLM=;
	b=lWsa/E0Xm5zXS/wDp3/2oHtzYYZzDeO+hWO3RaQuVL2+78b6ndbI5nY8WUP/VHz8R7rm
	 n2diTdVsChurNb/sYJXSWLsusifRaI97tB4RGYTbrXJobYwCi1OZmlhjJr/7R/LrjGdKO
	 tSl67k9E8duLM9FXzywwjnNUnPR2wduDGlWqVRdW/nl2miKN1ZXqW5iXR76E0SLKeZi+2
	 sTSK7j14dyCRSkwSKH90K6uWFc9Aa/HGqIL1oI0P4dgpZwzkHlRSVopGthV2SQgFTFfsg
	 +YXS7DfJep1lOLuZhlQ4ddeVeaJ9A/156A7TU8gDsH5Sq7tFEUaX1oIXLcbP+mIlgWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q4d2b7Qk;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371E5606A6A6
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371E5606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q4d2b7Qk
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1359296eec.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374447; x=1797979247; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=whOok1hFNTqQlTuIvNK4+rUQsK3V7YahE+Lo0klehLM=;
        b=Q4d2b7Qkh0XXMOtFnyijGynuOK8qKSLyBK/BNiqZdwdIGbh2UMP7YUlL8p8rzEISB1
         SBis6Yii4o8AjKw7DSGvP53LAVYsJQAsPY+bgL31JE524NEWaTzBLRIVxeWR9M3zM57t
         5kGpG2c9QijYnYifMM4CL+XG7fab6Gmzvum8WU+gFLqGoOVLR1/Dfw69jA0dfBa1s1lt
         GxuJe6ZG9y1SnK3dOwo59AbOCnOM6HXjArl5mHptRfyPlPR4smqf9vDUIwG261fCL2fH
         dNsD0dfYlPFqQMC7mgHafEPScpLyfhiaRROfM+49wUS1cHDublW9J0XffAzmHnUS5pKm
         1UAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374447; x=1797979247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whOok1hFNTqQlTuIvNK4+rUQsK3V7YahE+Lo0klehLM=;
        b=TaaoUwv/K6Z3gkP68kk4AmmHDqeKEYd0MzKBfpQdch6PkNyLPXsgB56gyJPosLE5cY
         pIZAkJ/TRc/9oV9D2qOzkvfuDCy5bLYJMIl1/aNP1+aI1ekrPzC8eBsXe+9OYbUBgLup
         gOcTOxUIfIw3B18veDTgxbO8PMBYyaBUpiqYyJpgS9P0aqNTCJkeV4MJY1ZPv+J/mEPn
         sEw5egSv4usAizBhxtJcT7pgnKFHkEt9V0pBKm0Yet/Ktx7winziNslMyekTJgbCOezE
         wjFltMr2ruCvr9D8WrBc/H4i1oV0hqgPZlYkVm2oDlEwskV0np4vvov3vUHG8BbyT5W5
         KlZg==
X-Forwarded-Encrypted: i=1; AL+hErHUupZ+W69GiASR3hSg2NugQMwERZNAVF0zAn5tdARSWLlx0djjMfp+0St6PgNhUIPogJxYSOf1WuOtdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBPEgtx0/LuXj3npCXxFL2k8kDVs95n+TB7ypOc5oU10eLyslD
	lBOdPS/gcpoBz2UZcGZll2U6hftLJ6y26Mn5hqnMij9aCcLR2L2chR0gAbo1vk5TmAbSHntN2UJ
	g+37u4/Id5g==
X-Received: from dyvp27.prod.google.com ([2002:a05:693c:885b:b0:386:a06c:3241])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5b83:b0:386:a816:ca16
 with SMTP id 5a478bee46e88-38a57668f33mr102856eec.15.1797374446845; Tue, 15
 Dec 2026 14:40:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:38 -0800
In-Reply-To: <20261215224040.2178750-1-irogers@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224040.2178750-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224040.2178750-2-irogers@google.com>
Subject: [PATCH 1/2] media: cxd2099: Set .owner = THIS_MODULE in dvb_ca_en50221
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jasmin Jessich <jasmin@anw.at>, Ralph Metzler <rjkm@metzlerbros.de>, 
	Oliver Endriss <o.endriss@gmx.de>, Daniel Scheller <d.scheller@gmx.net>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dvb_ca_en50221_io_open() calls try_module_get(ca->pub->owner) when
/dev/dvb/adapterX/caY is opened, and every other dvb_ca_en50221_init()
driver sets .owner = THIS_MODULE. Although current in-tree callers
attach cxd2099 via dvb_module_probe() and call dvb_ca_en50221_release()
before dvb_module_release(), en_templ omits .owner.

Set .owner = THIS_MODULE in en_templ for consistency with other
dvb_ca_en50221 drivers and in preparation for annotating
struct dvb_ca_en50221::owner with __must_init.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/dvb-frontends/cxd2099.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/dvb-frontends/cxd2099.c b/drivers/media/dvb-frontends/cxd2099.c
index e6110af1edcd..dfb9b4de803b 100644
--- a/drivers/media/dvb-frontends/cxd2099.c
+++ b/drivers/media/dvb-frontends/cxd2099.c
@@ -586,6 +586,7 @@ static int write_data(struct dvb_ca_en50221 *ca, int slot, u8 *ebuf, int ecount)
 }
 
 static const struct dvb_ca_en50221 en_templ = {
+	.owner               = THIS_MODULE,
 	.read_attribute_mem  = read_attribute_mem,
 	.write_attribute_mem = write_attribute_mem,
 	.read_cam_control    = read_cam_control,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

