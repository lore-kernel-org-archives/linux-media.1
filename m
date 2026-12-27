Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368503;
	b=BEqIHFKqMmw6nXxCoIE+AVtkqRTYP4EAZEqnLwfzkl6+gqCKAgPx8/wy4+tgvQ1sHroB
	 oqzRdoIRCm0Sp9m12I7BxjLzF+jnR+w31nr5sZtB+GJnwL3aKIsr32FMj+C0dc8ZZIxrr
	 jxe87Dxh34+A+6PeFZyh4FaAm7vy8fKLl0Vb4dtvEw5zrSp7RJN3HwoMEdSM+cbmpR3u1
	 fDVHpFHmPNm27giGNHwpiSRf4cNeX1k3piCWFbuhYoEWnWfwroRGkkyokXck4SMYK5o3E
	 RU3z4wggKOf9mqOdk+IbBYHPbc+/Ii7fi14dJZ50j0WM3p4+7MktfRy8JaDgwsYPpag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
	b=nREFePeXkZ/VXX6oiTSnN2PQMp64xBLsDV2ubTOgnffPo/btevxaQFLeN8uu4qgt4yun
	 FXtV2mZN4J5EtJT/T15CEmoM+fmAMeIs6q5VYQZ0DkxpimC8ZwDgd9WgmP6v5gEwp+6U5
	 Sbq40D/mC5soixAl9uj1Lu7kC1yss9XLAr8/qeGpz09/TXk4Q/lqdPG4Uovmd3XauAwcp
	 FvZ7/f38BKM3nxCeNYiqawcO8uWOvISnwmHO+RpDFERGj1DnIPkx9XTrOvZ0GkcMEyUGf
	 AjePls6XTymmq6AYJo4z/502OUgR9UtgrFwdJBCq2QsA+TG/s0I9/sz0sDLanB9A9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z47FRzEU;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC717606A320
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 10:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC717606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z47FRzEU
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6381431c88.1
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 02:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798368502; x=1798973302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
        b=z47FRzEU4soGCEHs2Xfy0Nk6EeBG5lJsCuVOBO2unSJO1NDQKYs2rdTZY4JQ1emFZs
         Hafmk3mHi0ZLJyQcN8+BLDvzsPHVgusXgU4qSYtCGXeLsO8gPZZPYyKyE0YiOxUjbspK
         dY70rJTPUFAVLG96OQ9aAaZJi1jIbdVuBSBryzhbWTV7l7y2NLR2lvMUJS6mE0q9uxxR
         OWg5zvsU0HrQOwxYql0yv828gfjG9MQPzLw+6TtCr7poM7OKiTiecB21wT6/cV19vj7T
         78MoMk5gu4uQg8R2vFYlGDMdDoD4APerlxr7R5cz++fzpp9d6LCmXRFMY4UV7yeSkKkT
         Kp2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798368502; x=1798973302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
        b=tNrW659fkKMvXeeBxsZ3FO1/GM8vy/WTdXyNw7sNCe2fUbNcWkTk9h9iMRQM+ywn1s
         pZWZvH3SiMy/KKGddhWXKL8oPx3zwiboxodDKPYCoGe/LCR+u7e6qC93w4Mbposp1/Gh
         mYQfKmw6+oRrzhtALhVKnEK8Wx7mYgOKSuieQbuJ1UHCK/2l5OxtWLD5Sn2LklvbTA5e
         187VZgHv8a1yJVy3jfblGl0QFvpy2EzY/taBeZ/kmsClKNKY9o6xFQ7WJAXPh2MI2SZq
         3AIZLalnVzQcHIJQwc38q80wgcqCBtpXZz4L50CSrrYw4Z70taEluShjkIUaFM8xoZbe
         xuEg==
X-Forwarded-Encrypted: i=1; AL+hErGaudADr79kbTyL44fsDbGDxVDLSA1O2UTwzseQzNKZc7HWFywRdhEWVRLpuReZM5qJFROeXjW6wDksIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAnAzkibhlcN6OCyC9blt2cFHi7UQoBc7Gpy0AVHqGrJ+qvFoz
	jdEEOKtTFXV8CnD9Skq7PkuXUHO5Mo5CrOpDjtbzNsJlBsaF7uUGMgqa
X-Gm-Gg: AZFdTZcnbjfl4a1Rq0pUt82cXo6H6ydSTqwkrW5gbx4mdPNiETyA/GksuSshz6A00hy
	dfgvgZsKwv2iRKNTPQoUH+IJCK2Qa/gWn7nBHkcher/AfWFebf/m/E+qaJf0lf6GpRjnM/HbBpy
	AkxVeos5dK2SIO7GnWgrp+mrFXPPRsHyMwF7mevu9FpJOjrBaHUsKaGHhURdZIez7UjlAw+jxxc
	dFvsV7RzB+ark1Q/cZMGPz5d8igpmRqufZF1H44z7eiJoLLZC7/ByWEcwwF3ZbK693A8U0YE9Cb
	5zrCC69k6A9hF5yeC7Fh1LJftc86L7SjjFQm6ahLltWwQhrTjmvD/RTWVK+LWYIf+AMrieSiefm
	tOi8pPEJL4+Dq/riGrPnBQCgOyzQrBtuIYaK6zYEFAJAIl8zPBJEsqiWuxmvYs5tAxxLsJV26oy
	6AIuakz7kSe5sXjqeYyuy4Xt2YIsFDa948Z5a+4McTVk0auk2pgHMnYRNtR+Cnw+MlsVyIsFblL
	rkgs/E8KfaPybdDQRlP7veghtO/VTo/+W/indmv5rHD3VyTHqIY1khibrw30C9jPrx+hxbSH2I1
	WGYUZVH23DyNT5w4Ln2BZ3yYxv0R6VGfRt6G41b3TS0Uhg/pkxZzqQt2Bg/rONkP0O6CQh4evMw
	7XENQ0CbSqB2uH7bFqM1kHI8HaTIrQrsIqaliklFkYbUlC/DEmALMdmJkrxK1kTj1
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38b1822e6d3mr27239461eec.11.1798368501255;
        Sun, 27 Dec 2026 02:48:21 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm32115470eec.11.2026.12.27.02.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:48:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Philipp Stanner <phasta@kernel.org>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Lyude Paul <lyude@redhat.com>,
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	rust-for-linux@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH v4 1/9] rust: rcu: Add RcuState
Date: Sun, 27 Dec 2026 18:47:57 +0800
Message-ID: <20261227104805.3325220-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222101534.620641-3-phasta@kernel.org>
References: 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 11:15:27 +0100 Philipp Stanner <phasta@kernel.org> wrote:

> Currently, Rust's RCU abstractions only provide a full
> synchronize_rcu(). Many users, however, only want to wait for one grace
> period if a specific grace period has not already passed.
> 
> Add RcuState, an object identifying a grace period, and implement a
> method to conditionally synchronize for that grace period.
> 
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>
> Acked-by: Gary Guo <gary@garyguo.net>
> ---
>  rust/helpers/rcu.c      |  5 +++++
>  rust/kernel/sync/rcu.rs | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 42 insertions(+)
> 
> diff --git a/rust/helpers/rcu.c b/rust/helpers/rcu.c
> index 481274c05857..570ee76b7247 100644
> --- a/rust/helpers/rcu.c
> +++ b/rust/helpers/rcu.c
> @@ -11,3 +11,8 @@ __rust_helper void rust_helper_rcu_read_unlock(void)
>  {
>  	rcu_read_unlock();
>  }
> +
> +__rust_helper void rust_helper_cond_synchronize_rcu(unsigned long cookie)
> +{
> +	cond_synchronize_rcu(cookie);
> +}
> diff --git a/rust/kernel/sync/rcu.rs b/rust/kernel/sync/rcu.rs
> index 0daa1ac87d81..ca1bd6e1d6db 100644
> --- a/rust/kernel/sync/rcu.rs
> +++ b/rust/kernel/sync/rcu.rs
> @@ -86,3 +86,40 @@ pub fn synchronize_rcu() {
>      // SAFETY: `synchronize_rcu()` is always safe to be called from process context.
>      unsafe { bindings::synchronize_rcu() };
>  }
> +
> +/// An RCU grace period snapshot.
> +///
> +/// Useful for waiting for said grace period if necessary. If you just drop this
> +/// object, nothing happens.
> +#[derive(Copy, Clone)]
> +pub struct RcuState(usize);
> +
> +impl RcuState {
> +    /// Create a new RcuState. It stores an identifier of the current grace
> +    /// period so that you can later wait on it.


A reader could start after the current GP started but before
new().  That GP needn't wait for this reader, but
cond_synchronize() has to.

I like Gary's wording from v2 [1] here.

    /// Snapshot current RCU state.

I'd also drop "said grace period" from the comment above
RcuState.

Thanks,
Kunwu

[1] https://lore.kernel.org/all/DN4G16NA0JJF.QCQBZ2S4U1GZ@garyguo.net/


> +    #[inline]
> +    pub fn new() -> Self {
> +        // SAFETY: `get_state_synchronize_rcu()` is always safe to be called.
> +        let cookie: usize = unsafe { bindings::get_state_synchronize_rcu() };
> +
> +        Self(cookie)
> +    }
> +
> +    /// Make sure that a full RCU grace period has passed since this RcuState
> +    /// was created.
> +    ///
> +    /// Executes a [`synchronize_rcu()`] if that's not the case. Thus, you must
> +    /// not call this in atomic context.
> +    #[inline]

> +        // SAFETY: This is the right cookie. The function runs in process context.
> +        unsafe { bindings::cond_synchronize_rcu(self.0) };
> +    }
> +}
> +
> +impl Default for RcuState {
> +    #[inline]
> +    fn default() -> Self {
> +        Self::new()
> +    }
> +}
> -- 
> 2.56.0
> 
> 

