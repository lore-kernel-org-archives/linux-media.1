Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799047;
	b=ejnw644oymPDKYJnd3DVxLHR2hgeTi8kMn0BGHyjw2v58YQjqTKF1NHV5q0scFy0VwwX
	 hhtV0b7yYNggL1jQT46a2z9MzNxVXF1IE/qhGvTOw6abFzvc6ODqeGWOLWHMk+FJ0O11T
	 YAU209UoGiyk0CLNuZsA35Ku+ACo74TBNPmebfUDqvavOO8Qn8VoKHxhpGtmOZej88vH5
	 7P4vIiBwru1P8nOElqd87sKBvTe0qxW+7UopEzCtLEuO9JJuc/XQboNkYFuqONFsI77L1
	 r+QAM6rxDH6HSoKNbRAOH+0KwHO7A6JNcY3Atrm+KBnEiNk4xgmba7/t6mXEG5/+H5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799047;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=616q+PFiJoDWa4hzaY0nl5CWpT0ScGV9Ibz03EZ6Nc0=;
	b=JOxBuWE3riOkKLxZPg9Zja6FFoGWB56bPHnP1R+4xNh3TYX+uOBlMoZCrT49+9X2yj8/
	 VBBJEnDFFrc7xWef++sUS/Pbt1jAkqKf2xBVWhwe/QTg8Iu5xgeAztzEE2qJgp/US8CC0
	 iLixKZ2eFWmRocHfJFbj6IYPtqkusZAupyHHjjybu6sPiIiizGgJTZ607gepaLE/vjG5K
	 ViyDKLQeVKSgcmqKSH1JgxzR1Zu+UC2JVOmW5ARF0StERhyu3hRcYarlUrzWpWs+TO2GZ
	 4cYYJ56ZUSMoaw6bYycMxW95A5J/loNE694aSJZmrzkgmg6pEkHrBYVhpvlpyCFlpuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H2jwLVQn;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0721B606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0721B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=H2jwLVQn
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 48CB540E0268;
	Wed,  9 Dec 2026 06:50:44 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id yFHH3XdEe6Ee; Wed,  9 Dec 2026 06:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796799041; bh=616q+PFiJoDWa4hzaY0nl5CWpT0ScGV9Ibz03EZ6Nc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H2jwLVQnJVe+BKpmDMnCvr2RSV/Qa2KgFaW80xJ+eI1ZDzk9SOmCH+o+iTh4ryZMi
	 PfYIc+F82CPC9dGdEUlSS5760YocAXmX2jvgl2P5uyBzzLU+SUyeeSbprTFWdLNo51
	 1F9nmC14ICaB4OKvb4rYE5FcJSa8KJm5lmddxtyKmlWisQTmHi/mhUCrVyAhOBuplz
	 HtwGFJe+Va77YCflydypTxzqJdNBlGLMexTGRR9NsiDDgp85tHn8BknWc+2YbiGtV+
	 Wh/wsQpd23oVhSBC75GIyOlGPSpQjZqFfrfqg67FgZuB9cM+01NFDayLCoNJ11jeVv
	 TjmImG3GQ/DBCJ3JkxsVP+Zn0jxxcJUDB6n0uMsXxXiIL4RP8uZ5wptCfguuAexqe0
	 SWf4uVyqvNpE80W/cNFCcd1WnXL2w+NwDK0aZTSZbaDF+BmN9S0rR0j6M9TVGRy9LP
	 JQXCc3PwHDf5HV/uMK7cbt4u8YAYV0v8b+Xl5oy77/OzgIdR4meAhKkLtfIjvvnU75
	 xVeblXcp0NdMOtpXND/bDrJY6ab4iMwC6UHbumHwb890nwh6/1Wmf/kLS0nD/hFaMz
	 VZKo4thiAnjEKv8D/Y6MbpsaPNQwHetRM+npp7u9BTnyuRsf/XMpseHIA+LQHajrOn
	 /hH2J6aT6xbSGtwu5VYeK1Ek=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 070EF40E0244;
	Wed,  9 Dec 2026 06:49:58 +0000 (UTC)
Date: Tue, 8 Dec 2026 22:49:54 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202095446.2029567-8-aneesh.kumar@kernel.org>

On Wed, Dec 02, 2026 at 03:24:30PM +0530, Aneesh Kumar K.V (Arm) wrote:
> Clear the final mapping after __set_memory_enc_dec() succeeds.
> Conversion may change the contents, so zeroing must follow the
> successful transition.

Must? Why?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
