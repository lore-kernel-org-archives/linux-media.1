Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292562;
	b=gWe/ziln8Rn4UhlqmnpgixHSc/mZEOrL1Wxf3EtwyNt7+ZATWyayIGCOpi/1zKNaGoS0
	 ML62MhSU3iPZac16/7dUG0A1ZTtZ6ShwUNlN+m8n2mGe4G5/3xZ7Tfr8TYkCOR2qtOs9v
	 QwVeeNe/98RvWBl1xv6j3Ie70y9YOkYrpsVrtmieQO+VRCt4l7nzv5Yve0qm3XKS4mV2k
	 hGEEA9IbtzwuGPqCoupGNXn7P2Adx/WSR5fnObvMDXbP/CXiVdtvp8cn9BwCmgNvzdp/4
	 +HUzVTD1clLMIBeQjRhszxspKeMbtMugLE1NGKuAn//inGAgre0YCZ22OGufx3cEFBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292562;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-ID:
	 X-MBO-RS-META;
	bh=yUukD4GzgRxJedTQMUNTCikHhvYKpATIIiLMRx6pnSY=;
	b=iScqco8Satz3HkONiGRV0ISRZEWIIsbYMmrP9nvbMruzkBgPDlSDIxe4YIi7eEHIOuot
	 ooaw+lh/SM3hDfaHYfHTOy+UHV2pfYev/DuSizeBheslyDS+lA/ZjsvWMk/eAj5TSQhq/
	 KKggy3rTZEgVx52qG755isPmVBXjkCBIka3aAWhjSz5rAybrk3xG8js+wBz09VHgNcXyZ
	 uPRqHg/GMAZxNEP7NpsS9Q0+FC1Wf8+F6x/DTUQmjmW+TCS1Ea8cL2TLnhYZEWFUKvux7
	 QotY06OegpwJ3+wqaJa81S9sK4z2LIW3G72ilaRInggBkf/kxAtJvuW8sggND5JbqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="RV80iU/M";
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7656606A332;
	Thu,  3 Dec 2026 10:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7656606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=RV80iU/M
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jg9Md56WrzMlmv;
	Thu, 03 Dec 2026 11:09:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796292557; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yUukD4GzgRxJedTQMUNTCikHhvYKpATIIiLMRx6pnSY=;
	b=RV80iU/MYME0MXoolqjxnv0NZl55sidqJxTHGJou6C3r2/gP+4rZ2+w+Bar9YI8xhLRt0g
	HGE4A31hfjsiWlYsgWxCj2RvBW3uWQE/cyv4ZaW6aCFNXgtE4t5y94GOP1N3zuhghyccpC
	GFQEdGR79wikt0EoqaJyNERLYcUeIBhmm80P5MVbVnsZm97oqbOLy0M5E1DRcWRHwplLkd
	dtJRaxIdRTj60pQMBKir+vpNFJjRKWwpo2MC9NSnqePse0NmYU4nFxpTwcjtjtcnsWvwYS
	lFr+HnA5n8esBpd8sLw69w2en/Pia8EE/iQD+WfrYKD4q5q+uUScTwpQs+PFQA==
Message-ID: <944048822422e000f5af5abbb04797dd3159e763.camel@mailbox.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Philipp Stanner <phasta@kernel.org>, Sumit Semwal
 <sumit.semwal@linaro.org>,  Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Alex Deucher <alexander.deucher@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Matthew Brost	
 <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, Tvrtko
 Ursulin <tvrtko.ursulin@igalia.com>,  Pierre-Eric Pelloux-Prayer
 <pierre-eric.pelloux-prayer@amd.com>, Shahyan Soltani
 <shahyan.soltani@amd.com>, Ruslan Vagner	 <rusya92266@gmail.com>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>,  Gustavo Padovan
 <gustavo.padovan@collabora.com>, Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org
Date: Thu, 03 Dec 2026 11:09:14 +0100
In-Reply-To: <20261201091712.716354-2-phasta@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-ID: 46c27bc70423857f83d
X-MBO-RS-META: e8i64qkpjgep7nxzqrqr6jmedc5m8ces

On Tue, 2026-12-01 at 10:17 +0100, Philipp Stanner wrote:
> Changes in v2:
> =C2=A0 - Expand commit messages. (Tvrtko)
> =C2=A0 - Avoid "hotfix" rhetoric. (Danilo)
>=20
> I propose stuffing these hotfixes into the stable kernel / misc-fixes
> while we move on on misc-next with a more proper solution. I'll post a
> series for that soonish, too.
>=20
> P.
>=20
> Philipp Stanner (3):
> =C2=A0 dma-buf: dma-fence: Fix timestamp misordering
> =C2=A0 drm/sched: Prevent overwrite of non-existing timestamp
> =C2=A0 drm/amdgpu: Fix timestamp misordering
>=20
> =C2=A0drivers/dma-buf/dma-fence.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 +++++++++
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |=C2=A0 4 ++--
> =C2=A0drivers/gpu/drm/scheduler/sched_main.c=C2=A0 | 15 +++++++++++++--
> =C2=A0include/linux/dma-fence.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 6 +++++-
> =C2=A04 files changed, 29 insertions(+), 5 deletions(-)


Applied to drm-misc-fixes

Thx guys
P.
