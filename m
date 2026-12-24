Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091953;
	b=s4NefOt1zHAr3Kna+Z8a0riYq/lEoaaSWcy3Z/hF641PFIVuTKyMDvOZ3rv/yFAcQdyC
	 0tqI0wvKpepVt0BCreRkRF5cGTE5gsXoefRrdDxHsiEVTP5xKZ3vOKOUE/iubGuzT00R0
	 2zkUiTucbbVY5rheFgm4bz9tvO81vVOntI/vJVTpub0hgmuq6CzDaQbxQ/Es2dpzGIXHH
	 x4r5qvcuM5GHfIkMQc1PirGb4biSauqaZtcrBtNAeH8cPZt6YDgJxbCkOf0fT8ReycBqC
	 Taqkyy7QmEQ3GUcNWR75s2L5R47ZEK2phar0NdRrKWWLWFs1vYNhf/337EPlOEWunIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9cj0FUuaIoGPCmMaTfKKXMUz/Sj/KyYO2Pmm5Wfu6qI=;
	b=W7yRz+OobgMHoDqm7iyqg7e6zjh7Pk9fYCV8Hr7RIeJBZ9hIkBuawi5DNF8waoeW9e5h
	 81skxXbdf0xFTlm2lpl4WPbtcWqeXfXwYLnNROs+28/oXM0FNyJPc3Jug/umf2wMT+qFj
	 0U+Re/mtLDzNljjrB7UxaBAswM5IUFqolOc0eV7WQyDlCEFjjU17Mxkt5R16SWaUGNHU3
	 craNmwQACd/ipj6AfupmZFbSM+DWYR73l/OXgM3Fav82mwRiMaGMQvh4d5LmutR/jbfqp
	 IrW++yA1bOUnj5POOjPEgzXQpjOPwo0jOyxxxQpkIJDBbqEz8k4vTrIyVmgPvjaPkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fRL/xUm2";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39542606A68D
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39542606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRL/xUm2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso22149855e9.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091951; x=1798696751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9cj0FUuaIoGPCmMaTfKKXMUz/Sj/KyYO2Pmm5Wfu6qI=;
        b=fRL/xUm2ZWlGlLqhq94tHv+aQD7EBTCJVG7kN7NWta5OCPac+0EklCV9bBVWD+kZAS
         B5Z9c4vQ9Qm+5+mMxaMv2ngpuPp+ktMzvv5hdkQFRs4nKDHz5P5oKCk+e3iE2kmB+42k
         kFweIuPNt3paalhHvfUNMPERwNABNYl5TIb8NdJKQMtZ4MuCs8oKC3Zariz8FIgYHe4R
         iXxF3+iZ3MfsAywqm+oVIVul+Ue36qj1Jam3fN7uPr6cvoDs1EOXtFFiqcbA3GT+q/2o
         qdVSCACTknBs+k8W237kEPRaSwmqLiS9Jz72qKPrldfWx/01Wnloqdxuk6XZexY+Xpd+
         EeLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091951; x=1798696751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9cj0FUuaIoGPCmMaTfKKXMUz/Sj/KyYO2Pmm5Wfu6qI=;
        b=OBZLFN7wnle4bombTvpzPzM0+xe103s70Q0z1Sf1XOUd9VlA+zgep6zl9LZOLavc1F
         ZhUs+NRiiAg8KLglLQC4QT7jS4tpV3R45XqfqH2wuoactlVio5cuRCxeFAg9A+pJcrlf
         NfdFLEvWuTLwA8v9mfCLqjE44bEQqz0MtEA5UGw06Cx6OtKQJjUglEcZf7jRPC03DPdC
         grpsY1ULIf8uuh9p4AEK1iLvTT6GYoFPdBB2SR2zfByvluK8lJbAUOI1kjU/bvaeEryC
         VtZnifr/iwRwzD8ocxT2TZaS/akbJNPHzB39ti3e1KL9w5po7uQS8O6ooZcu3SmQMucT
         vhUA==
X-Forwarded-Encrypted: i=1; AL+hErH+8kr3O44NXq1/M9bXpQZUF78F6zZZ0maYOehs0PPiH6Fe0L2v7/2vggarMbgA7+B2h9WOlfQ8aQ+IbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHn5IW0RRCE7LumLPbq++jvNa4O3TFWLLv0XlOd/rIumxhshLvE
	3+e6KF5ifAPntQ5EnnDvO1FreMLJLFO+tGbigv++IQHVAH2p+RXMWiCd
X-Gm-Gg: AZFdTZece1tLLDhOxyPIoXkkWqKR2Wvg6+di23TecY/pvsc7r80yd4liOJIu05Sd8bC
	9MdWnvPRNcaXEhitIUtgbw6uegRMNFuHBeFUfpLIOUXbPecLiI0eyhpHkbdr78xp1loxyH91Mgu
	uybDcp53auqYb3s+tVcm/wWTD3xdQXo+AnDb9dFGHYOKPMH1P8BoOVVA/enSXm1UI7gFkcijT1e
	3IlU9FUVnPBieueL/lt8lynEyVECcsX020tlSEwHwnRHRcrYxTNusWpX9WGvtWWMpolI4hYaLRZ
	vZ4gMubTWAUn4EIMCfDDK+Fg/BLeOSDfKvJDocYMTsw0HVcp54Z5jJgbG2JuptiJDWyWB3Tjk1P
	oKpf88jbOkonFbYFFhfD3ij9v9aMzQu9ovNoDDoLXv1OIgYXnUxiaiKAOlf/fKBJdI54/e2XB40
	aRUd/iyoDOO4nlVlP00FokJ3dlcicMkSxX0bqj1/EWSY9Dc5FGdrT7vkZsZrd1nLdqbxTLhPwSm
	j86RBXYo8h5bp4yFsPuoM2YuZIUBUBmfzwtFEro23yxm6XKdxODREpFuzDvvZa3WzKaDpKf9TKN
	DqBXAt7wicmidmJ+vaGe7CYl0KfKe2+Yer5AHJIi3BWgeuyiadUDxvKMz7g=
X-Received: by 2002:a7b:c311:0:b0:4bb:5f12:336a with SMTP id 5b1f17b1804b1-4bdccf5624cmr126689535e9.10.1798091951267;
        Wed, 23 Dec 2026 21:59:11 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:10 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 24 Dec 2026 06:58:55 +0100
Subject: [PATCH 1/2] rust: drm: gem: Move DmaResvGuard to gem/mod.rs
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-drm-dma-resv-guard-v1-1-6daba87ad557@gmail.com>
References: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
In-Reply-To: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Move DmaResvGuard from shmem.rs to gem/mod.rs and make it generic over
IntoGEMObject.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 rust/kernel/drm/gem/mod.rs   | 29 ++++++++++++++++++++++++++++-
 rust/kernel/drm/gem/shmem.rs | 43 ++++---------------------------------------
 2 files changed, 32 insertions(+), 40 deletions(-)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 00e38e10e58d..e13ee8bb3f33 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -290,7 +290,10 @@ fn create_mmap_offset(&self) -> Result<u64> {
 impl<T: IntoGEMObject> BaseObject for T {}
 
 /// Crate-private base operations shared by all GEM object classes.
-#[cfg_attr(not(CONFIG_RUST_DRM_GEM_SHMEM_HELPER), expect(unused))]
+#[cfg_attr(
+    not(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM)),
+    expect(unused)
+)]
 pub(crate) trait BaseObjectPrivate: IntoGEMObject {
     /// Return a pointer to this object's dma_resv.
     fn raw_dma_resv(&self) -> *mut bindings::dma_resv {
@@ -301,6 +304,30 @@ fn raw_dma_resv(&self) -> *mut bindings::dma_resv {
 
 impl<T: IntoGEMObject> BaseObjectPrivate for T {}
 
+/// Locks a `dma_resv` object and unlocks it when dropped.
+#[cfg(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM))]
+pub(crate) struct DmaResvGuard<'a, T: IntoGEMObject>(&'a T, crate::types::NotThreadSafe);
+
+#[cfg(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM))]
+impl<'a, T: IntoGEMObject> DmaResvGuard<'a, T> {
+    #[inline]
+    pub(crate) fn new(obj: &'a T) -> Self {
+        // SAFETY: This lock is initialized throughout the lifetime of `obj`.
+        unsafe { bindings::dma_resv_lock(obj.raw_dma_resv(), core::ptr::null_mut()) };
+
+        Self(obj, crate::types::NotThreadSafe)
+    }
+}
+
+#[cfg(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM))]
+impl<'a, T: IntoGEMObject> Drop for DmaResvGuard<'a, T> {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: We are releasing the lock grabbed during the creation of this object.
+        unsafe { bindings::dma_resv_unlock(self.0.raw_dma_resv()) };
+    }
+}
+
 /// A base GEM object.
 ///
 /// # Invariants
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 4c3943d9af7f..a02707f03319 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -4,11 +4,6 @@
 //!
 //! C header: [`include/linux/drm/drm_gem_shmem_helper.h`](srctree/include/drm/drm_gem_shmem_helper.h)
 
-// TODO:
-// - There are a number of spots here that manually acquire/release the DMA reservation lock using
-//   dma_resv_(un)lock(). In the future we should add support for ww mutex, expose a method to
-//   acquire a reference to the WwMutex, and then use that directly instead of the C functions here.
-
 use crate::{
     container_of,
     device::{
@@ -41,10 +36,7 @@
         Mutex,
         SetOnce, //
     },
-    types::{
-        NotThreadSafe,
-        Opaque, //
-    },
+    types::Opaque,
 };
 use core::{
     ffi::c_void,
@@ -56,14 +48,12 @@
         Deref,
         DerefMut, //
     },
-    ptr::{
-        self,
-        NonNull, //
-    },
+    ptr::NonNull,
 };
 use gem::{
     BaseObject,
     BaseObjectPrivate,
+    DmaResvGuard,
     DriverObject,
     IntoGEMObject, //
 };
@@ -464,31 +454,6 @@ impl<T: DriverObject> driver::AllocImpl for Object<T> {
     };
 }
 
-/// Private helper-type for holding the `dma_resv` object for a GEM shmem object.
-///
-/// When this is dropped, the `dma_resv` lock is dropped as well.
-///
-// TODO: This should be replace with a WwMutex equivalent once we have such bindings in the kernel.
-struct DmaResvGuard<'a, T: DriverObject>(&'a Object<T>, NotThreadSafe);
-
-impl<'a, T: DriverObject> DmaResvGuard<'a, T> {
-    #[inline]
-    fn new(obj: &'a Object<T>) -> Self {
-        // SAFETY: This lock is initialized throughout the lifetime of `object`.
-        unsafe { bindings::dma_resv_lock(obj.raw_dma_resv(), ptr::null_mut()) };
-
-        Self(obj, NotThreadSafe)
-    }
-}
-
-impl<'a, T: DriverObject> Drop for DmaResvGuard<'a, T> {
-    #[inline]
-    fn drop(&mut self) {
-        // SAFETY: We are releasing the lock grabbed during the creation of this object.
-        unsafe { bindings::dma_resv_unlock(self.0.raw_dma_resv()) };
-    }
-}
-
 /// A reference to a virtual mapping for an shmem-based GEM object in kernel address space.
 ///
 /// # Invariants
@@ -747,7 +712,7 @@ fn compile_time_vmap_sizes() -> Result {
         let vmap = obj.vmap::<{ PAGE_SIZE - 100 }>()?;
 
         // Verify the owner matches
-        assert!(ptr::eq(vmap.owner(), obj.deref()));
+        assert!(core::ptr::eq(vmap.owner(), obj.deref()));
 
         // Verify the size matches the actual object size
         assert_eq!(vmap.size(), PAGE_SIZE);

-- 
2.56.1

