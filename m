Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554361;
	b=Xi7FRJ7UpLTb2E8mvPE2inQaBBNhSgeRxvF21ah1h71Pxs56NOAeXTHK7tyhzAungmn4
	 xf7HsCABmwt2hK8uiQWb68+ArCXCfnFrD9rBVHUcZOQxKvxquMuXjq3VCr64jclUxKOQ4
	 JF1bTtih68xaYIn2EpkcDBiPR+OktHMUppHlVIW253jDgMyki/H7BlWlLnGZempX9YqLi
	 XhzW8SEqPYX8EKY1GtRziJXQ/7HRT5K0MoUcRpDAYCO/BEvLk2JgOZnNlFRjv5PXskEw0
	 swAVJGDiUpaigG2v3ABpF513QriIORAifg3Gh3cuHL+ex320zaG+Z/g4k3dDiyc5GhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
	b=QH/beaNxD1sJAhE8HNMR9JIpS2A4izEK7MSn1YW+wIJKu/a9e+Y3vzQaHQO6Vn16jmGd
	 0CZpqv5qN/FYlB/GLsziXjqW8+lwxwoyiBAO7coArI2tCgEumHZDrDnM84R+A9K4JXr2V
	 vCW+I9ouds24ajFfJxPaJDu3u1Mmu+Ruro3IwuUChv0UHCvMPAJliS83gnM+ewUOzpZ0v
	 KuD4kwvrK5ddq+a/RjxGf6HbH6uL7UjUH1rx6SrU/9Ibl7IwT8a4yNQivyBLYWbUaYiY2
	 UqVz1QXeMBD8lY3ZSt+geJfOPkOu53WjrekbsI6rwRPu+YfAqGML5/LlpkJbYBiiLjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3YO6cgy;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13106606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 14:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13106606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3YO6cgy
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso11901456eec.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 06:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554359; x=1799159159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
        b=R3YO6cgy/rpqudSZWXNrBfusvEk1PBoG4g/mCYpTzDh693zF4t8/IhR9BMTrGDSM6O
         L8OFpRlppURLxDccKdknOPxbbQ3QpwuEjQEivc8COVfEoU1eAwNRZ5/RJpUvrHs6pd1+
         0SuLHyA1YrO/DRk/A6RW4nnq8+oZOwpjeDTTQcSAHbYVfyvcj861klh+nq2IYJBHdyZX
         Zf52RohB96Cpy8e6m71YaMXpU2AYm08MY+/7NC3ElbtNLB1UVDdIz/2CDUjKDcbLSHMG
         hOESl159afq9nxZE0SQqBv7WTBIxTOM7B+TPLxqSyWvDeClvfgm++01pZxHTr6IwYpKe
         GEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554359; x=1799159159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RWNU6w+sw535t8pRLijD7okWk5GRKzdv2qAoFpEzsAk=;
        b=1eupV8C3THoePft+ISBaVci+O418nPv6XxA6pLj0cUg7WR3Z0nfHup85GrsDkswORm
         FHV5IcxIHRnm0DgFNCcRHNKhSbhRGHiofGgOgoA7w4cVUB6UOR1eZihlzDWukih5Puh6
         PLQ84GteP/iFMXUOtQ3QRN3aw7h6xILo9uy32XgYohucsY0AjG8Z08ZnznlzknKA5KSn
         em0jhKQFh+zXwAAt2hOnxo0hT43f+F5AG237T/vHsaMIyI/Kn+0bB2IRNQFKydHUm1O7
         EHiSg2QvNLsN9U0oyAYCPogLP3pl9skcRFmgSUGSbxi5YzSeVX9scL49MS2XvfwsFMr4
         VEpw==
X-Forwarded-Encrypted: i=1; AL+hErGsP3nLFKZknulPBf2nEfjUhoN/DeicoumqLmpMVT+vSRRH+W0Nx5XI724CPYs/eqpIahwDgKAEeEASYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIwjo/2FyefcV4jU00EoCGaRS56/6jrpmeeZYnwt3ZbAx5YV+s
	ustYZ+GTnpSKFH444Iexpg5ZQoxoFuyQRdIwp/me/dFdhsNnHmnKjtZq
X-Gm-Gg: AZFdTZfUaC66vmKtDqBSC2nk3DbJNxB8Ez0M3owdjyy9XLBeKBJTiJs5RePi24ml8x+
	rMdfvzqLyTz299TJDuyFN2r0qc0rvg4AT4UYGSNmEO0x4i5+oUrkxfujl94GasEFYpzgyQ1WcxA
	XGFLqAHR/DOOhb4i7FMoq1CXfpS9yGA21u3OV1IbbO/dU3Y2EjDALb7xD7SRtsWaHOBkZuIJkdx
	us831VjDA0SlqwSdiGsDxjYMefvG7ThgpyqwwAcS09/5CFMntv91qdTnXktK16z0Gfe3V7GroqV
	CY7Yz6ZAUVkqXhni+ABqRs4FQsxhujlGsYWGEpdqZXWnuss9JLcnSHkQafI7HVPcKZlzrHjt5fz
	AiYC4sEJinYG0HVj/YeMFKnJc0iX/LeLLLNflbHEVXIcXGpI6JIQxgoYDBLggQoit2o1OzDTQvv
	eeHdJ/Swtk0otlC837ghxS2jXotZr7xlk5RJr2ur1tnQZDXPMhOOpJPL4XqUSSHoYZChBJmP+wJ
	jXzcV5cliJ5vtFjqHMFCsxrParOTaE3OT8rYsHLN6sUqCkpTkwHvQK6mruzXv9QiGqwamswKEK7
	Bxg0S5tV/beF8QomMMRYQZPBgYkXXwDxA+oFKlt2v6+RVyHhFNNGy3uu2WwdkDwymYwJFGSV9+v
	5eWV3
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr38121771eec.14.1798554358949;
        Tue, 29 Dec 2026 06:25:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:58 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v2 3/4] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Tue, 29 Dec 2026 19:55:27 +0530
Message-ID: <20261229142530.553993-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 (color Bayer) and
OV13358 (monochrome) 13-megapixel CMOS image sensors.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13855.yaml      | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..796eb3f2ae87
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 and OV13358 CMOS Sensors
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 (color Bayer) and OV13358 (monochrome) are
+  13-megapixel CMOS image sensors providing 10-bit MIPI CSI-2 output
+  (up to 4 data lanes) configured over the Serial Camera Control Bus
+  (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    enum:
+      - ovti,ov13358
+      - ovti,ov13855
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
+
+  avdd-supply:
+    description:
+      Analog voltage supply, 2.8 volts.
+
+  dvdd-supply:
+    description:
+      Digital core voltage supply, 1.2 volts.
+
+  dovdd-supply:
+    description:
+      Digital I/O voltage supply, 1.8 volts.
+
+  reset-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor reset (XSHUTDN,
+      physically active low).
+    maxItems: 1
+
+  powerdown-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby.
+    maxItems: 1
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
+            minItems: 1
+            maxItems: 4
+            items:
+              minimum: 1
+              maximum: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clock-rates = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000>;
+                };
+            };
+        };
+    };
+...
-- 
2.56.1

