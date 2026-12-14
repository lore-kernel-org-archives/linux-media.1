Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251665;
	b=Y2S4d9qgkEqnkYkFcPXWm43p1TjCPUYEJDdHJkxB07NowUSjTSSbW7w7FUw2XHPsPDqH
	 lwbzLvFVOtu+rHeLZ4fk4Q8kP4FWiMvsbeBwpMlnMKJxwCCArhli6fFjQV9HMAUgJD/pl
	 4vhLuFCAqxvDwN5vlH8BDBleSYsetWQP652Ii54l9sHBHXbZ5t/a3cjJG4k8bo/sOrPpK
	 GvpVR3eVveahUd5um3gNQc7vvsEeslXWPCJHwxBlBx6HOsM2FC55IrAhgIpsqQPmZdIeU
	 Eznsfvvk+5AdM2XzK3aTNg2iV22INEfL06w9a2wcWtwJFw4P6kVyeT3ENdoIwjKjBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251665;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oPAijzl5wU4hAM5uC7su83RbB1fHHyITmBbmY2jS7Js=;
	b=Fma8YjPdvtwj4Noh3IBotIa1o9XxOIKfLUVaTiHwFvk2T9SU8IW+M80ZAU0Qt2r5VnKB
	 89CUwpH21z4aykBv53bi8zFp9Qu8rlkRNVZP1xdrulwqs30klu4K31glzrSfhYSmYYgj5
	 KNXHCac7IOOFJ9xzGq23b5CFUsk9VD7bJOe4Az+fjrijdE1CvYVQv2ZR/EMtxitCiJ4BY
	 lWa0r2bh3bKQpnjFgVWYtOMItCZQVSzRTKrIk6kGOKpO5gXXiD2v5X6DdarBFvuzomPvT
	 h4ep8YnOC0dzvc5YW1T36/p631CCiroaQ5a0iFJ0rqAY286BfBgPZsfGVtKRzk4ZuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7ouiNBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF714606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7ouiNBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E481F00936;
	Mon, 14 Dec 2026 12:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251664;
	bh=oPAijzl5wU4hAM5uC7su83RbB1fHHyITmBbmY2jS7Js=;
	h=From:To:Subject:Date;
	b=h7ouiNBzBtYiofTiKClhp6/v/YdONdyWz++8+iJymJLu5UMQSQbmR9xFSnm8KJc7k
	 o3QnM15PffApVvK4kzbGvmHBAMg9s0Buj/RE343J2/0gwyI/WwGVzzxrj/gEDzrcSR
	 jtyvLK/JZwylZ+wX8bodzLlGmBaYrE2wSTj4lxovaH6ZPzklwui1dEkqy95+cuU55Q
	 cTQ96hVwNuS4Czgyc6Yf9GHIUurLzQAO7GEvQmhRezrhLSKkuc0Q7ohtEHHHjeDsXT
	 iaYcm9X3II6WbkeI3mlyliR8smf547IAJVw/3R3ORLSo6JrPbUdosP9SKhFzhprZno
	 csUFmH2YO61fw==
From: bod@kernel.org
To: linux-media@vger.kernel.org,
	mchehab@kernel.org,
	hans@jjverkuil.nl,
	bod@kernel.org
Subject: [GIT PULL FOR platform-qcom-media-for-7.4-fixes] Please pull platform-qcom-media-for-7.4-fixes
Date: Mon, 14 Dec 2026 12:33:49 +0000
Message-ID: <20261214123353.45355-1-bod@kernel.org>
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

  https://gitlab.freedesktop.org/linux-media/users/bodonoghue.git tags/platform-qcom-media-for-7.4-fixes

for you to fetch changes up to 3b448e3ccd449ed2497275a9b23081a07814008e:

  media: qcom: camss: Revert to using sg buffers when IOMMU is available (2026-12-14 11:29:27 +0000)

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
 drivers/media/platform/qcom/camss/camss.c       |  1 +
 drivers/media/platform/qcom/camss/camss.h       |  1 +
 4 files changed, 21 insertions(+), 3 deletions(-)
