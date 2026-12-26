Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313113;
	b=G6GVZlm/Z2NxBoU/42jdoQ/d8BfNnXeEpj+kdc0vYHlfHZdX0F/E/Vgxz5XkxPVfuU8T
	 GeNXX0lEVraxEFM7X4SCiMm2n09pjhubSoUClrqXw6a4D5HldLap+5ALQfPM6nG8Kh2Sc
	 Wr1bclWlrTO49PVMTqcHqV9M0wXdKxoWA6pJTH2Ybw6LHhEg4dGs/m8kxD+zKf5X6oePr
	 R6g0p5W79cU8poew3/qmbVZ4Zbpf1E6Y0W/xc97m9Dz/u9tQG+8Nzm4t6t1XpcFb/0eL7
	 csFqrqAwc9wCWpR8EhrGAhBS1y1WzVR+IhDucoJdkYTFvrFra+kly9aJSdiYM14ECKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313113;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
	b=DISIQn960N8zJfxkLUc4MIEwGNsh3PlP1iIJ7fu812+veNoBf4ZwqirhAWo9sRUgfNNm
	 H05cLb1lSTEQZk+FjR3p8zxRyLmOb+IqlHgpI98kt3y4SWGwRqdwe9TxkRKMXHPZ109hx
	 PKL83NlUW5RZkLwqe8gXx1EnsaY66NrASH2z57NmtT/06SIaPXnm2JAw4JOOhU9PZElUf
	 T3H8ww40DvF3hhwQsmMhNbh/IcQLH3gKFRubYyN1cTOVAq0sKfHDd7FGcnyKJUkQ4LQWt
	 3Za+7KU+NW3bXxhuRNi9nmoG42ClvLMq8haArGsF3pJa6pBtArNG4y9YPDgYCs/+Cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iterationlab.io;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62E9606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iterationlab.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9264e81898bso46830386d6.3
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:25:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313112; x=1798917912;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4nbkdl5pVZ6ihvdORg1srJ1mie2swuHuriewFDbUJjI=;
        b=mIniBVtOcdzzsd6gqjnSv4deJbSkS8ILpexiJJ+MFfQFEDBqduR/cUEUDiUlzOZDpw
         JT7t9MWwP4Yz6sDOR07gMIT3XvuGGn75tPo9eSp5PBdlIuApkyAw30H+PEkACtd/+p7s
         xqQV56mRpSpwPZG6Rca6EKSlcSS6RQzPs1xmcECF+4EPD567/pxU2yxnuCA7kiEDpidk
         ah4hzRqwHcj9P6BmwIBQonLYmQd6TO10bMFZB4R1hbCkJXBcSA0G3X/mAjfllCDyXsXb
         mZN1WLpFZui5eMc7GSeHGZPqwGXyw5SsAyazdKDAiN41cGxKsXsBgHHbtxcytdNKbB2J
         3SgA==
X-Forwarded-Encrypted: i=1; AL+hErFefCItElDE5II53LtZcrhO6kLL6B3xc7WY5Q7DOdlCbSqxXfWo932WLZz4ZUgJpUAb4aH1yQ8OpVgcMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgtt27J996W3xfjwTMvlnrwRfb0Pl/HTC6DuPf7mbBwT4L8fDd
	5nj/NBarT8udaiZsTex0G4LYQqeOPznD3U2NbFfyMkvO+x36ofkiDUXeBwPMcWY67Ko=
X-Gm-Gg: AZFdTZdGRxPLssoV8NoRc3n1iQPxMlttLgxmMkVFgJqq+kfwClH51vc1rgY6JapyBH0
	B+nJtW1WYt3QSJK5xVVGAELfGr2GKCAxH4s1D+Byn7uhIZS4MGA9A6VW5kMoOY3xU4aadDJMThq
	jP3G9CeA7g5aij8QpY4By/MXaergOKNv4DB87WgA8hOnRx+VA74lIdlHPUjIGgUcO3QJTLv01lb
	/zPkCadgobfVROObaQtUIdpGaYC7T/t8Eo7N0XivIgQErgbbTvbsjADHhl6JZoABEpjUHH6EKiE
	bLgg4RQ/4NH7GLY5JWRtNlF7AmL1qEpQ0jVqn38arh8CEmbDQvpVoCVvXZk3T3T4hciGRiBhX1c
	xXMS06V968gu/rP5GHq1P6lXQW5dkOGVYAcdqwqWxpxoV4e9njLVJmQzt5uC8W4bUN1zLHFSfKF
	bUqzn97swlDUUb2DTu74m/bPcRDE1wNJW4m5w0Tx0633pqi5Y0YSXaluZUENi2M1jCYKXJHSr6J
	w5kBnSVhm/izycDXrDf8TQ9dqSpKMKkEH2KvBese9WqFAqkMl21crFint9VLm6SplL020RFcPLM
	z9dWPP/PQ3cqZz7oq0vx/iEOsetBzmPqDzSbUPJkFl+eorpjs+yb0PVsI0iIwNJUsU380ghUpqJ
	r1UpvYeHW+PwoNXxh1cpuo4Afrn+JvXZ2wXCRYIgL7HRrhk7zDjrssbhp6k5P6zeMB5e1YqIF0O
	tYRMk4e9allg==
X-Received: by 2002:a05:6214:c6f:b0:926:5054:f444 with SMTP id 6a1803df08f44-9265054f469mr229496996d6.14.1798313111774;
        Sat, 26 Dec 2026 11:25:11 -0800 (PST)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com. [209.85.160.174])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm58569606d6.11.2026.12.26.11.25.11
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 11:25:11 -0800 (PST)
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56026665960so64691451cf.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:25:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFEkm7kk/LHu9XlUh/s6IxCJjaKAPv8/x6P+Jbg6pSsbCbDTRb4NOr6qHwerQMPH6CsBLWPuLVvngbpA==@vger.kernel.org
X-Received: by 2002:a05:6820:5618:20b0:71c:56d0:be8f with SMTP id
 006d021491bc7-73ac8df15b2mr8367136eaf.81.1798312655372; Sat, 26 Dec 2026
 11:17:35 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
 <20261226151801.371978-3-aaron.ilift@gmail.com> <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
In-Reply-To: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
From: Aaron <aaron@iterationlab.io>
Date: Sat, 26 Dec 2026 19:17:23 +0000
X-Gmail-Original-Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
X-Gm-Features: Aa3M54pwItaseE2QyZ-Bm65f4BWVaQEvffHTPFWz48VthftJtxzmFdHAiiJqzew
Message-ID: <CAPBNqWuPwt0Eg_rzFxOGTryB0J-4FsO_WECvLb81VeLP-XiTQw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: "T.J. Mercier" <tjmercier@google.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 26, 2026 at 6:38 PM T.J. Mercier <tjmercier@google.com> wrote:
> > +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> > +{
> > +       int iter_fd, runs;
> > +       char buf;
> > +
> > +       iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
> > +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> > +               return;
> > +
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
> > +       ASSERT_EQ(errno, EAGAIN, "errno");
> > +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
> > +       runs = skel->bss->runs;
>
> How about adding a named constant like NUM_TEST_BUFFERS and doing this
> as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")
>
> If the retry hit EOF without resuming for some reason, the test would
> still pass without it.

Good catch, I'll add that in v2. Thanks for the review.
