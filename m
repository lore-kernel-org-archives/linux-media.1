Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073390;
	b=44gJxG/E8pY+bxidmB4mgt8koD52Y+QTGUukA5crVZppQdlJU/OGiXVWIt6mZqBNjb/q
	 s3mjxIwtSHMjhWBbcYZeTmcGWJv6osgSHoiYs6dU8djbO8afdTF8k+S2OOmq6JBhYXKy4
	 tmucvCIkhQcSHNsPaWWbCaB2Rrk9W2iStfbF5HdfllvHj3ZufhT6q+7BGPFl32i8S2TrP
	 IoZIi55y+26IPQAV5mRmMvxUsRPen4AdpzCwGRQZGqGfGAQW/3w+HoRj0x3CKcYUa2u0G
	 BdKrqlCD0osrzY69OvaqI6WxWfzsgkHyOX+oXXQhHx1ghVUjZiVJzt318TCAvKcDCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
	b=dkaRIpto7DEcq1dpUuRaxU7dP69hp2iRY8paFvNCsAhMfdLUQFOW900hqrIrn8p/g93M
	 pQxbUNx9/OF+kIM2iwXnJKI2RPu9/aBNalX7JEeXNHlwW8FGpCQOuAv5GZ4j51HhrAOwz
	 nweEXPcX46oPs7gKEt7YeeIrEgCj6OTUivFFSmT6x4B+mAxDpRGi0fP18GqcoBg0+dcQN
	 YsFEFef868+47L7kiqIv36PPDMBCv0elUotMKURtNc6IVhRVHZfF+HI6l4Z4O+1bBiVzF
	 N/iB0hkENm9JMreMJSjRaS5r+jz5ZAbYdVs+IFUD0n/0H8ooi6HqIlI+ONgdspDP/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="naDwc/BY";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCDB606A325
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCDB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=naDwc/BY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so14179385e9.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 03:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1797073388; x=1797678188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
        b=naDwc/BYbriDCiiy57P0aTHaUAxZ1j+LH9kqN+lkSYzzTjB5TC/fEiB7l1GP/Njz0M
         U/FTfZ/kV8VQCerueGq9Tbh7wGCoTfh8hOD5qj9hWI/caWNK2w7mD9gFkgKIFXj46U0I
         0Xh/h8kEhuOn7Hwywn/qec8UzWUikWBfIY70BO4sGUhW6O+kyaNq/z4Ty1whVLYveoW7
         vVqtoWV2LOJ3MOFoKrl/r3KEZ/6v5cgNgcoIJ5Z1aRDyB2+LaX/emU34zhryIX8DUMfO
         oqVo7+ljQ//OcBMKVxSFzbSBCiv24smXn8Olm1tEUNZr61p5qoVn/vvVFOfNR6cTXYLO
         A1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073388; x=1797678188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGrMNci/0JyjqJX+EDmADwQ2kHvjMXbK8VVZwcIFTsA=;
        b=NfB8vpsWHEXRkH80hg8V66Tmb2lZjWyEJs/I5wgwomXLhirOvPEpCTKI3r45BfUiZN
         OdTz4qzXG1lP2EELu8H9zMF2ywTvN/l6dIqBBIvDNWiZEkg75VS8KbNOa+y7c6fDrTJ/
         hDrolW5np4eTuS4SqwQT3kGh6xnYhK7uvpZc/cj4pGxCu9ZAqs0fGuTRhlDU1eaqLSDa
         K6kkoE0cv433qp6s1rARE/3ei1VNfmsY6noperfD3UONS4QR8WNcgYpuP7dgH3gudNYa
         skap8FayMaSc3I6kfcf0WkzD/TexyxERK7dxAqg8QOzwVccoz2Zs8Nd6rwg1T8lSxsS8
         6cKg==
X-Forwarded-Encrypted: i=1; AL+hErGkmlFUFkQOgkByLDkGB6zOAKHeZl7Vj2oKj1jVoPIt8TtNGqW0l6KE4uaACPgM2RyOMIq1bO6ROlGqiQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+nDT3V9elFntwk9Nhwt0vtD/AZGAT4/4O8gPjbcPOFRY/rtMM9
	9uq/yhYfP0qKLiV3N0G5JlvfUF45/frW7JDNa035CEv//YVwN0WTLZ3NSM5CpETqGmg=
X-Gm-Gg: AZFdTZcv4Og1fFTifrv2Rk2uRKrHV1OPT22rfFcbuuC/pZSHCjbYPKbFa1bnEyFjdeL
	U+0m3wdzdd4OsbQMyI2icKE4nm489PXbVMyPVYEvKYXvxEDrvUTXrnSFhV9r5hpe5myYCnt6H4k
	/4H5FXuruP8mZS1hADBSzf7eNoUrdh11AT160IHh46Xw3opy0ruqhpQu2U1QqXWVFqB5NnqAlS2
	ISZIKH0VEbP92pPBN8pAnBzNC45vbmO6HYFOf8pASbkM64C4XSRW7JlAFMy7NXncesvwM5/SIsK
	lYh25YahNYZxPQ95oFh7rZD3nTZQbheRpEIx/jXCyW8mPjuEkj0+tm7ML6wHmHcrHY/fxVXIzKB
	BaZ5OPk4wPsmij+qa6tSU9khpMogGA62MxSeTtFJ8GQM2pvp09zc3aWpU5WAyREQoboNuzOG44E
	lLTUa5S50G2Bhn24QST/Gp6K8JRENcw1nd58BDNDlunEPFd9zmj0bxuphy3yCrqOLRYREHEw14f
	ZLRZ8+r/RYoouxgwQBovedBpV9HrxHqHYWJ0aFLhhpVKTooIyyM2HVApC4F2WPYVBggKPS3cl36
	iNJAIYvKHF7BhLJkNOMDYMU5qjD3UY7QuFTbrUat/hswFiL3F41XdxfN
X-Received: by 2002:a05:600c:474e:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bc31c39734mr47101805e9.16.1797073388287;
        Sat, 12 Dec 2026 03:03:08 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm86564695e9.6.2026.12.12.03.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 03:03:08 -0800 (PST)
Message-ID: <6053db6e-bd79-440e-a963-cb8d7df57047@cogentembedded.com>
Date: Sat, 12 Dec 2026 12:03:06 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: rcar-jpu: free the IRQ before releasing m2m_dev
To: Hao Jiang <haojiang@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
> IRQ and clock resources; only the test environment was modified and the
> rcar_jpu module under test was unmodified.  In the test environment only,
> the remove() window was widened with a kretprobe.  Without the patch the
> report reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on mainline; with
> the patch applied it does not appear in 2/2 runs, although the fake
> interrupt is still delivered inside the same removal window in every run.

The pattern of not explicitly unregistering interrupt handler looks to be massive over the drivers in 
the kernel. Indeed, interrupt handler registered via devm framework typically remains registered when 
device is being unregistered, resulting into windows with interrupt handler registered for devices no 
longer valid.

However, a properly written driver must ensure that the device being unregistered is no longer running.
And, for a device that is no longer running, interrupt handler can't be called. The call you are 
observing happened due to your test environment is creating a scenario that is not possible in practice.

Due to that, I won't ack your patch. I think it just pollutes the code for no valid reason.
Devm framework was once introduced to avoid exactly this sort of pollution.

If we indeed want to avoid interrupt handlers to remain registered over device unregister even in case 
when a real interrupt can't happen, then I believe we shall address this at core level and not at driver 
level.

Nikita
