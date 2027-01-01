Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811013;
	b=fyejM1MnBssBOdJh+srFG3HMjTd2lbXkUsa4OLpDkmAX0gbQgrho/OzULSlax+ltspcV
	 SSitTE26Hq/dn/1yInyinHkdNCrlGCSMgAuZi74UR0yk/WC9nhQqNlfk70uLI58fRpKkE
	 GS2NRM97RqCVmoTSFym1HL1emRw67y96OBXDHOhdqEkCL7hOwTadnwRgSbDqlDrb+1J+P
	 3+RedtJrsVEf1KSS8F3TTGXY7KfBkw1gRZ+ooYotf9G3VpLVVLiHGFzsu/7zxHBt5n5p9
	 pho0ybLK1hwoGiX7SjibjNtl2S/61LWOFJNvTBWlissu+0p3UPrU7Uz+6J6p8PD0GeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsngg0IyIFZ1FvGZOGiRZ+Ti6jIEu30wqKL+aoIUMt8=;
	b=abWvc/am/xlvi1P/GJZ/dpmh+jU2A4wS+B/HLYjyDaLcRpyyQz0iq1fLExhgDuTtEAWs
	 7CmTNtcKC78n4XXrrUwbzRpXabpMNPhpMgTm1DatJQtTA6+lM/Zrcegn0YYFlS6qGv8bE
	 tXuG9i9m16UuEJdIh3e2Y/X9Y5+sUlNuCh0+3IoIb8MOvbx3K5FfIDKcs7J7wktF06Doo
	 YXRFuPxtFdACLqJzWcqgFVukC3M3syIR5b8E2tJfFcSpMGLyATsMVM9ooFQAsmpUCsA3q
	 p+KaRD/CjxIKeh6Vqxi2UytJROGk+uNhm4x/iw8UmkiPKGcE7nbO2ncAYzpIanmojUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRD2jhqs;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA47F606A684
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 13:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA47F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRD2jhqs
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so14836611eec.1
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 05:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811012; x=1799415812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qsngg0IyIFZ1FvGZOGiRZ+Ti6jIEu30wqKL+aoIUMt8=;
        b=SRD2jhqss4g11Xr7f/SrPerUH4BXQQpK4mkJQTmgOET6WtsB52MTGtyp7s4Au9H9wX
         J+NUx9qt/kBOc8V0szDw7mLF4MBt27zeAhySXsy7Cuccekagar7J6nOAXNe0Flqhwsge
         vJLiGiCtEKSN+cpob8h0qvvhqzBY2cj6cG55FlpCEysZXMNw0gTfYYbq6hI2Hw6+TCyD
         dD2fzpHf6LmwiC0YXCWeaxL8BVoPwDx7LSQWVRl8dT+ATKxhhXBYiFG1CFfusMWmiRJ3
         HABEVOwkjNGM8kZ6UBOPFk0O9W33CNav2xIykWqxSa1ushxWPyaT0VYfAVkSt0smNMyN
         r0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811012; x=1799415812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qsngg0IyIFZ1FvGZOGiRZ+Ti6jIEu30wqKL+aoIUMt8=;
        b=pmLGCfnnzffbFjluqdl2ug9BQgpagoQEIzh/BIT3x8SEc7ihqWd9qzB649UM7F6BQj
         iYM4AtBb9KV1/ijt+HJ0RI+LklI1Nf0M3985Paoci/a32ZKfN/ZaAj2QbAUo8TAOzM7z
         h2CbjhikvYQDbgauJ7eFWAbmCcu/s1Pro7/cXYH+BIc8HwwQeKLM93yM+LPkSF1zfXhP
         5mVoDlkkfrD5JhVY0AzulxHBLEBwb8iDJQqREBiap9daT9E8SLVITbkxVSbBrGhXJ3Xb
         Fc3Sr1zSTfbLcsvMAQetkn62vnE1kSHEDLfCZdoZCY8S0YbmNAaUdaK9YIMbPVjWH454
         zq+w==
X-Gm-Message-State: AB4q+uFL7ELMl4/iz6R3JR69pPV6H/sBDavo7LoqbXMvp3NyH1n3tZIb
	RTZNkq6c80JXPctcOFnYoQh39XDbyC/CqkAGt6wef7FPC1CYRFLV50ajuy8J6emw
X-Gm-Gg: AZFdTZfvLZP67vBeK6kyvSDTv0SnnPB2Xj8E7CLtzVc8MHOVWDFOqGUYFs3JpGNNuT7
	o0MZXocC/dISGADewLtSIrdpzILhRpq/0QarV3bDR5RidJX4BVL0aBoDi7kx+0kx+JjPfZG+Fzi
	jZu2/J4gxOD4nB0F3c30C8HFHWu0QQcBIIo7GjfDAWBU0squ3XQoIFPPM1tQzbkmu9WoqNPJolp
	MwtA2kFiw3JEzeGdAbeoeh1/YzLKtlOVNgKul8CgFUYr8mNRSwlpgG8/KOkVGEh4fKs5rWw4e2Y
	mXyJ9mLKrITcVQvwHcfvfHARbM4T9LJvnTTaqnypeQCY4qDWemdRtWLS/ypQXiP7BfDYzYVeLR8
	3heKEd0EZgwuXpOUGpztcvTY3cMgNjN95eyJ3Tu+1Lijeu7V2CW4Y3qPbLLKf9nGkEuCO7q2PN/
	2XziL0yOzx1NposJYG9xws9Aq1z5KabGKwmgX8iB5SPaMcbR0LCA5WNe6SGOufpunDgno3qOVeW
	tEbaK0cExcLE13RZT2YeEKDZ5nT3sjs5Lvfg50giTgdGVqHybecxX/u7UJkN6/ibrW7Cgba6toA
	igIeMG6Eg7KuSatOd6NqI2DfbhsX9AYKraTLJBIHeAi38nXyTkXG8xQPRu7gjeeaCW5zv76aIiT
	Wqn9bHP9Ln9v28lUVYE5uwrjRa7Tb1ZQOER2KLtodfXAJpsHO8NlZWuNFfnfAOZnWr2wTZ9bGJx
	N/SfBaDf6c8O6mQH89hNIcxH88AimtI6KSCOjxH/3kE+b/7wc=
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr49172499eec.7.1798811012039;
        Fri, 01 Jan 2027 05:43:32 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:2ce9:a125:ebdb:8813:f044])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm67957928eec.21.2027.01.01.05.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:31 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 2/3] dt-bindings: media: i2c: Add SmartSens SC2336 image sensor
Date: Fri,  1 Jan 2027 19:12:36 +0530
Message-Id: <20270101134237.167203-3-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101134237.167203-1-surajsonawane0215@gmail.com>
References: <20270101134237.167203-1-surajsonawane0215@gmail.com>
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

Add devicetree binding for the SmartSens SC2336, a 2 megapixel CMOS
image sensor with a 10-bit RAW Bayer output over a 2-lane MIPI CSI-2
interface, controlled through I2C.

Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/media/i2c/smartsens,sc2336.yaml  | 106 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml b/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
new file mode 100644
index 000000000000..ad0815e9c92d
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
@@ -0,0 +1,106 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/smartsens,sc2336.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SmartSens SC2336 2MP CMOS Image Sensor
+
+maintainers:
+  - Suraj Sonawane <surajsonawane0215@gmail.com>
+
+description:
+  The SmartSens SC2336 is a 2 megapixel (1920x1080) CMOS image sensor with a
+  10-bit RAW Bayer output over a 2-lane MIPI CSI-2 interface. It is
+  controlled through an I2C compatible serial interface.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: smartsens,sc2336
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  avdd-supply:
+    description: Analog power supply.
+
+  dovdd-supply:
+    description: Digital I/O power supply.
+
+  dvdd-supply:
+    description: Digital core power supply.
+
+  reset-gpios:
+    maxItems: 1
+    description: Active low RESETB pin.
+
+  powerdown-gpios:
+    maxItems: 1
+    description: Active low PWDN pin.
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
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@30 {
+            compatible = "smartsens,sc2336";
+            reg = <0x30>;
+            clocks = <&cam_mclk>;
+            avdd-supply = <&vreg_2v8>;
+            dovdd-supply = <&vreg_1v8>;
+            dvdd-supply = <&vreg_1v2>;
+            reset-gpios = <&gpio1 5 GPIO_ACTIVE_LOW>;
+            powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_LOW>;
+            orientation = <0>;
+            rotation = <0>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mipi_csi_in>;
+                    data-lanes = <1 2>;
+                    link-frequencies = /bits/ 64 <202500000>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..95d37bc64855 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25882,6 +25882,12 @@ T:	git https://github.com/cschaufler/smack-next.git
 F:	Documentation/admin-guide/LSM/Smack.rst
 F:	security/smack/
 
+SMARTSENS SC2336 SENSOR DRIVER
+M:	Suraj Sonawane <surajsonawane0215@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
+
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Namjae Jeon <linkinjeon@kernel.org>
 M:	Namjae Jeon <linkinjeon@samba.org>
-- 
2.34.1

