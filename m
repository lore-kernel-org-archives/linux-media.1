Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002185;
	b=2W7E51g94KNToaBxuowaMprL5AelBptKW4CNUSRYUhsfCKDrqD3FMlKtrJVfBXdBQlNI
	 qa18Q0zvZ1NpDGIh3gQI3sSpJyDZTiYR2OJTZZDnBw3ZmszXsq0fS3wPVwaiXvS6CwHBd
	 Rb0zQj9P6YxGhz0nsms0InpVVwpEw2mFFTwtO1MWEad+fg+qrpUj0Bsh1SDMfQ+RWXWRp
	 TBXHQCpYqyuFKlnvZoevERVcMlAf7IkoTuu+iyqGjWdARbvc2n9+K3kQT1fRVosuVwHOd
	 6rDeeFvxPav5CpLvIEaaHUOs/vW8B7ieMcKkLat+XSJfwSpb/03jL3gCKFI6wzWZ6Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002185;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=ZE+pdNXXW+qn9xpcVGv2dO1wCqhCK+o0Gy7d9UTFEzs=;
	b=Ron7wUmJPZTsiJ4q/flB28bJosr8Uq7PyI0NJI5Wcs6UelqImFHOXdCIkp90qfP3asI8
	 xtGQ4e4wO+iyaOQhV5ucJEs2k7U86UJu5mQ4yjxxc+Hy3/61sCV2BxWb5IbwT8OEWtLuI
	 mtKsmJ3ygh5LOUtf9iLo7k2JMvJJ2KADTbyCOvRyJT21+ee17TUHxaOpPRs70J+rDxaZS
	 dZEnuw1XiR3bPP33ubrXRbNjvG4Q4915ePkRUXBtFQl6bihcm31FePM+CmMANZIi1xhuV
	 6cxUFnDusGDmuZEUXbE9ndLhh96dj8Ft/dA1aZdmJR3Zjk9bsx7SMnonROIj+I8JxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=FOpSLBxd;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC01606A31A;
	Fri, 11 Dec 2026 15:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=FOpSLBxd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=ZE+pdNXXW+qn9xpcVGv2dO1wCqhCK+o0Gy7d9UTFEzs=; b=FOpSLBxd+mDH0s8slOhnDQADDZ
	lbuL04bgPBGBJddbv8TwTg+lWbqIEfogLfstCJJCMmCs/vbUUoxQphHH6+u8Px+Ly2+p95wCZxMAX
	2rVXVP0T+JaY12rtycbBzFh/kANQMTkqpIw8g+/HKVAB7zPDOiMu7KHtlwgYoLNRtdPF1CTIrgl+X
	oalkOLb5WgO/120C7lclqrHq/R7lvB0x5Mc7jhHLeRz9/dm+jFLhWRtK8V6pwy7DSUDyGyMmAYJ+L
	hhRB1RbWPdX9S7ECpyH3Ot0UDdS8/o9QMcQyqlrx8btDPkEWujLr8EM5ze/wTUSX7Y6uq2Euh2Fiw
	YcCEFiKw==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc2M9-000P5U-3C;
	Fri, 11 Dec 2026 16:16:22 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy05.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc2M9-0003I8-39;
	Fri, 11 Dec 2026 16:16:21 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Richard Leitner <richard.leitner@linux.dev>
Cc: Richard Leitner <richard.leitner@linux.dev>,
 Gyula Kelemen <gyula.kelemen@advasolutions.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject:
 Re: [PATCH v2 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
Date: Fri, 11 Dec 2026 16:16:20 +0100
Message-ID: <7213805.lOV4Wx5bFT@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
References:
 <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Hi Richard,

thanks for the patch.

Am Donnerstag, 10. Dezember 2026, 17:15:56 Mitteleurop=C3=A4ische Normalzei=
t schrieb Richard Leitner:
> Vision Components MIPI camera modules feature an FPGA-based controller
> between the module connector and the image sensor. The controller sits
> on the host I2C bus and forwards I2C transactions addressed to the
> sensor onto a separate, sensor-facing I2C bus. It also provides the
> sensor clock, derived from an oscillator on the module, and switches
> the on-module sensor supplies.
>=20
> This binding describes this FPGA-based controller as a single, generic
> compatible. All VC MIPI modules use the same controller with the same
> register interface regardless of the attached sensor.
>=20
> This stability "guarantee" is based on information from the vendor and
> on about a decade of experience with these modules. Differences
> observed so far come from FPGA bitstream revisions that fix bugs. They
> do not change the register interface, are not tied to a sensor type and
> cannot be distinguished by a sensor-specific compatible.
>=20
> Should a module ever expose an incompatible interface a more specific
> compatible can be added then.
>=20
> Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> ---
>  .../vision-components,mipi-module-controller.yaml  | 101 +++++++++++++++=
++++++
>  MAINTAINERS                                        |   7 ++
>  2 files changed, 108 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/media/i2c/vision-component=
s,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c=
/vision-components,mipi-module-controller.yaml
> new file mode 100644
> index 0000000000000..feb40edb2389e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-=
module-controller.yaml
[...]
> +examples:
> +  - |
> +    i2c {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        vc_mipi_ctrl: controller@10 {
> +            compatible =3D "vision-components,mipi-module-controller";
> +            reg =3D <0x10>;
> +            vcc-supply =3D <&cam_3v3>;
> +
> +            #clock-cells =3D <0>;
> +            clock-frequency =3D <37125000>;
> +
> +            i2c-tunnel {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                vc_mipi_sensor: camera@60 {

No need for a label here.

> +                    compatible =3D "ovti,ov9281";
> +                    reg =3D <0x60>;
> +
> +                    clocks =3D <&vc_mipi_ctrl>;
> +
> +                    avdd-supply =3D <&vc_mipi_ctrl>;
> +                    dvdd-supply =3D <&vc_mipi_ctrl>;
> +                    dovdd-supply =3D <&vc_mipi_ctrl>;
> +
> +                    port {
> +                        ov9281_ew_out: endpoint {
> +                            remote-endpoint =3D <&mipi_csi_0_in>;
> +                            data-lanes =3D <1 2>;
> +                            link-frequencies =3D /bits/ 64 <400000000>;
> +                        };
> +                    };
> +                };
> +            };
> +        };
> +    };
> +...
> +

Superfluous newline at the end.


Best regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


