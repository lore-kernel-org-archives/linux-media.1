Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009921;
	b=JxgCrnokmhntYX34kx46vFTnpULVTMxtmMEnmfElR4uPadYUIXHEsVETXpGBfs52kKcc
	 dNhvNJNMHEi/Y2d1p+3YuSgSWSL8UJvrrVXWS27+lzkBtfq/trd51cffO+jehYyLkySbC
	 hUIWp/glaS3nQcuseZ2sohYD2h3Ju+KtI4SKqOCg8kdHulquWG2n3qecyeBd+MqZObAIj
	 npu2lpIqVgOrknZlMeMEu1ynqNC6knGZBBGuTmnw9M0id3OnSmNCZXiP11CnOmo3Flsuu
	 0XfSJm1zPVWZ6OwCcJrLBL1iimigOcKuZpmRQ9XsgkhsMyShwGLFG5sNJx9yUKTQCVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009921;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=mWLWBmUT4QoI+zl+FcdZZbJ/Ux1YA3ajIjrFI8c7Ydk=;
	b=GzKZF3ALwUFqFMAdasHnea75HTMyPUpoJyKgSB2EnklhNMxq22hj881djBLAXGWLcz2z
	 vvKYGVnMvXWoEqO9tT0EPQuTw7slR0zdCkt/4YIkUTmVQaCtTpmAlvqtvpggWq/O0TW2G
	 ugDyNr6rF6lhotfKH6q6+JhfZhZ8cjslvqSJruhWq8eVWru6X0Vfq/kQXOxPgAkLGw1Xw
	 0Fxe7JSzepCHxKXOQJXJpU/dtNeOHwzlxn7pcqkmf1LHrqU/2bZDDozteP1VyaxrJA/BA
	 uJUJDJWm+iWIQiiRLWp5Y1WYBJCN7HWsKtRMCvoX/IJykCbj2Ie1eue6NkPooUKFj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNuigWYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7515606A334;
	Fri, 11 Dec 2026 17:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNuigWYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E815D1F01577;
	Fri, 11 Dec 2026 17:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009921;
	bh=mWLWBmUT4QoI+zl+FcdZZbJ/Ux1YA3ajIjrFI8c7Ydk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kNuigWYbIGOPMLi08+JhHbG3jy0DsEkDFjYngxcMDEocqvFT8cHEhWjiUWpBueiKg
	 VHDOoblHGrQL5qXWH1RtX9kxaNBoStH9ahBeUmuzs+xGunHZzSrCjudeplPHigc7+p
	 7Bwl3ucK1pWe2nkFXzR703z/4W/q0T27Gn6EvkkCdGSzU/7B5ny41asqK4HhzJL948
	 pFbO3wZPvNCIlDWf3QlcDWCTiQv+tKY3IKl11/XeqAqopB5jHSNJSzhFVMNmasBAQ+
	 89q6NtFO14TxUb0LNWmspOVWsQ1pzek5CzcaoyvFWyW9mejn9ILl+6KbxJu2R3j8/Y
	 40QpuJ6PKJv4Q==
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
Subject: Re: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf()
 cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org
In-Reply-To: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:24:34 -0300
Message-Id: <179700987447.429129.7890384441266628557.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:13 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use cleanup helpers to simplify error paths.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

