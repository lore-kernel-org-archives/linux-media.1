Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135767;
	b=itP7P4LJWWh6+XQjq+wj36rcnxvwVtkEJSbVYwF9485GaXQ7rBFt2xYQBE6GPTNkn33g
	 ElcaFfrCHnfXhkbic5jyKlw/4LdltZF2dxSO2KYwJWzKTJ6z76QdR6y0vJjDn69wzefAE
	 SHjiMRSxj7Bs7rE9EY2TvlG/gxXL72/3kd92U1jR4z4U2vXOUu11Ad5e17xbiyb+a3BQm
	 kIY+yqhpcvjh4mIwEF3ufQdcccmoUUsW0lvZrUgW/S3V+lK1fCVoegEDFK+y2OZqSSM96
	 8ZakoLHNTSHHpQ9GLypy4Nz3hHNptsiKiSwV3lhBmcZlNiTbKPrTduN8MpKiR0KMv/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135767;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=1NRopG7rYqQ/+rWJrvcPQMtLQn5DawTjJaib+c4/moc=;
	b=mZBuuVcscBwKgblnlOcmfx7Y5OmIObxolQ7LOI+ScLn6RmKFDxxuIzTloIEZDQBveHp1
	 lRyGv/PAOkLNmG8iTCWeqf+w5vRSA8SIz0svWGlXdhQ+n8uAK6NrSeK/kbwWvvsB2/A3p
	 C9caBorMpS1+CEhDGX2UbcnTqVxHhBqsr43e5skf9D24wRZYhVyiUPCzh/o+e6ezfQ64t
	 Z8rH7X25/10XVFOte/O0kRgN/2+LSXFl4a8Qv8lUTEVV+7Aq0YNmXghZL8jfB89YqKgn6
	 GWcYXYH+5nIHD4v7CmyjhF7aIXTkxeRyzykkg1s45E3UrOS1QPHRr4TbxYK+Era49Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg+sTOuo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74067606A320;
	Tue,  1 Dec 2026 14:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg+sTOuo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE351F00898;
	Tue,  1 Dec 2026 14:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135767;
	bh=1NRopG7rYqQ/+rWJrvcPQMtLQn5DawTjJaib+c4/moc=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=eg+sTOuocvBl9N0wFPNNfBwS2WfDDe+ql+0jPijGe9Qdi7exgS0CARokuCYbIXvYu
	 6urt6QogEtiTEmZZwShm6tdiGrGehpLKC4zvr+ZDbP7ZTpVpA0SkAOTmgoyp8pr93X
	 EdfbnFU6TMPgwYDEHi4nrsN7GxHwSCMIBzq+ao7jA5DftwbIvsPy/QoBXY49aYMHSr
	 nOhpIUKW1k6R5U4mUVahYN+hoBF5En84gXaf3rt5M1STKonQ6NSN5t7YUUTHI68XOf
	 agM4LyXiHU1GiPnRxJOKxXeHkCABeNoDsXzUT4GIZrSaz7Zk31kLnna1o3NkO6kseK
	 8lf1NdDXyF2UA==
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
Date: Tue, 01 Dec 2026 15:36:01 +0100
Message-Id: <DN9GZLN9FOKT.3IESTSA0G3IRP@kernel.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
Cc: "Sumit Semwal" <sumit.semwal@linaro.org>,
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
To: "Philipp Stanner" <phasta@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
In-Reply-To: <20261201091712.716354-2-phasta@kernel.org>

On Tue Dec 1, 2026 at 10:17 AM CET, Philipp Stanner wrote:
>   - Avoid "hotfix" rhetoric. (Danilo)

This wasn't about terminology. I'm questioning why this is needed as a late
cycle fix.

You pointed out that this gap already exists for a very long time and we do=
n't
have any reports for this causing issues in practice.

Additionally, you mention below that you work on a proper solution that you=
 will
post soon.

So, why do we need this as a quick late cycle fix? Why can't we just go wit=
h
your proper fix? What does the proper fix look like?

Now, of course the regression potential of this series is surveyable, but g=
iven
that you say it is temporary and you send a proper fix soon, it seems
unnecessary.

> I propose stuffing these hotfixes into the stable kernel / misc-fixes
> while we move on on misc-next with a more proper solution. I'll post a
> series for that soonish, too.
