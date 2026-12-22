Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951104;
	b=dLQl23gCAvgk4hxgptNq+NSKO2py9VjtLBWjd018p9fLM1+tA04lsrl3FWnkLS2NjIN1
	 /uKgZb52t7JoRLxlre5iOmxVzuBH4AclylJzuAGX4JNLAbeMpxwsePeCr1A4zh8OghxFJ
	 aZNUfgMjkz1I8D2GxxhzKsdpaKLZoQYcdQp1FzsizASwX4d+3S39QRM1TW3QWowhxH/Z+
	 KKXB61ndF0ljhZxjeKW22bTWBoZUjOUEEEbKuGw+PpTgLRuTgE2UayOIX6/aT+RiJbN35
	 LBl6+v/9dNLxCMl6bMSwULh8fJ5iWVsyQQIWm4jF3N8VYLr7BWhSgStmDwCWV1Vm7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951104;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-META:
	 X-MBO-RS-ID;
	bh=sqf22ac78GiXaJeKryoJeeGxK4SK5bf2BJMDkogQjw4=;
	b=omRn2EgOytpWofauG/Hus8lRGoZqbrLuaXtoAt5+bDZLCQ2JvsuyCWyQrE8f7U3dEyHF
	 TxfzkIYiilkMC2iuJGBsuvrQ+Hoc8VXmpEBi0hF4LqGPHpF7c1OU5rBEmEQc0MTImwNw3
	 tt4SooeF3vE5G8yJXcUVnWZueCTdhQZJ1H2iKf8aNbbbs2FL70BMNwjpLi+cSKyjAwJ8p
	 LdF4XQ4Nt37esoX7l9nmdQ9lian1zaA5KFhow+WizVxpSC2CHFIIiLMHPEmgMyPEhZMKc
	 1UDELWvZ6swio5spchamOVcy31vL/61OWh3BXGnkHBXoTh7ABL+Th66Ejb5Bar88MYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="Da/UDxNA";
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1292606A33C;
	Tue, 22 Dec 2026 14:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1292606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Da/UDxNA
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jtykb0KPJzKmGZ;
	Tue, 22 Dec 2026 15:51:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797951095; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sqf22ac78GiXaJeKryoJeeGxK4SK5bf2BJMDkogQjw4=;
	b=Da/UDxNAo0VUvOb+Fvjd/0ry4X0re0TYd+G7CGGFuKnwPehy6Z0Jn4/RPGqHRG1ocPlbZU
	NS/8qfOZySvhxzcU+1l3a4AHP9p59XckBr4E37DjzavnLmDoLf8bVHXmDc1nrDchQ5iBPU
	5aCpeQ0uiP/8/zsuto/oQBKtLGzZSfA5aZdctmgRVotWSgTKKjfJ6BlCVMW4ilXOaAzG5l
	O6nc3HrWT+nm73inj1nzL1D0rDstWvm3TGJoUpKMJ+ezSDc2o8AY8aDS0O09oxpvBOmJU1
	lAPaFIldkV6vrbc9bZ/rN/zjVcynpP+abefIOlv5/MUR0FNICqfbDj2SZAeprA==
Message-ID: <d367de240ff1c1ef18b0ccef5f6643c207da47b7.camel@mailbox.org>
Subject: Re: [PATCH v2] dma-buf/dma-fence: Mark two callbacks as deprecated
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 dakr@kernel.org
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 15:51:33 +0100
In-Reply-To: <c783ded7-7d87-433b-814e-0631b0418bcc@amd.com>
References: <20261012171939.390365-2-phasta@kernel.org>
	 <c783ded7-7d87-433b-814e-0631b0418bcc@amd.com>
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
X-MBO-RS-META: gfxgoct789i7qdhkfcwhykc9suks5k5o
X-MBO-RS-ID: 19d3c01980455bea644

On Tue, 2026-10-13 at 08:50 +0200, Christian K=C3=B6nig wrote:
> On 10/12/26 19:19, Philipp Stanner wrote:
> > dma_fence's backend_ops functions ops->wait() and ops->release() are
> > problematic because they prevent fence producers from unloading.
> > Moreover, they can easily be implemented through simpler means more
> > aligned with the dma_fence contract.
> >=20
> > Since the declared goal of dma_fence is to move towards an
> > implementation that supports driver-unload in all circumstances, we mus=
t
> > prevent more parties from implementing those callbacks.
> >=20
> > Deprecate ops->release() and ops->wait() and document what users should
> > do instead.
> >=20
> > Signed-off-by: Philipp Stanner <phasta@kernel.org>
>=20
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>=20
> Going to push it to drm-misc-next later today.

Seems we forgot :)

I pushed it now. Thx.

P.
