Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901818;
	b=z6Dsko6dSfymSz7r4J47EMQXUpmxvvIvuBvMK0mFP53n6cmj+JwsKaG+qRjvHJf1WUrP
	 H/NIw2os5euFap6XUlQcSLrOOD98eABwnZhZkRjbqg7kSfs8whs91hw6cT+uN3zq45i1p
	 IjEGd43QBfxChV4+j337CrmfZtb4VF1hvz877cySnybLktHcdka9WPAFfKSobVZiIdkKZ
	 Z3xO1hF0Aytme6jOd7RRQ7L3yl74BrHMsrKqEDNfoJN7Eg0Ey5XFd+1dD4BmPXuEr/xvq
	 95qQQ6hu2YOUikFMjXpd0+P0vkWwZX3IQGzhrVop6Qn45Cwzibzxe9qGTOME1UWhe8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901818;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8zGR4+9mTVGGa1ruMKBy6/Sn36Y6h3YHSiQvE9m5zuQ=;
	b=eABFMhVVak90Pxegud+7BYkZ3FI/3PexRPpr9aGjKMpEi8jWky9TQF6Fz6fvfTP3MCVz
	 YJpEiV29vSAlvh6HxtF5r8MCxM9OhEV2vRoy7F9pU4ro/liQJkF1+7yeHTBfp44PaYmjM
	 tExk4l7L105Qkpp4q7vDvicg6R2IlfaYu0YVxl/SaX3It28FPsNjecMun+Jab+V2H+wQO
	 CcLQjejES94bTYpy/GUpmdyyKaT13BiN4fzRHBQebtmAlWFkfTQAyeZUnXtP5pMl40SVh
	 hy23B1s6f6y25quFU/Sycb3Bbh+D0rpVo9Laj3y6aYb+Pp+05PO6qek8JJBIj/O/enQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSIidwCL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5752606A325;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSIidwCL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901817;
	b=uKWk6ucPGSI+YvU2OsUCqiVyiToOQQtEL+a40wGakRU2cfSUmnpoCimzoquo+yb9ALQN
	 eUFDMmRHNZ3G32hKizUWRJ3PE7g3I9hsgIW+n+J2jPcD/ZldrTrRijID5CDXe9I12iVoA
	 0QO1y9w5tFHi8XI/VUhbvcx4FFKQAzp67QXQ1Z6ggj3ejA6ihZhhabwJO8hV3CLWmlmPN
	 NDHMDCAoHoA1hjV93YZrRWP43Gt9+pC4np879/bMrqBrtuzTu2Kk+5sz6VzYa8b8rT89P
	 W7L5AxOveCjLy6eGNRlYTZRqOIy/LpvBU8Pft5No2t6QwL4tyHuqsOgu3pN5IW6zGiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901817;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8zGR4+9mTVGGa1ruMKBy6/Sn36Y6h3YHSiQvE9m5zuQ=;
	b=z31yXtI6iXk5TI7aW6gbZJ2HzfhKmmogEYtDtxTXWkDtZHbvDYK8ss27hfekwhXit7B3
	 iAJ9++08ylcwL3Rlw/tJD37gpK0XBnnmnGK/h6JfsLeBfLFgBGsvoPH6+lD+zx/5WBlZ7
	 /HFNIqmS42Aicrdghv6Kk/QWdqtVWI5kznFPlsBkEZgxayHF/S9t1iDIs1lRgyI9G4TJ1
	 JD2JS3JpTL0P6HrxLMP0C/nxjWbV/FS3PDAXxxh+j5mnhCAMEQtBKhA3spAbXo1BEiByC
	 5otahviNIQoKf+5ZX/iraiCo65EogSCz9IvDcumOYJJy+oQ4D8wkLNNA0Pz5WfrdvdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C93411F00A04;
	Thu, 10 Dec 2026 11:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901817;
	bh=8zGR4+9mTVGGa1ruMKBy6/Sn36Y6h3YHSiQvE9m5zuQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GSIidwCLDICoTHFKyV+PQnAutoiRwVSu12u0+Obq6UPTxEnUzivupuRzwgcpKv5wG
	 F5ZSNbA6TxYrV3sC/EeubgFcc+Y5woWUt4zqJZCDXziwYEcvcQoRHHG7wWrdRAi0gs
	 J6YD5jn9W5WEgVh4kTkG9DBkLa6aToWhpsj0g2sbTFpPJD2aCb9G6DTfxGG+BR6Sr5
	 ajhLifjIYPDKDOqUHccpgeeAONPFZMmixctHeM/pjcid8407Phxa71diaDDdltmqjp
	 RDAtn6o2Sw/71zLQkvu8rNUVZTuhUzSwLClNVowXmVhF+z5+p8suUgeEbA1w5bAhFb
	 /IZflB+Kq1Usg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43BCC51F5D;
	Thu, 10 Dec 2026 11:23:36 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Subject: [PATCH 0/6] media: dvb-frontends: mxl5xx: Improvements and vendor
 driver align
Date: Thu, 10 Dec 2026 12:23:21 +0100
Message-Id: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NQW7DIBQFr2KxLpGBGoNXvUeVBf58UtoAKRALK
 crdQ5yqy5Hem7mRgtljIctwIxk3X3yKHdjbQODLxBNSbzsTPnLJ+KhpaOepNerDJacNA8ZaqBY
 WwNpRzEaT/rxkdL7t1s/ji8t1/UaoT9XfIuPvtefqa0YClmL23DLsMcb/Y11GIyQ4J/ihG6OMI
 pvfpRPaMaE/TqEdItandzUFKaQQfF2GdTagZmYNolbMMS2Fk4JPSjqnV22VVoCTteR4vz8A92F
 ZxwkBAAA=
X-Change-ID: 20261209-mxl5xx-improvements-93dccdd037a9
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901815; l=3530;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=IJyHNjE07W/0OdZVhdzkJttnJ3EVKa0lgxLCGpCgG00=;
 b=sWvQUkMCPPIHJ5B7JHkWLGogkYW5zhcEW6Za5thWajQT7QWVoz8ATfT4xTC0eYHNdcT+s/Di2
 U5i+vY8gKxnDWRE8DsUf/vz7oCV9q2QhsVyvtIDFeJ+5yc00Sstav58
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net

Hi Mauro,
Hi linux-media,

this series brings the mxl5xx tuner-demodulator driver more closely in
line with the card vendor's out-of-tree driver maintained at [1], from
which the in-tree driver was initially sourced.

Changes in this series:

- The major change: The original register field definitions are restored,
  though only the ones that are actually used throughout the driver, to
  avoid introducing unused defines. More of the remaining definitions can
  be added later if needed. The accompanying macros (GET_/SET_REG_FIELD)
  are restored as well.

  The original definitions were initially stripped and replaced with their
  resulting values. However, at least one of these replacements was
  reported to be incorrect ([2]) and subsequently fixed by [3].

  To avoid such mistakes in the future, to make the driver more readable
  and also make it easier to sync with the original code, this replacement
  is "reverted" in the first two patches, split into separate patches for
  read and write operations. Since there are only a handful of reads,
  handling them separately first makes the changes easier to review before
  addressing the larger number of writes.

- The statistics reporting in read_ber() is incorrect. This is fixed and
  brought in line with the out-of-tree implementation.

- In the out-of-tree driver, read_snr() and read_signal_strength() 
  additionally clamp the register values to 16 bits. This behavior is
  adopted as well.

- Two additional patches address log verbosity and a typo.

This series (specifically the register field definition _write_ patch)
depends on the patch at [3]. That patch is still awaiting review and merge.
Without it, the write patch will conflict in the config_ts() function.

Note that checkpatch.pl reports multiple instances of "Macros with complex
values should be enclosed in parentheses" for the restored register field
definitions. This is intentional, as the comma-separated values are
expanded into individual function arguments by SET_REG_FIELD_DATA(). This
is explained in the corresponding commit messages as well.

Best regards,
Daniel Scheller

[1] https://github.com/DigitalDevices/dddvb/tree/master/frontends
[2] https://lore.kernel.org/linux-media/8b020d3b140ec3ac5036ee85ebf45f9796275d1e.camel@gmx.de/
[3] https://lore.kernel.org/linux-media/20261129-mxl5xx-fix-ncoclock-v1-1-e1746f39f139@gmx.net/

Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
Daniel Scheller (6):
      media: dvb-frontends: mxl5xx: Restore register field definitions for reads
      media: dvb-frontends: mxl5xx: Restore register field definitions for writes
      media: dvb-frontends: mxl5xx: Fix BER reporting
      media: dvb-frontends: mxl5xx: Improve SNR and signal strength reporting
      media: dvb-frontends: mxl5xx: Report FW state only on FW failure
      media: dvb-frontends: mxl5xx: Fix so_cid typo in validate_sku()

 drivers/media/dvb-frontends/mxl5xx.c      | 561 ++++++++++++------------------
 drivers/media/dvb-frontends/mxl5xx_defs.h |   3 +
 drivers/media/dvb-frontends/mxl5xx_regs.h | 171 ++++++++-
 3 files changed, 391 insertions(+), 344 deletions(-)
---
base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd
change-id: 20261209-mxl5xx-improvements-93dccdd037a9
prerequisite-message-id: 20261129-mxl5xx-fix-ncoclock-v1-1-e1746f39f139@gmx.net
prerequisite-patch-id: 719df6eac40e02a8b8b0cb4bcdc8ad6069045d9b

Best regards,
--  
Daniel Scheller <d.scheller@gmx.net>


