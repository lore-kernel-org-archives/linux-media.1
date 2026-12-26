Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310338;
	b=uiEsKlIxdYBu1///DhdKEcYKwV2L9up/zMzPSf91SpgsYT3FUFG47qVUiVXcr9T7wSqy
	 e/ttpliV8Fuph0E6MboOcySyJNo0laRv/R47evfKyNZsY6L/6ObmkFt4i3Q1WN3eYyRf0
	 HIEkAUoTyDvLp429CkQyNO6XMeJm3lsVZ0YeEhFinFVGn0syUB+IKjuq6ntzAFM4tAGhF
	 xSEhsstC+ykuVmOLLZ2ZxWKFXhV61hqq33kIxqXGP2FpZLlqz01ijPoBDQMelhZ55HyVL
	 zNjkqvJ3WemXj8f6idVm2GI4/dIwKox42LHcOcW9fvJWLH6WgSRXppjXXz8ce98RFyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
	b=mP1UXIgxBCbEBju/RH/3cywLJagBpMLfLFpCKuAHzkvvgAoV24vuiSCgy2FscTTd/rSE
	 R/Q6/UMPTm0NClBKkBl6Y1n5NU4z4ZLCdEL21bNyn9mSgINeMp1TTlGsGzAio/eeAE6fm
	 SKUgOtEC51ri/OaKKOYD+bK/MhgS0UvXAlN131h28vcreiAKN9U64aVcSdQYGaShMlu2n
	 UUUWc7P2IGTk744Y54bbNp+kONeL8Bj9qchVtMK8YeBam4/hENyJBo9JRRoAjf6FcL6sY
	 fkwD8sJsAqnYrZEebUroKk/tD3BKctOoSzsSIVFBDOgAhdt6ta3auvlSt9JqLPD2Dnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hn/M9F/B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DB6606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 18:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hn/M9F/B
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb723cd09so227085e9.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 10:38:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310336; cv=none;
        d=google.com; s=arc-20260327;
        b=AnoVMd57jfJIdRGo+n4ieS2RuqOP5GWjzfQhOQvbMIh2J/iaZ6Lz0u1e8+xidqkrsG
         bgqg4gbZXZSpaQjhEoi3KA3Om8ED1MW+nWn8fy3uxB9X56lPoT8WfFWmtRo/fV/99+Ej
         WmoHI/S9y3EWKELLqmOc3eqaPnNXqLK8vNP+SMJv8oUIxeR8j3OOG+Zh7qJ/g2Z7EXPB
         RG3RNXJECXSREV2kO3WrbXfOFopkofkBwUvtujPjbr5dcjrnscAa3lgYoZ4cn5CMriRk
         yTxaujPuwCYizdJlPF3W6Xi6DNYEPO633AJ9jW5owgo5LCYEpMfdRF8z4wB6iEyVhKRV
         Gbew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        fh=eQsvfCNAXkqB3GDgraSb/0gsEOIPTLmc99uh9GsSvt8=;
        b=pAhTW88Y5R+zrOTqN4kcfC/qK0DjD/ImfmtaAs0YTrtaxT2l5uJLewriIsin+9xacN
         Yovf+/tMTXaMjg33tTW5GW/TDmJjVzbRmKh1qIeM/uPp0IQRyZxXxzhl0zy9DP514Kq8
         KyiXC+ToE0MIhBaO3JL4HV7EhQJE5Easrkr8UnUkG9o1paaz6DpZ1jNqA/K+0YWKYZiQ
         2oWmqVAgVS4On8eRLj126BQrw1gM7Qg3RCC55vnU1OhCUS6DklHnF6vIUw0LVye60FPf
         NWA5vcR3ElsHM2+9a5FKaLNpY+Xg2+gk/VMDe85yD/Nui6vDL8FrsQ4AZFmFNdPTe4++
         xwXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798310336; x=1798915136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        b=hn/M9F/BM6O8qStkXvy0HK5m2eoSkdsjwEQkYP9F/wi9wH+saSweU7VRFirWwPJOsq
         s+qC5GiL8btwykgIlP6lLizWlJRmKtwHy3F717W9WqE+Q49ESsiBCgby2RjV25AefWp1
         FIcmx3CVrn9J9uAH7z9VrFYC9NzW9tmqEqSnbApKdBLEp25o4yRqnF/squI7czAHmcCb
         E69nRaNf5LmQs6VNrJBph9CjjmKU1tD00DULLe8hENNpODXOd+naShfTmM3e86YEVC6l
         x9LftvInVM2aOD+kdErZS4ANYqlN9yRZssZNx4wlT1UJV31TQRNwt6lYsks7U0kKeYob
         UODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310336; x=1798915136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        b=HYxaYR5L9s/OD1GyvXNckgv4yhIjDwrnuGxCZ2GC4qrU1P6s4B3KCJoopEffeNVmpI
         f4DOTEyHio80b/C/8rRc2qQ8anbUiUJYH099fzJX5EcMzKU6SIiU/6wZw7i5DnDp5IGg
         wSy03x3DphH9XELoLtu0to6LK0Vv6wxXcCCLuhqvseniLLmFUVUUtwThboSMT/DY4gjw
         R8beVag6EHI2YiEWRWg/O/VRlzmajc1AeSu5hFXx5Eela8J4Ce3cp6fsL0T/pkQPplNy
         0GUnV6WRzgIHN/JIZwLMfLLi9281a8dfmtlKf/OLg8ylXMfdAXsHgsNJSY/e+BRgDDkM
         qRPg==
X-Forwarded-Encrypted: i=1; AL+hErEhb0c/IWYnKAoufoiPBVJ5NJqzg5KTPsk6BoVOLIAxOl50o58Xwa2FcsOcuz0C44v0Id9DLCE7X7dOvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRm+NVGyUsRfqKTxh4/O0CSpPHrPY4fg7VdKUlRnljZk5F4P03
	T9sDDKyUpbs6qlGT43ZG5tDy4fD4tF0BmrAwTBtBMJLS69arul1gXVoYimwaPeH5xI3lzGmxSRX
	PUfcxonXY0AGPGDgSLLAGsyGlo4mt6U67+3MLzKIw
X-Gm-Gg: AZFdTZeQQgQ3/pzxww4nBUHW93YvUYMX1xR0W9eLgAHQUIh7LXJv/nxOlE9+AqL7+Z6
	r47kF5+rnxxKnz4lsPtSfvSH1LjqOW60Sdn9Vi7rbuVHruZlgXweFtNWsfudF7RSMMya+4Gsy5I
	pjenFLdW5tC2H3zQgmlxxTBBYRv5GIRq2MZI7duYcBi7sg1Waeb/+a3C/YoS/w62q0oLZd+PDmk
	0/LTsttlypnAhbVaD9xHh7CZ4+x1nUnCiFytAi9UcpC4eDd9lukEfFl8MWLNrcWZlKMftmA11kM
	Mapag+8AUEMkSSnqeIu/c+Oe6FP8FwW1qajgVUzUOD/n/mN4k9Jjzlz2lt94vpkpXNreHI8ZA0o
	9ZC9Yi/faNWhRgvS4dXpy5nDgDNM7v+B+MvZAUC16fFDMjHJ3rqUG+Gza2gqdhXf7hVlNJ0Ekwk
	JbpxPVwY7Gh7pTLw==
X-Received: by 2002:a05:600c:8708:b0:4bd:c09c:eb4b with SMTP id
 5b1f17b1804b1-4bdceadb811mr2984125e9.15.1798310335968; Sat, 26 Dec 2026
 10:38:55 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com> <20261226151801.371978-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:43 -0800
X-Gm-Features: Aa3M54rc8dOSY8yT0QgBqMbJMmbRD989MSYC9Pb32WVSsNxwgIAitCJMK8i1ZH4
Message-ID: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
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
> Ask for one retry of the first buffer, read to the end and check that the
> next read() doesn't run the program again. Without the fix, the iterator
> starts over from the first buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
> ---
>  .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
>  .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
>  2 files changed, 29 insertions(+)
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools=
/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> index 1a5dc1adae73..f6f1acb1623c 100644
> --- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> @@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(str=
uct dmabuf_iter *skel, int m
>         } while (bpf_map_get_next_key(map_fd, key, key));
>  }
>
> +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> +{
> +       int iter_fd, runs;
> +       char buf;
> +
> +       iter_fd =3D bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry=
));
> +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> +               return;
> +
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry"=
);
> +       ASSERT_EQ(errno, EAGAIN, "errno");
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end")=
;
> +       runs =3D skel->bss->runs;

How about adding a named constant like NUM_TEST_BUFFERS and doing this
as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")

If the retry hit EOF without resuming for some reason, the test would
still pass without it.

> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the en=
d");
> +       ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
> +       close(iter_fd);
> +}
> +
>  void test_dmabuf_iter(void)
>  {
>         struct dmabuf_iter *skel =3D NULL;
> @@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
>         }
>         if (test__start_subtest("open_coded"))
>                 subtest_dmabuf_iter_check_open_coded(skel, map_fd);
> +       if (test__start_subtest("retry"))
> +               subtest_dmabuf_iter_check_retry(skel);
>
>  destroy:
>         destroy_test_buffers();
> diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/test=
ing/selftests/bpf/progs/dmabuf_iter.c
> index 9cbb7442646e..d4da81d52478 100644
> --- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> @@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
>         return 0;
>  }
>
> +int runs;
> +
> +SEC("iter/dmabuf")
> +int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
> +{
> +       /* Ask for one retry of the first buffer */
> +       return runs++ =3D=3D 0;
> +}
> +
>  SEC("syscall")
>  int iter_dmabuf_for_each(const void *ctx)
>  {
> --
> 2.53.0
>
