Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236596;
	b=rmbgPMeWpGQCfWLh5Vwvvhn3XIZZfyX4MunXkirHKIUGyK0pct1kdnNdN2cOT+g5JaXn
	 jm3YZf6L+xKjOggnmauPHg0aaaoa+iWYgdcdJxgdl068v9ek2Hf+I987ys+r5cEzCjakm
	 3fN21KK+SZk1GQDTnfNVKe4tZukfZSZpunKBAc8u4+2CkAHZ/zMnGTy9EBv/6w1mXZRMp
	 lD4ifWbCn5cy9HiiD8nN4LLm2xpe4kQUZ4w5Ny4oTy6hcBYUx3M6hyyy4OgZeuJ5rAjIP
	 R/+w/325DZlYdqx6u3L6Z98e70tguBZL2U3uB5vdbHr3vviCxLSgBm0BF9xKhvAJauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236596;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=t3dZHEbflI4R8fX62XYR8hEWS64oDFrjZs61csSczds=;
	b=aFEWG1Zd7rk9JsMvxpGKeG+ykZTpHmE8yph694yvJvOsdN3kMZPdyAuRGsFESdzj/HPM
	 6bb7zpJJgX+ko1mVcOsovxwU82WCFs2f1KdFWxs3wkDrEsas68c1yEo9bdqJQg6CVqJwm
	 OofCZp8vMxa2aHbMbfkVrstB/eI9kgw93VMic2EtSNivXscLkJxy9rySSUpZlcKsabxH/
	 V3G9/dnIfuUBaDdK+b5z/Kr72matP+uz7nXr68PluZqoqmmMDHtj8X1RYhHOS9HmjUXdI
	 fCpF4YQpzUAwGG864DL4rs7A3V6Kw1EB/DCVIr35CUGwc75FveldeiGWbBOUQ+RVBBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZUTZXXrW;
	arc=none smtp.remote-ip=91.218.175.97
Received: from mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96188606A32D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96188606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZUTZXXrW
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7GK9uPqH/jeBK/Tiy56Mv1w5VfdRp1G+qDZY0tD0364=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236591; v=1; x=1797841391;
 b=ZUTZXXrWCtA99VwpCPMazEUQpt9rY6wpLYQkj2ZfAS/KflkrAPJm1TTDeD9HIolBmv1UivWv
 Zo4pEAiyGdJJmz1dlpRXN3mlyEYdcHrXhGiydkMfxsVhoJYjMvZhlmsxgrGdzDiaVjEmVPcYBmY
 F3W64CWD0/8YgyfgGZ2DBHoc=
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7a3e7145037a4522;
	Mon, 14 Dec 2026 08:23:11 +0000
X-Mizu-Trace-ID: 7a3e7145037a4522
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 09:23:04 +0100
From: Richard Leitner <richard.leitner@linux.dev>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Gyula Kelemen <gyula.kelemen@advasolutions.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
Message-ID: <ax-m3WTVaPInnMgk@bombadil>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
 <7213805.lOV4Wx5bFT@steina-w>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7213805.lOV4Wx5bFT@steina-w>

Hi Alexander,

thanks for the feedback!

On Fri, Dec 11, 2026 at 04:16:20PM +0100, Alexander Stein wrote:
> Hi Richard,
> 
> thanks for the patch.
> 
> Am Donnerstag, 10. Dezember 2026, 17:15:56 Mitteleuropäische Normalzeit schrieb Richard Leitner:
> > Vision Components MIPI camera modules feature an FPGA-based controller
> > between the module connector and the image sensor. The controller sits
> > on the host I2C bus and forwards I2C transactions addressed to the
> > sensor onto a separate, sensor-facing I2C bus. It also provides the
> > sensor clock, derived from an oscillator on the module, and switches
> > the on-module sensor supplies.
> > 
> > This binding describes this FPGA-based controller as a single, generic
> > compatible. All VC MIPI modules use the same controller with the same
> > register interface regardless of the attached sensor.
> > 
> > This stability "guarantee" is based on information from the vendor and
> > on about a decade of experience with these modules. Differences
> > observed so far come from FPGA bitstream revisions that fix bugs. They
> > do not change the register interface, are not tied to a sensor type and
> > cannot be distinguished by a sensor-specific compatible.
> > 
> > Should a module ever expose an incompatible interface a more specific
> > compatible can be added then.
> > 
> > Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> > ---
> >  .../vision-components,mipi-module-controller.yaml  | 101 +++++++++++++++++++++
> >  MAINTAINERS                                        |   7 ++
> >  2 files changed, 108 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
> > new file mode 100644
> > index 0000000000000..feb40edb2389e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
> [...]
> > +examples:
> > +  - |
> > +    i2c {
> > +        #address-cells = <1>;
> > +        #size-cells = <0>;
> > +
> > +        vc_mipi_ctrl: controller@10 {
> > +            compatible = "vision-components,mipi-module-controller";
> > +            reg = <0x10>;
> > +            vcc-supply = <&cam_3v3>;
> > +
> > +            #clock-cells = <0>;
> > +            clock-frequency = <37125000>;
> > +
> > +            i2c-tunnel {
> > +                #address-cells = <1>;
> > +                #size-cells = <0>;
> > +
> > +                vc_mipi_sensor: camera@60 {
> 
> No need for a label here.
> 
> > +                    compatible = "ovti,ov9281";
> > +                    reg = <0x60>;
> > +
> > +                    clocks = <&vc_mipi_ctrl>;
> > +
> > +                    avdd-supply = <&vc_mipi_ctrl>;
> > +                    dvdd-supply = <&vc_mipi_ctrl>;
> > +                    dovdd-supply = <&vc_mipi_ctrl>;
> > +
> > +                    port {
> > +                        ov9281_ew_out: endpoint {
> > +                            remote-endpoint = <&mipi_csi_0_in>;
> > +                            data-lanes = <1 2>;
> > +                            link-frequencies = /bits/ 64 <400000000>;
> > +                        };
> > +                    };
> > +                };
> > +            };
> > +        };
> > +    };
> > +...
> > +
> 
> Superfluous newline at the end.

Sure. Will fix both (and the relevant part of the sashiko review) in v3.

regards;rl

> 
> 
> Best regards
> Alexander
> -- 
> TQ-Systems GmbH | Mühlstraße 2, Gut Delling | 82229 Seefeld, Germany
> Amtsgericht München, HRB 105018
> Geschäftsführer: Detlef Schneider, Rüdiger Stahl, Stefan Schneider
> http://www.tq-group.com/
> 
> 
