Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218317;
	b=pNJMimiicQMkDIYqIuo28HvK8APUxyeWoi0bUIkW1w6CUF0uPQEthMeAd9XNs9zLKdbB
	 Xvu1s9XKg7ImE4aWrTMyLSfWj3UmbwFbu3nJtixcXQUp17iQcIUEEIP0GlX3YCRGiYl4J
	 PdjczSP6RzmgGtpSdL4QdTg08RXAd0ze43e+d+JdQfBCJx5t4fYZwg/66Psoed+HYMXFi
	 2P0UH3UxilRe/TxESBzO7rGiunNil/Dto8LenH6QTBjSBDhXERrGIixetOwZYQh1z8s7E
	 EkYz4uWBnxQ0I9gyCurP9e4LCK0SyRAOOtMstpDbZ+GjWDIxTNTUaJXwd4biqg3nl1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
	b=V35p+NkHjdIis/CeVGs1s/vSzd7us+eUU2EIYzH1+i4TvAYLaqM16yJKNWJb6fs7Os0k
	 ynf5Wkx0oCY3fnba1i8rtUIvjbtGluaUWhm7sbBrAtDsyynYdpdwdgz75tEdK1imEbGpG
	 K29/2gzTxabZ9RoT3rwjPJJNE0LX13F38dWYljj918mFI65ymqMC9RTA+fciDQr1DHuBR
	 9B4jLyvh8b/04LxPpE7+1M05m0HDQOQFfJZA1ILguI5oyY4Byfu2Xk2la9wdTjBxdRm62
	 OCiPJANYChfmwK9MUS1D2Tc8fDy3ZseGB9s1q0WQZnYsPIME75jqrA05WkpgWEOjBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2aAxx+;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3F8606A31F
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2aAxx+
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f723cd65f8so17117285ad.0
        for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218316; x=1798823116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=fH2aAxx+65AITw/XgChOU6B177MagKX3RcXbv0ZkT2CmMwYgp28avXVNTePsw9XxiT
         i+3sA/g/5rjt6pxcosdd+0mbueszDEcDt/83JmNS+am8uwuWmsyDR7mTrWUr6ceDJrcj
         SZ05EHB7C2ZfZaKCbcyCJ/m1aMu5bqSn+xW1ScTbSa1G4u+axTP567cUFEKaidiC8ZsE
         w2UDGirk8ReHRzkJ2YAkaBW9otbGiYSAV0BvVnFg8L3K1GVacE8A6AYFAIzc0Wd+NbKe
         tOOpRTVClmypU+4oD+pOIZ8zxa3+WthztcBA2fFBBMdth+qdcFO63ms/4VcDlDHoHDwQ
         A0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218316; x=1798823116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=JGXAFf3SGSN0qQ4UFVSZyjhmSBOH5nnHwPtxFdvJIMH/J843hACSVQrFb9+fncOO8J
         IAg2V+DiIzChSxn4Odp0pkree4TVYpQKDtlkqMkVgPcW7zlGwoEx6Edjor+MAktPiv5h
         YygLA6pdwdDXdb2v8+TTHNj/uhloOZq20jrY68SqdUaZAOp3/GRZzMdxNsfVLXYigEMR
         4edvIdwYvEK7kVd+UJAIT3BNaTELG6VsynMAHyy2HOvHTJqC/0OcmF368zEbpZc1JCtg
         L4Ifx66Tots7CUxvUc6+9poheNYTEMPd7gpeKyK3OIllgU456gLd4LUTG3CtGv9S7HAJ
         MUaA==
X-Forwarded-Encrypted: i=1; AL+hErHh9PoH4mXbqxggMTalILy6AJVvY1EIbbkIvTYh+M6N+pH/hsY/pD5mnRWWjIPS2phS3eVjCgW8jmDkwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGp7xM7kt16d2V+GNSJ/I2HxAf5DphQwTTLpFyjmSfTHvPQhB9K
	0uJnKXqh/fAWW/81TSDPTE7eOWGVRC7VO2jCE+xyMy2gm28yO5m3fkkc
X-Gm-Gg: AZFdTZcEbELdnW8hbsIKxviDm4fq4TfduwRXGvF+p3M2nbIis3OmhCqACFec/E0WV7N
	+S034ZutbE/hMF6Srjls+YWlH/70uT3zNYUl5qZHEmYR/jCb/y88CNBsszCkHdzt2W6g7SRX9/c
	csYiv6ooaVDe7Mh/tcEBRzxoATVOY8npPRMkeHiP1UFp+cLufU/YoMKEpex5KyoxvzdhK4sxXuW
	HVR5577wN3rlliw1LpwMdXyRU7KkEmTcdHUvlp5sivMaAm+wFZST9TbCx981n81ZPWGMmuw/gvN
	DApHaLRrRfG2OJSgPCe+KtOGpgau4MKhH+JGfNnwETJCQGqQYJhCEmp7mglOxslpZqRmsOcSQV0
	ApznGCWar/8XpkSUrshIgxDbnKCEgn6WMBLEO30SA74Lc1vBPRiLi3jpbzb3C8VyKLshmSw7XYU
	0dY/5RDnmCBjtqjYH+Uko+81phSA7vP8hYO/TPeYfD388FnWZV9GkHBpOSBa3B1WLR7bD3fdhel
	eqX9eKU9xEzvVYTRYiSEmUybU9QPbSydkLsGqWEsdJLtmkbGpHhYkTzA5+EOiflV/43vwRZx/SG
	3qfCSJP2yu6qMyzd6HwSzGU2Vw+iczQgZvFvjMLVcZGmGWYNZMWzP4JPEEiaswfwTVO3SgRqHxX
	/cXOe
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id d9443c01a7336-2f76588b4a2mr91109865ad.11.1798218316192;
        Fri, 25 Dec 2026 09:05:16 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm113069465ad.36.2026.12.25.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:05:15 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	gregkh@linuxfoundation.org,
	abdiel.janulgue@gmail.com,
	christian.koenig@amd.com,
	igor.korotin@linux.dev,
	johan@kernel.org,
	liam@infradead.org,
	phasta@kernel.org,
	rafael@kernel.org,
	robin.murphy@arm.com,
	sumits@kernel.org,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-block@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 2/2] rust: docs: pluralize rustdoc section headers
Date: Fri, 25 Dec 2026 22:04:25 +0500
Message-ID: <20261225170425.89314-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
References: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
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

Use the preferred plural section names `# Examples` and `# Invariants` in
Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1110
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/debugfs/file_ops.rs  | 2 +-
 rust/kernel/dma_buf/dma_fence.rs | 2 +-
 rust/kernel/i2c.rs               | 2 +-
 rust/kernel/io.rs                | 2 +-
 rust/kernel/page.rs              | 2 +-
 rust/kernel/sync/set_once.rs     | 2 +-
 rust/kernel/uaccess.rs           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{
 
 use core::marker::PhantomData;
 
-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index d396355..9c1b6b2 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -275,7 +275,7 @@ impl<T> From<AllocError> for CallbackError<T> {
 ///
 /// When the fence signals, the callback will be invoked.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```rust
 /// use kernel::dma_buf::FenceCallback;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b15e73b..047a98b 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -237,7 +237,7 @@ macro_rules! module_i2c_driver {
 ///
 /// Drivers must implement this trait in order to get a i2c driver registered.
 ///
-/// # Example
+/// # Examples
 ///
 ///```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index 1dae2dc..fbf17e8 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -1232,7 +1232,7 @@ impl<'a, T: IoBase<'a>> Io<'a> for T {}
 
 /// A view of memory-mapped I/O region.
 ///
-/// # Invariant
+/// # Invariants
 ///
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by some other entity, e.g. a
 /// [`Vmalloc`] allocation such as [`VBox`].
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::{bindings, prelude::*};
diff --git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs
index 139cef0..7bb6796 100644
--- a/rust/kernel/sync/set_once.rs
+++ b/rust/kernel/sync/set_once.rs
@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell, mem::MaybeUninit};
 /// - `init == 2` if and only if `value` is initialized and valid for shared
 ///   access.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::sync::SetOnce;
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index 9c79309..e4b8267 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -559,7 +559,7 @@ impl UserSliceWriter {
     /// Note: The memory may be concurrently modified by hardware (e.g., DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a userspace buffer:
     ///
-- 
2.98.0

