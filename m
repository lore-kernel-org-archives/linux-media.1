Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979665;
	b=vxkCwCe+Rtdl0KR9/HWxo/Ez242/fgM1Qw4XWAqw0c7tURJrteGzg2g6PNNwPZ59ew/P
	 o/ImHf1tkFdLgJJic9SREWQUL1pCtbYuTTXEhdC7UtCssmPJ01qfDOed4ShYnfmOUG8Pt
	 y7Ajl4OesIiPcZp6QiLQYXNW1sIHUNRoxFNSiwGy88aWl2sz6EADtqdAD5bwf8bD2CRY2
	 +wWTpEjxJQiIZFZipy5SWlD0ecXb1UEPydXmaoLP9enaI7rL6PpT5jWFlpVg1CM1BTPMa
	 otK2qlDdgQlL1wzNr3XLbhnzbAHizC2aehVs4zAX/QkVXKlb/HtANOQx/G4FrhnYQeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
	b=fD3VGxwF2Mz+nGDSUYXIU9unm16zMPolsHC3QNbZv5Ba48dFNEiiPniEfhs6tX0ze4sW
	 W+bnKP+4fKvL3Hv07b+P4V2z3IbNmo2XdXpkNtybo3Qaa2a2FoOviFvuEt9oSKx4GJ8l4
	 wTjr/tJqqg+cA/DLlD/jxish3XTqWcfvhuAAZXhJyb26C+BO4p8/I6Rpk8N4y6WnfF2KH
	 INlIZGwJ+oZzPMwb5rJ/qYbgFxewQbX/je60MCFv34F7Ef7WdoEwwS3XXrahzvW+SX2EA
	 rEZ6oI1ZxXf61lzX02Fi8ywSrUYDEBZANqAMmM/7mS0YoKXbaGtZFUWcF195dTUfhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6B7606A681
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6B7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0634667aaso2313545ad.0
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 01:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979662; x=1797584462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=Z2dq1DRnVgwa8iPqp2YfzdcVJ1qPTaF3wHl5XyDqJIZ2+UK3ADIA9iiVpdaAr//vMd
         ZSxn4RuErYs+p/2vRBXFRUPD5356huRaqdcHv7V0Ft3BXp11WZ7+WSDvA6XqZ+YMuvTi
         H6BZJDC3mMzMPpR4gDPdXW8XC0sKpAeBvs6FkOhPGfbrj4pzzDbW3s0gou0f2cCKDTD1
         m+in5dkVD34t1IfjI6N20cx5gRKOjo6F1aufx2P4ErzPHZA2HeatSpSKOhn22E8/IF3Z
         TQOvFT64ucAPTxASVN1Q4Opjc48wZVQ5r/l8r1kVCn3l3FK0azAPerP4PWbwV5kbk7Ca
         y6xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979662; x=1797584462;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=oM689CQ8Ymwc/3bExa134GpzMtURKBoS1D4+VEZYIH1YhhC3edMG6fvFzR20Dlr/nV
         cEI4XZeQNdr1y8xZ1g5kXFwk8CXbedkV80dfqjN2iCNIlyLmEAeF9YvBlXS4bztLfSnS
         oKP7uGHK+0piYMalL971LfLDUOlzDzlzyTp+jZmL25nUAJvCxcmhSGZM+zkTkKbD31ds
         +45dgVz/UgeNxoWK6+ttTJajxUgokdRTcxWtFghvGBJq7DnIh6zwx7c48EtOtrZo5Sir
         azCA2QovscNcKrPWm+CDbuu96ll+Xyn4myedP27yTIc14EdPyRj234t1wffanFFzJmPR
         3a5w==
X-Forwarded-Encrypted: i=1; AL+hErEy5uIbfIUZcPHkLyaCjdm4rtYk8Mz3Dvo/H1x+5w/UaABqsy/gr5ZuGl8KkLzVN773nxMZcO8l5k8Ljw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjIOVOG6WUcELbL6jjjTz7LfxRay7sMUfiAYfbsviHamLZs+n+
	jqbTQQ0q/+CjD9unZYqyRu9EITo0vjiI7kP7ytFVCrckrcKkDzHHbRtJ
X-Gm-Gg: AZFdTZd3QKlMv8Sl0drCmhTTwhkM1yPbFrwI7aahap90Px8r741aYUARvRG7Y2ocdoX
	uW8HnyanM/oe3TVuGARB8vjc//qPav8C03ZoDXVTCNd95OwHC/Ag/Jc3dmJxja2D1MlvGLtcfuJ
	Awwg4AHi5JaDc0tc4kF0uzdb1/X2FCKyJB8CQr8pe7ueupSv7+NY0MM8+drKSHhSQFDLUId92SW
	UOzrpyHLcUjC9N1Qh+iUMsmR7bimK7ymf/YHgM0DDnNWkB9THii4706+pvDpps4++JsJz0nlKcC
	Q1qtJDO9OeVDJY2ovKDrXFfaOSgpNCoyMbsxDfJR0cB/E5FJS35icAqZHyRX1JeuAOOK6KZjG/J
	3Of1+bVmv9LCp0MaXWDwwlZKOGxfcVYXrPBMhzI471b8/2YsWhz8S1fU1MhO3UNmTNU92wkvdCm
	WXyupD1h6da8HjqTfP4G7s4FPrAr1siMCyF8j5sLiTaoNokGjr5JNG0eLeGac9PJcPWyC/4zIbs
	9mF7Gn4VxZoGPMJfd4cpLEPmiZKxDFkfL2YKWSaWejcxByDslQ1/xaV/JVsCyhvKyJWd7fpioG8
	yW/2AcY81sUMoActDkPHpzk=
X-Received: by 2002:a17:903:124f:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f486bd256amr5934575ad.43.1796979662407;
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909f2sm12205435ad.28.2026.12.11.01.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Dan Scally <dan.scally@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Marshall <pm@petermarshall.ca>,
	George Neacsu <geocausa@gmail.com>,
	Hao Yao <hao.yao@intel.com>,
	Fernando Rimoli <fernandorimoli11@gmail.com>,
	Emfox Zhou <emfox@debian.org>,
	"D. Manresa" <dmanresa@gmail.com>,
	Jizhou Tong <fqwqf@fqwqf.xyz>,
	linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Date: Fri, 11 Dec 2026 18:00:51 +0900
Message-ID: <20261211090053.12788-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114095815.74012-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me>
Content-Type: text/plain; charset="utf-8"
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

Hi Sergey,

> 3/6 matches SMO55F0, which is also the Surface Pro 9's IR camera, and
> v4 and v5 have not run there.

I ran v5, with your fixup for 2/6, on a Surface Pro 9 on top of
next-20261210. 3/6 works as it is:

- the sensor is found and probes, with vddio and vana from INT3472,
  vcore as a dummy, and the clock at 24 MHz;
- Y10 644x604 streams at 59.14 fps, 120 frames without errors;
- led_mode turns the illuminator on and off (frame mean 65.8 off, 98.3
  on, including a black level of about 64, at exposure 600 and analogue
  gain 8);
- v4l2-compliance: 46 of 46;
- the sensor is runtime suspended after streaming.

Y8 does not work here, unlike in Fernando's test of v2: 779 of 882
buffers had errors, with "too many consecutive IRQs" and "Transfer FIFO
overflow" from the IPU6. It may be the receive FIFO problem Emfox
mentioned on the Surface Pro 8, so I do not count it against this
series.

For 2/6 to 6/6:

Tested-by: Joonhoe Kim <26rote@gmail.com> # Surface Pro 9

The kernel also had Hans' runtime PM series and Robert's ov13858 gain
patch from the list, and a local ipu-bridge change that adds the rear
camera's VCM type.

With Hans' series the privacy LED stays on after vd55g0 stops streaming.
That comes from its 1/5, and I have reported it there.

Claude Code ran the tests and helped write this mail.

Thanks,
Joonhoe
