Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139980;
	b=FYpDhj+djgBVHBsDxan7dL97+yhh48WA0pvB11j+vXda9rJ3rZ/5LIaM4SwNlt6P5lWo
	 QZXNZJQMWOJnlb3NwztXtYR/ja+lzzvmYTNpVl+WGBVaF27ZLRgLCzoj5qhH9qbz6tj+T
	 A7bpVE02iE/WGOjr8wU21WGNQC47A2ZxxgTHPULO4LST9n7PZcNfLK/iAlqORu3wi1X8X
	 JyYxkHzx30pLef5DTqGwZ8SDLNB9Qp2BvT3S1MXvI00jfhIAyDs29jV3ikWIqfegganNy
	 tyjwPTKkrdwHM0/EroGslUSpFA5UUhXyVuYlkxhz7sFr2koXYKN4UVDXZ0yciuIRoDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139980;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=RlQ0YE13fIcgHxjPyBDywkPJnvws503dWRZjOkJmFBk=;
	b=XVk+oQlUKK7e7rnTtgFE6bjQQkeyfCqt7XECHJc9EwBQRN6/YhTYgLNV2Z86wy/D5Rgj
	 BHVbEDtm8jdy9Kn/t41o67TcXelSS8RK7GC6EVOWRLWFr9O1FzpggFc8/hl+oPZ90nwft
	 SYgAgseM0rbV4TtgRfczMco6I08EeIqDshqaoVSMtpGCLNN8ZbIlAJkrMA/OdDC6y2nGz
	 ZeagVhEWFuRPzMD+Yxluet7w8udiZmMVXZtR7jKiAfvPpb9QjJRm+sPoWe/0zAEPhAJKw
	 3Npj6TZKsBI0cl7MBLl9YgdXVUVFiWcmtX8uMlUEUNLg0IBm9xBTeFbz3xFUU+ATxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW+q6duS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F28606A32D;
	Tue,  1 Dec 2026 15:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW+q6duS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AA11F00897;
	Tue,  1 Dec 2026 15:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139979;
	bh=RlQ0YE13fIcgHxjPyBDywkPJnvws503dWRZjOkJmFBk=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=MW+q6duShu1d1NlOL+r8+LJfY43CankdEBPvCyhKdvS4JxKTZvMWdaxT/hz+GOTqG
	 KLojF4x6u8yuKvleo+88eD8rnA7SCcWNjJIxVILv3/qBFC12bBHeae1rTip1aUHqdG
	 n8fR185rytvmWn/IPtW4PdAn16DuOW4jmPy7+O3Hc5VCFwmn5p0JvxQBeYJ9H3K/v1
	 HwRK48GvM8ZigymVWl0PGl4K6Be9yOpKLBbhSnl4maNrNPRk9/o2km1OtURKK7g99r
	 MVJKRk7raIVIBIONLrBq29ZsE6Qo1N26sH2WR6maBL+NIw6TULUDn7g3nX6TjOVf75
	 9htYOu8YikFwg==
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:46:14 +0100
Message-Id: <DN9IHCYRB3V8.3GQXT9POILAGE@kernel.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
Cc: <phasta@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Matthew Brost" <matthew.brost@intel.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Tvrtko
 Ursulin" <tvrtko.ursulin@igalia.com>, "Pierre-Eric Pelloux-Prayer"
 <pierre-eric.pelloux-prayer@amd.com>, "Shahyan Soltani"
 <shahyan.soltani@amd.com>, "Ruslan Vagner" <rusya92266@gmail.com>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>, "Gustavo Padovan"
 <gustavo.padovan@collabora.com>, "Chris Wilson" <chris@chris-wilson.co.uk>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <amd-gfx@lists.freedesktop.org>
To: "Philipp Stanner" <phasta@mailbox.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
 <DN9GZLN9FOKT.3IESTSA0G3IRP@kernel.org>
 <5a133e6a9173715422baf2ad30e5036c9f53d70f.camel@mailbox.org>
In-Reply-To: <5a133e6a9173715422baf2ad30e5036c9f53d70f.camel@mailbox.org>

On Tue Dec 1, 2026 at 3:46 PM CET, Philipp Stanner wrote:
> Clear now?

This sounds reasonable. Please make sure to provide such context in the cov=
er
letter.
