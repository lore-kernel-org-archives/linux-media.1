Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518071;
	b=b275p5PLuWdVcLYRoiTdq1UM6i6SrzhAm7nEWJZLqwXFXqLTnUoPhGqkLdkxd9itt3AG
	 cFmdjO5Tj/iuydq910uNPUMvHPVvotTHvmBnpK6Sfp1oskSvKtoeHjXsTXdpVWdh2w8u+
	 ya95jH5ekFWQM3dRQZvhFOeCflW5gP3XWZtrXCeFNX9mZwaSOXr5iUi1Ol8+NUOZEDLwb
	 JCf2MX3WTCiskfb2B2Okg4VavANQKmtrmn0Hf8TpxmNSyVCbhCwADKQ+fAhtZZJpbMnrR
	 JG+OhN33k5NbX9q+AxGpgmKNLHctZTzF0nUK4gBSZtmAUMyqeiCbv43Rn+dQ32pZ4DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518071;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=G8h8NANZ4itJ8hx3URQ1Axfe4AqNLYJ26DpKgFzeXD0=;
	b=gDXzLhIS82symhDb1BKAa1jx0pphtbenLP3xGIDB+J2iH8xCm6oUG2wBIsDCgIElMd3o
	 +mmjoHIdC5aHR3ci++VAmokKjcHmsxcWjJ8qGIvRCOOPBigRGB7RLSYHjDqZsVWLhICHu
	 jAmkJRNF2mH9gEQEeu9/B9ujcUMWmNOk4oQ4JzHJju6BOSgaAPUc4Pg1elKv0GKs7pxA2
	 CHd2pf1A2lXS6A7O2SQ60xPdz7YvhU1MPvjPH04fq6Pl0qCMODWCeABkY8rQ3QS6qR55G
	 3qn3r1pLJeIBP+AgGhDKgDzdv/ANAPHAjNNpOvwkUMT8OigMinu1h6WMHfEd4jlcezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=M+RFbHVl;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7375B606A31D;
	Thu, 17 Dec 2026 14:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7375B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=M+RFbHVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=G8h8NANZ4itJ8hx3URQ1Axfe4AqNLYJ26DpKgFzeXD0=; b=M+RFbHVlHJpdcjoPpbm9RftdaJ
	zjRZ0CF6WLseha1IAxw9jiZ9woJ2d8CGp/coQPiOHPQbjAozz6rAd2pDDlYE07rZFgNbByaxpb+QR
	s4+rmRqpZFLic6ava+/Ob5JA36GBRnq1B7VTOPimbQRjD6e8NYxEB73EjM+AZ/QdlsJ5VeKoIkckq
	L+pcF3/d1M44i1jExh8kSj+/ekTgx0eIeiXRFmAI7lDvWx9eSW4QO6g6jhqbXmPtP1yfXHb5mDu7i
	modycer/lL08cGK+2zgcu/8bXql6MWWW8vtCamdGQ2aze8LFhimfH7E35rG3Tke2Ks80/IG2sq/0c
	WaouPL/Q==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xeCYm-000LvQ-1i;
	Thu, 17 Dec 2026 15:34:20 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xeCYm-000EYh-1H;
	Thu, 17 Dec 2026 15:34:20 +0100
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
Subject: Re: [PATCH v3 0/3] Add Vision Components MIPI Camera Module support
Date: Thu, 17 Dec 2026 15:34:18 +0100
Message-ID: <17105258.O9o76ZdvQC@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28214/Thu Dec 17 07:29:34 2026)

Hi Richard,

Am Donnerstag, 17. Dezember 2026, 13:20:51 Mitteleurop=C3=A4ische Normalzei=
t schrieb Richard Leitner:
> This series adds support for Vision Components MIPI camera modules by
> adding a device driver for the controller chip found on those modules.
>=20
> The controller is an I2C-accessible FPGA that provides three main
> functions for the attached image sensor:
>=20
>  - power sequencing and control of the module supply
>  - a fixed clock output used as the sensor input clock
>  - routing of I2C traffic between the host and the sensor
>=20
> The initial version of this driver was written by Laurent Pinchart and
> is available at: gitlab.com/ideasonboard/nxp/linux.git in the
> v7.0/sensors/vcmipi branch. Therefore I've added Laurent and me as a
> maintainer for this driver and left Laurent as MODULE_AUTHOR. If that's
> incorrect or not desired, please feel free to reach out! Thanks
>=20
> This series was tested using ov9282 camera modules from Vision
> Components. Those were flashed with different FPGA firmware versions and
> connected to an i.MX8MP SoC.
>=20
> Any feedback is warmly welcome.
>=20
> Thanks!
>=20
> Link: https://lore.kernel.org/all/20260728092856.GB1494774@killaraus.idea=
sonboard.com/
> Link: https://gitlab.com/ideasonboard/nxp/linux/-/commits/v7.0/sensors/vc=
mipi
> Signed-off-by: Richard Leitner <richard.leitner@linux.dev>

Thanks for the update. My remarks are dealt with. The FPGA and the sensor a=
re
both marked as used on the parent-i2c and on the vc-i2c bus.

=46or the whole series:
Acked-by: Alexander Stein <alexander.stein@ew.tq-group.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/MB=
a8MPxL + IMX327.

Thanks again and best regards
Alexander

> ---
> Changes in v3:
> - bindings: fix strict dt-check-style findings and example clock rate
> - vc-mipi.c: fix missing rollback on vc_mipi_regulator_enable() errors
> - vc-mipi.c: remove unneeded flash disable from vc_mipi_regulator_disable=
()
> - vc-mipi.c: take i2c parent functionality into account for i2c tunnel
> - vc-mipi.c: inherit the parents i2c quirks and apply max_read_len on top
> - vc-mipi.c: verify dts and i2c xfer against sensor i2c address from the =
ROM
> - vc-mipi.c: set vc-mipi-ctrl i2c parent to parent bus
> - Thanks to Alexander for the feedback!
> - Link to v2: https://patch.msgid.link/20261210-vc-mipi-ctrl-v2-0-3c9b6ee=
2c497@linux.dev
>=20
> Changes in v2:
> - vendor-prefixes: Fix alphabetical order
> - bindings: Rename downstream I2C node to i2c-tunnel and fix its bindings
> - bindings: Improve the description
> - vc-mipi.c: Simplify i2c-tunnel of child node parsing
> - vc-mipi.c: Change clk setup to devm_ helpers
> - vc-mipi.c: Let the regulator core switch vcc & get rid of runtime_pm
> - vc-mipi.c: Remove unneeded external flash trigger disable in vc_mipi_re=
gulator_disable
> - vc-mipi.c: Fix device node handling of i2c-tunnel
> - vc-mipi.c: Use devm_kasprintf() instead of fixed-len array for clk name
> - Thanks to Krzysztof, Laurent and Gyula for their feedback.
> - Link to v1: https://patch.msgid.link/20260915-vc-mipi-ctrl-v1-0-8a42b69=
3d889@linux.dev
>=20
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Mauro Carvalho Chehab <mchehab@kernel.org>
> To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> To: Richard Leitner <richard.leitner@linux.dev>
> Cc: Alexander Stein <alexander.stein@ew.tq-group.com>
> Cc: Gyula Kelemen <gyula.kelemen@advasolutions.com>
> Cc: Sakari Ailus <sakari.ailus@linux.intel.com>
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-media@vger.kernel.org
>=20
> ---
> Richard Leitner (3):
>       dt-bindings: vendor-prefixes: add Vision Components GmbH
>       dt-bindings: media: i2c: Add vision-components,mipi-module-controll=
er
>       media: i2c: vc-mipi: add Vision Components MIPI Module Controller
>=20
>  .../vision-components,mipi-module-controller.yaml  | 100 +++++
>  .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
>  MAINTAINERS                                        |   8 +
>  drivers/media/i2c/Kconfig                          |  14 +
>  drivers/media/i2c/Makefile                         |   1 +
>  drivers/media/i2c/vc-mipi.c                        | 486 +++++++++++++++=
++++++
>  6 files changed, 611 insertions(+)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20260903-vc-mipi-ctrl-6d442cefcc40
>=20
> Best regards,
> -- =20
> Richard Leitner <richard.leitner@linux.dev>
>=20
>=20
>=20


=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


