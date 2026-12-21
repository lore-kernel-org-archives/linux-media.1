Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870176;
	b=yy9A3KfU0d4O/R6sW15KBcfBqPWPj89KJ+73GBJXLO81SMLzNVgYCd1AzQPbJ4N+ID34
	 mBh76Hz8WZEqnsxtIFHb6MJEdlYyPWRn9JZN5D5wAlmqUJSYYyNM9SVGh4DmpjCvd1HLo
	 I1SV+TzlDm4l+jFE7raIOhEi0pHZBuCI1ahv+g57ZFqXw+dkbX/qAY4XUFguHnfQxepSO
	 fopg1LP7jolePnMHUSHFChrfgeJHqzn7Eq3u9/Sepdq7gmirQfSX/J5d5M6nnAoP0Xikq
	 E5pTnQAH1oZvGcjclLwWK6Uii8wfthi/+yeg2/x+TjB4ooJQJSk9zrzEPSw5pI4e3EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=nNGoysiJgIsT0Z8oUlnR0KHy7LTQYosx/fod3OY7v2RgLZiwiCHlwXP4wvnxsVCUIqGX
	 Ab/oS90gCUfv3/R6qoQ+8fWU7svMEZJX9unDR+3NelYLSJZz5Zpij6GLkKV3PIRU+c/Br
	 0ESgo9DK5+SYyrKS2Ll+E2epK5FEjO+ow4HSaVq6J2LB7oEdWvoB3mrWxgojZU8aukN1T
	 pfgSl+blmAAObnXIHC33Bzg8jx1XyOYbbF5KhG/ao7NUWCgLEhm2YeSbDj+08NGr8w8u8
	 cJaVfQSK+ypxFBRl0LHQDHr0lv4iBDTebOUuak7p+tuohEWTwI2/b6SReW+xm2SdzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ou/IBcUf";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F89606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou/IBcUf
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56081eabd66so11193171cf.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870175; x=1798474975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=Ou/IBcUfd5etsd2p+XSWf48/ltrx5ocXxujYL5vlUQXXRH5t+nYDjVFts42E9zGL6x
         OyC8fuYYnAcRTqey+r9eN6nHqohwO/STfskPDAzISNv4+caAJOM97ahud8sj2lUXupSs
         m8ilp7YRi6XQLhwOShSLDiHxy05/4hoZmbFNI095EOuoIU/XmxZb+6LqZNFuw4+H0nZN
         wdWt0de1q7fo/gS48GYChV650tTASzOM0al6IT8MWVNGo6lMXODA/hEsXjJQ8gpWyqlD
         spDYRYPlTA/R5KTBcmowvNqDmGlMcNxtzQOlX7mYYjMiT8yDrnmrxYqNoJYptUkkJoeW
         6zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870175; x=1798474975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=WKIYfdx0ASNMovcB+KJmogeFUSIU1cmcaX+jPLVyYZjTcssY2Mj1u0xfc3lZNCQCHZ
         k61ZGmF6Y6SEg8cbo1chzadWhHHq91mtILPHYb0J0AuK2eC09k3Zl6nDJ5NFecRcy8FH
         G+o79dB7ObzkcZDaNDYpQEd1Q5uB6h5OOoQo7NKWgCTWGFOlGk/nJMPYvHedh8QAb+d9
         BVSkRb94X4wto/Bs4PyGEojWn2r+pZp5EMbJujdvVsHyo14Mq7LHqIpMFcYmuMLRsP/A
         KsUfHvcUgOQFCsfGD5Ti7DTLxrRf2oBs6t8hu09lw+l9Fku3ZX5AgKjZMufdFCrrOssV
         AfvA==
X-Gm-Message-State: AB4q+uEAYw6s8ME417uXm8uFRpHrM2NxgZ4KUt2OoXl6Jk8Ij5ofHCs1
	70eu6ctvTLClz41sw7Yu4XfreFwg0T9AHaZOSdSEC+59767dQDOAFTzS
X-Gm-Gg: AZFdTZepmEj2f5gsV+ijDYLyn+LspvoUsGcEKEdNOPhRR1v3xiRC15WTK94FHhDJdSl
	zCdDknGP34qS6Bm7cV0zZsJLb4/bnW662vs4xfCNNVqyDqmhpCZ49dBGrZUrGt3Rw5hGy1LRigV
	iD3z0nlJHlqpEJhGlHeKJUYNpwiSM8Y6H8XZqCKHewX4+JURe/NUtEu4E98ZoXEJXdz+oMk8Jjq
	PKZ9a6nEZaWT0vlp4Lwwo1FkUKqnq6uUk+tZFFIUGWScbhTqJx6Eph8fDHQjim4BwWAwwl8/TIs
	3K8cRsSMHe/QwZS3ZMp1kJ4ruXWU5fRFoOLsa0NkIAGMj9lS4onimgmsZn9DrTc8r2xfPUPCi/t
	TysFUGOsoLQUOY784mRki5rTT2MBRiH/1ymt4MNDnuB7ZOdn8gu3RqurRWFGjOvwHbOLLbY+txz
	q9UaTlAs49k5WY+Odr2lmTSnl/3G/KQUPL213i86se8LR3iWjPVcYenaP+DORrdYiXCG3bUa/yS
	C9ufEWDvGS3RC90ITQ4vhuTuhmUFqCSki79jm9b8VxxgpIkA9CzqUFDkcciHocx8lcCAyNlTO4/
	dmUse6UV+s32yuEK6n1ts8b9EVa7VUthcETn6waHdmhZpsWqgPzJnTggJ4tcAdOqQ1A7lmqODm+
	DzvvWptnc9hwemyYBD0MFZm6sDy6x8A==
X-Received: by 2002:a05:622a:7a13:b0:560:247e:af62 with SMTP id d75a77b69052e-5606c4ad2f4mr105268011cf.74.1797870175350;
        Mon, 21 Dec 2026 08:22:55 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm68192801cf.27.2026.12.21.08.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:22:55 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: tegra-vde: Fix m2m device use-after-free on unbind
Date: Mon, 21 Dec 2026 16:22:50 +0000
Message-ID: <20261221162252.10242-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012253.23359-1-gyf161023@gmail.com>
References: <20261221012253.23359-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
