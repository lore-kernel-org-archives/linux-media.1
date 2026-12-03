Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294483;
	b=XhoruypA+paZIm9NnDFThjpopK30Js95diadm8ZO2gCrrr/HvEgJTUVeVi2v1TIchH0q
	 bp+Zeb1DMwBNe/wedAeskCIxxVIhnFmoIrnrvtZwaVO0waf+W1O8wfmJVEiY/V9MkOx7P
	 nCPJ4cyL/CEkzge8zwygU3RdPmn7sn92U1CNcOMHjIXI9c9OP/BivtnCAeUMcZBfQ7rmT
	 7s24cs6dElwmzAdGX5hB588dh87lsDzaDq0nVoOGyGwFK+o25s8I30SM/t5A0L8S8HVSa
	 XWPKRGMOw1gWPL8JoCI3yG2AieozCBBzDK//1QrCIgwZDIB5nkD0BlyDeL5419dKHkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
	b=nK6/80/ykBTuU24HgFjbCh6Ll+KO5zCJdDFp3KMqXUZVgqIN/4rsSo+Frw/AeveepmJ/
	 DrnKI9HuHTw0Kmf+UvxEYzxPvz5ewBZK98EpInfLGEPJvu4Hwe6M1MVVOkmTi6ZkdTS9r
	 7kjJkP+mwOE1gahm4scenFooR6fYUu+OnUToDCy5kP2WF47x44vucwiYcDEJoi9pcCusb
	 hIjIPL1sDeraGiRkNffplFpfLZK8Yh0nWhr9ewxMAY+u8nD3Ll8S+l2HMRCHDsABQsV/K
	 CgjS2aG0VEHt5WjSi5W79zAfLokSRMdIsQvFlzAwtviSjCx0Fys8X8uXBzx8hE7Z1gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mibFhk9y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB6D606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB6D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mibFhk9y
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso22806495e9.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294482; cv=none;
        d=google.com; s=arc-20260327;
        b=FViKiWOifCnuogGP5PXcpNfdWnugsBeid3hGu1/RMtSB3Lg02LdCSRf8cZxnDdLp5p
         WjXSXZD7L5bWgDJwW+H31arDTWEz8AyViZRlvrhYuBDUUevNKhsJGK23Hjc1p70vpO1/
         iY0gih50UmWvUYjzfT3cpCtu86Fj9SZDFVccx3B/1O8xUnsx2rSBdhSFcEQqo9wuPnpJ
         Xw3FKdLoFHQc3rcbbMaJWAeaKQZdcJb2GsINE8mlG8kv9iBRIlASJn3FlvqX/rf7I9AI
         2tTSr0Vw7g8jrsXcVLBX6XR8pzvxStxUL+5kU0/MgvLBacF6YKCrcjzpFbPrgnuV9nql
         DWVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        fh=aM6HnO3ypJ+HOGht++wli443CvQkmCPqi8kSl6avKvc=;
        b=D8RvHPhGY8NiCVyzB12GijAR//oahaonIjw52eiuTEZaFuRGxO9xlbgx/LvfAeZ0c7
         x3vleG75VsKCn9OdYOK4GqAZcFMVkoZm+Th2NkGkUJczrXaPoga8oVdwM/7a8t2Ln4Ez
         chDb55vVtWzlD3bv610bAh46f5nwIEPx3/tkyN197+YT9Mo1jujq3RtPBAtmUtITSUEs
         qERj5WVYzaLGiUtz+Tcz3TS6IkyZUwnfq1DkMMHEcNOFeh//liBeWtcFibdg9227MBZE
         GRz8yFL1zfHsJ+eHTkX4lGJDGvj8WlzW2yzBilZbru5aLVYSsfe2MdtIFnP6f0nXlG9R
         dXtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294482; x=1796899282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        b=mibFhk9y+IwoWl/yk9lNBGu5AezpNxS0kx3rL6zzyFh0MU7xg7oU7Zsxpg6DXW55Sm
         G/7yKO14NaJKQGGKP9G1yHWbPCZnXI9FJj1xlidGHWRREYisE6QYFE6bM4bhB49Jv966
         pZUPuOckoqzw4er5Z6TjOh83WjCVF2reShRNGZfvhJM+ALVX00BSfCB2crhQ4Kq/wDTO
         l24nyqF0vq09x35IskEBmJibw8B0fXGF/9jG8eyiXvkYi+lragrI5GHCw6CkXREWryHn
         kL2PnMmtk/5TR4zwak4XAvp2jCZViHFZZL+NvtgV87R2Z2HZuop99M+U1ocWO/SIvaoG
         kg5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294482; x=1796899282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        b=cpMZDxwp2aJw7ITIPE6hkcAaVAAc7+xrR7Ol9pL0kvy1YOXlFaL3rvSVwyvSyOIeok
         PTEvL7mS+mSJsiNtDoWCecnScecrJk/fw69bIv6JC0OdACyRdNpDaNjgnvuEMpPmVL3g
         UmPNLRxJhsv/C2a+zCNwZGsfVPEYx46iIZJ4jpLTQ/KmWqSifo+6vUfff+R+aY8sfnu7
         uxtjIxDq6ZWYS8ZP//xVV1lEBoUYvr3np0yMeWo6gMncmVPztTP65wvoDou+dw4UWJkw
         T9f7Q2KmosDPpGSNuEVmf5mWgTPiqY9yJekAlkHciGEYu+tVbshPJvWJdEa95RMEmOEk
         FAcA==
X-Forwarded-Encrypted: i=1; AL+hErEZ5jfctqdbMBMErdWjHcQxoRA7LQ9hB+vuiFS+0L1W/YYn4TDdqyhwOHZ/hURcF2xbkxLfGzCRLchJ3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pqu4SClJ/uMfnau/AKvcyUSfDifDLX9Dd+W4wfrk98IkATUjU
	L2R+JgqLseA/LcMxfsgzhwDrE0YWk1yTtKCA3oiJUq7idrYB5801vTpJC4HTSJ/gOJY+c0seqza
	LZAFl6p1SOlzd8Uw//5nSTULRldC5WSOpAMC+RdeH
X-Gm-Gg: AZFdTZf0Lgmfhz4SPccYhZqih2nDYJiPvKSdNrtL9jML2XCzVMaK4G8mFD+EFfl9b+F
	50nFXoD1aXBXevPwKN0YJUJ+AEz/C7LofgXmKrqxjDLBIUmcbXBb28LnBKnNvJWxzApyyw5g0w0
	kztRISkp679i9kpHpJM8WtKWhZNo3yzbStoDIrFxpl9hiHz2LlWdoRk685WJ7wQUzo0QBIEXZvn
	+m2OejqLX9BG+mSKxuAUlmh9S83Y/sA1CGYodIC4AZgSNhN3tMV4YPlRLBDbtfq56sNPFDQg1re
	7vdDQPCn7Q65FAGdz2C0emAGxBMFtDvBXHMU4VdOzwvVprjmLxVqg/q1NlMd4F6CVBXR9z+HtgT
	lbx+Fn5tDZD0SW1ha9kJ4ozhWRRun3TdHd/k8beRxLIvkY0kT2YrYXh0or7hDgBbArkYbBCKo5O
	ZngJC//Fdv7Jgd
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id
 5b1f17b1804b1-4bb887c2cb0mr926554915e9.2.1796294481033; Thu, 03 Dec 2026
 02:41:21 -0800 (PST)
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
In-Reply-To: <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:06 +0100
X-Gm-Features: Aa3M54pj3syk9rt4KVw4urPlL9sVDLovY2QfvTpLAqc_dAhfiJKYwI68X9JjUZ8
Message-ID: <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Wed, 2026-12-02 at 17:06 +0000, Gary Guo wrote:
> > On Wed Dec 2, 2026 at 11:39 AM GMT, Philipp Stanner wrote:
> > > Currently, Rust's RCU abstractions only provide a full
> > > synchronize_rcu(). Many users, however, only want to wait for one gra=
ce
> > > period if a specific grace period has not already passed.
> > >
> > > Add RcuState, an object identifying a grace period, and implement a
> > > method to conditionally synchronize for that grace period.
> > >
> > > Signed-off-by: Philipp Stanner <phasta@kernel.org>
> > > Suggested-by: Gary Guo <gary@garyguo.net>
> >
> > Please ensure `#[inline]` is added as Sashiko points out.
> >
> > Acked-by: Gary Guo <gary@garyguo.net>
>
> Thx for the Ack
>
> in this case inline is kind of non-controversial, but I still don't get
> what the inline-rules are for Rust.
>
> Sashiko-bro for example also wants this to be inline, which does not
> seem reasonable to me for status():
>
>
>     unsafe fn __status(&self) -> Result {
>         // SAFETY: Safe by the function's safety requirements.
>         let res =3D unsafe { (*self.as_raw()).error };
>
>         to_result(res)
>     }
>
>     /// Query a fence's status at the moment of the function call.
>     ///
>     /// If it is signaled, return the fence's result, i.e., determine if =
it was
>     /// signaled with an error.
>     pub fn status(&self) -> Poll<Result> {
>         // SAFETY: `self` is valid.
>         if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
>             // SAFETY: The fence is signaled. The C backend ensures order=
ing.
>             let status =3D unsafe { self.__status() };
>
>             return Poll::Ready(status);
>         }
>
>         Poll::Pending
>     }
>
> In C we spent years explaining to people that the compiler should
> decide what to inline, with only some exceptions. Yet for Rust we shall
> decide ourselves. Why?

We make exactly the same decisions in C when we decide whether to
declare a function as 'static inline' in a header file, or as a normal
function.

Alice
