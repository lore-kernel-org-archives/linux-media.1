Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298340;
	b=AMFgjsElN2DZnLIEi3LWktz14AmhT8sxP6NInHIAVqIU2Yoy7H+k2VB13M42zyRiYHrW
	 5HWmon8R8qDlUKLRwXXGgACVcV5t1H02tDVAYbIZCFctPeTreaem7ZQp9n47nc0/Vx07W
	 Me82V0fNfgOdMKFIQnaTm+A1enSSnlG5MygQW/3Fb8I7AbruHGOqi9A9iN1+6kd684gi5
	 +Rg2VQxJ70Ue6T1/v7jQnvn9Rp0E1w7Y7C0oPmvRdDcRch7m1KKWvMHoK/sf6oizSdJxt
	 llANfVRY4vbT1sGO41QwF2eo9yX9jNOnGhN/epd+YJPEuqEFnHQxK3V05pTGbUAz8Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
	b=reFYNLwxLDoX5mmJs2oE6ueJAAsK2kTOG6eetHY/vR/Kl+RYSTQE+8QUNb8Rlx0rkAWF
	 kdxDOwCkcqKBsQZp8ZlbQ1Oq13ATjVxPASysd9pJtMRg+T+NSvQnuB5WMEAAoRJ0MKNNZ
	 ae5NtF5c3PJPrDV2eJCscZwDG1gvtAvYUY86mkzmaQdOOflfINwfAI8jWMQ8N39QB/fNb
	 losrzSBnBqnx1Srbddmdrex1qCGCe/s6G8l93BOJqlaTUUQFl58EeS5mw7hJzsiUSF3M7
	 flUMVtr6UwtJHl54m+cBwbWH5KFgSkjCvREYXEPrb/Kqh2Jc+vfu3PnwP3toz2M4ruQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXLbInSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2B7606A332
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 11:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E2B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXLbInSZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso538385f8f.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 03:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298338; cv=none;
        d=google.com; s=arc-20260327;
        b=Lzzw9iD9P8Mk+CamXBFdx5fRe6i4AY6awrvSFKrmTKnbUFVAgOsmpgdm7TzUsTdTt6
         1IHGMub8z7d9JaiThyPU8d/c8JcMXlfdO/rnx0VVBSj0DaeRHhD1jhWLIXPwORF5hdGl
         dzjUrN7mYtANETrxxdWGRqo0wMwy1BlvbJT2qaBBDFiNEQqUm/IYTcaXdOmW1kpZ8Z7b
         aLv4PrqfvlseaHVnL5VqDNSxrP/ns1lUa1jSrmtHF33ctNOIP0B5HglG8vwT8lbhNVV2
         yKrTbZOSQaKrMRQ0IA+E1NT+odEj7xWbQevcs8K5f3znb3LzIRZ/AudQ7mcm4Is4FGGT
         sFHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        fh=BjZf/cc3VPAJCpsuGAPjRTV9chyeZ0uRKAUxocHsozw=;
        b=Bk9NGjzSakeIEXmLQeaoLf20oJX3w3BIUQWFwy19AygliZU8ZhswB94VOTvpMDvWcu
         1tjPYuXAgBPIu0D+kOyXafFXDM4/uQqguma4SmlP9PqmZhb/eru7j0ftUuZkCQ+z1G/S
         NnuJMmTgSoFERhSr8S6027LzKRoISiusUiof3F/qoqQytZIFSwRx1VFo1h4evp0pzB6r
         8/o9PwifvCL6o9nFjc1jBYA83FdqQ8m7/iQLeDjdcQ5Pg0pCTd2RtOglGs24uAMF7pgB
         0eEyGBaDe/mlvX6GmHvd6igqMPRdWmX2Kn/wiTpc+wGr+yPLh6pA7fRJ5ReuIhFrgtqh
         yn2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298338; x=1796903138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        b=RXLbInSZ5g0crI1oR55Bi0asJGIWFrdCmVOPr7Zp76TJkSYuSv8Ep3z6f+8WvbhXrA
         Hxb4Oqts4eXYFOxYbBhChbJRVHzJW0mJLAXmq/JUCJD5u92ymrr5pU0ZJ5LDbqXaiCvX
         faID/joI9rFcjazojntSVA32AXSD1OAndTn67SA0Dredz6dSukqPSjJgSn+oK925R4kf
         KKki0dkkM6KoVRT/zuKjzYDK3X57pbNeYy6PQAv28AbVY7sdul8AodFSEM/+ti0GBNwe
         6fdM8Z/7pn7xBWNAQp5+HtiU644oxrbFrRSz6CR+z9mJplFTOUE4lfoK6wLASy+d3gg3
         PCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298338; x=1796903138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        b=SbGuS3JtORtvgJWti5Bx8PMGJ2yH0jy9F95u9dw3kTTGaEyfQ8vK+oOLLHTyVGyJXl
         zo8nE0vV1JFZD2EiJnpKO9Dxj4vOjM4Wmggw8kSqNJsIxjc601ZnqTTgBlfo8jWPtsm7
         lcYp7z/l+ssXbhH+w+Dz3qRz7AAGV2Xwf8sIgLPOH9sL+tAj5/ltZzZmuZzRs2Vvsfvt
         G8FmtZVr70AvhAZ63T1CCkPRwh4RmX5yT5OzEzgo/RHyXGqPJ7UfTeLXvYe3Zj4g3fAM
         wN4rLqCQV+ewfBExWpYtRN9lKzSQ1XMSLEDHVWuKy0yObsXwRsO+wvno3qZ0XnvNpaXq
         +byw==
X-Forwarded-Encrypted: i=1; AL+hErG/oFIyks9RUo3fKhz5vmARO9M6OwqWSHWiluZIhCHbIEcj6nPlzhLjSA+HBhjsfydLXF4pBTyBXnmUFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/bIcW6I1QFFf1A/gfxS3QP5GvfoEXWYjccZh1Ga95nVUx+Dszx
	Kze7X5XOW4Akp5O5TfSATLfh0rrphO7J8F5BfPCdlbVX1uAHqeYEk0Sfo/1uOcvG8rf7b6Js+DK
	9rAmtSm0BK0G6gi7qIjXZpWRbFrFa+mZvVm0abqHI
X-Gm-Gg: AZFdTZdCnEDbiwjJxIRC3soSjohvlsi25lv2OPvCd6W4FGV68C8nReBE+D7WtUKvh3R
	G8RKx5Yyslw0XlHBafgT1wcDiC0FUkNNiX6L9R7sRvtPRc2FbtkVgBbSeGXJ1/sE1vgX2QCa/12
	WWN2JUH3baZP3UJnFRUMc/FfvXmaDMiYrl0mJTMXwwyZv7rAY+DvDxxQloR3GgoHp96ydoKfL0a
	SmsXVYLkF7q4odtKBwd1unoxTn13mkz1l/ugPoe/Mu4+MdSmnVB2Gy8BqeFCgJtdxWy2YtnZtF6
	W5CnUhLJybOpl4+8RURnh/dR57RedzWiybtEDZICo/bCU6FoDH7SWH3JQlRxMN+74oTxoQWStzX
	jutJsEZ3W9dQ5wXkoZ1xhc6DoxuecNVY1SQO3/E65Q1VikBa/JAnDZJ6hrbiQQ83IC0FxAbNm8K
	0YaBLKngZfGXxB/jk4Wxs2NiCsX131kt4Cgw==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id
 ffacd0b85a97d-4cffdcd6b0amr2681184f8f.31.1796298336304; Thu, 03 Dec 2026
 03:45:36 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202113914.1660411-2-phasta@kernel.org> <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net> <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com> <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
In-Reply-To: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 12:45:24 +0100
X-Gm-Features: Aa3M54rtbwyS3e8mmb9W4tE_zOjB44j1Xx7GgqhfCLlVhoPG2IUun3UV_pcW6ro
Message-ID: <CAH5fLggbfw3xGePN83D=RRsASg341ob5RFhm6adpsK=fcdnqww@mail.gmail.com>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
To: phasta@kernel.org
Cc: Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, 
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Yuvan Shen <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:14=E2=80=AFPM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> > On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox=
.org> wrote:
> > > In C we spent years explaining to people that the compiler should
> > > decide what to inline, with only some exceptions. Yet for Rust we sha=
ll
> > > decide ourselves. Why?
> >
> > We make exactly the same decisions in C when we decide whether to
> > declare a function as 'static inline' in a header file, or as a normal
> > function.
>
> Then why can't I decide that foo(), despite only consisting of three
> lines, is a slow path, unimportant, can have its own symbol and does
> not have to be inlined?

Generally, the justification for adding #[inline] to Rust functions is
because the Rust function does pretty much nothing else other than
call a C function, so you might as well call the C function directly,
if there's no additional meaningful logic in the Rust wrapper. If the
Rust function does have real logic, it's a different story.

Alice
