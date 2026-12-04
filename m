Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358077;
	b=fnHlY+1iUd/MMylfJ1fqX32nGPvYaAYP5+u+TXjaoQ44TJ/XqyxBnKPiSLl6OD6puiSn
	 SwHLGOjDnwzjNshQ52vPFPGTAL99oSiH8KzmTBPiI5WvHNxaZBdgolU/4U/vgvp9NbouF
	 Ncs5HMEkq9cs1EX28xU2CG0VDuyYjrGPoLADdRt1tLYImTuQmG9cVreUOpVP+6nJjddiW
	 8lCTZE7mGk91EOhq5lTzGKSSYGU9oq3v7RbVm1n51ClD0l8biIYzLL+m1wwFiC+JFcAWn
	 R2O4uJUoCMHaqVhLxckaDWFwxBKoVZnMk1nR03M+StvBa347dfbHjctBTpCxXOcqrZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OptsSAplXacnn4hCthCyU4xBiYvIW9mUwomxEafvkX0=;
	b=1cUHXBS+/c0Os7JkgBppb2aqSOSrVq3KDYNnZ4I7ZLkCIoO0RrmyFHuaPiolgfteUL/g
	 Kb0CKx+fIrUU9zIN1LXC0ufMXvvehvD+VzdjIA3CWaSXUKCUvpt4lFWc4viE4h7GF5tx5
	 LygxFcUuMNQzgStmMva+n0aevxm+GPMcVlPu3Nc5nBl7o4uoRTbiYuLoOiMICJskOOIMQ
	 AKcKtthfhRNRIWZuOBjyCePp219RMpdQHgev1OQPxACO7PZLOqKhZ0kujnXhWRPfSB/F8
	 Ru6iLHiBYpP8MO6pm7/pjQaq8ep/6shXg2umanvft2tdX3qWkeD8geWc3AqMPl3YChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLsXAPv1;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88550606A680
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 04:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88550606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLsXAPv1
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so3733945ad.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 20:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796358077; x=1796962877; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OptsSAplXacnn4hCthCyU4xBiYvIW9mUwomxEafvkX0=;
        b=nLsXAPv1SbjwgRczFiCrwtzgLusZfFaak6+5Q49aLUSzDDNduvtk6POOn8y9zBT3M+
         OTBwJsie//VPylCpFyNyKJXmsdYm+wHV7GCgSSyPWb4Z0PPQAx9hUxhLrZoRfA7XLC5u
         U6LkWGoOprcT8iuqskPuXGqo7qhQk6lfWnNJDXOVyHkW6askJvHehU4Uf9bjhAEpaWl0
         Zy5BCpPxhaXd7ym2q4dKM/sC7w1UPpNxhZuky1PPmVwT//ekKuPRNhWAg0cielxKhgmi
         iZ/x6aCxg1ZHdxkAtqIi23a9eGgYSd4xQR8XSnUBGO+Z6+hyyToDCCjwDY6mawr0q37P
         xadQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358077; x=1796962877;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OptsSAplXacnn4hCthCyU4xBiYvIW9mUwomxEafvkX0=;
        b=Kw6D6D7s9ZnzcfNj88OiCX5CFkZXiiXPRBx4Geocp/VjFQShJlqYmbiyeCSc2tmWsN
         Mlm+oNStroUMMYiIR9BLzRkEdGrVUhDTJBHjBUKx/lsElGO2nEz6rIILmAhjvuZCtZBJ
         WGGAvrwOCZMcWk66NJJqTRRjKP64R5QtiT0e2U2/Eai6CnaWIRYJeCgk8dheIwmZP2eh
         A6P4Q0sC2VZ1zxrJ2t2aO8ubbGMfRd7+hkUlSaqXkZhog5sA9zcdjqw/P4b+alTu3n/C
         Ei7Mkaup6UWz85TfY4B2joh2KZydpGxUAZlFszwvfCZRkTc9kmFyp81pMY0QFoK8adxn
         okvw==
X-Forwarded-Encrypted: i=1; AL+hErFV0gn1vIqoRBWHQJ5P+nzJSGLHu0qL79BLem3wn82RYoPA4vvEds2dgykyqme7NX/JDbKoyacrd8hwcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4DERaGZ5JRt/3a8V0PbQG4YcqPSazl1JmJJGfmu42zVcRzGzO
	6EwervrR8cYr2m6WGTIFp6waXTmgSgoN7joBk71RizUyryX6wxv+lwM+OOcgseyjEsCTCw==
X-Gm-Gg: AZFdTZe8uSSLjsbhjOEZbRTMF1PznaNHkHKNq+ygxmZQjdKdjhpLc9/A2SnV3GnoYqk
	aiRw/DATx7EyoSceX0/x/dCvg0ZkRPUITtJCncFHySbnmtEbvzT1Yu8IDep40iPfWciltMdS6zs
	QQZWRTQAZ3M9OxpoOduXiHNFU6CtDP9t2uOkU+oyufdTsI3RMVy/O3UKRpaYrfbrk4ixiiWDYE0
	zBrnHoZGWCCzBroexSpUwBquTAfkDyUlYsCeWBWbICZgStN1NkkJ16A3l0MfXqZ7LpaEL8rQMHX
	Kv2OJ183hc9N7ViS2NfJuEGC9VGb+k9hnXcuKznlq7e0xKstTqcLD03KeduvoBUlZK6xzmPmUrl
	RLgTIC1wrI6eHOtk9vgdpD5lhzwkG1Pt4ZOTvIOALp/Bn1+U243kbBO/8IejJmaBZUrfO2C3eBo
	mHeqMBABg/Lj/hL6lG5ZAZPcXcM/W7qo3yqgcmVq/xviz9Esp/NYVNBlPtCG6eYadd9GtTHZW6F
	5Uo2mb2zxTr9jtlgCqmD2oD991HlpGooWfFB2FGyQrJFeJ3C7e3mp7anceBtzMXzds4JV+8lGlK
	0RMZTPoIb39U0nucDcfaiSN31XQ7e9Vs4tsU8ua3e3vy6xxfx+wgjK6DEKzcuyvcKlYMaLaR0ue
	PIdxwSmoWPTx6P0tuscsODbmVInVmg1wfLmq1bXb3seWL
X-Received: by 2002:a17:902:e849:b0:2f1:5992:73ee with SMTP id d9443c01a7336-2f1ba16c19amr7009605ad.52.1796358076720;
        Thu, 03 Dec 2026 20:21:16 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ece3sm4101965ad.71.2026.12.03.20.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:21:16 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: renesas: rzv2h-ivc: stop interrupt before
 disabling clocks on suspend
In-Reply-To: <axEyoRy2-xx3BmwU@zed>
References:
 <20261203085319.2392838-1-shunsheng1218@gmail.com> <axEyoRy2-xx3BmwU@zed>
Date: Fri, 04 Dec 2026 12:21:11 +0800
Message-ID: <179635807187.411924.11989264330254263148@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jacopo,

On Thu, Dec 03, 2026 at 10:19:22AM +0100, Jacopo Mondi wrote:
> On Thu, Dec 03, 2026 at 04:53:19PM +0800, Yaohan Li wrote:
> > rzv2h_ivc_runtime_suspend() tears these down in the wrong order: it
> > asserts resets and disables all three clocks while RZV2H_IVC_REG_FM_INT_EN
> > is still enabled and before calling free_irq().  If an interrupt arrives
> 
> How can an interrupt arrive ater the reset signal has been asserted ?

You're right -- saying a new interrupt could arrive after reset was
imprecise.

My concern is an interrupt handler that is already running on another CPU
when runtime_suspend() asserts the resets and disables the clocks.  Since
free_irq() currently runs after both, nothing waits for an in-flight
handler before the clocks are gated.

Also, the driver gets shared resets via
devm_reset_control_bulk_get_optional_shared(), so asserting them does not
necessarily assert the physical reset line if another consumer still holds
it deasserted.

My QEMU test only checks the teardown order, not real RZ/V2H interrupt
behavior.  Does the streaming stop path already guarantee that no handler
can still be running when runtime_suspend() is entered?

Thanks,
Yaohan
