Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113605;
	b=vYsYRwRe4NGNoXKIwPvA1abctf2RoL7CKrKEU+rQGnCRpSRCNEo4ViqpbojK0fsIwVis
	 hmG1ZFnnHGdzmHcBbJSmh5ArDzhxjbivo6rSR7cHVCj8ABiuSdLdjKTsCinPohUmcS+vd
	 SwoKJR/V+H9OQEULXXnrXFtveNgVJ+p96icgPudS0OZ8rskPTto0SW+Gqrqiwf1yeRRun
	 g6YZdYpNe09hyI//1Gxcd2AIR/htPNbnR7bGGaQJs2YUNNIXWvRBZym1bGCtloBp9JjMd
	 BMXFcD/t7A5qgDeZkQQUZmTG6LUf5pK6Dp9H96QVxb9gifXJqqwutoCurEMFBa81FrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
	b=A/p7aHp7QGQ4q4RxzHOo/YKKATgHzlWQL0KzEXBpxwhU0gD4a06gtpEXyfidRHvAFrpb
	 R91ZVCRKQlzad+C93Px3s9YZZpOrvKbLnYPoSu4I8ESpkVcf7iDiwOtoXGh0D40yOKD+j
	 ACXR+p8jUQgp8yJ92zPi2R2LexiTvGbPbXFUR1PqViArmUFsLJOXnUCsNDFKb/t8uH8Zp
	 saylM7LFcYgQMl/FNV+QzihXWxKb0y73ShfreAQPdCKGO+mVohMhlV/OCGN+vTKNsYqFh
	 +HuFDz9cOMY1jyT8G2K2uiv9Jq1JIkX7eM4tVL/wV9jqo1vv9iu5vweJMwvj5F2pZhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4GOUFZ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6688606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 08:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6688606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4GOUFZ5
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso15285560a12.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 00:26:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113603; cv=none;
        d=google.com; s=arc-20260327;
        b=S6PN4IuYKS0cmyzFVoirCZVmMo+4jmBN+xvjXNb0F/qtbboRRQmQNkWZkqASHg07yN
         9XsQkHKu3ZB1sL2vhL7RaGrMXp8zNBuJPHLq3rUYPpt0m6nJmy/aWt7BiiNGs9cZzEus
         GtDpZqSxUiWxjRd/i5D3m9q+In4Xr2ZhBpRGP9FeZDQrcKUYqjlkrGqNuAG2HApucySp
         mNOoNuzKUCSu+Ge1wBivd0yxALMeKYz23ERftI22iTWKabwQNbnl2YfQuhRXNOdrOEy7
         p+zPd6TnE3NVz2qSEeA5qPOPbS1RMuc9Ws3YyLXDLNhWh4gWJ/DkcC//MhA0z1DK8sch
         EslQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        fh=vl0vdUNjNZ145sJrwR6YwtD3tUxVOpRxil5eyN4ZF98=;
        b=qa/VoXttpkBrc3mhieeiTtTc9Ag/IJnsVuHuqSqL+pDEq2kiDPnDGx1utaxtKrFu+v
         fC3zzdWiJOVqv+TFiNGTcap99ipJG529F5Sh+mD1ClVig7yc4T9z7SfSjq7wYJg1j3XR
         DSGUzQOGMxL5/Fg3ySHKVovSG51sEbTmv0WMBb3837/dVlmskbJYyvjDGg1jMV14EmWp
         p2gMVa3C2H2H6x6+74zQAJZAT9tLGs4A82EuVmzoWiFLHikg15MsCdIlHiomHzod32bD
         bTunQXENb0kxAshc3RTdgiFJ1iEF6M6UGy/JP0FH6RUhRRPJZrfudZPAkrbRnFMXbxUM
         IS1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113603; x=1796718403; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        b=v4GOUFZ5j+ZUkl456cqtC+Us3oSZ8kXrv+jOzVgtO/tkkJeXV+5gWy6Qyyzv+zSa7P
         J3fJkFMZjS81ubcaMIpY7ofjnxngwxWMdbwmIXht/EkNB8QBOsSHgObLKQ0YtcVs9tns
         KXJXJDECMbdPHT4Vhm7jnUP9BzfiuJF2Vj16j23cBD66hj3CGbMHNKzWWiNRK3dCCpiw
         ynSPpOrQudJCjxEPo/QsBuRiDAfB/2MhYYioTmCoXByYfOc3E7UdHXA6DoqyTLVmXBLl
         LRLt8QTCzbb00wuUKgpxjdfxKh06Ab7MtUiv9njiy+UIW0RkdUe3yLSSN65J2HljU9UM
         ACng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113603; x=1796718403;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        b=KF9LdLBh5LY9AotP3WHYZHRq3O38hdVQsmQ2s0qYf5KpQWHRN7dW1dKrAeF/gt96cO
         T0qan/RMHDgHEJ998xR9Hr042dlCaOt2mgmtY4Ub7gjfhz3Ppn3aQxREA446q70EbUtS
         L1IeWK/tjiGp1aUBZqMWisKOZhSSLvLCMM93GsCoMVXKAevpgGa+ULy/peUyOuMXSuGu
         /fL6uj6gdUhCT6xwNsuBSO4+Am6uQdbJUeJZEKIYhm6jazQ6SaK1HO7w09x36AugvHy0
         iQzmyBP2dlHzH8Qw86sZv5Zslrc55IS+0nF0hhTJ7ItTjLqsyMXcu/4HARsWzDdrDoWn
         2Uew==
X-Forwarded-Encrypted: i=1; AL+hErGIQILVOiAG11ivgVIYytifx6u+pXBRxzC4todJTw2BXRUUMTDPwxDeHoe1gp22ITpGdLRVmAXkEWST9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/XpZWz0M+X5RNj3RERWYLRofegp6OOdVRLeHZANs0iCICzACH5
	c/PEO22sUbKXJrFMWG2PntIRBepLUcvMF1x30mlDUi1ediqDhzitnKCvfaaRVvoxZjAYL6p4C3w
	xtd/hXpzlDiEyw90GP5o0P6wmatqdiyQ=
X-Gm-Gg: AZFdTZcSnBOgXUznLZ2yROXfiPpwdRZGq2mgNcSxmezuZWBPsBhIM4EVv3XoBPZbTc1
	/Zcxdl9z70dKWWJ+qNoMmoKLEGbRS/Nj8MG9H62N7Li7QJadJwVtnELVTvAqyqIPUeCu/caQSTa
	Na+BtjgLCuQWIFGzpDCKkxydAPftPJ399J0hDID3CVgSjrD9I9DgE0U2s1MluD0pLt1jz6n/zm9
	X8Dqz4Yu8KOF79hSYJqtC/htZKUrZt5OkGrhdsDj30fYaMFFBFtreuCZCPFr6DSBCOg+Ti2xS9d
	2Q5qHBYmFE71LDzUNk7VKlPpJ4aHjFlr1uCtMAmzmWn6MyScpDXV5U1IPKmrKHfT+RSlr7NBbO2
	wcXXJtXdEDa21D6YmuvCMs9xxSLiUf7pzzxwkIpnmcJO9C7s8uOU8EjjF5xXS7BfhSvm2cehFKg
	GT5/UXj5QlIeIahvb4D9BfS0m1EX2t5P0uGp1SCA1/5GaQIusmR/FRERnTdA==
X-Received: by 2002:a05:6402:400f:b0:6b8:f674:e099 with SMTP id
 4fb4d7f45d1cf-6ba37eb3c34mr24785127a12.34.1796113602665; Tue, 01 Dec 2026
 00:26:42 -0800 (PST)
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:26:40 -0800
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:24:00 -0800
From: Mateo Amado Ares <mateoamadoares@gmail.com>
In-Reply-To: <20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me>
References: <20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 00:26:40 -0800
X-Gm-Features: Aa3M54qscOfS25QA4VzHnCYw8cYEymcagKws0cdULbgIcdbeOIHM3SBrKtvLSaM
Message-ID: <CAKpj6=gDLXqEKAwBXuW2PkXhLCgk+QMA_zNnMz798sbAJ4UGNw@mail.gmail.com>
Subject: Re: [PATCH] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
To: Caspar Adriani <caspar.adriani@proton.me>
Cc: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Benjamin Chan <Benjamin.Chan@amd.com>, King Li <King.Li@amd.com>, 
	Sultan Alsawaf <sultan@kerneltoast.com>, Mario Limonciello <superm1@kernel.org>, 
	Seifelden Abdelmonem <saif.elden.hatim@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hit this on an HP ZBook Ultra G1a (v7.3.6) during Chrome video calls.
With this patch, STREAMON returns -EINVAL instead of hanging.

Tested-by: Mateo Amado Ares <mateoamadoares@gmail.com>
