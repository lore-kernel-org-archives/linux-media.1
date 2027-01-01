Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798795617;
	b=5T43MPkpM6Qhxkcj+VpELkO5LmPiWO+Ai25fmpcNqhw3ABH1CFMCRK7JThkbIWG3Gf33
	 LuBcOZ1C3ETwMr96DUUsms8KcNQ5xi38s4WWggxeEPH6bR2+6OETgNN02soNxohKYzjJ0
	 e7zjUAKPzUSlyO47ybMkF6u62KWXaOeXjO5dnWhvNUZdYD9XBuq46j7MxFlyD9qDFOotW
	 Y9nONnCCC4YmagJNA/d4GsZXZCFYF2UlXQ5M6kJ9QdNHPPpqGb68dOoY9knnu49BcP9hh
	 a8xcYIK5fSv6W5ewHCwA/GC2TCuOHR6uEAIiokgGhuG0dX/Ma15JcnGRg4C0i1Xi5Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tXZGeXSC1JtQdSfsGzXBi016qWt4r/iQvvOjPLDBGhQ=;
	b=YrjUumJn8EKWMB7/3l6ZDn2UnPsShFEQlfpMuV3sjB+X3T/BB69OmMO8gbIhLA1s1cW/
	 0XslUd57o4WwY9sSpPeyr/0diHg743MUjntiguFQ/dR4fRP8KN/Kof8VdjxxoUSEeCZwt
	 ParQOY83/Q7MbR1dhuM1qVndJXD2tQh4r0Dkxllp7xdni7jLeARElNlJuQtLDNMrSG3P3
	 4BwTXsQwoiz0zJmOhFEqdIN3Fw0nvOlOdTyZBJC2NvYTR/b+ibZZcKs+zUVReQyIjfMw3
	 Fypu+4HKHpM4Qz8HfzMh96buFCRxmVyx9NiDLpu+mRHqOJ+w0tpkNlz569M1CKKYQdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Et8e7lU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF5D606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 09:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Et8e7lU0
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57ed36fe509so4550936b6e.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 01:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798795616; cv=none;
        d=google.com; s=arc-20260327;
        b=NZ85iBDM6YLjiztcnox5d4rumr4HIKn4b7K1cgdcFoukMqx2KIe86TwuCLIehHoPYT
         bSuCdP3REbbU0B2zdxpGh27vgsrbFPQo9FmltRctt6oEmC5va5QId3TNSICY5jFBBQso
         obBjqHAvujOWwgisEEAHhiPu6Z7EagDPkb8M8dgKIvtfsZuA9LuW9YQejLFBUsFkzwnZ
         ZR7CvF2QFlDHRA5OIMPiCJDyK1hnG3i9GRO3yN/PvGnVMkyASj5h4McvtOaSGt79Xqvp
         CtwyuGsUzK84o8aTwAMNu6BcD91PnD1w/1MuSLAFZ35SDuMhLkq/rYwqBVUfwJ/kNpgd
         UnAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tXZGeXSC1JtQdSfsGzXBi016qWt4r/iQvvOjPLDBGhQ=;
        fh=TMBOzhDivvaNbJxsmtMyXgyOgAyTxwuK4dzrhFgzcRw=;
        b=d9kfap446+ySc8lPVE3rhHxv4/AK/gWLSjKyHWhdo877Q2fgmd1TS8TpM0qpXiOz4/
         PNVOZWVbHRLRH25c/aI4p4x4eRFEFwHTQvdpZrf4li3PMVdtHq6/lluZiUZlnkp4oiER
         blC7Z9QggCSIsBb9j2YLOz4JDSk14OkhI+fYYOn4baP1PoGTOWfUZb46i36erwGlUTdS
         OZ4A6K3/o373yz+tVQwrmQXTrD0so+lvm+A/HytYxsuBm1pms8XN9gwHND9F5ljRWakf
         52jC9wcmnrW7486bCSUoan9W71nEqgso1HrsqVC0jCm43k45mMyX0y4VNkPzi1OQvJrZ
         BPyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798795616; x=1799400416; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXZGeXSC1JtQdSfsGzXBi016qWt4r/iQvvOjPLDBGhQ=;
        b=Et8e7lU0k0Mo424R9m+iSChBvqRsJeoguSCWa1ift7adhqL6o1ulxHn43mE1ZtWv3X
         C/gSpY3PRSkawBhrHmXo2EMSHFxag4SFRKA/SwGMxAAqedj3V5BNczBOo/L8D34mHe+Y
         jCq6VNk6BlAsaKb5MQg1ZxSemRkYmu6loaN8M5ZyuElZpSRCeqs9nGmriWCr8d3ZU3Pb
         dkDV3sQinkBBSNTvR2A2a8BRP783qyGAsVMeXc4bK75FxxFqLXbg79/zWp/6zxj0Jrqt
         M5bm4QVunKK/7FrS5zf4z8O74tI/E4CHi608R/pYxZaFIURiDw8fj8EiyqofcWu73ruX
         whhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795616; x=1799400416;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tXZGeXSC1JtQdSfsGzXBi016qWt4r/iQvvOjPLDBGhQ=;
        b=DIkuHQWK9nRhWuonFaf+X/UHc8449f9yyBLsVnsM9fJx1o2mkCqqkF9BBkIPAXnxo6
         Z3bHu3QiTMr9POwqIJJ8WOJaZoT4+0JLfbkBYoirvxqjxrL+KePRheHwTQ2M55F/Eqg6
         LmFSNgR55kgFOsRsjxySP/gzvf3PE+pzJ6p0RDoz+ER51wsjwTUf26slqGC8joCJ/ZLT
         0b1IuZG9HjT9PUVrpck+dMEYcvSO/v8+aGEUz43YTDUUUCsJlJFi39dylhto9FKDOCMs
         KuCQpaAr/WiUAf/gnCdFNNKOU+VJQye5tkiUlMQ96jYmaQbIZ/ghfBQQ67FJxWbkmduE
         Jf4A==
X-Forwarded-Encrypted: i=1; AL+hErFOWAMQov09XrzPFdAwpWFkum1hcJs+0kfb/BhQzUOn4GgamLHmjbASK7KaUiMmTUvt3PH2nvjUil90Fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTZ079wPFWsSwznkQ5T7ye7ngzqvHorV/26HoadCiuWzF4I3a5
	euIumbrKJPq5lBh02W8xP6hoCXkgni4wFJ7369vbcshu5FZstFXCa2cksmW3jdZ317vLHFF+995
	335qun0d6S8On7GUQj0y7hRAgk1GAsFI=
X-Gm-Gg: AZFdTZff4DCQjGi9fWAwXeieBj9AzW0COyy+ftfbt9ZWRGnrwEnkIRoN9uUG3kxzlXZ
	mXUzh64zTMlUp2Uf6YZkZJ87CBECFfe/zxR/04jffvyzpF2nnN0a02TkASvycqOJrMnkiwmR3Uq
	iQU8Y5pInIcrPbiF/RaSTrx6qzO6EONOulIEE7ti5Ih1/oLaqsHHKsA34NNn9uySp7MAu3pLy6u
	Cfb4qxhFVEDKRSSNWWxblcP83LL0UVUFOq2oqomykMP2VNoziqbN7gij0qOu8KV3eg0yyKVCfE0
	9fb9rx1d61ntTRUk04bPurkTxdrnJaHpDycoVfUuaKhf2FNK4m6T9Hc6i0C4I6mU1bq+HulRVC+
	9Ypsui+4sUzr/PAVs7vZpX0HSsBcYRNpBfbJ6lQ5t1T3F6q5DtLmg6PIUBdscwyw8Uxs4k/sQES
	JhnEjzEtHW/8ep0iShPzF59BAhhde0cRK3zST5B6IiMSzOmjWHmayLp0Tr4SyWTCxdsmJgfqxx9
	7GYlQJBcEZnU2H3dPK80tVNg/uqLdobDSaQct4FjKcIaKmT+rEOxS2x1supWV56odpc6l468FJS
	QEBDcgM/jbZGlMAduz50FwvuX0H7aCm1wE+amnQ=
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id
 5614622812f47-5899b590af7mr28674524b6e.5.1798795616061; Fri, 01 Jan 2027
 01:26:56 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Nicola Fiorillo <nicfio@gmail.com>
Date: Fri, 1 Jan 2027 10:26:45 +0100
X-Gm-Features: Aa3M54pqOcEWeitWj5J_Vsa9lAh_oU51KMTgryb-78ylP05shgojmfb7qIwQytI
Message-ID: <CAJn-UjXmw2giYW_7x5PwZoWC6ZskMx4jcNkywx6Qri2RGJ_e7g@mail.gmail.com>
Subject: GC5035 and GC8034 on the Chuwi Hi10 X1: looking for someone to take
 over the drivers
To: hansg@kernel.org
Cc: sakari.ailus@linux.intel.com, dan.scally@ideasonboard.com, 
	linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

The GC5035 and GC8034 sensors of the Chuwi Hi10 X1 tablet (Intel N100,
IPU6) are now in ipu-bridge, but the kernel still has no drivers for
them.

In October I posted drivers written with the help of an AI. I withdrew
them because I am not a developer and cannot answer for that code. I
am not asking to have them merged as they are.

I am looking for someone who knows these sensors and would like to
take on the drivers, starting from my material or from scratch. The
code, register dumps and measurements are here:
https://github.com/nic-fio/chuwi-hi10x1-cameras

The repository and all the code are at your disposal: feel free to
use, modify and submit to the kernel anything you need, without asking
me. The drivers are GPL-2.0 and partly derived from Intel and ChromeOS
code.

I saw that you forked the repository in October. Since then I have
added a newer version of the drivers
(upstream/driver-20261206-sospensione) and cleaned up the repository,
so it is better to start from a fresh copy. Also, someone with a Chuwi
Hi10 Max reports that the GC8034 works there, while the GC5035 does
not (issue #1 in the repository).

I own the tablet and I am available to run any test needed on this
hardware: trying patches, collecting logs and register dumps, taking
measurements and capturing images.

The patches already exist, and they are in use and working on my
tablet with Linux 7.4. If it helps, I can also keep developing and
testing them myself, still with the help of an AI, following your
directions: but it takes someone who knows the code to review it and
answer for it.

If this is not for you, do you know whom I could ask?

Thanks,
Nicola

(Written with the help of an AI and translated from Italian.)
