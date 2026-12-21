Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820728;
	b=weAGh5y/+w3/Csmp+WkvxXwArVqoWfbFc3DK/3My9yiSjXjpH4ukX3tlampqtDr46r9P
	 iwN/fSkJm6mMnFZO7FEw+lf5g1BdP4w0oVdnlptIireu3Qn6vm0U9ek3FL745YGOeKtCc
	 1i8qNfZb+9uq43DRcqVGGE0ZgLuSQSq9PqmWitlpk6bRrTLJUcyFxL4CKE38ou9/n3Rlt
	 qpwnkQSR60P/zzZF3KWCm2fO5MMGGu8AH1RCvGUg8KiudroaNSwItpdrXAQrqWObNKPUx
	 RTqeXmVfW4O2Qcqbe8uh9t0l6rGyGV2U299XRuJfjaXCciA8lAzld1Xcqq08nXNI8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
	b=Gxg5xhbFCRg+O/R5JeXBBSJLJcK1YAEhCOnbLEWUuESouRAjaiv7t2EmLkmg0UX0Fnnu
	 A7EDxw4UV2YMijNauOzwXaZ+rasyMlfCCiFsbL688UiGB4sMM4RvukdEpjvYcLaQAoZW5
	 4YeQDs5n8NSwMcXsYp3Jv08UvjRQXRvG6JFJMnjklPv/16p4w/na2d+wn2blW5+n+ys8D
	 4qM/OJCtKPyWNMZuy+EPcF0v5gX3BMMvEJUiWKasbUhi+fPganiu0XgoBVObyBJRqsqQs
	 BRwS4xwol42CjwxVBrXTZDNW4CcbeVFYBENNLETk6RPsdkTzLIZF19OpeaznsroYJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uarz8GBR;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C1606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8C1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uarz8GBR
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso2158607eec.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 18:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797820728; x=1798425528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
        b=Uarz8GBRgLbQDJObhybk3kk3GP5U+QgZrrqLbKkglm9EhgXwUX4vQkdLFQgXcD3kSI
         vCR4k/yJ8da8zVW6nk8cG5umFcQpsNUFq2FefL0fJeDBJ2YszopsCc/UWVnOxCQnW4Xz
         vpaDeB8EY/bCKr3Wv3BWwWLKCKkzrO7RwAGfWDzZ/bDIoHaoJEttM41vaWDP42GA3EJ6
         XD7iltbqOVOlmbVLddPseyzvucesKAYqjJ/x60cKx5soAUq4nbVFWigKqzHzlzqO3Ry3
         hjFiA73tO0qp0LbamzoNCVGPOdr512NWvdXWFSaeuV6J+4pwuMIP4OLQkKxzxAh4Xfc0
         SmFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820728; x=1798425528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
        b=dA4z9WsmMuY8uvEn1+y4iQiCGBAIEXycEj4dP1B75FLrO5CyG8hS0o72SYZc9mmXhh
         Vt1pH7doLUnR1r2tDNnJZ5j+7cZWtB5FoLakMnJuaBgSC1SLg2ReRjfdAyEh9wtFfkB3
         5l0pQ7sdDMTlsyKtylnjqeAIj9QM/CpmZbrkAKIoFY4mqSV1GsfHnNQuguuNx6qrKEaf
         sJ1A416Tx3+0/ks8X6dtviU6SGTNMBZiWqamPEZMwzyRsKfcyB4WiBiB0BI/iRQXIJjS
         dUDjBql7Rk2tc+m33wLUKNRl1cV5DzDlKmVj11i+lIQknBh+2Qc/3kjv/73ugG9S1iMS
         RykQ==
X-Forwarded-Encrypted: i=1; AL+hErGC7U1JgLr7wPgQX6vHOquvdLt5UsIZ66dkwziKM5qjjhj7WXaMoixf5Ses/JeW2YBgOWti6UBIxrfeUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtVEreHI/PoJGbvVnF0eQLIdil/Cbb4S8X+gCqMGNBmq3sDqrY
	23SR6lvl3gUAxYlepDLcAdv2XfydNAXJzIL6Q4o4t/HQg+P5OO5dIzFW
X-Gm-Gg: AZFdTZdB6Y9epbgbE9L+K2JJsWOZ4AElHgj0zHJZONUmaTkM0TU08VWvptVS2Nc/NcH
	APN6gxhQLZI4SKqFYQisuiLpuNnVp876NK/y0aPFxhLlre3Ys9j4kFbt60nSRB8RzQzFnqtEra2
	k3KSEql4+DqfsSSjjnSWV6yQ+af+J03ETvpY3BLBDTY35KgJNN731Oh7skFwH1GsA8+/ZTY3S98
	OuzhsLaij8SNhWE5GLumn4I44JDNgh7Q3/vw7ifArNiAhmNe0be3aLuNrSzblu7bTAg1Y4Q2cBT
	F0nkgpG+IW9TWuGhHcf4S0ueXUgQAbz+4Sn/eixDVXCnmPn2f/9T0cApELJYE5D7KSHs6aTLLMK
	rWFcFXOWV1FaQo56JBCH0Ct248kJEfoP6YljJeEAMqVUdg6Cvi7Q/CX5f2CS4ZStyQWxkv8eW+n
	9Oo0rZZBOzl0AIqioiEQUb+DoU5J4D9fQ+NjtYUNi6jIAFlUr45F13mwmB/wSgw0SFSoCthl78x
	EfKOAk3iJ1ilfc1gt+bAjgAdsBQLGYi2Wu6V27nuwhwNcdxJOgHTUiyWSleeeAK50f4g68jt98x
	Yh3Ip55ylgqjwoqkY0Kl/EngXaitl2s+DqHMAhC1/uuGmv7r+YfD7XcTAHrYw5zoH5xZIaM8
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr8083699eec.30.1797820727427;
        Sun, 20 Dec 2026 18:38:47 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm19270780eec.0.2026.12.20.18.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:38:46 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: vim2m: allocate platform_device dynamically to fix module-unload panic
Date: Mon, 21 Dec 2026 02:38:39 +0000
Message-ID: <20261221023839.12403-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212040210.44352-1-zihengw03@163.com>
References: <20261212040210.44352-1-zihengw03@163.com>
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

On Sat, Dec 12, 2026 at 12:02:10PM +0800, Ziheng Wei wrote:
> Allocate vim2m_pdev dynamically with platform_device_register_simple() so
> the device object and its built-in platform_device_release() callback
> outlive module unload cleanly.

Hi Ziheng,

I ran into this panic in media-ci on an unrelated dvb patch of mine
(virtme64, job 119693825), so I tried your patch. It fixes the
platform_device part, but vim2m still panics for me with it applied.

Setup: v7.4 + your patch, DEBUG_KOBJECT_RELEASE=y, virtme-ng, looping
modprobe vim2m / rmmod vim2m. It died on the third round:

  kobject: 'video0' (...): kobject_release, parent 0000000000000000 (delayed 4000)
  kobject: '(null)' (...): kobject_release, parent 0000000000000000 (delayed 3000)
  Oops: int3: 0000 [#1] SMP NOPTI
  Workqueue: events kobject_delayed_cleanup
  RIP: 0010:0xffffffffc080fd21
  RBX: ff41f0398280d130 ... RDI: ff41f0398280d078
   ? device_release+0x46/0xa0
  Modules linked in: ... [last unloaded: vim2m]

This time it's the video_device. Its release is still pending when rmmod
frees the module, so v4l2_device_release() ends up calling
vim2m_device_release() in freed memory. (RBX - RDI = 0xb8, which is
where dev sits in struct video_device. The media-ci log has the same
0xb8.)

I'm not sure this can be fixed in vim2m alone, since any driver with
its release callback in the module has the same window. vicodec and
vivid might too, but I haven't checked. Is there a preferred way to
handle this?

I used an AI assistant to help track down the root cause. The repro
script and full log are there if anyone wants them.

Thanks,
Prapti
