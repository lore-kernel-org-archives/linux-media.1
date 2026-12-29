Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568991;
	b=ucQNPjUiEVfvwQTJxj8Gc8u/9EKNCEy78uatybIfmD1QzVERjSZFwU2xgfXFkZ0DgGve
	 x31z/iJWkZ7Kea3F8AbFzmELtnhl5Ke/nPa6ZmfQnxCTMkx5Y+tPAmoY/ui1bUyFyw6+6
	 WC6GY11zOZw7PQRAGSCnhGFY7Lp8ScLjJvq3kbH6qL751N5Sl/81X4Uz4PllA5RI5oL9W
	 o/ULN/wg0bV/VAZN9KuQcaP0YiQ560vRxPHHAkADsRqr3PWIV4gvteQQWuJW95ULvOjFv
	 ftdcim7n9kZ4q1al9j9l1qujL9zMWX2gQFPWQtMi1BzlB3LcMbjdOYZ0wMNmyvWVVjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568991;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wH8cMfe2ONsRHxXRWz00Lc7T0dhjUPOFUsVJywNN4SA=;
	b=HtqNJQx6izeafCrAYDG0xVLm/i5ACTE7ANAxGVJJRXdvgMeUxdXSdkmegauuIf51f7iI
	 oHd4LiLmnp1GvygRJFGsqpxoEAmgqpqGvqLWTg1j6fPHBGCSovyyDCe4rrR660WVqJKZQ
	 bcDbQ48YV6p2208Z0BE198W6RKrVjJWAX+pDmfl81juRQGQA84cmDikNwISlq4Xj7M+e6
	 MVq6NFsy8nP/tDuUfAZ94ErJoA5ebmvAbDlaa5hBQ3ZwTkeiWaCxXZW6Lvd+EIXbpioV4
	 HJ6qU2HeriUBGVxn/adSMNZiROgr/z3K1Perbz/dqsRfmxwobbrgxFeUKWfGr9rFJhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhwQqFHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13345606A695;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhwQqFHI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798568990;
	b=j9hrdXu3WNhZ2bIPbAhdJHYV/UXpFEn97tmS7Rm+XWzxSyFAeTojhAm4VdBDMRdrKvOK
	 nBQ9JWiMIQtbZeWR+yYcvEqVvwTIyj2IUzu5T2jqu5Ged0ynC3U1TyeVK0AvEYaN2otcn
	 kJLgvbb6AWWUpIzdqs+FAArg92zwUNHqYQ9FMIY9P7LW0nj4w17enALY7BzPaMkFaS/eg
	 u8bOSzUOEnpgxYw+rhc8YdUgtPrDqjAm+3MmmocbS6y8ctyKTlMRqvtBejzyxFeUF/DHR
	 YnqRUcfjFqzYZSoduOOkcgl5u37xAzxA9mJui66Z3sjWLb8ZLllX/bQXdxSOje1fCug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568990;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wH8cMfe2ONsRHxXRWz00Lc7T0dhjUPOFUsVJywNN4SA=;
	b=cRXvpD0daOUFvKqLb+XIDnag/ywxs3ZnubsmHDHgOoWiIbVNC4FeB1scjRJ6yquWY3NS
	 L9qgYVHWspYalDuGm+CTceux4bUQRZFJzv+Vm7stVqwAD02BUm9IneTZs0tUivFVwfmLf
	 vc20W+w3rrXUyplSOg+MnavGChMLfAVw9/1PLSE03BiAkZ5aTRQVI1K6jZRa2G8jL1ned
	 H4DA31d+RT8N6V2IfWj0YZsMeh1WpD8WjjMBI45d1nmAzxQxwK9RXyaOWwRHSLYrb/qRy
	 U9C/GDT9qC+qgUOPHyDTG9viUnkyNPfKClz5Ts4rvFk9MttH8WLcjldiZO1KL7CP9dA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 068ED1F000DA;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568990;
	bh=wH8cMfe2ONsRHxXRWz00Lc7T0dhjUPOFUsVJywNN4SA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OhwQqFHI0DvBN+vwC/A+9WW5sqhU2bG+8+2d53OPU7758F0S8NyDj/X/ZTkLIYaiF
	 dV2j8UMJeLHK6rqP0ouFZlAbk80yL3vSaj77snrEah2c2sJVodAtHDCaZkbckmw136
	 f5Q3S67rYQanIgvmwBfj9mjMMxqgCXSX0795vM7B6g/hW9IHdSr6O1Gc5xY1vbPAeJ
	 ff5b+oknRTOAO7HsLwdiCcYxkRTkLPgi6cIOJR4TnSiR+fiUB+bb8zB9eD3UO+Mlmb
	 qreR3Y+/y3mZ9WpFDL2WBTA1yIL8qTxt78asZ8lnYI7JBehgmnNAX6BMqxmRSQb+/j
	 xDebqSnEeIyKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B46E58853;
	Tue, 29 Dec 2026 18:29:49 +0000 (UTC)
From: dingdang66686 via B4 Relay <devnull+dingdang66686.gmail.com@kernel.org>
Subject: [PATCH RFC 0/3] media: ov5675: Support the OV5678 RGB-IR sensor
Date: Wed, 30 Dec 2026 02:29:29 +0800
Message-Id: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3fwyUzNzC10DUxMTwyRTMxPDNEMloOKCotS0zAqwQdFKQW7OSrE
 QweLSpKzU5BKQEUq1tQB4knPzbwAAAA==
X-Change-ID: 20261229-ov5678-05441b5641f1
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Quentin Schulz <quentin.schulz@theobroma-systems.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798568987; l=1692;
 i=dingdang66686@gmail.com; s=ov5678; h=from:subject:message-id;
 bh=jF3dRUu2czDSfQW7vK7sea6eF81aav0HojZMcrQ1pqI=;
 b=DPT9FufZ7gMIiWvb55FyFUZEwBsoW2Kkta8ACWhjdibvvrPUbUBg7Uo0SwNnDicd8keendJZ5
 sZgzMykU2UlD9/gwEbsKyp6ZQKXBzKt1qVnUUHEQXsgOEATQfgxpKEY
X-Developer-Key: i=dingdang66686@gmail.com; a=ed25519;
 pk=EQpZiCg1Nea/9BNwQR6rqssB9v/HaQ7bP4C+vk4NhBQ=
X-Endpoint-Received: by B4 Relay for dingdang66686@gmail.com/ov5678 with
 auth_id=2041
X-Original-From: dingdang66686 <dingdang66686@gmail.com>
Reply-To: dingdang66686@gmail.com

Hi,

The OV5678 shares chip ID 0x5675 with the OV5675 but needs different
PLL settings and frame lengths. This series uses ACPI or Device Tree
match data to select the settings and adds OVTI5678 to the Intel IPU
bridge. Host tests confirmed unchanged OV5675 mode register sequences.

I tested the ACPI backport on a Lenovo Yoga Duet 7 (82MA) running
7.3.9-1-cachyos. RAW10 capture reached 29.86 fps at 2592x1944 and
58.61 fps at 1296x972. The local Intel HAL delivered 270 synchronized
NV12/Y16 pairs across three runs. Runtime suspend worked after each run.

On the next branch of media-committers.git, I built the sensor driver
for x86-64 and arm64 and the IPU bridge for x86-64. The binding passed
dt_binding_check.

The local pipeline uses SGRBG10 for RAW10 transport, but the sensor
has a 4x4 RGB-IR mosaic. How should V4L2 describe this pattern?

OpenAI Codex helped adapt the earlier 82MA work, add DT support,
test the shared driver and draft this series.

Thanks for your feedback.

---
dingdang66686 (3):
      media: dt-bindings: ovti,ov5675: Document OV5678
      media: i2c: ov5675: Support the OV5678 RGB-IR variant
      media: ipu-bridge: Add the OVTI5678 sensor

 .../devicetree/bindings/media/i2c/ovti,ov5675.yaml |  9 ++-
 drivers/media/i2c/Kconfig                          |  4 +-
 drivers/media/i2c/ov5675.c                         | 80 ++++++++++++++++++++--
 drivers/media/pci/intel/ipu-bridge.c               |  2 +
 4 files changed, 84 insertions(+), 11 deletions(-)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261229-ov5678-05441b5641f1

Best regards,
--  
dingdang66686 <dingdang66686@gmail.com>


