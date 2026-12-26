Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798314870;
	b=U74ujfSe8bap+Zc7MuwEoDZvgou7x8CGfagzjZSUi/+Qbjh+/wiZQtA9WtIFYB63tubd
	 uHUB973xXHHhxAP0iT1xWeYqmGnLKq2uaK2pGQeUsTZj/hVpO9sYmvp9aHDEhJ2BObYkr
	 AIb4IiTnb/tQn4Xhx4qiAZC63mrWuwdz2NN4Xhx1ECBffr+W59e/tUaRkNiDrM/sALKi6
	 FStisNieaFz9fTLhnN8oZ/MRjlgUj/G2g/cHVKS+nic3k61FsaK3/GlNsJ55IQik6MPY5
	 EQvgP0h0Au++ONRSn/tvZRQWEjD6I0XT9QsCewXPZc/Bk3+M3lEIj65ynNPKWHWMulg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
	b=BxyW/xuLz2afhmgvph/Q0YHwp5t3zz8A4wwOn0sa2WJvf7dmb1qHJP2gD34v8gpU4M3s
	 sciTLuWqbxApBZWhCzL4LAVRbUahQovYLHaiaJsn7yrliXnOxa2W/bDPIvK+1EXPSQxB1
	 gyRye5QtSYpwbAHK2c5aN+ZsU/muS43PQO5CwZa4D8rn9aFQprs6By/fKtf3mCdfud+5V
	 fZyYMAoc6zIlyq1xbvsauothbk33r00QEXFmILIoXey9uukqSFveAzPZAaWBZHNTemL6A
	 o+aTpdIkRn6LiAzvOgr5MtAOvsxESMWq3TQGK/0To7sOO5shURwj7OH3rhgVumHzcLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mKFXsw3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90258606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90258606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mKFXsw3W
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbac6d6ebso272715e9.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:54:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798314868; cv=none;
        d=google.com; s=arc-20260327;
        b=qCq8LzF4IY7jbRaKCcv7CAkce7s4wUOq3LNlhiub5iRi2mNRNFqIZGfH8pu/n7aoY8
         TFktgcsR55dhs3XBGlugI+cdGtEhSpDaxUQgUu4QpO+/OJhOSYoF6i5C6wk2iFxRCnsQ
         yeqw/7aOUO8xCHUNVvj3xQSbQgio4lnzd3vIC3fRtqqAeAOqTraPTIWs/UYFmYqxnZAL
         7xx/eLM+R9BkI+naLM4P2Q11ZRK8x3nwJz/73rbHrMHHV8aGGUdWIJZTiACm6LsSxvQc
         9/90b+JEIFBLhU4yR/r+IdhEZD8Nyk2dlW13kLA4MUFwZvusRqtdnJu8SVrZRW1tI9N3
         xH0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        fh=Cz5/9AkLBhpexzUxuaofTiYhXIrZDJ6TH16oXbiYJtE=;
        b=oLx5pvwIB1+XNHV2Bo28VC1WFjvFI2YNl9EMR3duwivHD4iD21HPjnOaz04RfrTiv3
         4L3Z4vDlkuelOPvAWYfN/B1MwxVaBxqQotAbq8X+Aul6mKiIQmlfn5ZIL/xAXP/p1lYW
         Yi+XjBweiWtnrmm85YIobWPDwzaaaWxf5thNwj5MLTUcQpsi0PkJoiy4jXFwetVFqQPK
         HbBmf9wd6zGDDHCkBCtuS0kGl58p+N7VVDs9hM0PAQkfl2MRgMa8HkjuRXYKjBe1zxQ2
         T9ofTd4C3Pmnxu2Jx4LcNCU1Y3jKamfOegrkT1kFf28O74rB0N7io/0jyIXzhfn+KrGt
         SBxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798314868; x=1798919668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        b=mKFXsw3W+8TbySDl8krqjI3Nf+MgXxZDHyACNLYfNVJIY5S5UDN4gW+mJaJZ2F7/Pu
         vfazfRjWqCrVqdav0QO8L/Sfycqh46A6temPoqRhOqDWPAs4TEpabgwEuqVNiPq3lnqI
         iZi4t2gR01QM3OwKWmkllfdr79FHFZg13MUHU1ow6kmcd9diwTTZ3zMqxta/KKJuudQL
         U6yUCnTSqmIhnuhpu+drv1t+Bp+WGpVZfN6Sctmw8q+xVCkBSBsx5YCU9FCDAX6myrY8
         RPyIuAt3ip3MAWJ2LB83HBHjsHLS/Z7nnffv6sOF+Zd1YaA+7ZU3TRQpvGzFkXHWcR+o
         3oMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798314868; x=1798919668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        b=BNfINTEcKyspQ4Iq/2rGjX8Nzwc2KhNw328IFPYkNXVmtoy+4xTqVvFzoHIPCBxgLv
         L456d0uE6GsHKFtRUcZRjZFjhllGrirEXbPW/l770UZ6X7mme042duliLklOg8+I+3Gd
         bSsAIMtidRdQa1iN2FPVf3AG9+k+JvWzu3pvr62GSioG4l//Atk3XVfBwBVT6o5sq8ON
         BOmNLwyEJYGUa0aQ66mUQX9CDZy8ZCIOZKlnAX/OgTLJyqxnEKe24Aqs2zSGM11OYasj
         iUOsG29Ta3r2QuprDPzU5RV7efrxe4rT5QST9O9X9kCTlzjmiWQWDC11gnBZG/rwwqJd
         2NMQ==
X-Forwarded-Encrypted: i=1; AL+hErEWYiRKO9ipVQP1aTgGB4GP6XICx7L0dK7nYQENU0t77cb0nH7PUNgA2jQhddbG76RZLiuCjPgoMt4i0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9qghZTX45LyDs3eRK55grwSqGym4jO99LerqPLkpniIiXy+U2
	J6vmYp3TO1R2wDkbLRcQT5HBesbjvDX8vrxd5PqsbZ29DlvHpwckXPgbSVMQZXlBC3Om5GjK2gr
	0P4EH5bGT8Vf7MnYJVoM4nkc2gVtUFlg45COVGPp2
X-Gm-Gg: AZFdTZdQjo4zuXXkJzuLOs5dkg1DyVe3PXqj5hKUbBKw0d6BO8yLnPUY3Rd4QUUAEbP
	9fKGafPjUOw2SgJq8DO2uiOS/H4x6uh+o6eS5lpX8k2+R9GHCn1F+oIcIAsUC0zTizuTYi90tji
	JVDEFEgmGqYGB0+ydg1JagfklWeQbKlQE7Z77cE0SR3Hv5ewzXt1umaIvaS2QQ+YlFMRKijo3Xd
	adMrbelhx3ebbP8Ee8Q1/VNydtTkoSxuf+aEhtIWAIku2Ia/TL2sgYPI17QYC6H+hSVse2/cJcm
	ZlNFKZQG4BIpBqOiLDVN141gR96sUrP2TFMcA5B0Sgudd1G4f6NBEu3G2+RdTPOqMA/IpXyuD7q
	81W+nWP/QNAdvPGdRjS/Po0dUSFzYMQhMLmsrYfhjGgzHtaL9d3F0EMpzCegw2T456yA8jE1mGX
	Oa2fbFA3Uz9+x+Jg==
X-Received: by 2002:a05:600c:848e:b0:4bd:cb68:e1fe with SMTP id
 5b1f17b1804b1-4bdcdf7633emr3318225e9.12.1798314867567; Sat, 26 Dec 2026
 11:54:27 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226191906.37326-1-aaron.ilift@gmail.com> <20261226191906.37326-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226191906.37326-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 11:54:14 -0800
X-Gm-Features: Aa3M54qeNjbKME7iR0XADQKf2auhfSn_bgdHTJJjiL5nBXX4q9rshjw7I7wE06s
Message-ID: <CABdmKX3jzS8Pi=WYmiJTG+jKoSzEPw9P=9qfu_DuAuGCu1Jb5w@mail.gmail.com>
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: Aaron Lloyd <aaron.ilift@gmail.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Aaron Lloyd <aaron@iterationlab.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 11:19=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com=
> wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> program ran for all test buffers. Then check that the next read() doesn't
> run it again. Without the fix, the iterator starts over from the first
> buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
