Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082527;
	b=Zweb1Ut/hfJ1mv8gKm9VWXNZ5GoHbJDMfirmKE1FDgefY3TmnONTMCIunyM1UmLOkEuR
	 rjQ/kr6AQJ7ns7xfycw1FfEQQ6JPZLvkTh5gvKfDFhpRZHhs+6nvb7pGbICOHmzfUGTXN
	 hNSuLLap3/LLH5p5uKoBEitVh6srflWaSABzFU4fQK0VjYV1ebD3arBz/zNrJYqrZtNLm
	 Q5jzqHXvI4cyo+DBgUgJHSDgU4n5PJf9NN1/7x6h4lry310qZqlu2M7/yY+YIYfDxkyPO
	 hMYlhGEslb5nOJ0yAa/J2vVVgTkHyTW8PoCh46O5YfGNH3TvjRbV1jn1Btf9Zg+Pmpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082527;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tzKuq+EnXWSzbMII2VEDWwTfGs1gr5BLvr4NT0BiHR4=;
	b=oBWkM9mgvCXkN6fjOSi6DA6/y28818aG+SmgatHoKnO53FGzDW0KvqMMcEsQTPu7ZjlH
	 D5AXSDZI2KMAMMC3KKhmNrPw3Y3QCfdDEdDuLFCx5j0QlJuVC6prKSSBrHrek9NcShxqX
	 4N8hNuRCpc/b83CpNq+P2gRHzdHP3j9loHV+mYBvaGyLRH9ith2UTX5z+gtx4IJ2W2F2o
	 RPsST54ADO7z2wWVPDC8qUTlC9QhEcgZLf6dEJu5rFpZpErFd2FhV3c0eDROCTF2sRi7K
	 lz/7L/nz+4F8t20dVEzV9CeKPvfA3UovESZ8pA2bG8RVzm7g0Xee5X8MASZhk5y6z+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V37E8p+p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B26606A31A;
	Thu, 24 Dec 2026 03:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V37E8p+p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082527;
	b=lPZdKILjE6FbbZOToQQ5zSlWmQiSqxBWANKED5wP+08Wmtc7W7GAywWacyg9jXog388E
	 G5wqPlK0bs0YZQIGKaRplEBroUiGHQFNCulv2GA+E1Qb7JSuFBYBTKddj+5GE2gcosRrn
	 ehVvK3umZ76i1osFhGsQ1J2ceHfNBWf/vTYauQfDyLowwwbyjas05RKNkapuLotpLXo3t
	 Qxd6FExh6oX+/cxjy+2PXXszDkj6RXRZBOtXiOZSjQnflQo9VWI3pLl6A+ioHy9UNXjPm
	 TyT4N8FfHmksIAq+kDmEeBQL+2p/PGA8hxzq9WiPBhQ75cZlG8PfcGpZySe05tXgn+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082527;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tzKuq+EnXWSzbMII2VEDWwTfGs1gr5BLvr4NT0BiHR4=;
	b=sZWGXUg6SLDlhbfEb9UHceNnwvn8d7HWgOXe39POxWA8Dt7ysdf6L7bpWb9zLS2a4cO2
	 HQg5/rDKiYoFxe59wyRh4osK6fJhaFnxc5It5EO8N/W/841rw69sIeNG7VahXgTmOP1Ea
	 nN8tH/9eebRgUBVr7WLiLKUWuTdbzSO5ZzmDlJmQrT5UhYyJDVbjNzo8AXKTanKFcq8gx
	 hSzScQakGsO9uQYmolLJuLPVqkW3zvnubHYs8IsCLTtZFiEKv3DFN4AIsvfHuVRDT3vIW
	 LO++sTXV0v14tUVRLzs7JLLRd4MowGSv/w8PFtey0Ldex7BMzM5Yb+WzmeGQp0sUTxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE36D1F000DB;
	Thu, 24 Dec 2026 03:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082527;
	bh=tzKuq+EnXWSzbMII2VEDWwTfGs1gr5BLvr4NT0BiHR4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=V37E8p+ph5o990xt20bod1MFg+32rS4mZqTRrWF1wT+pdoSBW2CKhCZkLNJvKrCrz
	 ikmu16syWZ7klLsJmHKngsuXpqbZtBj9fIbzE+FBv1Z4kCFYstcstPpweCUzM7eHNq
	 IwpzblZxgotwm+/Olo368FYrrwwPuE3nk+zI9IBrB1yZDns8M4cXj5bfKeyj8JXGep
	 xdW1agEM1GNeRA/y+PcCrrX8bYI47swKeFPqC9ilJ3KVwylgpTgckzoz5x0++/b7Wl
	 6gBr+3xK2fH/DrdL4kQq/a/zG8c4keJ21wjHKAi8UAAootEK60yApHRKhv6ijvXUlK
	 otjhzZRSmeOzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A73A572DE;
	Thu, 24 Dec 2026 03:22:06 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH v2 0/3] media: qcom: camss: Interconnect votes for SDM845
Date: Thu, 24 Dec 2026 03:22:04 +0000
Message-Id: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32PwQ6CMAyGX4XsbHWbCMST72E4bF2RmTDMigRDe
 Hc3vHv8mr9f/66CKXpicS1WEWn27MeQQB8Kgb0JDwLvEgstdaWU1mBLQDMwA7uhKS/gEUG5El2
 DZ0JVi7T5itT5Zbfe2x/z2z4Jp6zKCWuYwEYTsM+jjKdAywT7Ha1VDvWepzF+9m6zyrL/NWYFE
 mRVK+rqWnZO3iik945+FO22bV8+FifW7AAAAA==
X-Change-ID: 20261122-b4-camss-sdm845-icc-1d4cd8c3ec17
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082525; l=2621;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=DnL94imd+VYIuU5INjzxn2cSJVZlHyaw1Q5MJda5MTo=;
 b=DblAyksucFh4KHKenqWCAJHHXsnZzxLm7WfO2Hwowq7Mpu2Pjt/+alTLgKxmOM9EZ4VfQoCoX
 CTG4n6n2TbOAGie5qgNy4I67RQu5yG+ZzfDRaY19dKRzU4IFUssF4J4
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

CAMSS on SDM845 declares no interconnect paths, so it never votes for
memory bandwidth and runs on whatever the display happens to hold. With
the display off, capture stalls: on a OnePlus 6T, 8 of 10 1080p
captures stopped after 0-1 frames, against 10 of 10 complete with the
display on.

Patch 1 allows the four paths in the binding, patch 2 gives the driver
a bandwidth table for SDM845, and patch 3 adds the paths to sdm845.dtsi.

Patches 1 and 2 are for the media tree and patch 3 for the Qualcomm
tree. The driver gets a NULL path, and so no votes, from a device tree
without the paths, so patch 2 is safe on its own; patch 3 needs patch 1
for dtbs_check.

Tested on a OnePlus 6T on v7.4-rc3, with an out-of-tree IMX519 driver
and sensor nodes: with the display off, 10 of 10 captures of 100 frames
complete through VFE0 and 10 of 10 through VFE1, with no camss errors,
and the camss bandwidth requests go from zero to non-zero while
streaming and back to zero after. With votes on all four paths the same
captures complete, and the aggregate EBI1 vote while streaming is
4434304 kB/s instead of 2337152 kB/s. VFE_LITE and db845c were not
tested. On next-20261221, dt_binding_check, dtbs_check and a W=1 build
of camss add no warnings.

---
Changes in v2:
- Use the QCOM_ICC_TAG_ACTIVE_ONLY and QCOM_ICC_TAG_ALWAYS defines in the
  binding example and in sdm845.dtsi, as the sm6150 binding and
  talos.dtsi do (Bryan)
- Move icc_res_845 next to the other SDM845 tables and drop its comment
- Vote only on the AHB path and the first HF port, as sm6150 and sc7280
  do: capture through VFE0 and VFE1 needs no more, and votes on all four
  paths doubled the DDR bandwidth CAMSS asked for while streaming
- Move the test results from the commit messages to this letter
- Rebase on next-20261221
- Sent under my real name; v1 went out as EMCP333
- Link to v1: https://lore.kernel.org/r/20261122-b4-camss-sdm845-icc-v1-0-0671ef770fd0@enser.io

---
Erik Peterson (3):
      dt-bindings: media: qcom,sdm845-camss: Add interconnects
      media: qcom: camss: Vote interconnect bandwidth on SDM845
      arm64: dts: qcom: sdm845: Add CAMSS interconnects

 .../bindings/media/qcom,sdm845-camss.yaml          | 25 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 13 +++++++++++
 drivers/media/platform/qcom/camss/camss.c          | 15 +++++++++++++
 3 files changed, 53 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261122-b4-camss-sdm845-icc-1d4cd8c3ec17

Best regards,
--  
Erik Peterson <emcp@enser.io>


