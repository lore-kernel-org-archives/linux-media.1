Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741374;
	b=QJ8UevxNqZpr/LVZkqUkyuR7S3P25WSrhYQVTdvqUP1PHeAxnmB+8p0pJ/Sq7AtohPVj
	 jdzS1v7ktRgERWvkKumqPOjexwKn4USQNXJPirW7pyHD02oVPI+iDD9yIAeK1D342v9cx
	 /cZrfs4Pp4looYOJYm3lSv7q+zydM1paehM1Mtt5sRrwsJbznNI4ySiPmscRJcjnIoZb/
	 0MuJbT75DSWm8owvIm/F/5BaCRFCeZAwai9sYPsbIUsGbGT0Z6sPtC45y8ts/pQdJKHYq
	 MgvrEhyf8CS1ITQky/wFftC33wUgpcn9KR65Losd5c8r9GOK7/CVeLSzT4Ya8+3CS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
	b=rQXzW43x5I/SM3DSQQAPivCWuxRo3cfVI3QhLix7EmXtx2y2FXJA89DmceMAugd5Ey0b
	 a0YlfRZn/yppVCnRQXmAFCcxiYQuU7Np43MtadnyMUDjKHOSRppSCwD/2VdceLv4o5BqX
	 zkp+ahTH7H1U5yIwsuJ4KVsJOmt5B+dQoAMlKzc33LD5Xj10/Csk4rsg3sxQpSgwvnZYK
	 o0ESad2e5/ktLkhuuKCqGOKYB5A67LKARsgf+tQAjxZ8pVO9amdM5yni1u4Qijl9vb65G
	 bKWtLUi76MbXdQZYm/Jw1++EIp3kycD8Strzf6CbOnXn5DvwJTWMhoUm6wP2iXnbIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smc8SiHL;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B2F606A685
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B2F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smc8SiHL
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so9954993c88.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 10:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798741373; x=1799346173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=Smc8SiHLeR37kyD/jNTpDle2FJ/6AghGbuw++G3qYItIKzeTu3uuRS6oIhc5eOV4zS
         GJRQlJFYy/FJenMpdKQfAKFUzGiWvawj+SAuoFLzDySfcsUq+eCPBnvSQaaAiabjwYfy
         gwXSfwJGo+uwDBUS1Jc9xYfRr2XNJitTqudoXJwbvyR5OP01V4MUo2H0UDWkNCp9gPJN
         +oxvm7oHkM2bwHYmY78AGEB+HJeFCwnwn5EKLJ5ul6Y+Glt5ZfZUNAr0qM2MXqHoCezv
         6tIwj3xL+KCeepTM6gc85nVLyHaW7TKkB78Pmn6lknu74ODKSPsE6bsk9qQDEU+EFblU
         ibkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741373; x=1799346173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=pSV3uP2KaM2TgW/prW5H+2uhX81gHKFRk58k7RV5gVn7u3+oDYKgG9bDsN6FBd1jF9
         Z2lMuOEksfQbPKq/B2PaFO8Qy16FARGtDn9HHbrWXUMXjSozzi+gHLrH0wieaMJrHPec
         KYYtR10bUZyNDD2V9dBAdnBnVIEZ0nGwuknXlK+AbL2vZfVcFU+mh2hCRyX3YpTDL0vj
         7jsi8APoZkSTd56UO/YTbK/pOpVI8O0mcjYN9IRES9CfrSInVYw//57wFTTBwSPkvJlw
         4gE+0vG9JNWgJw3L9tenokFZJzQ1FawGWsaLeZBg8lx30swukYGowGo949/czL7WonY0
         cs/Q==
X-Forwarded-Encrypted: i=1; AL+hErHRn6U1tLTTQYsA1JnngK4vKYXYe4fbOpbHTcGytJYsNdJ2040adJ94MEBE8kvHhiZaifixe8WBBBfPig==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDCsbYzTNcyZknvjtDNajMdvXb5cpHpjPqQS3JCONkrOnhrJu5
	hby7ReJZ47oPqHXRK1H8RTujqJBSJUxUxgrzEMmEF7b5GJingVuzhJvp
X-Gm-Gg: AZFdTZdaDusIC7eRaIaY+ehykjzVRPkOfTFmu5I2ggGZiqsEQVFu9X3WMcld3/DZgCG
	iKwJ3eto7I0WHeBxy2h1hQtfzhfCSOX0mFuob4iq2StftK8sBumVI2JVC0NGI+x/ICSIgwgnV0z
	9ezcr9qWqD5lcVjusQwCM17wG1yIhoB27+moZHv/RTj6uNDh+4zK900Qc9ySOmfwVZmy0daZ50S
	1G2tWKlaRA60CTGN6u2ZrppYbpGZurHMgwFVxJDcJca35kcQJat5rIZANEM/XGKMoGQxpIO74Ny
	Mnb6GI2az8Ny5Dy7Akh/vFibPPZvOw+232fxxpEPqxetdEsvXFungrv43XIh60z6GCdp8iEh68E
	AzCIQQ6l4NPdKhj5qMmEzPt17TE217QKS3DAID/hZfGaB8CiQAKf9ca2tLLGrxl1+0WiXcm0JEP
	+2VY30G1YbIdPWeDoQt7eg+G5NhqIphuMPOG8CgoD6UoV59FLOB7h0GdqY+PsI6X7ZTZhk/13Nm
	fO632Ase8PM9rLlcvXwhMFKr9xs5X/1CGhwK2sER2uARIkCFWeRJR+nL2zvkoAlNh9a331jMhoZ
	JertiSAz/M0sm9u6gIxPfuPyMhg1W8K4apewQLJBTdQ1PEG5SCeYBunwtF5+yfcBHAGPC7rRBw3
	+j9HpDaUdwC+ZtJxiF8qrsUuraNkca5VtjA==
X-Received: by 2002:a05:7022:283:10b0:1b7:78dc:ad96 with SMTP id a92af1059eb24-1c9b893e7e9mr26575587c88.30.1798741373056;
        Thu, 31 Dec 2026 10:22:53 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109287368c88.1.2026.12.31.10.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:22:52 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Thu, 31 Dec 2026 15:22:30 -0300
Message-ID: <20261231182231.675655-2-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231182231.675655-1-franconbiasin@gmail.com>
References: <20261231182231.675655-1-franconbiasin@gmail.com>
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

Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
Mi A2 Lite (daisy).

The sensor needs an external clock and three supplies: analogue (AVDD),
digital I/O (DOVDD) and digital core (DVDD). It has two active low
control pads, XSHUTDOWN and the PWDNB power-down input. Either can be
driven by a GPIO or tied high by the board, so the reset and powerdown
GPIOs are both optional. The Mi A2 Lite drives XSHUTDOWN from a GPIO and
ties PWDNB high.

Signed-off-by: Franco Biasin <franconbiasin@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
new file mode 100644
index 000000000000..df9d229c73e5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov12a10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV12A10 Image Sensor
+
+description:
+  OmniVision OV12A10 is a 12 megapixel colour CMOS image sensor with a
+  4096x3072 active array. It is controlled over the serial camera control
+  bus (SCCB) and outputs 10-bit RAW Bayer data over a four-lane MIPI CSI-2
+  D-PHY interface.
+
+maintainers:
+  - Franco Biasin <franconbiasin@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov12a10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description: XVCLK input clock.
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low GPIO connected to the XSHUTDOWN pad of the sensor.
+    maxItems: 1
+
+  powerdown-gpios:
+    description: Active low GPIO connected to the PWDNB pad of the sensor.
+    maxItems: 1
+
+  avdd-supply:
+    description: Analogue voltage supply, 2.8 volts.
+
+  dovdd-supply:
+    description: Digital I/O voltage supply, 1.8 volts.
+
+  dvdd-supply:
+    description: Digital core voltage supply, 1.2 volts.
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            items:
+              - const: 1
+              - const: 2
+              - const: 3
+              - const: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dovdd-supply
+  - dvdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/media/video-interface-devices.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera@10 {
+            compatible = "ovti,ov12a10";
+            reg = <0x10>;
+            clocks = <&camera_clk 0>;
+            assigned-clocks = <&camera_clk 0>;
+            assigned-clock-rates = <24000000>;
+            reset-gpios = <&gpio1 33 GPIO_ACTIVE_LOW>;
+            powerdown-gpios = <&gpio1 39 GPIO_ACTIVE_LOW>;
+            avdd-supply = <&vreg_2p8>;
+            dovdd-supply = <&vreg_1p8>;
+            dvdd-supply = <&vreg_1p2>;
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+            lens-focus = <&vcm>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy0_ep>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..21cde5f4f49d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20689,6 +20689,12 @@ S:	Maintained
 F:	drivers/media/i2c/ov08x40.c
 F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
 
+OMNIVISION OV12A10 SENSOR DRIVER
+M:	Franco Biasin <franconbiasin@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
+
 OMNIVISION OV13858 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

