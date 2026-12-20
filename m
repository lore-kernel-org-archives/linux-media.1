Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757303;
	b=yasXMbF+6MPAJ+RIDiiQVl0GFbKaphFuPke0I+KwWS9fnqINGFou6qj/P8uIlfY1HjtU
	 g0A32g1Gids8YWTjuMK8rNUfzYJ2CeEK7CMixoCGruthHkHNYWGs+tRQqsIudOGFvKDPQ
	 uGtxu4toAf9hTwUD9DxxOIDys1zRgmQkBsK5NH5CDbJ/v0vaOKtvR9JyQWOmkyUvcqYq0
	 mlcDYXzfQyyoCmz4AXLYEYnH9HTXYMTG+6/teVIwb003vagxwuUb8IZ1IQY2Sx5aQ5sOK
	 JUbWcCYdpoKC8hiqW69V0QeGxqkK+uw4PrpG26B8HE2/RppEpM1d5GmHvTWBpf3ZaQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
	b=mdDNvYr/2cdW6GzsWhEcwVRYT4nz+He0gE5+3Y96RYya7MsFM7Ag9MPBrPiGlnWHGGOv
	 XTiIDyRO6vrFooTphRoCkSyFip/v1I9Td7gHEwcQUvsmrgF4iEvfb+lmcOkOFXdtGxccb
	 Qp9Q2ZfvbVHIdn2v3/T9yINpv58CVTWBKCoDvHuXAlIkYwYFCKYe1FcBqNVbcrwRK/QCr
	 x4foNW/AwtnP19CqjNoQbK/Wbrusu4srzDAxUQc7La5a0zNgDyvRfmlygBgkNWbhEy1uL
	 U3cWGSfeEyDBjiQdQWs4jEun7HS1gO2jdYUYki9h6NwiEHfYBiUJaDMJVdyP/7W7X0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJiHbLY4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CCE606A31A
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 09:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJiHbLY4
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1934937f8f.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 01:01:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757301; cv=none;
        d=google.com; s=arc-20260327;
        b=eND9BA96vUUe3bliFUaO5dLLrmb2mLgrHPxVnV5sG2VeEuRstPHvD93PlgIJUTQIlW
         cYEF4+QjKFzLDxOtoDAjmh6ggKUah14/oaisp86p0LFRM12+g5CRshVzcZnzB4jRzV14
         hon+hC7pVhY8ErUTXCi2UpjFJz5fVbXGjPdsrrpxu54pnxVqu3kn+K3tKa9fV4v7YsrM
         BO6bJBrm8lEfvosT8gpekmLso59E5GyunfqSvswBRUdVTdTPt2M9FENsWF7016YWTJol
         CkiE3/UU3MsL8VYjHkW/MS+jEz6SOW8a+Tge9MFrBwFtiQccMTQi61U4uSgMyPnTeVx6
         Ffzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
        fh=gVCtV9LY0QS+KKfM86ftaHL3CUKwI/6zmSqn6Dcs+A0=;
        b=JMrvGa8kRrYqkUfCi3D4OqLR+UZEes5WJHap57i/0aXWsi6jqvlmg4wNNElJWn25A5
         jfBU2RRFqMx6STJsxtKONCQbAR8S9i/4+qjb1VSqtmeQGD0QVFjPx5Swicp0HaiWCAxG
         o/RYZda1QfBmlmsItEYSMv230Wzn+GCd9AernnGOPNRq5mNXyQLP8YB1s/In1g5pnSU3
         2CIDrMz7Qdyg8aUk5j9aCJCDkp5ltl8diSTngXgWgQAgr3wQF5dQhLb4gA01L28IXRPy
         HpQm76OLurq2Tj/119xmpfDOBd9NY5gxAB9M8KJzMZwtpfidhWcje08cwPo9/lif22yG
         tirw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757301; x=1798362101; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
        b=sJiHbLY4x0m/TihAQPkDkCJ8yqx6Y4McOyX6N04YqU1XcDf3vvD6zU4yE5jsENVdOp
         QzN9x2vMTpwPBFuiFIVCs8Sn9szn1fOvb3vG4pI/exYL2VfJban0h1XQdwmD+sBHGfjm
         HezXYPAUWM1yYs91KQUtesz7Uc0RKzE4kqq7rGJilgfxlLXRp2rkfN9ufx2/UoQNbdEH
         wS9rkWNAOwMPx1AQNPEDqrfD1YgjGpUnYlXgjVZmg00JWGN5gdMTsy1Ux5zjXYqpBP9K
         M19KE9haBGIR28HJVhQtHFPuRVV3hmA5RE+2PmefttViuoW3E4qeu+7WTFHi+njzRBVo
         qTqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757301; x=1798362101;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
        b=YBbQuyiVPfw8LfPlH1k9WVpBGZO+nSPWlNH4cZDZxS80w8KXZUYNmaz/yj6Kf3qJzF
         4oxBkUk4pDpV3jhnX6BVHRrrHYzF6TVsiokJgPnvaRnW7sX1ROQDKDQk1N3GVCAMl4J6
         xDigXT2vYDrUXShR2GUHZ4U8nSJMRX3cJJmAlGmsqCEk3ox3R0o5+i5jc4OEWE8YFSnt
         NJN4Xyw2xt4Z2Cx+UoNQX4N1P3X2f9WeTzSOL7DjZJcZbhr9iDWdRFKh4jdDcy3/wmei
         120tnGaSBwp+rg0aOgZTEUExQCOWQ7Vqx4KOLEZncwRy4vXRNDsCR3djSdNzPuN1iSzp
         MIEw==
X-Forwarded-Encrypted: i=1; AL+hErFBWWCVcNTBwX5basD6vKvyXpg6nFimJf5QrosyGWO/IrwKAkOo82NHbnUjMIW8NIoHYjZhdcIri4zCzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE30h4UXPog0NuY9js/SkYXF7uKVaDvpfedgLq/argaRaStojmf
	Fy6rWpxDSsivUp2chzx1A4ZIopU1NrJ5HD4UbzGjCFiTU0xawZkZH2dxYxm2RM/OexlIxUAKzET
	es/HzET71KHFBVHRfRCzY/qXQtgTrIQk=
X-Gm-Gg: AZFdTZdvBKqlKCPlKvX+eIOkQxncQ0N+tVe78sELiH/y1e/yCOtIQgPh/o5722WCmrC
	KbuUGE/Rm8P2rE/XGEyydykvpEwIsJgYutq8JfG2d8DR/MoHxw4kSVY7+bLk+mnuZifRf0hEJsF
	kb4FogFqrmIvknWhkqZLYIL5ir4htNxMUlGSdeG1TohmefZyMsBf/+soLJOkcF8t1UC7KOhaj8L
	qCAwgxdF8chMlwDPRhc1hxwRYqxVjyUwLBw4ckMR9B1cKsFm1LM6dxNoL8QyqbO0/65bibbLJbm
	ttr/RYZ+xDdfnLRC8QW9xou4w+QhRCwIvhzxknLCE20aTEkwy6EP+hPNFFnn0JTtUwDN7o9q/AG
	yVeGr0qIlod9ssPQ5SDc15Cxk0Z6ICd7GSvW/s8gRQkuwG8j9f9Hfs9vT6e9U
X-Received: by 2002:a05:6000:1841:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4eee32f1b68mr5774988f8f.14.1797757300967; Sun, 20 Dec 2026
 01:01:40 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179770280630.4150581.930344196122258826@gmail.com>
In-Reply-To: <179770280630.4150581.930344196122258826@gmail.com>
From: Kaixuan Li <kaixuanli0131@gmail.com>
Date: Sun, 20 Dec 2026 17:01:29 +0800
X-Gm-Features: Aa3M54qCwsht00IVWRzZcmiDbSWYIYrRKR7shXjoyBPvR7amPUvSedHqDpB2ZZ8
Message-ID: <CAGVefVXUj0py9MEW1prgka7ztvo4td+HzPb0KS4GnT=2uqnVaA@mail.gmail.com>
Subject: Re: [PATCH] media: am437x-vpfe: treat input index as unsigned
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending as plain text; the lists rejected my previous HTML copy.
Sorry for the duplicate.)

On Sun, Dec 20, 2026, Kaixuan Li wrote:
> VIDIOC_S_INPUT calls the same
> function. There, the negative index is not used to index memory, but
> it is stored in current_input, after which VIDIOC_G_INPUT fails.

A correction to this sentence: VIDIOC_G_INPUT does not fail.
vpfe_get_app_input_index() only rejects current_input >= 1, so the
negative value passes and G_INPUT returns it, e.g. 0xffffffff after
S_INPUT with that index. The fix itself is unchanged. I can send a v2
with the corrected wording if you prefer.

Thanks,
Kaixuan
