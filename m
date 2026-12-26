Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310323;
	b=xdoAkJwaCrmhIH+6zt7+Zz/W/OVlooNkRwXFyugVLYnCM8VWnQUw+Gs4JrLlQV93XwJy
	 I4sJA3SF9yKkooV7uJdxvURBPCRJ/08nosmqHSv+YKkHllW7C1SfdPTy9o0XieF7moxy3
	 3VrvJg5axJPpx/y6LsaI+lEThla1At2tVHQFdtD0GURlkQRCNvaK5mk/NDVl9J1eO69Zg
	 iavI1kHY4GeleCOVI2cH2HGg91j5t+7xx1cyfZKZVhtbDRVEEMduc0yc5n3n3f15axHoB
	 +O+vLIgBKiDiv2p1yAETJZsBcsT8VcfNmJCZKOXhLbgnCqdm15mBPQQ/weArFJGvOig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
	b=JfOq5V+BHH2OOx/rD0aL+ZCmOiZnp52iBo79ztxU2ahfbOJxpMFD09tf8Fg7zuD4azPN
	 4L1/VxAm+gOlMZ7VD3b+aRw+zzbQHEMGWT7meYApEjdTmSOGXU3oRHqrpc3dyYZpX7ZDV
	 y74tniLL61jNyYTK947OzzTWJ0uLmH5exe67CHmyQ+od4XvT68jFLvbRa0hQ8H3s07dhN
	 E1pa26hjVN77bL3VDouc8rRQVLu4EWYa+TT1/UxhavsCHPAle64WdHghexx0gQ5MmFWTW
	 y/1bNmwMUKqnXAA51tAuOEzRF6zTLXM8+TIXeG7QZWJlaVEZGj7KRLi4AJBVJybrA0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndbzru84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02AA606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 18:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndbzru84
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a018493d57so266545e9.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 10:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310321; cv=none;
        d=google.com; s=arc-20260327;
        b=lu8LP8IlrhXZtv7hh5cO9INxLqsHs9xSaacJnXkHcZ/DqrQaZs8XMsgh98dmEW73xz
         SaG+eAuvDnv5Vqm4SN95MszDEm6iQkUUj93x30lXL/qHghJVD3hx3zG/0wo8iJZyTPh9
         Gez3LhXb1+pmmo/YJgd0DqqljzPeG9PnCPEx4kS46HDgySHgmr9iDuGnE69rQTdnAYYz
         ySi3Sp/JwoFg8SpG24+5Zr0UI9kWz93cl1NP9O9+F/S+TlllcrzRjLYOKW+Jv7RxF4+z
         ft9w1IAf8PEtPFi/uWXeZflgTp4Ut0kfdfn9Ag50R9EoFoGPx2/ifmWhq8YkWueIsoee
         dA7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        fh=u/tyf/7vkzJoU9hRvGY9VayndZ1A4uUGnZZZpvevIUs=;
        b=Vv9L+7v8yJpHU61B4ROjn5zeqQ9OnBoQov8Eeo38uugFa+j9h7WhBhZwQZPn/AVfHa
         Z6/eT3bPfNgUGw9SLqumOYsv4Ltk4vsATISiMXdtCNpyspsTKDT1bOS7y/jMzG9xJNVm
         7f3539PL5nCNAdZo3Ygn8as1Y+14qpUYK8pMSCkg/cPMJplOl8QtKEQmwMa2TdXYfccf
         n427h2ZHHYGcADyJjOa/3mpbeRRqtoBcPA/QYk1J64CUdfkxQXkuRolcxroYn2ZBB2F3
         OSYVxN2NnE10S0+hHkcvkT58YYeFYN/7wIu2BBF9aC1GUcgu7wJJPkS2CKVy+6/stVcn
         KFXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798310321; x=1798915121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        b=ndbzru84rUxa0Egf5froab8/stYbjwAnM+YWWuZ0COFSrVUZjX3aguPY0pof7yAGjN
         mEzSqfL3TjJgYRE3inp8n+RlJ8zrkB8VkUbZK86Yp9y/TuCMlC6e33uktxhq9FTFVyCX
         ucTX6Kn09ZL6E5i2wsrNylIE1/8meICE4h99n61Nz+tn6iroARLE/es+CiFMZrkRO/FQ
         jdu8kESKITaBDnN9oLu2rz+2NNvTgdTDSvT6KdEoqpC+KWV71F1Zg3Yuze9qE/+CngQ5
         x+TgnPuw3NSqKwMErmwCEk3fdZshNnwEW6rSN8zLG7qcluJQce65NZHvWHVZKFOJ4QjR
         5OHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310321; x=1798915121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        b=gL5nB7ZS5QnovhNZqBkUbe+aKX4NLL4Cd1wzVdW6LFpi8J5SmaHuu5Ngl87KkX9Wzg
         M287x8ktOVnhTK2eDnqQKhRkhxkD7sZbVq939TNbGn2JUeiUGc4IhJA80Gbp5ta+EFqr
         Iioa3i3G25Y6GqkP35Cg9svUS6f7AdxUJ0ZIrAxKzj/y5VkB6J+1VoqwmV2vOWNoCUvx
         LvrgRb+xOMq5vSKzz8hcrf13SfMm7CZLHdYtejqiqYuByLVXD9yXlXKK7xap1QMdBYTw
         1SbUD6/EZTSlwhMFepzWtKOWZlVJ8D7MZ8/u+bU+bCgwlNZ75p90wJHoeHMKiBgxEHWi
         korQ==
X-Forwarded-Encrypted: i=1; AL+hErHIpebgS1p3x6h2wJBep2ti6rEdtg4PngqCSwaQ32lFTNnw/f6JIfseEgcCaCroOmWY66KrkrE4uces8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4VP3jpytDruGcSq/o7j/43XIDwAWMbYLXirLZDW89dLVcbalm
	LA28uUJhG4VDeXyDYHCfjhzQSgEd6hYK/BxsHxZOljIERglqFZi/aadFwvyJVpyTF0Uci72UFYP
	wixldd7xpEk+R1sWZY8pKQI1hWAfbOiBM8HmaGEow
X-Gm-Gg: AZFdTZdmrz9v0DgEdB8SusTbmhz/uQJOBYdBBPNqHZhKpXeeOzy8SXuXLBSsQ41gj9M
	r1UO95DfAoWTWJYxQy3XY372+n/ZOIxybubY698mDdHhusrDyAtpZwpLw0OAf28lom/z1z6HGif
	HU1JeW26yLc/I0bo9umyzp+ViUZ7vxtZ1AsHn6wDYqqa7PYMkH8gTsLbbzFblTXzPfB6fecEU0r
	hJa2h/uM0TeK+/NCgQOkXnS+zCIEuqPRVMXDbn9aE7JXwp1qAdkjnswzjLPPUY65dt8m+e5q2Kt
	bSZSHcVxlvcEImyECIJqhE+pd7g9ol7ORirzYf6/LfoHb95p725pTB95BJnHfL4D3oqqK3q8A9H
	lSJMLsKzGilgxojGpQ8DygndEanurX8zqRCHzz/kyKylTDhtdDiqRLeImULT4qzheO1085WbAw6
	pggJIRSQTdn2xg0Q==
X-Received: by 2002:a05:600c:858d:b0:4bd:c261:8b91 with SMTP id
 5b1f17b1804b1-4bdcde65b26mr1824565e9.3.1798310320790; Sat, 26 Dec 2026
 10:38:40 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com> <20261226151801.371978-2-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-2-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:28 -0800
X-Gm-Features: Aa3M54pMVshiOkIMIApSffP1VbwZKAnmnTIbpB9gzy_8Es--Is2NI75G3SPjjv0
Message-ID: <CABdmKX2Phh8drSTU-NDy1CiV1yTEw8tjBU6modY-H7GPa_-s3g@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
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

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> If a dmabuf iterator program returns 1 to retry the first buffer, or its
> output for that buffer overflows the seq_file buffer, read() fails and us=
er
> space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
> reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
> ignores p->dmabuf and takes a new reference.
>
> If a later read() stops before the end, the saved reference is overwritte=
n
> and the buffer is never freed. Otherwise the read() after the end resumes
> from p->dmabuf and outputs all buffers again.
>
> Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does=
.
> If the list is empty, later reads now stay at the end too.
>
> Loading the program needs CAP_BPF and CAP_PERFMON.
>
> Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
