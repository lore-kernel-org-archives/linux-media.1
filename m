Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620491;
	b=Wsi3m1X+/TOOJHIxUhbe4TihJOmuWmvzvj5GOo1vy0a4zrY5tPYjHXgfRBpCmYD0KbCn
	 YQmtii248h+WWkTiVbNPuoRVUdEPoZwl2hRWs0dH4+HUoeoVbndM5SJ+qJB0hPKhN2cru
	 JcAwA37T9rM+irIG8iQeEPTmPX8if6OMkD0jBOco7garYf+UM/Kfjk4AifBCTA5MieW/Q
	 aYBIhwXte3oQ2CkCz1UfOAS8lXjDnvVPdKO/naAmeR/osZ/lSiR87G+uRYTpTHUvGRaHg
	 ElTLV3E1Wj9WpSurji0DSnAuR62mSCv0AzLs1efv3GYnVqf5ECyKDkSXv1nE8XluMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620491;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=F+/f8M9hUwC3ApR1QJEdYzT/6hKvt2gIAyY5kd7MH3M=;
	b=h/trry0IHYb37WBrEtCPdCUUwVYzCWyvHT/ogwTfllL9OWVZdQ9UnhVXkgJb5yqtlZtb
	 vdc7sjFSxlEdOFx4Q5fvx8vy3ihR9Ye1Nb7ygB/IhSH+cBOVFr9j7rRFKA7dXehxWAI+O
	 w8b2YrRzBG9RD46NDopNIqFmPTAXhcjlgYOup9/PX6FgJ0Ctgic5n6ocquSp0BPa8+Y0r
	 nF8Fwhka4h370+fSS39evP2L8wYye9W8h5Utv3pfPFCKQCTIQmcd1GaYY9dBa9O+4ddNe
	 4kmrqNnpGRtVzHU9Yn5VyHAeq8mgW9mXlzN2Dei69PrJyP0N0jmhvZfMBLjf1fljpAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L39jzrJy;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CD9606A335;
	Wed, 30 Dec 2026 08:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CD9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L39jzrJy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=F+/f8M9hUwC3ApR1QJEdYzT/6hKvt2gIAyY5kd7MH3M=;
	b=L39jzrJyorvdZWPnYfU8o2MiFeGI4Oj6WSM3Dt3WV3eLqSeIpONpF4LK8R66Wu
	Uv78reaV12afOYD+zL3twpjCtbd3yUiCYp5krHUikLlWjllnIEXlfcpG7Q7Mq5qJ
	ECG9U94JdLtaldqnmnDx0PwTqEuMb3FuaafR4wylK9QuY=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDn7xMuxTRrPl9gSQ--.64616S2;
	Wed, 30 Dec 2026 16:47:43 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject: [RFC PATCH v3 0/3] media: i2c: Y700 camera sensors and VCM (RFC)
Date: Wed, 30 Dec 2026 16:47:43 +0800
Message-ID: <179862046336.17944.16775023229569004881@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDn7xMuxTRrPl9gSQ--.64616S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4xGw1kWF13Xw4xGFWrGrg_yoW8Ar4rpF
	Z8WFy3tr4DGr4SvF1xur40qFyS93s3Jw4DK3WIv3s3Zw15Gry8XFyIyFySkay7Grn3Z3W2
	va1j9rWkC3WjqwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUXo7UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w9kaGs0xS9ghgAA37

This is v3 of the Y700 camera sensor series. v2 was withdrawn because
the series was internally inconsistent: patch 1's y700-camera.c content
did not match its index line (an extra mutex comment was present in the
file but not in the commit it claimed to be), so patches 2/3 could not
apply on top of it, and patch 3's subject was truncated.

v3 rebuilds all three patches from the tested Y700 driver state on top of
current linux-next. Each patch applies in order, all pass checkpatch
--strict with 0 errors/0 warnings/0 checks, and the final driver is the
same tested code with only a probe-time dev_info removed and comments
cleaned up.

The driver is DT-based and board-specific for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC). The existing ov13b10 driver is ACPI-only, expects
a 19.2 MHz external clock, and does not describe this board's 24 MHz MCLK
or 528 MHz link frequency, so it cannot be used for the Y700 module as-is.
The front S5K4H7 has no existing driver. The GT9768 VCM is integrated in
the board driver rather than added as a separate generic VCM driver.

Tested on Y700 with Linux 7.3.11 and the corresponding board support:
both sensors probe (S5K4H7 ID 0x00487b, OV13B10 ID 0x560d42), preview
and JPEG capture work on both cameras, the GT9768 focus sweep produces a
sharp rear image, and libcamera's SimplePipeline enumerates the camera
with the HBLANK/VBLANK controls and selection rectangles. The v3 final
files were compile-tested in the Y700 tree.

River Zhou (3):
  media: i2c: add Y700 S5K4H7 and OV13B10 sensor driver
  media: i2c: y700-camera: add GT9768 VCM power and focus control
  media: i2c: y700-camera: add hblank/vblank controls and selection rectangles
---

