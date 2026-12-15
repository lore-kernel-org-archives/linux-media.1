Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334808;
	b=EK5oT1/RHmg89h99ivdyKgDDz/sxv42EP0fVEVZIt3Egkhw3pJl0lKc9Gykkg1y5n4Nk
	 pMYFmWfqjMTPs5Y+E/5V5xPDZ/WaUM8vyuzEtc2oyLN/hGag4TAOxJa1NE2jrjQmQIl9y
	 RL748bSWXtXGmrqqFLO09bqgGpqWjb4mDyOK4DaM20bDaM4uupLtfvbVJ7stMcd8JBRXJ
	 DWB8ZWo/XeD+HiEklU5uttw5kzYQkSnDHVktF1aOO7cEg1Cc9UKPFSyVQmQXVQOgAs2Hx
	 cgcdKC6ryame/3i7jN91qZbbt8XRg2hs3zbPFRkZGvOorDK0xeHSM21V4R2fN0WaO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334808;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=//DePE/UJ27QVxYKN/SqddVXxEntOjw/sZ6sU0OBrz0=;
	b=UdflAsAFtS161Hc2ZM+lB7teis3VbGyIpn+fUBtoQHLSKGFRUJjzK19vKxUQ/fyEhwVm
	 a0Wv3CCUHIuQhefRZoTK4P8aEqIOVoPqQmkFG/l0p84LzS4TEY7Tr1eEd86AflpIRghqE
	 QCqR3Oq46jobG3Ixbi8e255IEzYjula4dD/mwNDPE8u4pUK82gn0aO1FJFS7uomx37KWN
	 9jkeRX/TjxqD/vEeiqKz8Fl2SqEeqDih2iNCrGlrouaUAUE+SExLGDlpjS+HrMe+ntkVl
	 Up/zRKlUDExyBwnze5TjfWpTIZN02fa5gni4GLbRhWZx/HtOi5QICnyttykvxy5qejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oktmFFjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC08E606A6AD
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oktmFFjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7159F1F0156F;
	Tue, 15 Dec 2026 11:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334808;
	bh=//DePE/UJ27QVxYKN/SqddVXxEntOjw/sZ6sU0OBrz0=;
	h=From:To:Subject:Date;
	b=oktmFFjAaau7CPUJYY1g6BsJyosMIHD1jzwfxmmTlTvQapFsW1WlqXY9egSpckU/h
	 JjLynWb0bCYe4y/O0faJ6253QdNbYLmSNZXQzwAkPsv9QU2x4PDb8molXqLaFs1R1/
	 tnDuf+6ioFzgYsi6YQH4aA9gC570xXbcQlQqdPJvl+k7qKUrgaaceC0DXK9ccNNVL7
	 fw9Eo9l3CCms7OClYJAssb//tG0v/+opy8HVaui//xPQsKAigPTynOpZhbQpB5+fvP
	 k9uzp64g5xyzjI6Kskn4PIPMdo2Ohk4qsN8J3y6/HSnjn2HzngHbk/c/ZiekliNuEd
	 rVq+LU+qnP6bg==
From: bod@kernel.org
To: linux-media@vger.kernel.org,
	mchehab@kernel.org,
	hans@jjverkuil.nl,
	bod@kernel.org
Subject: [GIT PULL FOR platform-qcom-media-for-7.5-fixes] Please pull platform-qcom-media-for-7.5-fixes
Date: Tue, 15 Dec 2026 11:39:49 +0000
Message-ID: <20261215113956.30419-1-bod@kernel.org>
X-Mailer: git-send-email 2.55.0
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

From: Bryan O'Donoghue <bod@kernel.org>

The following changes since commit fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa:

  media: rcar-fcp: Request the shared reset control (2026-12-10 16:18:08 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/linux-media/users/bodonoghue.git tags/platform-qcom-media-for-7.5-fixes

for you to fetch changes up to bc5ab30f73e0c0bcf10755e7c59561e729f9adaa:

  media: qcom: camss: Revert to using sg buffers when IOMMU is available (2026-12-14 16:46:18 +0000)

----------------------------------------------------------------
This tag contains a partial revert of a change in -next

For systems with no IOMMU we converted to using DMA contiguous buffers and
decided to bring that change to IOMMU platforms too. Unfortunately the DMA
contig buffers are uncached by default and will require as-yet not fully
upstream cache_hints to allow user-space to signal a buffer should be
cached. User reports of a 30x degradation on some systems as a result.

Revert to the previous method for IOMMU based systems. More work will be
done in the next kernel cycle to verify IOVA contiguity or potentially own
our own IOMMU domain and hand out/map buffers. For now revert IOMMU systems
to their previous state.

----------------------------------------------------------------
Bryan O'Donoghue (1):
      media: qcom: camss: Revert to using sg buffers when IOMMU is available

 drivers/media/platform/qcom/camss/Kconfig       |  1 +
 drivers/media/platform/qcom/camss/camss-video.c | 21 ++++++++++++++++++---
 drivers/media/platform/qcom/camss/camss.c       |  3 +++
 drivers/media/platform/qcom/camss/camss.h       |  1 +
 4 files changed, 23 insertions(+), 3 deletions(-)
