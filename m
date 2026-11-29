Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987881;
	b=mrSxkqA2Gzf0GCdMehpFxth0WY6eDiHWo6geOvJRdGRmf1R3bNslOEJBcxBQVSBgmpV1
	 Wb9VFRmxxc9gYEHe6grZxH0q+fpJEGk4RtCCv7I5Me+sXYSdd4qmn8PJY36MW0Isk9Pjj
	 lncvXkSmIHE2hqhiotsPJKybgNePPLZuos8feoukrIf/YmJ3Md5Vpi4Z0d3sj81CXb6lL
	 U0GT5tS1sbNzOEV1EUZJe/OWgalYYGnna1PQAFEIhOgd0PBCRsTwLKNRyXosfH+UIZzXf
	 mSWqjL5SVafvRdW9i9SUDiFQaPDO2FtUXPcXPVqHLGS5D5GVFNSW7O5EGo8TMqehHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=HtaMKick+xxc6twumWJadmr4Y408m4bRvPGMGM3JZc0=;
	b=ZFDa2Z4zhxZDOMqWI1NXbiPOgKAjxCelqmjNybNFsdV2l4lWSbpl+bBJZ5ycnWoyhT9q
	 QPahYUuLZ7MsgNiBOYuwi4G1W+TKxEIRE9M+p6WBt+I+a91GclJdMb8koP6ynNesthdMI
	 fYD9Rhq0bOP1lRBsN+PjZ00Uu4MN7dial8/4ixHxN8SNfKeuIYEtRKhA3fIh5aRIZRf/6
	 jbR2ncKI8X1G3lAZIM6f4YUntOGnMxDTer8KnMQ7Z+R+bL8fnG3PJmxl75F1Z7LmDrfQ0
	 KNqPhAvq90MysRqh8s4/vGK543UQ7VyGavwe2qB4lIirbk4CWYpcKh/fNEyiK6yPNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hlavki.eu;
	spf=pass smtp.mailfrom=hlavki.eu;
	dkim=pass header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=lfn7pRJC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49656606A32A
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 21:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49656606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=lfn7pRJC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so80282755e9.3
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hlavki.eu; s=google; t=1795987880; x=1796592680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtaMKick+xxc6twumWJadmr4Y408m4bRvPGMGM3JZc0=;
        b=lfn7pRJCsAs1C/qPHRnTRzyjPsibmUwNOFTKBnnFq0HMYGqfs0pO2z0IeZbzK+DgnX
         paGjOofEWtfa2OMxi08JwG5GdNNxDmnuaU5yHdbTpCwGrBl9Flj+ABF0ecgUAf14y/pj
         im4GQ/QHMnxLWW+zyrWSVvfp7SKXzAYvm5X023/rkjQlbRBkMjcVM2a3xI68d0QRl/fj
         I11ryPF7lj9RNl0E1iy23XAwMMZ/hAP1NYPGc6f0jXYGmyDQnaQaYPWKitKMTxkuEfdC
         AahTAjlyCF6liAQW020w6sXtzwahPfJTV+4ViK222WXUt/3BGVbt6pxg1UVH6AqXkcBr
         niPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987880; x=1796592680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HtaMKick+xxc6twumWJadmr4Y408m4bRvPGMGM3JZc0=;
        b=KH6BGgupD3T6VhP8N03XnhNijXbSRp2EIig5A2ikhqaFm48Zu/9RufkWI+7xQsP+la
         IYatFcS2SvzY48LDMrlCcB7xVptscv4UAx4ex8KgaaxmBGpaNEFWaWo0zU8xUzXaJpZ2
         ql8jzsZrLcaTKAMjrl6Re0oOrTr8LZLj+Q83F8UUj3xPIxpFPLCNl4V8KNV1MWU3pAUI
         Hy12dGXpj0uUZDYWEa6ITfnGs2+aNYVNQUzj6WN/r+UgtrVT9Tj1emG8JBJH2vugHZBE
         3lqcN1QFO2oRFTNsW32d4lyI7lR3vGNxdx/iUahK+xDr/zlgFsIR5sxz625Tf96hdvZT
         pJxw==
X-Gm-Message-State: APuU4Z9rsfIcDkVg2P3xedcZp8114eQWceMnD3yL7Fs7Gx2q/KThVLPG
	p6e/Z91lN0hqDvYOhmSPHmZnxKwQmaFVNrwrpFw+FjN+pu10ARAhID4fbeqSfYK1rvk=
X-Gm-Gg: AZFdTZf1Xbxtx+f30I+rjoY7tyTl/5O2RDnYS6RbbnCiBd3ymr2EUl6kRIAZlaZ8Kdp
	OKnQNQgzgQu+9mBImNxHzpbiZZIQ+5egBHPbHa2YOLoxcNgSje6W15t3Q7DSUAYBZnAGzLQmMy9
	FIGVbuNBWZVTrq+ZY5+L6OFsXyze/U9owDMFeZIPmFOV8r4o1MQLSgOMwSqg0oA61HAPNfnS5IP
	9m5KV5Nni4fSmTK5onXvA6glzqkplgi/Rc8MDtFGJ7RKhko8TN7t26fQpyODwZyAeobgIr5MIhE
	3C0ncluxhFZNuN0D7ZjiuwqSEsc3cM9mT8Ba79IeQGa1YVFml7o8cos4yJ3Mr8qaHQdR55qPB1P
	w4JCMLrUqDh1gGOavw2cj2KvKQLENvGuX1Tf6ds9ZwnF9eo7fagPlfHxBGvI52aYOsHT1onY/Eq
	ksbECimX2dBsflg6C0BmkfxtNky6cyuCJFRwidkv1IbfCMXNdUZXFUr3RB6eMWq7xr83av492Nt
	xFeeD8Llwmkzk0dkiN4zmFTym1LChlELGZgHvNBEWwxrlUM8ZMnWad3bTwjKAjmCg2wOAVPkyQb
	NMonvb6PCJFibFqApzTuwQ1IfqBpPvq0+NGBbyVsFWWe9zbNM9lDcoPPqw+0baH4j3Z7D2fk5iY
	tBeoKAHvJIng1Rkjzy+nnteSnhnWtqXY/JTa1609ou3W/E4ztRMAqklatzwoTx7v3tN4wv7eAvX
	LIwRQ=
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr579813545e9.0.1795987879255;
        Sun, 29 Nov 2026 13:31:19 -0800 (PST)
Received: from [192.168.10.243] (dynamic-2a00-1028-c000-1a9b-42ca-d261-317f-1545.ipv6.o2.cz. [2a00:1028:c000:1a9b:42ca:d261:317f:1545])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm495746855e9.1.2026.11.29.13.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:31:18 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
Date: Sun, 29 Nov 2026 21:28:39 +0000
Subject: [PATCH 1/2] media: ipu-bridge: Add upside-down sensor quirk for
 Dell XPS 14 DA14260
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
Message-Id: <20261129-xps14-da14260-upside-down-v1-1-6082ac74b033@hlavki.eu>
References: <20261129-xps14-da14260-upside-down-v1-0-6082ac74b033@hlavki.eu>
In-Reply-To: <20261129-xps14-da14260-upside-down-v1-0-6082ac74b033@hlavki.eu>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Michal Hlavac <miso@hlavki.eu>
X-Mailer: b4 0.16.0

On the Dell XPS 14 DA14260 (Panther Lake), the OVTI08F4 image sensor is
mounted upside down, but neither the SSDB nor the _PLD report a
rotation, so captured video is displayed upside down. Add a DMI quirk
entry for this model, like the one for the XPS 16 DA16260.

Signed-off-by: Michal Hlavac <miso@hlavki.eu>
---
 drivers/media/pci/intel/ipu-bridge.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 2a38c4bd8..fee488ab2 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -213,6 +213,13 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 		},
 		.driver_data = "OVTI08F4",
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 14 DA14260"),
+		},
+		.driver_data = "OVTI08F4",
+	},
 	/*
 	 * The first four characters of DMI_BOARD_NAME identify the Lenovo
 	 * machine type/model. For example, a DMI_BOARD_NAME starting with

-- 
2.56.1

