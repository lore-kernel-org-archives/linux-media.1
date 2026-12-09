Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825849;
	b=1q66PBTxpND82QyTL6PkCcPQRFhMlWneFOvWQyraNnk1RP2vbp14bDV834UxgNRNmzYg
	 +rra/+XPH5aNNpjoJsmWK+OBVOIy+bZtLRRpxUCWAmo/r+9zcjwZFAT6oa9B+vkMqFkrl
	 /8CgExRG8gjAVpQmlRgW6XXxA6DyC/RLp+ye7qqFsGWel8auj+JbWxPp77PLmutKZAejG
	 Bu8YJhj57WqxjLD294sTTy2Ffi4AYxV5fbcFPzIMGVThjmMyB3NoPr0qUVWQcEXl3ptjG
	 eaOA8bZfZ7c5VS8HE5KD4H0mjP4TjqKBXbTrKgeq+S2ZEpsBJqFsQ1+4lt7Jwpvyl8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
	b=DV/7zacs3r9ZUW5j+exg+kyOM7F2RWmc7eWE4Y4EkUvL+hYVmpgjNZrolTcJgW3HtH3n
	 R7MpP5Sn19bs9xA75DgPnNQE+CejZ7HOheY7QOrRCSEy4390kJS0mhcecLwGoSmvGOuNf
	 xJbWB7BSxZAYU+rAIHaQvQqI7/OnaVzlDd8cnvQEJG1WwX3LrxuUv2p+m4o1sYeBEVrY2
	 y16Vhj6PkVgu36+PWnNd16sooSPhtQZmlIbtc2VVJ9uR8G/3BeAzelILVqyUiFEq6v52T
	 ljWhQfY2/6Ip1u/v/getvKb3km8fG68OvqHf1bHJnEzs0/DhV+vSz0onCYix+Tsq3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA7E606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5691925e9.3
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1796825847; x=1797430647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=OThJnsv+XpQajp7GsIBhXOjbG4aAflERUScezbtQ7Shi8kA5tiTbbZZoknOrmcl56P
         btrVdrkg2aH5JGEtAV7r8vMBn8anyUelkCWNgc42AT63+c345XvhHM61vGA/5isg/9wM
         WVajGU0S+0ilbpRuTuFP+4lnuKRD5RQuulVA9DRbV2xmIC76m4+W3ucp7zvGyckyv4jh
         jHP5H67skBk1IGD4uHrwjcM6RRtzEerP2/cFYM+X3DciDRBnx3nMLopmhXXHM8EWkz+f
         MY5pPYdJxfVdENKJJKggk6jrgg0JcnzRFvgBWhhpgD2LjK+sETyiPNvNNG//8dqJDTUO
         Hn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825847; x=1797430647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=EvcwsnISkhfeR8BfQDSISYNRbNqO8bmY2gWOBKKybHJIhVOkgUfi9zhl/ESl/hNmRv
         bHx9x8vHwKE+NyNP8kv2v32rY3XsRE9etH9I/NoTsgZZCIUDN43o9riLBQ5rVgX6r3Er
         EOUbzL+lJE83ZkdYD0IUlvNqfVvvHzt1Pt10RsrV8D647WCnHo9swDAPGYplzR+ocRh6
         SakE9Ke8Id3guu0UNlCtgEzhG55+j0pPMhFEzaFtKm2nMkmhyZ7P2WQ9HjQQuJE8CPAC
         Gdm+5n2Kz6FMZBHImDboVOqBjJYIDy1HB09E5/b4abyiPUd1GRQGnRwStJ/0IkHiztpP
         p3+A==
X-Forwarded-Encrypted: i=1; AL+hErEoJASp+ROfA9wFOaKpoHuy2MSM5UiEp4MK8/l71Os9Mm2Mn1Mf4OwfpelUQgWBi0dqs6Qq4YJGHye5uQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GcrqU7G3PY5OLuY+yGLMiMWXz3tMyHVoCasxuxmJ0lnbU5og8
	hL1JYNdcBsa04mope7BGt/J9lWD6TA+A8JiC4buNkRUDSvVMG/cyP6PbRvIIioblrMqZIbMoFE7
	Sg32q
X-Gm-Gg: AZFdTZcO4uul3frLhJvkC0KeV3QPiMKCmpijPCdCY/FwXx37kA0rZ5ZxBRy4dJyJNhf
	w920SyarYoZWAirdPz2zP6HNC+LPaYPclT/8Wd0KvPqTWo4xKvUMkfhA9a/3366wjltdfVdwHZS
	AO0KQPa84t1TdPH4c5c4+KRIdJTaoreeGFK4agsgG6VhhoVgOMErc7GYZoJgwNepYki5yrXgXzS
	mCyCCWZPIPopE7ASbqOmufBOD50+Xz9/meJJxlEJwpC3ccB9lRQLUWCjtO+gy1Mru1DwUH0zDQE
	veFnFgzWB6gFRvPeb4W7ew4/XRt2ogaFuLN0fLc0iShYpby+6p3bKWI26BO74GysZGpPXJQEEq0
	NL3d5cKG+psIRu9qWDugq5oJq+OdkKiZXo4ZGRQVWhLLZxescMGjhwePMRTcX2pkRaL+7A2Ohxi
	OtVT4oYPOpqMQUpDiGfHaj+W+JCTvJKOUMpSjieG0DMbZ0ba62mQq9CsofhYvlUYMW7+OanDhd5
	15iIDQ8740ZmiPKJqiS5zh28X66JrSQm38t5Y0a8iCk/bZMA19sTEequXx87q4+XdBp4r/krXXv
	04sUHMaHN502BSbjzQojNTy4NMQyAlbvY9keLLZT/RcebY8zOwvroDm0
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr54760485e9.31.1796825847019;
        Wed, 09 Dec 2026 06:17:27 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm5333199f8f.19.2026.12.09.06.17.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:26 -0800 (PST)
Message-ID: <ed22c460-1c1d-4857-bd97-56074d41548c@cogentembedded.com>
Date: Wed, 9 Dec 2026 15:17:26 +0100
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
Subject: Re: [PATCH] media: rcar_jpu: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Store the driver data on each video device right before it is
> registered, so that an open() always finds a set up jpu.  The rollback
> paths already unregister the devices in the right order; they need no
> other change.

Acked-By: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
