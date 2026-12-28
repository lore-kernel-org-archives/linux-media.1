Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464745;
	b=ew5Zmlyfdv8Fb7E/ZXPrDV3tv7rHrKeJkwVTnSp1CDxiIGPaNa5rHQY7gK3i4KtjPutU
	 wp6brEdwZ3FbQubS2CrwY4FY0rgAJs4j0KdgdJMxG5RvRDpfk2fnGOUx4f8WPsDtJfoGq
	 PjGmvgfgWAHMhHpic/dMVKHc+Ypd54OaVq5Ealxnsx1fX8IsIWMmP0wJmNBjXjgwaX9VK
	 Zas5RsajAZJoHT9mbZVPZGYZ8M3Lyieeki5ETgYi3kl8vGehzPW9XT6a6U01s5BLW3A8C
	 OsWTkMWCwvMA/7SFO9QfzbtvoVyDt2gwI41qyofjVzc9cDkAiUleBeXLdePdiujcp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464745;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gBzFeZc04NY8FAynzNFDd52f7Grq8Qv0N0o4+UtKNak=;
	b=SdUSlMcPFTsOI/+Jd4fy58A+TuUaSl82z7YUm+wWjkSGOIY9+tsDDayDAgWmi1HnYdbD
	 X2vyz224QwmQY85Dh0+WNqFcegeyXhLt4s/nPNPWlAQiLWtmc3umrk0CRAwejiYjvga2B
	 Ow2MllxI2ML5L1Ud5ZAPrUJ8jBqo8xBrulTqB1EhLkcizNEX6U+CyYqlxQ0uSSthXWbLm
	 sBo1dRhUAEZPRbDJ/3VWBfg4Z5/EjZI6KajQzmO1wO+3hf4amGy2sZNJIRadU9uStiMIx
	 4Tu/vkUZLrYeJ8+2LlYLzreJ3vvCNBGX4vfh/vypnEXf4g+9XEItwQO1E1iYndhf4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ztmt.nl;
	spf=pass smtp.mailfrom=ztmt.nl;
	dkim=pass header.d=ztmt.nl header.i=@ztmt.nl header.a=rsa-sha256 header.s=protonmail header.b=hLMYCzig;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3D9606A682
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 13:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3D9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ztmt.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ztmt.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ztmt.nl header.i=@ztmt.nl header.a=rsa-sha256 header.s=protonmail header.b=hLMYCzig
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ztmt.nl;
	s=protonmail; t=1798464740; x=1798723940;
	bh=gBzFeZc04NY8FAynzNFDd52f7Grq8Qv0N0o4+UtKNak=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hLMYCzigu3xJu8ISEtgsJH7l4WxNys7IsTysmgEIepbSpTqUqb8fMoLmZTCcwmEOX
	 O9AhJ0tmr8DSPUn6UJSUl2SYDWa/A9lV52Ip9jXOuYyGsM9BSDxuQi9HEXBxnNWfSV
	 8PGAcfvCQErA0Hx355Q8EsD1MkapGL+OAjLJlIh/6w13yoZeuZsbDttJmcThpXmPoA
	 FeWbHhS8JxaEqSuNu49NN+rBKdsX2Ir2ePHNbXxY2K3v+QBogOV38KlZqrF5PpWe+0
	 6N7k7/7EETaOe6/KqrapXXVBs03bAbnJS4m6kSdGCe6lInEc+KG/NmSd8+0Cf7XlaH
	 +5vav9JD55dHA==
Date: Mon, 28 Dec 2026 13:32:14 +0000
To: Sakari Ailus <sakari.ailus@linux.intel.com>
From: Hielke Kramer <h.kramer@ztmt.nl>
Cc: Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, Lixu Zhang <lixu.zhang@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Johan Hovold <johan@kernel.org>, Brian Helba <brian.helba@kitware.com>, linux-media@vger.kernel.org, linux-usb@vger.kernel.org
Subject: [PATCH 0/2] media: intel: Bring back the camera behind LJCA after hibernation
Message-ID: <20261228133212.262489-1-h.kramer@ztmt.nl>
Feedback-ID: 96451309:user:proton
X-Pm-Message-ID: 11b489561844ea2bd45ce5c4cb35cc99ca049055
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
Content-Transfer-Encoding: quoted-printable

On laptops where the camera sensor and the IVSC sit behind the Intel
LJCA USB bridge, such as the Dell XPS 13 9320, the camera is gone after
every resume from hibernation until the next reboot. Brian Helba reported
this on linux-usb [1], and I see the same on my XPS 13 9320.

On resume, the USB core resets the LJCA device. usb-ljca has no
.reset_resume() callback, so it is unbound and bound again, and all
devices behind it are removed and created again. Two things then break:

1. The re-created IVSC CSI MEI device lacks the software node ipu-bridge
   attached to the original one, and the ACPI node of the sensor has lost
   its secondary fwnode. mei-csi fails to probe with "mei-csi probed
   without device fwnode!". Patch 1 attaches the software nodes again.

2. The re-created sensor is probed while the IVSC still owns the camera,
   and fails with -EIO, as its ACPI dependency on the IVSC was met long
   ago. Patch 2 makes mei_ace probe such sensors again once it has
   switched the camera to the host.

A .reset_resume() callback in usb-ljca could avoid the re-creation, but
the IVSC firmware loses its state during hibernation anyway, and the
drivers behind LJCA should cope with the adapter being unbound and bound
again for other reasons too. Hence these fixes in the consumers.

Patch 1 relies on 071bbeab6aad ("software node: fix unbalanced reference
counting") and ff4e64e69415 ("software node: ignore primary nodes in
device_remove_software_node()"). On kernels without them, removing the
re-created devices drops references to the software nodes that were never
taken. Patch 1 has no Fixes tag for that reason: please don't backport
it to kernels without those two commits.

Testing: Dell XPS 13 9320 (ov01a10, IPU6, IVSC), Ubuntu 26.04 kernels:

- 7.0.0-56 with 071bbeab6aad backported and these patches. As that kernel
  lacks ff4e64e69415, the tested version of patch 1 took an extra
  reference on the sensor software node, which mainline doesn't need.
- Unmodified 7.0.0-56 with these patches built as modules, with extra
  references compensating for both missing commits.

In 8 hibernation cycles (camera idle, streaming in the foreground,
application in the background), the camera came back each time without a
reboot, and there were no warnings in the kernel log. (The application
sometimes had to be reopened, as it gave up while the camera was still
being re-created.)

I have not booted these exact patches on a mainline kernel; they are
build-tested on top of a79543c10b20 with W=3D1 and checkpatch --strict.

These patches were written with the help of an AI coding assistant
(Claude Code, model claude-opus-5-5). It analysed the kernel logs and
source code, found the root causes, wrote the code and the commit
messages, and helped run the tests on my laptop. I reviewed and tested
the result.

[1] https://lore.kernel.org/linux-usb/CAPwbRufPfXvUzy9qzrf52Jj2gnA3X_MWesDG=
u0nnh9CZexFQng@mail.gmail.com/

Hielke Kramer (2):
  media: ipu-bridge: Reattach software nodes to re-created devices
  media: ivsc: ace: Probe sensors again after switching the camera to
    host

 drivers/media/pci/intel/ipu-bridge.c   | 109 ++++++++++++++++++++++++-
 drivers/media/pci/intel/ivsc/mei_ace.c |  31 +++++++
 include/media/ipu-bridge.h             |   1 +
 3 files changed, 140 insertions(+), 1 deletion(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
--=20
2.53.0


