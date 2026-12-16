Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417845;
	b=2huyWjh5HFwLqWyCECp/wkXaCVxIOBdxvwqPSUKzHuWUZjQs4vhnxOlwouHM+swOYsrM
	 pBFtapif1+5bJkDQnVW31kymcDzkA7yfgFdhvmPcdYCfpnhZmdLlUFF2lox+HgdeUmlAj
	 6mYblil/w+pCSmDIPQxDGMclyh9r4/pYGnWqDqfVU6Z3X6zUA4uBRn4MByMs8ldFL6Gln
	 VuubaS/aaofMwUunTi01t7y/Pg0bsbw3x9BExf7LRJUx0eu9B3/Tj/5e0u0oYxx1JkwLd
	 2xjpcZ0QhHHTOCetiJnRUprIYeBiKKGZREUsEnoLyCffHCAHP1Sfgo++MVHhziAEHrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
	b=41JJIqPXD6yqAip5jGlnhRM6UBbro194++UNuCEKzfs5Hd/r3b5V+daUPFAffJ7rhnIP
	 cLr7aLQyB0QXPrlGGSGCwtK6jT7NGWPRMB5pHToNgsASlQZv7HS0d9gLa9stNtTI/S9kE
	 5IbnBM93X1/ilCo2ay3dokpzYj7IXBfqq/fdvieEYHEEZqoU3NrF7tdwd0NNSzi4ALV3z
	 SYHWiNaxinY90RSoLI8K4no77Y0stgkhOo/s+/uL27bc02CXQcEaMk9sztheCFtAfzdns
	 NAbOs8GmssJnBf+M76WRl8N4sBO036XGeZurAKCdfWEp9RlGozO4bpuKy56EJDKPOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIGgsCF;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3078606A324
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3078606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIGgsCF
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33c10faf6easo260201eec.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417844; x=1798022644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
        b=AmIGgsCF3/bm+2yumz1oRLQWM3lC+YfbcaKf+h2JdojNaw6jZ6sg9fgCgpS8borc46
         Zamf87vU+pEk1+FQpGGyUngHvcJH6dX0Upqw2w32+19Bbdw6QydqXGTqQ3NlDC9jTaVN
         tblFq8xLLHnai5Mkssvxifz8NFEY5pH/dr+iarVqYs26KjY611qMCX/U2PTWwTO9ccSW
         sgfiEBNvO6X8G+vYWdckxYIAz47teUNwNNj7SSW/p7GqcNqLq7WOX50Q+c1ZiD/8yZ1P
         G16Te0tW00Dpc+ruKatDsysewlKMHUiksL69MdoqSw3/2ruUJgNFyxKkWefDKutx2/Kl
         Nlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417844; x=1798022644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQ2LzdwoXaKjKg7nptQMFcroZBZ64+ttqly2ex6e9kQ=;
        b=0GMzrWczrrND5xxGlL7c3+RnKFMOVEopCo62nNkBvLEF/o0+ScAd7L79C3ltxS6LCI
         DRzsKPM+FXD71lfkLsfGwJ/9m/ZD8xWoxDWkPfRs505yiSwu0U/uVQneAFY9mWja9ebK
         o4XWUFh9kD35tiI7gw4k5dxej0g9KPmVy+Z7OaaHCxnavpdzPpPsDHEXt1wEmkAPC9tF
         POP3hwrSASCmv8fXiEvdbOp10UMeCKHnoKBVFoNfh9yL6I/n/gk1uQudEr3NE0MW0thV
         seZpDo9WX9s8gpRFnvlAexXcD/z1KUkjbU8u6inf+rGm1nHGLNxYVgFI8lhDso2xlGjb
         vixg==
X-Forwarded-Encrypted: i=1; AL+hErGl3nm6ikejIQormHv2r7sgn4gqsAVLy7P6KYa1rlr3j2RPvo4+qnZGlKFeetuWJGpViuZA4I720jgR7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRn3iw/BLFfhGVJIviTI3+U2sBHA54/cl96xHWnOrQ7Nu2jpra
	1qfoaTk83ZlqXmJxH0jK2yeR/jVkXBER34N/SybbEELs/BeUmhx3Wx9O
X-Gm-Gg: AZFdTZdEpgRbL5lKUujDXoxhe4L4Gz+vyesPgrV5kvxnByVwACoHQZuzwlHpEcROTu1
	UcPeo3wHkmxXxRNAjSKC2DOfIC1nuSARAu2xD2dWY6WzimaqtGy5DbIdlcVePRZLbarqOsN9OgY
	34588vi2/ctgv+M83+OEKNfaa1/sNkrKtPXCRYweBCvLEIPRoHEkR0I0YMvqPd3RopThVcpVfVz
	k0LnvWsUC1mxoLfEl46ahGfaOPdqDM7KOIOVPvBb1+1zJq+PisUszP90eKLqjlFn2PM7hP4iQ8h
	FPqUHUBjY74JPh35IBGjKYSEJeEoEqokjOmDyQWZQeuZDe61AY05aBEk2j0V7gNECCLCqWCcfjV
	nofq3VsOCSXSU0I4psNzvhbyGMfg+DBOb1OaO1sn1wtQhD0j7eHan55/RUQXj5Uc+LxhNrSIwTJ
	4rO3myGBXd31O7EaHwLVvwtqm+aKPJsEI/CJTbFi0+fURQuB9WJLYnaeABP2G3p3R2Y3kvbLvqQ
	GJ69fslbQlOAX9jE1g95LUbSfMLJ5SfK/3SVRh4x8dkWFT+rvkUUg78JW3wVjt2U3COgvPjySPu
	S/q2bvCO5KdyXF/+KeAlBtAdIsszjKVuky18iS1vmxqKX6XlrzcrK36jazC4wB7/1eb8auoiBGZ
	jvwNjNQHu58QY6EtedReFiOs2UDynvX6XacAFLe5jBUokXQ==
X-Received: by 2002:a05:7023:e56:10b0:1b5:88a5:80a with SMTP id a92af1059eb24-1b8569ab75dmr3455376c88.2.1797417843843;
        Wed, 16 Dec 2026 02:44:03 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm10117777c88.13.2026.12.16.02.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:44:03 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 19:43:55 +0900
Message-ID: <20261216104355.707-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wrote:
> It would be kinda nice to have a singleton "already signaled fence"
> that we could plug in here instead of using NULL as an "already
> signaled" value..

dma_fence_get_stub() returns one: a reference to a static fence that
is already signaled.

If msm_vma_job_free() put the stub in map_fence instead of NULL, the
remap would copy it to prev/next as it does now, and
vm_bind_job_attach_fences() would leave them alone. Only VMAs created
by the job itself would then have a NULL map_fence. The check in
msm_vma_job_run() needs no change, since the stub is signaled.

Thanks,
Jiwoo Kim
