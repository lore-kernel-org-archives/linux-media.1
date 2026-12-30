Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640100;
	b=36lNw/vg4xZhtwVQMbNDDRyw5EQwBnlGZTRroanPRsFbmzHSLZrR/p5vLPsvRehjNi+r
	 oMhiTbBtkheCJLmEFnsgDWhnyHpJFaibLJwhpTI5tOGczEOR2TSq5wDtUCecoNPd5S4w/
	 i1Q6R80s1TaqjHoTwkpakmJ/UIllwzoykhOaC+k4Tyx9UUBiZBjNIZ/MRxmLYER0Mg1Uw
	 H/76bSroOthsqhPTaeZZ/PDJ2xgkxkeFASXSh6PaCUiyukEVSM7yqSxwurgiNTIxoxFkK
	 aJGYsuHwfFK54PA47BBveKmQVxnCjlBsm7qGtHYLGPBRO1GWVdfXD2D2FAaCyKGPCiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
	b=PqN+bNQSOQFkDq7iR3E6XPhAwDR/uH+J4Xu5xv6s69xOS2JnYnPhoDsTPBZJdoxgg7fK
	 rG2k9SbnxPY21YtpT92bq/+JjrJbdvRUOCmDKvc1yXDzB49AsXoDl3QDSx2SIQAHpbev6
	 09P2trBbPPH32GfjUN7igfdEPOK+IqdDq4oiMzJOtckNe4JiNpsOgUeHgrew/0F+yi50x
	 DfO7NizSic3I5TOTbNoiehTUersry5Srx6V4tOO4ZW6hEKLqTujBqZ9hjImMnEATHguDh
	 fYmAbVGV5CfQ06IeiLiUaAAgli0PaNmb10ob2/ORNgAmsaRvofew6IG9AOIqxYRTgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5A2606A689
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5A2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so14211739eec.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640099; x=1799244899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=JtgLiXTqi7zo+/7MwRVfijTH8fQ2nHWj9O575ScI8IClFmMu5v8TQfG1W403q3y/FN
         U1eMB+5ZLPNqiEk5/9h+S4GVafI2JgEouWC26GxsEztNcX141A90LJfPz2bM2jzuU9oN
         IJIEwWmZSRrMY4d6CDL7W+3aBjgwSGA/z+T33+d7E/EQjPo/4nHjt6ObLLjZTa9PtWk4
         ltG/xZslmkea1em8ZMu+hSXPwArCF2QZwCX8VIMJrWL6kVJ/A3tIU0xivhS7+MhQvaRr
         5gzIA7VPoZSeI4nFuvNHyW3/6jcvMlffazqYWAx1oK0Y5fzPScsRP7w8TmBfQICrT4rq
         TINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640099; x=1799244899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=I7VljboPlXCi7+WsFKmHDN4RVtg42/GBaaj4qrsYh7tXPUSqqEu6QC5ae87gy4017X
         oOpBr4RvttXtO4wCbA5GXybtq57ulJXSQlAVBpJjWQnQoklwhbGOnPglOI/VQNzi0ioj
         pD1Gof1c4he81rufwjxD1igyBtS4Xf5hHFF4eKoMx9cQY0NYmrXsweOqU547qod5egMd
         QqDd6sjxu34CqheLqS/UeLIxEOXRKMUDkZu50Y5PdaUUOic8XyZGIj2MsAbH28Fkglvo
         O0OzDcdCGUopgRWuAGWx4nMG2LZxy1rqryD8fLilRnB/c91TOlQQZmnu4oaEFtlxd2GS
         zAtA==
X-Forwarded-Encrypted: i=1; AL+hErF3fnzzIbc4UkiV+GxV1ftyzjyq+XqF7Xr8XfqCCZpyqBdxecEYMo3I/78HJsIf0W1nJD6V+sj8KZUd8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBtD+tKs18D3bPa6X/2Dn+wzcndK3wANEhlD7Vt1wsdgjNPXpV
	PO8SuKBikMyQauxyo36L5CcdxAbg/rwFRJEkBh4WB10ZR6vRbk4GDw7o
X-Gm-Gg: AZFdTZdBCRErCiwjlsmZjs1AGtVtZ+yvqQNL0nLcbKO52nCZ1/+62wFgZLod1bPBiVB
	bHGo71tUv+SX/sh0kNHf5UCv1mEz1yidS9DgSQkxZMYNSqlXR/iueY3rW/SFz+Jc8jYvb+6QAj1
	nCp4FjXuKiP0jEIzDJ4Rk6r2Qly0VJjZyIZnWxvX2LS5wUSyLVc1cgH0C8Xe2idhowOFyANJZk9
	60Aw0qVzEIU+gch2wx4w370liJ5MukjtIqvAfyv6V3U7i9ujJpgWFiQ8hMdsI2xX4CqxDe1J9iZ
	SGSGUM5dUMec1CEDXasM3XcS8mann6olJmPQtRLogjwpagNxE1FKcB6McZrGEkYMBceEzUS5J36
	MEbEi7PKC6RUf0tiMpr7QfX8jTrIl3HNXtC1/2VVGF/U8Ukt/SOvlqkRleQ2Pn+V10SYI1xPBgl
	K0/XP3AdSQCYDg657sfi5QE25KMJSjudkmUuGQVt2ZIG+rPaWIhQeZInz51iY6wMkqGPyYtNdiB
	MuXN7KuRbDmAtL/CsF9YA6PWO3vuSazIgbTzhThyPLIGG3fCkJ8laeZfWcsmtde1mhyOqnb4Pl5
	wKM/GoQbaUrVDQHiJbeGKZvPuTYXJrKppOl9+e2p8otLGDJMrHmocCegTDU=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr40136706eec.8.1798640098616;
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 0/5] media: Add DW9800W VCM and OV13855/OV13358 sensor support
Date: Wed, 30 Dec 2026 19:43:58 +0530
Message-ID: <20261230141404.155589-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the Dongwoon DW9800W VCM controller and
the OmniVision OV13855 (color Bayer) and OV13358 (monochrome) CMOS
image sensors.

Tested on the 10or G (Qualcomm MSM8953).

Changes in v3:
- Split the dongwoon,dw9800k dongwoon,sac-mode constraint into its own
  patch and move default: 4 into the else branch (Krzysztof Kozlowski,
  Sashiko).
- Pick up Reviewed-by from Krzysztof Kozlowski for ovti,ov13855.yaml.
- ov13855: default register 0x3820 to unflipped (0xa8).
- ov13855: preserve bits [6:2] in ov13855_enable_test_pattern().
- ov13855: use OV13855_EXPOSURE_DEFAULT in __v4l2_ctrl_modify_range().
- ov13855: check pm_runtime_get_if_in_use() == 0 for !CONFIG_PM.
- ov13855: return 0 from ov13855_disable_streams() after
  pm_runtime_put().

Changes in v2:
- Merge OV13358 into ovti,ov13855.yaml and ov13855.c using OF match data.
- Factor common sensor init registers and drop unverified secondary modes.
- Migrate ov13855 to V4L2 CCI, active state, enable/disable_streams,
  4-arg set_fmt, DEFINE_RUNTIME_DEV_PM_OPS, and endpoint validation.
- Fix ovti,ov13855.yaml binding check issues (drop clock-frequency,
  use powerdown-gpios, fix example bus node and 1-based data-lanes).
- Update DW9800W description/comment and mask dongwoon,sac-mode to 2 bits.

Link: https://lore.kernel.org/all/20261229142530.553993-1-123v.mathesh@gmail.com/ [v2]
Link: https://lore.kernel.org/all/20261229091725.345469-1-123v.mathesh@gmail.com/ [v1]

Mathesh Velayudan (5):
  dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
  dt-bindings: media: dongwoon,dw9719: Add DW9800W
  media: i2c: dw9719: Add support for DW9800W
  dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
  media: i2c: ov13855: Add OmniVision OV13855 and OV13358 sensor driver

 .../bindings/media/i2c/dongwoon,dw9719.yaml   |   33 +-
 .../bindings/media/i2c/ovti,ov13855.yaml      |  127 ++
 drivers/media/i2c/Kconfig                     |   11 +
 drivers/media/i2c/Makefile                    |    1 +
 drivers/media/i2c/dw9719.c                    |   17 +
 drivers/media/i2c/ov13855.c                   | 1049 +++++++++++++++++
 6 files changed, 1233 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
 create mode 100644 drivers/media/i2c/ov13855.c

-- 
2.56.1

