Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347167;
	b=K92iHBWnDaoZF65IRvbg1joDWGn1Lb35RfwzYQ9LzVzYKY2U9Qz5+l5SIMPHsSDPf/cm
	 I/shda2Ie9EP8ouAbmDpQrGj+/iulqsNWI4Lx/2+vsVwsJUtk8VZnhbZqHCS8WT0nlxNm
	 P/ZHQp5ce8sZQVDD/oYVO5Lgyb57f/euzGP32qfcJwe/cWLtYy9JEfpcmQVG/62CjG93G
	 28K/V0O/wIMaVm2s4dE538aUkssFAaef4UYy9EtWswYaD7fifyxe47yhigi5Ze/SEMzU1
	 8JHYbqvhxcOckjvZ1oHSEOLi13ZWABDVAoqgnA6Zru9NMVeYx5dWY73wOFgI5XlEYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HilVXUBURp6YSVusyjBYwVESfwJRE+AO+2kG2LTHzG8=;
	b=e6/6CtE1x30V1OUlv4EJDouZQjsRy2MurpspKLA4UuKaJjPEYr9XCunyrCvMdC1XpeIe
	 UeKeRsLQkSJz+sqUcCntVTGKCFOy/pwonG6F1qEcMISDanuae7KotnOF9oYa8isjx3j3v
	 WdY8dTZQEm4S2b6Ti0aR2hs3DEdmPfY/AojxoykmSfE4hJMalXsDavqnQFcTl7F6QCIHl
	 PI8ndGQM0XPZDsUD/h2hhlhfxLU3sji+gyZYoblBewqJf+dpWvYKuF6PbUQUpmWAyRzkF
	 e0BhOspf0oE7xqTZRb6ldX6rowMCJlm2M6y2bchcx7JoSd+GxVmS/asfSZ1fhLS1qQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJbYv6Zo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47CA606A33E
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47CA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJbYv6Zo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8634095e9.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347164; x=1797951964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HilVXUBURp6YSVusyjBYwVESfwJRE+AO+2kG2LTHzG8=;
        b=CJbYv6ZoO4Huu12pN6lWJK0xbZOhK+SOGVk4OWCR4j3sdIf1RszpIdMHTC/oJr8wCl
         My6DgoZF2UMWXuCfzIgWEMCv79pM3TkV6GTIFqbPjo6LFvviFG/ufhviNlQR0Pbj7eUZ
         eg+PuoKvf+VqSggAnnIT+tG6tVA373i1/ZRDutFnhbO6GLTPMf0HeLOGyBe8HQNah8Km
         7aPw7AELhLCDlykf/AVSpCKOmJWQDJ8afNLZ4kZbGN/g2mYFtnpOw+Fm2U/GrTZGfZId
         2g6P2Y/Y+mfv3n0q34k/o9jcvuA255Q9jHMPnupP6S5kO0631LdZyoQKYlXXkDtnk1vK
         soKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347164; x=1797951964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HilVXUBURp6YSVusyjBYwVESfwJRE+AO+2kG2LTHzG8=;
        b=SPtstV7NCqkaYVv9KICGp3DxWjisoK9p1jYm5sdigINlLupm7XVMVGHQqa/1IjmzT5
         nKPO9CTkEodg6PNBXNeN/EhG4+pZ0uG8os9iQ/n+CMhfisFfaT9P65A/+2dpEh3JLnr6
         CB6y1xwY7sJ+5MQksmDYWF0PfZ4ukPPj3dXgU7MaCzXX7BjZmZaGp1pZYqGmkY4VMeGc
         s8oNJU09Lhgpi2Ehony4p9xztbUows9OM3T3xQXzuwGbjsFPJWDWKNw/x2q3Wn51a5A3
         3VnjiGffKJSCABYKvaq1PzA6RaOJHYHFIYhz7vM/+WU7kBwolgBVLpUSMSJOUU7qp9hR
         DHEw==
X-Forwarded-Encrypted: i=1; AL+hErFQy0yfs8jWDrdtlbVqSnuY5m4ozJ0g/+Jfcv6/Owxq3TWad8q94uw8GBkqkDK6WARl/+Zt9AdqUD0bcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpphs9MpvdUXOkQ8ZRTKLnvTkm1CU8BxXByiC70iRximQYUIjf
	ylpAtxDFVm7Wjo5A+YrureWQnu0B/NrZc0013IPXF167JqdKe/Ye7b6S
X-Gm-Gg: AZFdTZdWlxafnTDOaB0w5iCMXIo0748yAYbSTP7pCtBGsCgyRrT8Pn26TMihM6HIDPE
	KA6zCsG4W3fVFBVk3qRZZchku2/0mV1F/LpolEtnn2egjTac1jMswJN1m5Ci676xHIdGsW9ZXVA
	W2/APoNkFTIp6AmfrKbHWRSAHy8ctlb9wU5E4SpannuLtuwhez28Drcc/TW8Ye632FRju2icLIY
	VFNBfQmHMXXXtqqvYk4Kro6yEmJ/MyEbwE6nJVIKbo88+f37nyoeykchUh+cFJXW4DICgArnGpz
	gkXNAIOnXl+kteks/SU6Xap7BrKe5YxgFk30YUtH0fwp8kg/wp9krw6ok1iHVji3OhHvyvgOE+X
	nPHY2IlGztHKZyrGbpkN3MUnKSAVanQ5QtTnn8ygLpb16iMspCsbt01qzX7LamNTJqQrtc3SyYg
	R0J8fTTOXUI5p7+rHIHX48TOXs0F2RPTRSNHS6GRmjMJVIg2279bHXPuUV7p0Ar9DQWaStqrrnJ
	k3U4E0I7dXL4Ih5jPoGzE+j/oHNnT7YazUIRTV5G273Qzoj3DLdn6n4i3wArJjiC69dA4yGvNm5
	SIaOAI4Bu8j+opKqpj3ZV0a1zQP2VdLrC5S4Oi23sJ0QN1U=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr200855975e9.1.1797347163728;
        Tue, 15 Dec 2026 07:06:03 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm324668475e9.4.2026.12.15.07.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:06:01 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Sumit Semwal <sumits@kernel.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers as inline
Date: Tue, 15 Dec 2026 18:05:58 +0300
Message-ID: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

When building the kernel with CONFIG_RUST=y using the kernel.org
llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
trivial dma_fence wrapper symbols are emitted in rust/kernel.o:

  - Fence::lock
  - Fence::as_raw
  - <FenceGuard as Drop>::drop
  - <Fence as AlwaysRefCounted>::inc_ref
  - <Fence as AlwaysRefCounted>::dec_ref

These methods are thin wrappers around C dma_fence functions
(dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
dma_fence_unlock_irqrestore) or trivial field accessors, while callers
such as Fence::is_signaled() and Fence::seqno() are already marked
as `#[inline]`.

Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
underlying C functions directly without going through Rust wrapper
trampolines.

After applying this patch, running
`nm --defined-only --demangle=rust rust/kernel.o | grep dma_fence`
produces no output.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (2938a4ce7) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
LLVM=1 CLIPPY=1 build of rust/kernel.o and rust/doctests_kernel_generated.o
all pass with zero warnings, and all 5 dma_fence symbols are no longer
emitted in rust/kernel.o.

 rust/kernel/dma_buf/dma_fence.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 18a43e1bb..7c9fadf65 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -470,12 +470,14 @@ struct FenceGuard<'a> {
 impl<'a> Deref for FenceGuard<'a> {
     type Target = &'a Fence;
 
+    #[inline]
     fn deref(&self) -> &Self::Target {
         &self.inner
     }
 }
 
 impl Drop for FenceGuard<'_> {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: `fence` is valid because `self` is valid. `flag_ptr` is
         // merely a pointer to an integer, which lives as long as this function.
@@ -526,6 +528,7 @@ pub fn is_signaled(&self) -> bool {
     }
 
     /// Lock the fence. A helper only to be used internally in this module.
+    #[inline]
     fn lock(&self) -> FenceGuard<'_> {
         let mut guard = FenceGuard {
             inner: self,
@@ -547,6 +550,7 @@ pub fn seqno(&self) -> u64 {
         unsafe { (*self.as_raw()).seqno }
     }
 
+    #[inline]
     fn as_raw(&self) -> *mut bindings::dma_fence {
         self.inner.get()
     }
@@ -566,11 +570,13 @@ pub unsafe fn from_raw<'a>(ptr: *mut bindings::dma_fence) -> &'a Self {
 // SAFETY: These implement the C backends refcounting methods which are proven
 // to work correctly.
 unsafe impl AlwaysRefCounted for Fence {
+    #[inline]
     fn inc_ref(&self) {
         // SAFETY: `self.as_raw()` is a pointer to a valid `struct dma_fence`.
         unsafe { bindings::dma_fence_get(self.as_raw()) }
     }
 
+    #[inline]
     unsafe fn dec_ref(ptr: NonNull<Self>) {
         // SAFETY: `ptr` is never a NULL pointer; and when `dec_ref()` is called
         // the fence is by definition still valid.
-- 
2.53.0.windows.1

