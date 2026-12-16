Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415211;
	b=bgp8jDe/yvrUQ06vEMr/MYEvLSSnO1iMle7LCppQQqpO8I4KzehF9cG9inZAgYEF0W/a
	 5GSja3MSP3DKDLv+cCVOVqH9+UdQm0HWeG0gQEFlTqhOMXsuwIzXeiQ9uipUzZ8GJ19hR
	 2rnCmRuFavrcb0lU9p1ukA0RjnYi6s7Yaoe2RFCELg5ua05H3BQN+zlNe+1Ctx9QVCkZx
	 9x/lccVoAJeAMZrW4EPVmmxksi23lBX0guXLDWJOkluyWOH7b5udSzA13XoWmWkGQCXTP
	 aLLMXr3hdOeSGnQpmC4vYZwaLmXphukQhVk4w6PALCvPvkXlgDsCsCU0cx1YfILPNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
	b=pqm441wYJYnqAPP/I9o52tgvVTyBuT8ZotAZbyk4Ez1R4NX1moeIDLUkAymKniiXPXVr
	 JW4JPxqaJwWJshdGmyu9QuN70S+o1lpHN14OJ9pz/rOYcnbIYj8GC46zl7Ijjfi82AdXM
	 rZdr3Cx92zmRfHNc3tj2Ycj0UrJiXMy5pIIQwbi4nCQD+Yz4Iol8huvn5TIQQqAzzcgtG
	 owZssr0MxjIACQvz8+vopNI8Qw8gUSTOCXQlLHqbB0cIQgTE4EktCKWM0m75C9/JMtR9J
	 1j0EoApDEAJYv/J5xzNm/8uFeO5v4U8jdizBZ3dN8TTBUJzV/ecQcPncj0gL+1ZDedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgSGPfcX;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CD5606A32C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CD5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgSGPfcX
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso11885695e9.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797415209; x=1798020009; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
        b=PgSGPfcXhPZiy34in86BalXwMBaEkt/Y11x4JbKZKJiP/gQmenjNzXthSEFCBswY2y
         AVMnL3mh1zEHoXPFRRSu8pbKQ0B5+ETYQxNV4gp0PJUmQsXE/reMs8NIQ6+N8c1VCMw/
         jKyKzZoUSTLHwCq7sOCJ3Dhk9awDRiW4E7cPZJKFZ7SecRrRyIH7NDHuJ2f6TLUvNhc9
         dyu0MZHJsUkXXoOHubh6hMc61oNMT7Pat63XkdIiMnY0hyPu49nKwVnjWP25faKklqRB
         1ospsL/5VCHDHZ6DexNlQaG0QxGOxcwLSfW+RflVojdBBcmCtTL7eV9m9mSKiKs/rHIz
         sPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415209; x=1798020009;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
        b=s6he2ue6R+6fArvaGW3t1YwnZi/Mvj54+43vkTeC4Qf8uiA785ejqCywbmfNoL8Guj
         Q8/gPeuDGBlrQX7HGeEOgL1hWBsmH0OKAB4UXc+xTF99CG2tJK2ju6WJFrZLcgr2QORp
         x4nqEA8KfVaBt0vTVePYiLwaIUoiDa7c8xIH0zZUlspvpQDKvO/D6+ieSZwvdSlZJnvS
         HTWz/4B9DY+wP6C6n2PPoW3e7mZ9/WI4yPPuCjP2iLUKRKafPUkLx1f/+dpT7ZdcLwxt
         xNKHUVl6dxWThf4c44F4a8wx6nwsLfTNCfO/UH/2xBXaUbvFZmTPTxoajKKVBcgDypde
         j/8A==
X-Forwarded-Encrypted: i=1; AL+hErEuYTuaWD3fU3siaakD2pDh2BWPe5MmTTTSWgBjpl8LKxFk9GzWSVVRwpUOvnyyUBF5mn8Rqsvj2FBjOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHiv7oHKjoZieP8rir1wVEyLwGEQEEJsA1f5SeQT1qSfGKzN1h
	LGgYktbOfJSGIze5Ku3aZZlsfli99wGEZcuTF+f8JVm7PD8DOz++J3LMBN4vpwfgsvUjHhlZjG+
	YFhvXj6fO1/wSVhGwBw==
X-Received: from wrry1.prod.google.com ([2002:adf:fa41:0:b0:4dd:ba26:dac9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8519:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bd92e49c77mr35943505e9.32.1797415202236;
 Wed, 16 Dec 2026 02:00:02 -0800 (PST)
Date: Wed, 16 Dec 2026 10:00:01 +0000
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216100001.652348-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers as inline
From: Alice Ryhl <aliceryhl@google.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Sumit Semwal <sumits@kernel.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 06:05:58PM +0300, Kerem KIRMACI wrote:
> When building the kernel with CONFIG_RUST=y using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> trivial dma_fence wrapper symbols are emitted in rust/kernel.o:
>
>   - Fence::lock
>   - Fence::as_raw
>   - <FenceGuard as Drop>::drop
>   - <Fence as AlwaysRefCounted>::inc_ref
>   - <Fence as AlwaysRefCounted>::dec_ref
>
> These methods are thin wrappers around C dma_fence functions
> (dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
> dma_fence_unlock_irqrestore) or trivial field accessors, while callers
> such as Fence::is_signaled() and Fence::seqno() are already marked
> as `#[inline]`.
>
> Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
> underlying C functions directly without going through Rust wrapper
> trampolines.
>
> After applying this patch, running
> `nm --defined-only --demangle=rust rust/kernel.o | grep dma_fence`
> produces no output.
>
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
