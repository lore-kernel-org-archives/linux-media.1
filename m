Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846801;
	b=oN9kMUqdRRW3l64MUcFEgFmMRNj4yKotVIgYXLzmCYDauu2MMFTli70IvmW5PsTToV4o
	 v78QcVl84gEBGAltaWWAmKfzag8wy5mpE1Ewz00TRYBe3BTJsPoHK5r9muZ7mF5Pz3hoJ
	 CTJ+rih4Bt/DVAQ538khaRyNOpioPvanuIeGYoqwkNn+QNqU2sd8tgOFnA5rrHs6WA5mk
	 tUF35lG47HQbg2YaipkyqP7Bsx0fEhOd2GHdQudXVvbiyixUlSNUJaHdzOIh+jmaxYkj5
	 aqfgT2BOM48pUewnY1Ap8VlJk/5/R5EuwLXG8sXHYLNn0ylm886x25ZK9ENQlIHuBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846801;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UEXZYi+qoGUyoXOSZQxFJbX3b2Z4+SAVNmMdV3uVay8=;
	b=i5sHw9ZP8f/4YJyIhtvKlUT+QxLOHW2PWR29zfRuMv93SXvHZSsPpz/Qr1kO5HtglOgR
	 Yv8AtP9DNYX2iaX21LpdWxkBO87HR3irc6a7iU6Sca90rNf5b5p36tXaNxhHw1Drb0JlC
	 RBwqSk6GMcPhz+21qRlDZq23A+A2zyAWlsESKmc1Yh4PmKtJUIegbOyIXvlzdcDV22Kmu
	 XdFxpQiy07kqPcSoEedUVg/ny4psorL3m2sj42pDhoBp78Z/RhIaHYoSoy30HCz4MULKY
	 Bqt8ANcgE5+hVYpha3JmmokdF11NebZZ1vTs/egCENC/Z2unGnXNVO63bOu+JZTcc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDtb57Cd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCAA606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 09:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDtb57Cd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0EA1F000D9;
	Mon, 21 Dec 2026 09:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846800;
	bh=UEXZYi+qoGUyoXOSZQxFJbX3b2Z4+SAVNmMdV3uVay8=;
	h=From:To:Subject:Date;
	b=ZDtb57Cdo9C+XM0sPCgz5wBd4xcil2s/0WbSxJeOun8XM0ahna6MONDnvI9bkw8eK
	 v1LKQmDT9SHYZe98DXRayqCr9N4yJHLkX1FTb9mb7bAJ6qIsLS319uQX/B0rXtnztI
	 T+fDSJEqVazfxm/H7q8BAo509YSrwcSFDzwJcPfvEwTnDk+/mKDODmQbkYGsl2MXBj
	 1AqxLUc91kfQbltv4kxf3Qw5cgIAMNZBA9ibmP3EIf3Ij8bWYkLO1PHe5zUSuOXsXy
	 zR8HNHrw0DAq4hoEZOKzid8cw38jSQMPMQuhz9O0lZlx6ti6soIciHaJTJueVCZ/EO
	 2NskcroIkc/hg==
From: bod@kernel.org
To: linux-media@vger.kernel.org,
	mchehab@kernel.org,
	hans@jjverkuil.nl,
	bod@kernel.org
Subject: [GIT PULL FOR platform-qcom-media 7.5-more-fixes] Please pull platform-qcom-media-for-7.5-more-fixes
Date: Mon, 21 Dec 2026 09:53:03 +0000
Message-ID: <20261221095309.56294-1-bod@kernel.org>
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

  https://gitlab.freedesktop.org/linux-media/users/bodonoghue.git tags/platform-qcom-media-for-7.5-more-fixes

for you to fetch changes up to 6c5bcc2b563feb80d6be80afd7e77f53a783c4e8:

  media: qcom: camss: depend on COMMON_CLK (2026-12-20 17:35:53 +0000)

----------------------------------------------------------------
This tag contains four fixes for 7.5

- A partial revert for a contiguous buffer allocation
  Already posted as platform-qcom-media-for-7.5-fixes
- Two locking fixes from Wengmeng Liu which have landed
  since -rc6.
- One Kconfig fixup which I missed including before -rc6
  from Sasha Levin

----------------------------------------------------------------
Bryan O'Donoghue (1):
      media: qcom: camss: Revert to using sg buffers when IOMMU is available

Sasha Levin (1):
      media: qcom: camss: depend on COMMON_CLK

Wenmeng Liu (2):
      media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
      media: qcom: camss: vfe-17x: Fix out-of-bounds line lookup in wm_done

 drivers/media/platform/qcom/camss/Kconfig         |  2 ++
 drivers/media/platform/qcom/camss/camss-vfe-17x.c |  5 +++--
 drivers/media/platform/qcom/camss/camss-vfe.c     |  5 +++--
 drivers/media/platform/qcom/camss/camss-video.c   | 21 ++++++++++++++++++---
 drivers/media/platform/qcom/camss/camss.c         |  3 +++
 drivers/media/platform/qcom/camss/camss.h         |  1 +
 6 files changed, 30 insertions(+), 7 deletions(-)
