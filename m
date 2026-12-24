Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091946;
	b=X7/Y00ynw1Ku/62/kNPnNKDVCSuLXBN3q/kadOPHxH0qbiDjxDr4/YzJjMcKg8hgG8vi
	 Vce+sZVKRY1vqhY2d9tRNNbSpOkYZrHDqj8S9crJDCib85WfsWF2CVjYaHdjNDgvgb0M0
	 RgJvuwHLXJ8aQHZyswO50+hCleNmBeLwIkT0y5Sz+LalELjRGGXpePaZF1Y2KuuB5fSUh
	 ukrmRStuXfIaj1r7mTmRMeZigl9BuWLqdlX0oQC7wIffbZAhMYlSixsLY71tU9sSru7aO
	 mpkkmB1mLpBeI+jsVDMf5q6Jih+DDdXQ6nDD+teBJlYC6uBFfsRDVNXFxaTs4T838mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
	b=e6mYrzNdaHWBg1bS2dWjpR2pQ3lyx5B47/wbWGOHBhwga2g0gYtLYqjb9CwCoiLek2SC
	 vlZ94TeCyh8h7qWVd7UNWWasK1j8w3EWzjhy72tFwDEQNhhQkoJv5wPGJ9Hz13yhEcIjK
	 Yn94a6Ypvd0Gp9YNFsdlsXzdvxBVelCZs4LFXMkLMSK2zJIAQgK4cgSLBhf0ljIrHkTDE
	 nx1S2lQ74hUqtqpaW786+c7FVLZXU+v31uS/Pt8n3Uur0fo3l8m/RM0RU1sgDOX4X3mmW
	 qiP+0hKZ0teWrQQ+rL1UHaenw6pk/40bXG8BXldM3FDeE4PUlIlnYklI4ZcAB/7IVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxkQgeAZ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F33606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxkQgeAZ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f151f8c807so98232f8f.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091944; x=1798696744; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
        b=AxkQgeAZGGweKqjJPoDZH9TndQoe+eF6blD6tOayYeUcCKj7TpK9uevFbx39KJ+rOo
         NIbPPj+QIeUwLRBH8la+KYVpxMRUQqNGx69vdJwhDweoftcYfbDXEhYCXyE1+pjdRowU
         ePVphv0FnkO77Skkwc8ZrUI0iS+TJQa7bYOiFt8E0yv0AsvlrOvKU3ecIuMMzYPWpEGL
         6pTKiYqdKtYbh+CMxC8sdV4AWYoPNOeCA+mpSa0y4GiQlFbcRYv7s8p3dX2rxcm6JlNl
         ioyNvD6XznrVj2GrfuJniOo2WgwUo+IUNq2shRvk4Vuyq8eh1Vjd3puFOWl+bSzXL4LU
         Rolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091944; x=1798696744;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
        b=ZhOEgDSV/bawmYEjuj3u4VKgSUckN+D1prw67D01Wo3VXM9+IXQdd7QUAr8FXgi/oB
         hX0lcJ4/gzJ4zYBxbto4cCuQI/1KtPWC3cd/48k7VsdFeNezHt82Bo3GbspQKwREbUCZ
         co/UKVtFoznds2IISXMUaqPWe3/KaEJCBtRjzabunmbWc4l2tsAGUu3qRWAQpL9HVZQI
         hbO24xyEAXosdz9thkzOx88Whn4QhlvOobuCl7RwZ8zrIhvJCr+fICBoaYfuY5FB/9li
         ofNYQX7APeVDaaJ42S+51aISCZsuHDADoNqBfEMT/Nb8JVfHZ+Ek88IwjnDQSmve9dcr
         U/Gw==
X-Forwarded-Encrypted: i=1; AL+hErEIrkxtIDcRSnMKzhEZCefqVpsjOhImPohVkiPnhOMm3D+lePUKNJePBx19c92NHmFE4n/wMtPVb6rReA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/JI8+g6O8x+j/xvGd6oxT3ogMl4ziGo9wLw4/z0fmW83E7ia/
	v5G2NC/s+ipNpFj1r2Fg2y/OK9sXRMhNP0AMvX7Hogjh6yVdxVK0xrgE
X-Gm-Gg: AZFdTZdvdpzU/erxTKkUPmYavS63f2ox9lTyoq2cmuz6I4FKG4Af6za30V3AShy0Rwt
	3WQ2Qk6+0jqzpZy1Ob7eL/BygqM4+bY/suOqdSar8ICShTD1CtqHbRbtKiKYYVFCreCpwlQrdZy
	IFVIMcy84MVj6bJfNKDbgEYX2vpvPBw3MZQ2L2Jhv3jU7DQ9PBcVLWGv/e9v/etU/1DPTx6QtmQ
	IuCT3YC1ySV7cfrp3nkx7qbQmchG1LN+WxPouuSv0zWnA363k968O6tIU9RIQsbuiah24TJOj27
	fXMTJDlK3DXYqtKu4tKX3r0EOYmS1t46oy5b5eeq+glofKbVNeegkVjO4+F+cmiqCNrmYyTRxcz
	1H5XGcJKatT0nJ03V+ZxqFWywIwAJIF+HHS8xqXgg0kObJS1H1slK/YUOTJ6wUN5RmG7h3wN/y7
	MQOIjg5Mfoqq7tIT02ypDHSuScy7AqcTk5d00JCsEZLVzCkjmUOR8Kp5zpUB2n8S5OLso0VTR+S
	2d3Wik/hUlwvvC70BdoJ+315ygEvhmmDrJLXUZm/stJHk73lVCNcbMG/ytujIyD1A2AgRpCwZne
	y/1ld5lXuFLe76ajdoPYi6h+B0qMc4pZvlsrSSYWmr51Wx9+GyuKy6Z+FofwjYNNytfYQRVLm0F
	ooFZB
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr123915375e9.25.1798091944282;
        Wed, 23 Dec 2026 21:59:04 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:03 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/2] rust: drm: Move DmaResvGuard to gem and use it in
 gpuvm
Date: Thu, 24 Dec 2026 06:58:54 +0100
Message-Id: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g1olJnSq5QuRpPaCNqSqAji3
 Z22y7f4fwcXU3G4FTuYrOr6njKqSwHdK029oHI2UEmhImqQbUQeE5r4iv2SjDFSZA7NNcQ6Qg4
 /Jk/dftP7429f2kG6+XuC4zgBCapMonYAAAA=
X-Change-ID: 20261224-drm-dma-resv-guard-727dd6486737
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

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (2):
      rust: drm: gem: Move DmaResvGuard to gem/mod.rs
      rust: drm: gpuvm: Use DmaResvGuard in GpuVmBoAlloc::obtain()

 rust/kernel/drm/gem/mod.rs     | 29 +++++++++++++++++++++++++++-
 rust/kernel/drm/gem/shmem.rs   | 43 ++++--------------------------------------
 rust/kernel/drm/gpuvm/mod.rs   |  7 ++++---
 rust/kernel/drm/gpuvm/vm_bo.rs |  9 +++------
 4 files changed, 39 insertions(+), 49 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261224-drm-dma-resv-guard-727dd6486737

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

