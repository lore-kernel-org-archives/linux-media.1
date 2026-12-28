Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485088;
	b=uTNIKomnsR2pXdcZYtcXxxtU1k4JZKI5HHafv8WStV6+A4Kdg90JhZucA1Of94sOhcKa
	 dRUcvVYkxqN5NlQAHCCRUvlf2dsJU4gkCyrzlrA2l/D5YevwtIxGZ3cvuH9uU616k6mtU
	 Sd4O7vdwzkeRbAtYIg4ZpvweJ4ZQlB2ENzE4j+vq1Dr7FiAQgHutp25Tm1Cer8Fmw3h6K
	 g8ZurAt9hd+yXe7gOo59Rvn8yj9RdrVdevIBjsGiYC7K29g65k0j9QvNSkWTfz49Fxy1C
	 UGPDfR/MvBOA7mPvvRSuQ0mQUVbl4s1AKCTthBj/08EJhlxMxAamt0qsRDx3oR+Ab7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLw2UPq4AUM4WzNU9h1VhlIKyQX5fMA6O3lKB5lC3cs=;
	b=NVOKfu7lIMtFrDQMmVnSjZQy1atKtHFx3Z0yVXZ8slQv1/SdjQYf8RJqBdgygFez9unq
	 Q779fvdtO2TUuJXKx8pY9oyIiIsw7eX/bL7ATdlHtsxh8LNxSrJ8vhpe7Qlktr9E0MPvg
	 BOpY7tsydJIAOBgsSJMvGbhLw9Bsbz/svXvQBv2nNFWOrSmM7WdOQLQFYRYLk2jsJKWP3
	 NPgoOPU0KmvTDaruUHT+YviENA6s7l70i1gRMDkhb1Crojl/CxXoDxLWjBV4nhaN3rajb
	 TxXIuNO6UZkPDQzqoJrXe2JBZsuh+a+r+K/jVx9GxToGo9SXkmJrzhGqyqZGopEkAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYwJxgL+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE37606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 19:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYwJxgL+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so10520044eec.0
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 11:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485086; x=1799089886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLw2UPq4AUM4WzNU9h1VhlIKyQX5fMA6O3lKB5lC3cs=;
        b=hYwJxgL+iENvvnZbL7xRXIVjAdEKmG/fMaG8844B11Joe9L/MZtY0DpAWDYpY+jfxG
         VvCEgMhR86PQkZZarobbfROGLDEogFBjUNVIQpN9sE1jvf0I35Qtw4iLbg4Xl10ewsR/
         p6e3D4v+5+iKcOLkZClfdittPOlAyqRWkwtFe8uic7DpH0jK9KhilVVCptZ/jhKqCGaV
         qUh0VN5pgdjfig7rUD42zu7m/RhyjyEhJzVa1l4fpRlQTx3tr1sApMELNtmyR47pZ1OO
         yDYW5Zu7XsS6LTMxr8GlR2CFFuLsCVNv8e/nPGSOA6kuiWrgoaGR2hwHMfB2Lvqt36o5
         Z5Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485086; x=1799089886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLw2UPq4AUM4WzNU9h1VhlIKyQX5fMA6O3lKB5lC3cs=;
        b=BfNNis0RYKVy9mUw+qS7QvdK3Fw3J6PFUecCzeGF5aUNTZe3sDSPfXogtmw2+vFp7b
         UCySEt8LtkhrAU9YBorRaS1eenkRxZyBeFiLsZe4803hwHk87AV8XNAiR2NSzavqjz6a
         osO4hDxIfX6rDdbPKnW4G1DE4C8TEy5JJjtV9on6uybjSCKnwmIWkZLc3pWfcC9n6RM4
         PS8PMJc8p+5hMwepIm37FHH85Q797leY0MK9hPrEqCWP7mjUdA1zhFNB5ou13sXp75zu
         PTWJfm/3HO7AGiT14xGDVCimSbAVPrOLXHHJdHTKbYME92j/hpfWKEasp+W+dz5GbxLE
         p6lw==
X-Gm-Message-State: AB4q+uF+ZZqnXlvz5ZfRn4iLOmuKE+jg8uii6HiOnQPiXhfSlVaKy0fd
	FOWu5CgOac7WvqRFbag37QF6rHcKCU7VEmW5TBP7GVRHC9UiHXrLu7gaH59iYKPS
X-Gm-Gg: AZFdTZfWxpUXOhXB9P1KoRWwe8+AeKkf8jZuhJn3UG1P2Oaq/K8waQOqquRMp1VBv70
	doBWnHrEdeB85IUArw2ZsX9UmwQxaWA0JCFHYQBKSRPB2sSr4bVtdZ9gzG43FETOqbYYRllXSYI
	AxG2bwZAuWKARnddV+xhZYNL63FshbmsGOxR+5URUkHjGnsPCC4Sf68lJjSWWCFhx5i+Zt1e5lY
	UqKN5zc8ARIpuXYd5fa2jFPOASMPVDj3nkJB0b1VC8ul6MiBxTqjAxrwk/MNy6NVe4x/3KG/2OA
	nshe+tluAv4hnJWTzBeT/2buaxC7ynwbWP7acxuyFtvk6Wp4gZioKcTM+kwkIz3EWjOkUwaMMhb
	pkieJxKfY4ZoSV29MYMTcpUY9LTZP5gwE/oUSJdzHZP2f+W/Ghd1R2BnQX/b9axJr8SQlDDGbG5
	bHXFuCSBhC8nnkvh9+HkBSJw2yFdc9LLUXS0ur6YwPx3LJVbsK0G1tpesI+NYFo2Mj0TgUlL134
	W7cgXJ4GmbAw+KtNoUMCiZuSNEEp/XtfwWti9pkWR9LI+K8CLXMAb9ExGLZTmKn8OqpTctT4hmu
	tMfs819RG7fNGVGbq00sLKVgXWmF04kyn56V1u+CnIJKaUFr3A0FdNsRfzacL//Ql7eZoqyTSku
	U4vNrNQrEkhzILKo7ruaNQwCgaf+Y2uFhpYqTbM3HcGZupLeLXU3Em8BqRmi2tWM5gEv8EEO5p5
	GgkygPNVDCmgJecpKVbsi3Bjmy8l446JkFx74OnPn0ntpHSxk=
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr29530283eec.9.1798485086272;
        Mon, 28 Dec 2026 11:11:26 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:9372:5047:63db:fde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109020719eec.24.2026.12.28.11.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:11:25 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com
Subject: [PATCH 2/3] dt-bindings: media: i2c: Add SmartSens SC2336 image sensor
Date: Tue, 29 Dec 2026 00:40:00 +0530
Message-Id: <20261228191001.19030-3-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228191001.19030-1-surajsonawane0215@gmail.com>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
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
---
 .../bindings/media/i2c/smartsens,sc2336.yaml  | 108 ++++++++++++++++++
 MAINTAINERS                                   |   7 ++
 2 files changed, 115 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml b/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
new file mode 100644
index 000000000000..4632b190d556
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
@@ -0,0 +1,108 @@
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
+    description: GPIO connected to the RESETB pin of the sensor.
+
+  powerdown-gpios:
+    maxItems: 1
+    description: GPIO connected to the PWDN pin of the sensor.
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
+          link-frequencies: true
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
index ba4249428e52..fa25a0e39bfe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25882,6 +25882,13 @@ T:	git https://github.com/cschaufler/smack-next.git
 F:	Documentation/admin-guide/LSM/Smack.rst
 F:	security/smack/
 
+SMARTSENS SC2336 SENSOR DRIVER
+M:	Suraj Sonawane <surajsonawane0215@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+T:	git git://linuxtv.org/media.git
+F:	Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
+
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Namjae Jeon <linkinjeon@kernel.org>
 M:	Namjae Jeon <linkinjeon@samba.org>
-- 
2.34.1

