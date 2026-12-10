Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898689;
	b=cdJWMynA+pVdM+D1AoSNA9DaviSnatBXI6wI79dFIVIzxnncnC5EG4dUNacVwizRH4my
	 cM94ifMQ60PdHyAex+28T6m7VIFMPCCyVG9ky2K6EY0Rjxs12FAVE2Jlc4lUXsEQtpwmN
	 4KmeAl7rszIWc3HNLypwldayJjrKPKLgIao/0yzC8k3HcVT8ggyNekyqMuSIl1RFHagUg
	 XHX2U0YN6sqxwgXbojE5rPlFtyWKIyVjguNmOzKCEZ1Pw2NZyUgp/LAxoUr4q6xTtUQaZ
	 Rfh70U4IzUi7/w9YWTQSmk09I+EXtQkTYBe9GtV4+qI1YvP8pFyZSG8Rkdv9UgNjP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YDjLFkt5l4hDMbNwxLaedU3WO4Y+WKfYwDZnwk45xYY=;
	b=WibjVgkWCyHLGSKu9ZAZWJHqTkgUspVPuudR3KXzge5tH7mPgM6eK+ZVF+1IiPJ23aj8
	 S/+frfd7oa8b+4JoDbgVmaH3Q6ycxLjsBFS/OaozUjKj/i/0yc+vFVzx5GnFwOwSFBeTD
	 2FcSSIC+OakTIlSTk4uBePkyzEcxSfg3hcAbPzz4juK50fhimPxaBo7wa1TIWIVOMtoTQ
	 upb3JsaUCXyuTpkAJIhM39XzMHlOMUn4G4n7NIkHi7KZLLAdjtzDlz1PogOhklkHvJkos
	 Svx4Lnq/zT2eI1X/xeNaP0RlyrW7m4/F740hh2eB/o8Q8swrH7nEJgerdN61byjkXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+Sne0Qs;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B7D606A327
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 10:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B7D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+Sne0Qs
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so7178265e9.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 02:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898687; x=1797503487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDjLFkt5l4hDMbNwxLaedU3WO4Y+WKfYwDZnwk45xYY=;
        b=K+Sne0Qsrbw3la6Ly3A5LYiES5qjiT9LQW8sMA3oZyfU8avW9DJoMfdc0vbzluKlik
         Cot5WPTamzaRqbs+Iui3LEtcXSE+ANi1Ih3Y0Cxz7LqXM4I0CO0G1GKOK/eQ4aQFtbDf
         rNz/2Qd3Gv+ih7GIxN+RHf86FokkGvv6K5J5kSJnt92whvID6hWdo/5kVv9djPWyGZZm
         /Ot3QCdqsKbg1M2TaL8ks6kVhuUO+tNRROzji32IWN6no4VhCABehzjSnLMlev7HA7jQ
         ECv2211etg4EWxvF4mFtmKbjWYoLYdU7dINZnT8nEfLA/w/x/cjgK+Mp/bUjXXeHC4aT
         DKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898687; x=1797503487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDjLFkt5l4hDMbNwxLaedU3WO4Y+WKfYwDZnwk45xYY=;
        b=LiDGxUE+ne2Uo5GfOhti7J3wO6Ifp4gXYkIlFJwFzFEMZzxHyf/XXtcUSPe/OXdwn/
         VWyot+RFiMCt/3s7tXQSCm5bFMLdFd0cjD1zA7WjCw7WQi4+sWihvfdhcRp92Y3RoYLx
         VOMVKj/6g0L8e2H1ZYH8BDYuhUJarA7VvqItYit0GH8DuMm772rIWSMhDmas7l0hCdmO
         jeoemmuCaC83IOGbB1MrA6WYBd9mO4ObxunEwH+9y/Nv9xB3R4tZcvEm2m0UWCWKdtTE
         5FNUDGANifHNp/6Ni7dfSzbc4xGq/IwSGFJ/UJOMD4A8zWsFDKZ5m4hmaUWqZAKfLa9s
         YGbg==
X-Gm-Message-State: APuU4Z97t0Rwur63bqvOr9M+PcT2hN0N5DZgjhYdSFvJec8kPXwautbS
	6N5JNIQGNlJOrSKYLit7aaIgg4+c8jJTwePWPZlWKRWgbBSSVHPNJ5WJ4OXef/SN
X-Gm-Gg: AZFdTZdt/XkItFU8Wtw4YjAw9awbSkmzcJP8YHlGVCUnqFw8uXNH6cJooKWPIYY3yCV
	Zi5L23NDgRYZrBHJBeEbZy0XBilZTnZGHYMSFL0O0VQ3B7eMIN9eDTnfkaxYlJAechtjSBgh5Fx
	mhnpGkzQ98GTbuFSODlqC86TQp/JVxcKoRbUjoLSKk1c+atHuc8X9vh5f10uyWg9HiZnUk4O2CH
	cUGnrW9e4hp46CATH8aJisXZ5fKXnFUYILqOkS0wyOVeiRKpwbJttezo0iIX35uqlvdx1tpe6ES
	ZtXIkGAg+NPDjjeSmPuL3KMXe3T7KsO3qMn59fMFcAnzOAFZqEWuJA6Uh+kHR3YTsh4QCNQ9kfy
	aqTz4wde335Qd2LV8IWj7F7+SnpodOS9aFmCmjuZpZ80OAG8NHDO5rJZAaKaYXbE7WMvKcVHoUo
	+ADEkXm6mYcVHjLlolsFbG0FX//UM5NzxoNSdpBfwdKS99Yj0aT2JbiArEOlwVd2vY3+Af4FsQM
	crs1rmuBalbYsNYIhVQObng2dVILVNrB2nZLIjhTuBo6fwJE2GyWKTtUVIYfOp0J6c9FUP5D1Fj
	TM+ZhuBdo+mRjVEWHf9V9QiOQOu+r2WFNvZWyIPt9UW6lTPDmHapd42zQlpCMAB+FDkP6+Dqr7L
	UHPJgMqs6ktGQyu03iBezhM0KF4h8TRUUEChIXTO4+IGrJsLBGkGXn0ZXjwZ9V+BRNm1Ba51VMC
	LzQoX7qG4qh3LT1pvvw6VKQwFh6ETxh6n9ANUw1pkNmSOxqUJCtg8URdcDwKM=
X-Received: by 2002:a05:600c:37ca:b0:4bb:68cc:7b94 with SMTP id 5b1f17b1804b1-4bc19dbb217mr45779725e9.18.1796898687198;
        Thu, 10 Dec 2026 02:31:27 -0800 (PST)
Received: from Ziliani-arch.liftingitalia.local (mail.liftingitalia.com. [151.10.27.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167be0598sm6302811f8f.3.2026.12.10.02.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:26 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] media: i2c: ov5693: Use autosuspend when stopping the stream
Date: Thu, 10 Dec 2026 11:31:26 +0100
Message-ID: <20261210103126.807522-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a829a340-303e-4a19-9b9c-a84c3e18b48e@oss.qualcomm.com>
References: <a829a340-303e-4a19-9b9c-a84c3e18b48e@oss.qualcomm.com>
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

Hi Hans,

On Mon, 7 Dec 2026 at 21:05, Hans de Goede wrote:
> I'm not sure this last paragraph of the commit message has much
> added value, IMHO this can be dropped.

I'll drop it in v4. With 2/4 reworked as you suggested, the sentence
about format changes being written to a powered sensor doesn't apply
any more either, so I'll reword it to say that the mode is programmed
at every stream start.

Thanks for the review.

Regards,
Marco
