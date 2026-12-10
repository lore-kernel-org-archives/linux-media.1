Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862637;
	b=AvVY7Jqh0erliZj0fFE13pePsjgA3HAf+ISdeBUgEvOWXQk5rU5I6/8/Mt1jNBp8Q9fO
	 u/k8tNezSNGJd7w+vFOeqXpYHNkGiwkMrhbiauHNytVUsK8UQDtkd/NSZpOJ7QbPQ7dIH
	 da09gWywNFimS2KNDsQInZhWieojqP8SeIn/6F5BbcVREftRobOADC4bPKz8iquxVUKAk
	 WUSz2kFn5ugKzTnMbPSlSd6L5ljrbEsLYHt/EkTexp5SujmoES6+krbPxtv4U0TH4e5F4
	 zPKxwEy+HGO5cYxeeHpQ8RlG7qsRVG/22BIMvOKITd76nUjB2K9A6FJjDS1WJpVRfwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2PoiFQENFTQbe2n+p+omyIOPwrgFcRpD/SP9vUlmn7A=;
	b=Wao4H8JGC6wshfO85456F8Z+z7Ig9kD8Z6VhuzkPHVCF1hZUq9puRRnrWk02Vv8iIvmi
	 kEsxCg5xM0M1QKI6dgK5hObWNiYTeAbmFFqpoF1yuHGOVjyD+RBrdJDDI0WigihLHxDmK
	 BIFEvCCo6RDgPp2A6kCzXbdgm6e9Fa5MsGYTKqGiqIfOtgloND6+FAdDA6Iu4ug1WX0fO
	 HxIeBdFi76/YNIgo5fKqUBEvWpCGg8XpJoxqrpNVb+Wrfb/YQR1QYyywvgG7Qyc+0XV8I
	 /MzbQaakn0yGr6H1arOiBKCy+gl1uDNpH95bo4YXNtpR3p1dhrvLn/iUG2lNg4eK7/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYAEQB+i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EF7606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 00:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYAEQB+i
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6767d92cde6so1529037d50.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 16:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862636; cv=none;
        d=google.com; s=arc-20260327;
        b=TMlIkJZ3dTAZeyX5/q298jEt9Ab3CisgJSfcAAVFegh09nxjifTyy6Sev/akFpZCl7
         +Ezh1E+nNE71IjwjbP1jkiM9rUtLbu+9cRI+sK/fGjh3XVotP9TybYyynjCXHlh5vAzI
         AVKyZ1qdFBtpvSIZ5KUNvRRdiWrB48JGpgb6fTXLCruk07kBVUCJLo/asDWhIzPInf3G
         /TCFS3cfN8CfVVsd0YLh2JLcVAN4Li7e5Flf/y/AxTfD2CZbwPO67puPSf+OSNGhBgrs
         z5BUbAjEN5fnwueo3utscxk93OxD6LrEK+nn8UYXEO1c9zd+z60l7bUDKdlvEPcvuNv6
         eOgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=2PoiFQENFTQbe2n+p+omyIOPwrgFcRpD/SP9vUlmn7A=;
        fh=PaPRX+W8wGsCtAsAwLIFycHg+cATjAuei9S4Nsqj3K0=;
        b=apgVtEMXcZTA7Cd+c3wZ0u2piItkfZ1W/TlBy6mUPDpInikqG5dJQd9qvQdG6h4AW6
         H9phq/YrCUTPfejOAxrWLtBo8J7t8sEXgk8ij+HgwEFFbAJcH51JDPM21tbk8Zcu4kBM
         uNRBL+lZap2+z6yqZQeKAdQcvKunqZWSZgDiOSVBN5Yw2I2s1mLWJY1ioED0nO5yyQTz
         s0EHoyrTkeI6eroY1r49/o+63VSeHVPY+wjEu4k5x+UjvkGDn4Blgy0tJCYEAR98kS0X
         YLlhLImGVlaXQBBBN2J+VCzo0k3hXoXGruFGAZhRS08ScI4QIsatg+C22MaK/RjgESX7
         AZYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862636; x=1797467436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PoiFQENFTQbe2n+p+omyIOPwrgFcRpD/SP9vUlmn7A=;
        b=VYAEQB+inZEiM1KU5/20KGj3IuRF8SD3DmuC2+Km9tjkUgB0chRKneWesz6sXgKcmC
         gzRToJV4PTMRzpVqPj9GaXEwyt4/4U48CdXuGAVamHdVt9SaaaIcRXowGaQXS1apVQtN
         t10FlC5IRJqtq5MV62hS8EHxDWVJ74gBbCgAfHyO+0dIK+4VU/aoEi7WV2f+1sNcXcJX
         U9JYy9T29gxmOYImu6e/xj1GlSdw+i8FJ4U/wR/AiIU7B82EjOVCyKafwM/Jyrz5062I
         wk063bG3ufHvCQ3EbBzT25lAVTZ4oSTILpdwyx09UWXH8Cm35QMCHk5+JY5MVhGNrNuw
         DyeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862636; x=1797467436;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2PoiFQENFTQbe2n+p+omyIOPwrgFcRpD/SP9vUlmn7A=;
        b=oSrWpYx/tFSwWXaTFeMZ0DxBX7QZLKP4jhNiLJHs6N8KCsdppSnvpwZAGj0vGK+c/M
         p9ZVwuqP9i18L4uey9yJU/N3ymKXJ24IWY2wr19dFbALqBQW7ampkkpUufy7+w7mSlDX
         6LSWDehI49lGY3XekKqSIWcZAVfxhN7Fca5DKtLLjTH/XfojXzY6jY2svtUtjD6kvyt1
         TG3aeOW8h3P0sYAzVbEnF3xLc9cMqer9PlTHC8wB8aFz9yf12zrzCIAGCq/0gkkCasYw
         QpX3CGVQ7LI+R8tNmsmkpoIaYym1ugwgHJJNijYXeW1fhQF2AUgD4JGCrfFQ0Iclq97W
         rodw==
X-Gm-Message-State: APuU4Z88n68GSP3w5d02GI4xnyaozggL/sAFeEqufJd43IaH95S3UkSy
	2ob3usIgYXBuLMxSEoT8+8G77L9Absam3DcCrXvcp9fE1UOChFXJueGmE9hQdUPTcv2EFLC7/it
	qGAWU3/SBEJGUn/TWVATUMgRRluJa50WpbnE5mFs=
X-Gm-Gg: AZFdTZfm7gzJnA6AO37s8SglfAbZq8MbV3kDZ7vT5ej5d10pjjMPNXCDGUprpy1rLC0
	+XD0j7UQ23b8CRRj85k3HrqnuhC+quvtgIZcRxjmm8yAy78tBikKpFVCU67klAeIcnqTDdawknj
	3WJ1PvkGtDsw1USttp6l0vdh7nq0Cy6R44eUwX2VIgKMhpY+TXgQPUxZxFjfOwkPvpAaO21EWn3
	Waz5UJCrk9yEdw8VKil/SwByZaoNGrKRIkPdqF8sCk7zEDAneNMVSvWgDBdS8oGRmiBFDOVJnD0
	ffyAcMZydYUvA2eL4v9mDDXZFJ+dDLqqbUTTooeEiM0La7WBhuiZi/LGboYoYcHt8bvAGtRn4Gh
	nm9dAHx21WFlrd0UDkfdspTnFSUvnoGN7CwplMXf1AsgkAqQFtQjS9aXy
X-Received: by 2002:a05:690e:4001:b0:67d:f1f8:f545 with SMTP id
 956f58d0204a3-6802db153d4mr2264653d50.42.1796862635740; Wed, 09 Dec 2026
 16:30:35 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 16:30:34 -0800
From: Ryo Akita <ryo0221outlook@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 16:30:34 -0800
X-Gm-Features: Aa3M54pPKwCbknfp7v8UXmFGqPiFVstzAN0u0O3kbWzgvlk-yEIdwUN9EYrK1NM
Message-ID: <CAMP3k2F+SAcK4FnN8q86Y6pBNOsQ7_3p6Swg9Ax76PNh94yNew@mail.gmail.com>
Subject: [PATCH] media: helene: fix ISDB-S LPF cutoff value
To: aospan@amazon.com
Cc: linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The ISDB-S branch of helene_set_params_s() sets the baseband LPF
cutoff register (0x0F) to 0x22, next to a comment saying "22MHz".

The register takes the cutoff frequency in MHz as a plain integer:
the DVB-S/S2 branch of the same function computes it arithmetically
from the symbol rate and clamps the result to the valid range of
5 to 36. 0x22 is 34 in decimal, so ISDB-S has been tuned with a
34 MHz cutoff instead of the intended 22 MHz ever since the driver
was introduced.

Use 22, matching the comment and the value used by other CXD2858ER
implementations.

Fixes: 2dc1ed4edbac1d08e5bb73ae4a00a592011bde64 ("[media] Add support
Sony HELENE Sat/Ter Tuner")
Cc: stable@vger.kernel.org
Signed-off-by: Ryo Akita <ryo0221outlook@gmail.com>
---
 drivers/media/dvb-frontends/helene.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/helene.c
b/drivers/media/dvb-frontends/helene.c
index 6aa04ba..821d954 100644
--- a/drivers/media/dvb-frontends/helene.c
+++ b/drivers/media/dvb-frontends/helene.c
@@ -598,7 +598,7 @@ static int helene_set_params_s(struct dvb_frontend *fe)
 	/* Setting for LPF cutoff frequency (0x0F) */
 	switch (tv_system) {
 	case SONY_HELENE_STV_ISDBS:
-		data[11] = 0x22; /* 22MHz */
+		data[11] = 22; /* 22MHz */
 		break;
 	case SONY_HELENE_STV_DVBS:
 		if (symbol_rate <= 4000)
-- 
2.43.0
