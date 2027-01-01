Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798831544;
	b=eDJRBDbf76dSAhl28o35DjeDGTqc5O8bnupw73nSI/7zaCPwT43jto8qWIhUofBPez1s
	 zBQzRliYizHNJBJV2wAnZx5E5/TpddRN8gOOzBoNbB2V4IjJZrMGK7UKYjgkS8mIVTixM
	 jOvFSXkR+wBUTzcb1NxgieC/Q729EHAnbZXCxs0YyesAMpbEoFlY+1ZL7FMdl+X87z5xW
	 FzYQCe/attwEK5rxbQNRx8nv4aoBc62TzVaEyodOJZnFmzvk5UY7dV6H5yf1nRj+5Hbdn
	 /u+w9KxV66sGYuhXZNkbzlRtEc7ecmk9t+xXXCNy5GVqEnTfChyb0deaO8L4KOhYbHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831544;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CFMtiMzbcbbWVBveaJH88+acXqcEY4ky9x5hw5s8MC0=;
	b=hlxjVE/39jgfi4K/cyJI3CYFRGI03Kn/lQ0roEacKBuvOJe7fkHI8giL05PjeEf2nuWx
	 XO3MTjTyf+wcxqsS9wFA89Xx5MjAFoaeTUjS/jAzQ5GW7UTxesoTkN9TJBGjbnUeipQXV
	 oN5oEx7OfkSTsTQGVDo3Aa8DM74c2nadjG60UBifk+eqW6rTc1lWEQ3QAqztA9uXgBRKH
	 //brgwU+Gs4Qsde35cMSChQqzKA9Eiv9gDWuGY9EQ4MvCV//ZCSVmop5xk/3XGOJaTzWZ
	 oimkK34HuJI+jhmH+m6MU4RKZDYEwuFIHp5wBbbTgbGMouMCyRjZvy41Va94HaFuHHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvDRaDSg;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D314C606A683;
	Fri,  1 Jan 2027 19:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvDRaDSg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831544;
	b=Fsfl7ot5UiipmIVrGR4t7gtbEq4P7Gh8Z4W1SE4Ossd/x911fBBAPNQfTZdHL4Iu/WNU
	 cU02Mqh4WO5fBKV6jssXfi0d2NKIqp+K461O2o9tCvdaLBX3064e2WOjjuoJl8S26QxGR
	 v+pddBiQyk1UYswJblhlq+ZNyI3NgbhFv5SDh5cGxJ5IIn6PSSd0zS0euCb2lFL46oMB3
	 WaVcnUyU9P2I77F5MOAd8YgzRdeGb7L0m7oyASiGzTKs+fRcfJaJqpIUABcdmR5mphREy
	 i7qxkZPFmuqUdaD1oLTHK5rnST3PCdGzYMmEgIxm8TjbLSGiSz8ng83jkp9gTPM5tUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831544;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CFMtiMzbcbbWVBveaJH88+acXqcEY4ky9x5hw5s8MC0=;
	b=qHVqfKvgyMpCrwXYP1mZ86xcJhbCAHETGtv01hOpiBrvS+2xMPP/K7huKFL6CL/9HIs0
	 gCZUA+N2ssMfvRCHTQ+aOQyBJ6zU1gcdak61rCJATcMHGvh8S2DC3KK/nC7RFSE9/hE+E
	 4YwysB7RVZv+BzoT3M7ZSukiPO4A/F0bWvH8F+dhdKNKEs++YlsohAJysrNrrd/tbgCG7
	 B/ql+zcbZTMTxt6MpLmL0sAGt9wQ0ExIj744FcPTHdLFPid/jDfaL9UdoTAADZGrOYtfV
	 2HFe4fPzCpjyadKS5YEV/muafkpOs/TJisIuW096Wy7KmZRyZc6b2TPzpQ4OltPjb2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8E421F000C4;
	Fri,  1 Jan 2027 19:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831544;
	bh=CFMtiMzbcbbWVBveaJH88+acXqcEY4ky9x5hw5s8MC0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QvDRaDSgLiTnKMQypVtq45Lo4sTvKleP4bdj9+ZWBeDzLsz8yHtPYc/Dlb8+qzXia
	 CR64YGMXpkGX62wrf4oGdRg6lE/La6Xwiplon206fz/P33iuHdPruX4obTjGwG25dv
	 F3J+C+2xI7O54+s7EliAre2YolSQfGPBa/algvl8ycjHLToa9eUd2ac3hF+AlnVyoe
	 FeeD2k4pcMOmqNqK3l1FYnyP3fpvPjtJSHBykXVo6S/nQYJ4f+haY+FXrhoIeP294O
	 y03v3t6X9gXkCT+apJcpAsAQRjXz01n0rY6CfJB04J9AlJasqjrpBco6yDzIZ2OV7R
	 381Tef5TAGfog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 355AB55190;
	Fri,  1 Jan 2027 19:25:43 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Subject: [PATCH 0/2] media: i2c: ak7375: Add Asahi Kasei AK7371 VCM support
Date: Fri, 01 Jan 2027 13:25:42 -0600
Message-Id: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBBA0V+RWWvS8UjDr4hF1ZQhHmkRifh3x
 fIs7r3Ak2PyUEYXODrY8zIHYByB6fXckeA2GBKZKIkShR5VqlAcZhJtkWFqsMitthCC1ZHl85t
 V9W+/NwOZ7T3AfT+83/+sbgAAAA==
X-Change-ID: 20270101-ak7371-vcm-d9413c195faf
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tianshu Qiu <tian.shu.qiu@intel.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831542; l=1973;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=0NLEoZxbSqHjLyz3nmYHD7194g1k1iPiHnMBJy87e4s=;
 b=Ssqk/nYUBQuXuomC2qo956Uvk6PHkzqIe1ekfAG3Ponz53IV1n7VZPRtIqL6twY3jAO59VEoA
 LvcZfqMLMdCCE8muzzfKOipBJI1LQKjftBfswoxV81e9h1zrh/U20qJ
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com

This series adds support for the Asahi Kasei AK7371 10-bit voice coil
motor (VCM) lens actuator to the existing ak7375 driver and DT binding.

The AK7371 is used on the Motorola Moto X4 (sdm630-motorola-payton) rear
main camera (paired with Samsung S5K2L7 via lens-focus) and shares the
same I2C register layout and active/standby control register as AK7375
with 10-bit position resolution (0..1023, left-shifted by 6).

Verification:
- Tested live on Motorola Moto X4 (XT1900-1, 7.4.0-sdm660+): probes as
  MEDIA_ENT_F_LENS, links to S5K2L7 via MEDIA_LNK_FL_ANCILLARY_LINK, and
  passes a full focus_absolute sweep (0..1023) with zero I2C errors.
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
- make dt_binding_check (dtschema 2026.12, yamllint 1.37.1): clean.
- make CHECK_DTBS=y qcom/sdm630-motorola-payton-boe.dtb: 0 warnings on
  ak7371.
- AK7345 and AK7375 hardware variants were not tested (unchanged).

Tool-Generated Content Disclosure:
- Tools used: Google Antigravity (binding addition, ak7371_cdef table,
  commit messages, and cover letter drafting), scripts/checkpatch.pl
  --strict, dt-validate / dt_binding_check, and CHECK_DTBS=y.
- Scope: Binding, driver table entry, commit messages, and cover letter
  drafted with AI assistance and reviewed, hardware-tested, and signed
  off by Edward Jessen.
- Not tested: AK7345 and AK7375 hardware variants (unchanged).

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Edward Jessen (2):
      dt-bindings: media: i2c: asahi-kasei,ak7375: Add AK7371
      media: i2c: ak7375: Add AK7371 VCM support

 .../devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml |  1 +
 drivers/media/i2c/ak7375.c                                | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-ak7371-vcm-d9413c195faf

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


