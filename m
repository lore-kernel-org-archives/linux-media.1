Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442543;
	b=DM1IhpiSTAzi9Hs/HQsLWM2jSdRKtbEElL577diGmdd23LawH0Eplmqm5AVXOpnVnSlF
	 yV1BfgHVUm7HGdWEXKf1mxB2fR3gThwpI19ScCyqlAbiLNhV+RYbLcQNyR7f6gcn0HXEx
	 NQnMfgmxiuaJpBivYvESyNGZbJbKQg+kkJyMUdGMFFlUeUkT4k/RsHSN5T45ODhAzCI9l
	 DlUqWyRul9IgXqsUAjTNsgoSE4P5N7t/RU4LexQsA6uxGxiynRjj//MlWE3QbLiyyVdtO
	 yXC1j7vpI6S3+ALfLiNGTv4WFdIeuQBEKCd2wR0BOhWM6KefrnFmdlIrTt7440Kz9dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hzEB74shxHIFS4Ajnhmu1wSUVCeW8VjvaXruFd5Qf6A=;
	b=NZHzWrDiBQ1+pgy4nLF/NZUpsbmGErAC1DsKByK7V0c0kl8SIMJHbEINTzrKikyKVJT+
	 bKkH+2efZgNuplN7LfbWvhK+gpMx0inDQ8ZNMKYHEcJC0b+nNI+k/nWzu/Y1hHi2gfT5T
	 /Mo1rlVZNk23gg73zML3xftbNGAT+0EGTHj+gB15zRocntL63wNbf2/aNdo9iRn4T/RlI
	 jj0/VFKCOrfChFAUo/IL1BI+9gLTyznkEIKqkFAq85Cz0BfpjqUDwHuTtkX8RFyyyynZu
	 Q/vANpdMZLSb/Q3R3dA+QOLN0GgWlGAToxutPIegos0S30fUCn/KS617t5FovcU7MIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jtn6SPY9;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D944606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D944606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jtn6SPY9
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso6367567eec.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442542; x=1798047342; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzEB74shxHIFS4Ajnhmu1wSUVCeW8VjvaXruFd5Qf6A=;
        b=Jtn6SPY9GeLaQtJH7h7fm2v/+vtoQ46ZmEzaHwIQDIGvw02mobsxrEucrboUdZlqTm
         RrBjHb7fWHQJhjhLwl/M/iJ1gLjiFaOJla5UOeefN/w0z09/1+8Tj7fKlkiKLx0ICuih
         tC7ckjgiG3/wsg3sMcgQ8HUzXb0rNntyN72pQorAcIPvOz70eirZ3zW3DDAmzzrT/vav
         E542fkLt4X4H4GQotMcH6oGxAZO0Vhyf26YUqwiJ+4A6EsOd2bycp4MaYVXiXjA25cC2
         fjOiWj8w5JX5i/2Q6XVYk/XeMDGj6naR9lnqKdXCjvUv5q42JJdmXF4mYgrNdI5W0gHG
         rBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442542; x=1798047342;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzEB74shxHIFS4Ajnhmu1wSUVCeW8VjvaXruFd5Qf6A=;
        b=ZSNM71MYktumOTf8sKqxPQycwSXZKHLzRpMZ2B+xyqE/oVaLXtKOjfr77FVgWdJEk9
         N98GLoAwpClihIiIDJj1+6JPNBDzGTNTip9ZP3frBNqHNZv7RvAgJXBv0LyJ8FQfWdpz
         zkR9RrR2WKAZ8b6N0Oe53a7NgA7OqdZtS2Kra8NsyAFPXv2bJGkaDm66WXKHpn+ucChf
         350QBHcVVkas1rCrpeO1ajz0dRZZU/iJFkEIQyyDqcdDe+WoB2EuRDtyuCIQxvy5BajI
         9XFf2AtVfmQVOeTXyJTla4v3VUqYjmonoyUmfAlSBIwLR2m1z/w90w+d2/vuVwud20bT
         IevQ==
X-Forwarded-Encrypted: i=1; AL+hErHP1DtNLkugJirRU2MJUXH/wv8sPYvokTqZnCzJN9Z46HGcL8EvnUxqNjvu6s76KDO7SefM4b9ugWOTxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXIXXAV2UI2BMqqMlLsD5gKt9OKvo8GqhZw2awDEV2UljR56+v
	YSqNt3GoFPWpjCwGq0pdGf+cJMezZvtmayEeCwXRrR1vjtjjFiNlyjUHdEM1DVEUTeMQGvnUwFl
	quA==
X-Received: from dyaw20-n1.prod.google.com ([2002:a05:693c:4154:10b0:387:4aa3:f8f4])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7483:b0:38a:42e6:f9f
 with SMTP id 5a478bee46e88-38a577d2bc6mr3539760eec.25.1797442541627; Wed, 16
 Dec 2026 09:35:41 -0800 (PST)
Date: Wed, 16 Dec 2026 17:35:39 +0000
In-Reply-To: <f1b7eed8-025d-4885-bcc3-9b166c2f1313@amlogic.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <f1b7eed8-025d-4885-bcc3-9b166c2f1313@amlogic.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173539.55450-1-elkin@google.com>
Subject: Re: [PATCH] media: amlogic: c3-mipi-csi2: clear csi->src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-02, Keke Li wrote:
> Hi Elkin,
>
> Thanks for your patch.
>
> I think you are right.
>
> Can you help check other device nodes?
>
> Reviewed-by: Keke Li <keke.li@amlogic.com>

Hi Keke,

Sorry for the delayed reply! I checked the other device nodes under
drivers/media/platform/amlogic/c3/:

- c3-mipi-adap has the same issue in c3_mipi_adap_enable_streams()
  (adap->src_pad left holding ERR_PTR on media_pad_remote_pad_unique()
  failure).
- c3-isp-core has the same issue in c3_isp_core_enable_streams()
  (core->src_pad left holding ERR_PTR, and c3_isp_core_disable() is
  also skipped on that error path).
- The remaining nodes (c3-isp-resizer, c3-isp-dev, c3-isp-capture,
  c3-isp-params, c3-isp-stats) look clean.

I am sending a 3-patch v2 series covering all three drivers.

Thanks,
Elkin
