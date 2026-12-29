Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543114;
	b=psxko1uTQQoiVAue3/Ly7DIScmAeICN9JpMFJahZ84/2PaFuGcrQcpr+DM8YzzyWllyL
	 D18iuERYdp0O9CV3XZVIS23DRdaxbwselXCUJuKn1a5BlP/AdNNGwYTeK9T4U/Pi8G2aD
	 +/s/sSQzQh9usOvQadnYdCqTGrL1o+13SLcSN8w3C6pdQmd+yqG2I1g9O7Y4mTSq2aIUq
	 AlL/EP4So3dCTngy2yA/kpU1Kk4eA/T0wHh3YsplhUKi0pZ01rUkfcTfhnal6ItG76j6p
	 FOx/r3HUf7FR9nwnqzPK1rhSfhRo+ndcGoQQbtqXineRW70cyEDb1gpJe6kxYtlDpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=scjHvyd0wnHmuc/20eKIODvgzGrPQ91uuHTTiUOqYqU=;
	b=oqf8CTYjzBuf+RwPuCIgXtr1tLUazp608kvIhliQFym5WNSF9vFukln0q9C+gM5p5Xwg
	 ILKPVjRna3mixQ73juEB9K3ayLDrft7kJOfWN2YMGAdiLJeYbTG5qxTPn+0wyNli0dsiV
	 mBFgwekb2ut/MLZQSgLsBv/mviJwLCKaJ1FEDwpRvJq0nyo058ZF/UlCcY91aSk19iMA6
	 RGbxHGEJlEV4c5Jc85PSfBsxuivHyg1ifFcvJmezlRui85s3GereawZNqZ1OsdvQXsQXB
	 9yL1/zoOKoBpRrX8GpRUXnQthSoOb+YY8FTuct2WbWqubck1zqSmKaZPYqJGHLdK7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjwBJb+u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlbll04i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BE7606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjwBJb+u;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlbll04i
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kN5Z1538907
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=scjHvyd0wnHmuc/20eKIODvgzGrPQ91uuHT
	TiUOqYqU=; b=HjwBJb+uZWpV94OtVlmIjUO+zr9KJrF/mnV4rvLD/fdqZBEREWl
	/MdcwbYYrzd8kWhIjbMH1G1ZQoRpkKuVB3RemcWhQSLUH0w0pjlb3T+VZKl0/eFi
	RP809cOLuSoIQqIO9p3ckWojk/p0pup9pxaSkK6cydV20k4E4sWfIIXM8ZqwBDG2
	Yd/M03701S3W5zvluVVwRZQMwp9vHpUWvZ/UWIVnyOoj4UbeJ+WxvX7gU16WsuJC
	a3RtmJx8KAd13PcB93LmiZScg/WDNKMxm7SoYOVskcU2ZTtECJVATcaJM18h3ZDO
	zzxiM2r1lXTVQs7jxF0p4Az1vSmT+ptSNPQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2qpr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:18:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953314b4437so1194259585a.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 03:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543112; x=1799147912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=scjHvyd0wnHmuc/20eKIODvgzGrPQ91uuHTTiUOqYqU=;
        b=hlbll04iZuE9OiZ1x2YD3Pmb2wzyP0pSI5I5EgZ12tB4dw0PZdG8TGCtoUlVhAsLhj
         5592cuizzqE2/5J95hxMIOj5qeB7vklBinC7TzsPt8m74Eyv1aDwiJPe8YvevQr2GrCp
         uBiO7SjFdAuf/ze7dkiZQGyuK5rJy/gRabdv7Ch+3UZRrpvD85CtpxahGzfczpRjpE4D
         FOt89KpaK0weVajJRohckgg0QGCEjkypD34cTPW75IRuGm/iUscp3mEGUpbuhmDGA1p2
         6zOcVzl0YwLqln6+b4d++qnNf4KZ1Yj5UfketSF3KuQRhDenQtNNe2MBfG+8afv75tIc
         pkFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543112; x=1799147912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scjHvyd0wnHmuc/20eKIODvgzGrPQ91uuHTTiUOqYqU=;
        b=BG0NXSjbYf12wYtOmJsnhI0nOLxAjGR/uWwbeRHZcqMvqdXTONCNmE69+byRv6tEdB
         yBRJJ7YczjjaGWZX0CQLQKGSOIzcXsXsOxjjrPqkDnQIwlO1EtAO5PG7Z43ZhqEs3/do
         mg8slfpo9KShVymkcXvS8JgQDYvNf3049wU2pJKcLO2m6bcQeHvpq7gla39gtNY+0gk/
         ffqfMG3lMYoxaLVv/DvtZN4s0sdvo0nTnab8LNDfkMNHn2PjUbfvFxu0TqamD9HCRreA
         WRg7q8x5/qqS9QUUw9ZOiTov5OeE+wa48vgh4bqJCGD3OazMR2iDNmmWXVqoIeV5lX2P
         7wGw==
X-Forwarded-Encrypted: i=1; AL+hErFjhVz74Qv17/5kJA2wUBdTdmn1b2vKRibs2c/TfUbO5DOH/CuSso5qky4VzikjIsvEqaTSdlx/4qe9wA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiBxPVUIgvDIkMXfvAE04u+YHwaf94w+y8om40BUu1Djy4P3os
	eR2Pc7BXCp3oMJfi6Vij3huBU/dHowEBsg7FhmbpV+WSI9rA06Byhw5v9Gpc0uNkQ6HYmZKIkHb
	/3ZgRZaPBgzOFlpx1WQevE1IwijesIUhl5yxyNyx6sxD6OGP03DnLnJd/x5Pv2wwLPA==
X-Gm-Gg: AZFdTZdx2lTWn+GQTpy69G1x+kA6FA3sUqiE4m0dfONZeAQ2brDyHiFRKcKKCyl7iQx
	qcQrImR/QXODo0wnauNv9sK2F4yQ28oMDX1s3VyjQC/zCVHE2tTsFc/nLCfUvKtpzJdD7phl1Cq
	WN9bmStQUezhhFUg/N2/cc4r7+tErR1K6kBhUQf76iMAWm6dNQCoPMSqbGUPC0UDr1fCaj/yZG8
	eFVWbcx117aXxI81SeS+qQ12kifJzkArY1m5l9QADhsncv6DqlNP8UK7PozVTk8qODYf5kcqqRc
	K7uMUX/SKx2olJ0vo+mQ3DxZho2VMYlqEiPrcbeeGGEqnPPpQ4rOtfNfWhGyawOpqXhZIbCrDiw
	xGyxCUvB/Agpp8vM1LYcxcXTmfBLJ08idUmRsUMEMfTapDmZxMwqGpMMPS7iqBzWnd6O8aH+iHQ
	q5UrXslD+eqBk8mfTKX18mWNG2KylCKvF/VuE2VLHOjuBbQ0IY0j3oTec6u5WhXTioP9Xg8/OTu
	c36HezyU9KSGghDRIMps19i
X-Received: by 2002:a05:620a:c41:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9562c5d1a25mr4157186885a.68.1798543111931;
        Tue, 29 Dec 2026 03:18:31 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9562c5d1a25mr4157184285a.68.1798543111429;
        Tue, 29 Dec 2026 03:18:31 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm6113865a12.22.2026.12.29.03.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:18:29 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org,
        Fernando Rimoli <fernandorimoli11@gmail.com>
Subject: [PATCH] media: ipu-bridge: Unconditionally set "clock-noncontinuous" property
Date: Tue, 29 Dec 2026 12:18:27 +0100
Message-ID: <20261229111827.80763-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: IRmPCMz1QI465o2pb-b9rKumt2WyQHc0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX0seNAKYxH0h5
 rZegF9T/8zGSqdHSGleyEmnpOQeVlUUkJKBY+JOGt94QDwsaSypsip3Bu/6UOsGK/DaoU5KMbzA
 yrJIwS+Y8eJJjzO1KmFxF9JaCCWvq8c=
X-Proofpoint-GUID: IRmPCMz1QI465o2pb-b9rKumt2WyQHc0
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b339709 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=q3LJ6jmc_HkCQniUTZsA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfXzxJXL3l5NmY5
 s2cTuxf0HQ4gejTdMiFAc+NjpZKABSwyejAzz64up0Qzrv3VsS+f3vnIqlL3Da7VNag4+I+YW+y
 MFuFtiCzNJXQMUy72xTg6TSMuTniyLJ2AxrsimB8QDDG6awxb1ZM/TfIzIYuWrXtIXnPi4KtQhH
 5l6GxoltBhEsFx9YgsM5oLSRZjn3Rh+60BPubJPwJWoco1plDX2AzQVG4cXteMlTUihirNGxpSZ
 XQlUfefMLfrJKqukVPjM8iUSDLOaZipsfFrd9Pdd8xw7IrnEbd4ssApSamF6SyljBQYBQbQBbqQ
 PMEX1G3w7/s3nkN94sYCY0fd7p9DXPnBqMp0p4oLVpM2CaMvmviGUTRi4k2rjb4eEc39xWKBCC+
 LkLxsBPxD+fL7Sc2fcRS+B2sJv7cHI0AYUlNSrXlmVY/9+0jOcEMFb0uCqfxusRNlXdsJGXuiqY
 nQG3GvZXEJEf+8ZC4RQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290044

The current intersection of sensors listed in ipu-bridge.c and sensor
drivers check the V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK flag consists of:

1. ov5693
2. mt9m114

For the ov5693 it was already confirmed that it works fine with
a non-continuous clock on IPU3 and that it actually requires this on IPU6.
Testing on an Acer Iconia W4-820 with an ov5693 on atomisp/ISP2 shows that
using the non-continuous clock mode works fine there too.

Testing on an Asus T100TA tablet with a mt9m114 on atomisp/ISP2 shows that
things work fine there too.

So all ISPs/CSI-2 receivers / sensor combinations covered by the ipu-bridge
code work fine with non-continuous clock and non-continuous clock mode can
simply be always enabled.

Unconditionally enable non-continuous clock mode and drop all the extra
complexity around handling this.

Cc: Fernando Rimoli <fernandorimoli11@gmail.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/pci/intel/ipu-bridge.c | 54 ++--------------------------
 include/media/ipu-bridge.h           | 30 +++-------------
 2 files changed, 7 insertions(+), 77 deletions(-)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 2a38c4bd8c23..37ea443174de 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -8,7 +8,6 @@
 #include <linux/dmi.h>
 #include <linux/i2c.h>
 #include <linux/mei_cl_bus.h>
-#include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
@@ -50,14 +49,6 @@
  *
  * Please keep the list sorted by ACPI HID.
  */
-/* IPU6 variants whose CSI-2 receiver needs the ov5693 clock lane gated */
-static const u16 ipu6_ov5693_ncont_clk[] = {
-	PCI_DEVICE_ID_INTEL_IPU6,		/* Tiger Lake */
-	PCI_DEVICE_ID_INTEL_IPU6EP_ADLP,	/* Alder Lake-P */
-	PCI_DEVICE_ID_INTEL_IPU6EP_ADLN,	/* Alder Lake-N */
-	0
-};
-
 static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	/* GalaxyCore GC5035 */
 	IPU_SENSOR_CONFIG("GCTI5035", 2, 175200000, 422400000),
@@ -74,9 +65,6 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	/* GalaxyCore GC0310 */
 	IPU_SENSOR_CONFIG("INT0310", 1, 55692000),
 	/* Omnivision OV5693 */
-	IPU_SENSOR_CONFIG_MATCH_FL("INT33BE", ipu6_ov5693_ncont_clk,
-				   IPU_BR_FL_CSI2_CLK_NONCONTINUOUS,
-				   1, 419200000),
 	IPU_SENSOR_CONFIG("INT33BE", 1, 419200000),
 	/* Onsemi MT9M114 */
 	IPU_SENSOR_CONFIG("INT33F0", 1, 384000000),
@@ -118,9 +106,6 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	/* Omnivision OV5675 */
 	IPU_SENSOR_CONFIG("OVTI5675", 1, 450000000),
 	/* Omnivision OV5693 */
-	IPU_SENSOR_CONFIG_MATCH_FL("OVTI5693", ipu6_ov5693_ncont_clk,
-				   IPU_BR_FL_CSI2_CLK_NONCONTINUOUS,
-				   1, 419200000),
 	IPU_SENSOR_CONFIG("OVTI5693", 1, 419200000),
 	/* Omnivision OV8856 */
 	IPU_SENSOR_CONFIG("OVTI8856", 3, 180000000, 360000000, 720000000),
@@ -680,9 +665,8 @@ static void ipu_bridge_create_fwnode_properties(
 						     cfg->link_freqs,
 						     cfg->nr_link_freqs);
 
-	if (cfg->flags & IPU_BR_FL_CSI2_CLK_NONCONTINUOUS)
-		sensor->ep_properties[IPU_BRIDGE_NEXT_PROPERTY(i, EP_CLOCK_NONCONTINUOUS)] =
-			PROPERTY_ENTRY_BOOL(names->clock_noncontinuous);
+	sensor->ep_properties[IPU_BRIDGE_NEXT_PROPERTY(i, EP_CLOCK_NONCONTINUOUS)] =
+		PROPERTY_ENTRY_BOOL(names->clock_noncontinuous);
 
 	sensor->ipu_properties[0] = PROPERTY_ENTRY_U32_ARRAY_LEN(
 					sensor->prop_names.data_lanes,
@@ -1012,28 +996,8 @@ static int ipu_bridge_connect_sensor(const struct ipu_sensor_config *cfg,
 	return ret;
 }
 
-/*
- * Whether a sensor config applies to the IPU this bridge sits on. A config
- * listing PCI product IDs only applies to those IPUs.
- */
-static bool ipu_bridge_config_matches(const struct ipu_sensor_config *cfg,
-				      struct ipu_bridge *bridge)
-{
-	const u16 *id;
-
-	if (!cfg->pci_ids)
-		return true;
-
-	for (id = cfg->pci_ids; *id; id++)
-		if (*id == bridge->pci_id)
-			return true;
-
-	return false;
-}
-
 static int ipu_bridge_connect_sensors(struct ipu_bridge *bridge)
 {
-	const char *done_hid = NULL;
 	unsigned int i;
 	int ret;
 
@@ -1041,22 +1005,9 @@ static int ipu_bridge_connect_sensors(struct ipu_bridge *bridge)
 		const struct ipu_sensor_config *cfg =
 			&ipu_supported_sensors[i];
 
-		/*
-		 * Entries for one HID are adjacent, IPU-specific ones first,
-		 * so the generic entry is skipped once a specific one has
-		 * matched and the sensor is not connected twice.
-		 */
-		if (done_hid && !strcmp(cfg->hid, done_hid))
-			continue;
-
-		if (!ipu_bridge_config_matches(cfg, bridge))
-			continue;
-
 		ret = ipu_bridge_connect_sensor(cfg, bridge);
 		if (ret)
 			goto err_unregister_sensors;
-
-		done_hid = cfg->hid;
 	}
 
 	return 0;
@@ -1152,7 +1103,6 @@ int ipu_bridge_init(struct device *dev,
 		sizeof(bridge->ipu_node_name));
 	bridge->ipu_hid_node.name = bridge->ipu_node_name;
 	bridge->dev = dev;
-	bridge->pci_id = dev_is_pci(dev) ? to_pci_dev(dev)->device : 0;
 	bridge->parse_sensor_fwnode = parse_sensor_fwnode;
 
 	ret = software_node_register(&bridge->ipu_hid_node);
diff --git a/include/media/ipu-bridge.h b/include/media/ipu-bridge.h
index 3ef94c2b7678..5ae105e76f95 100644
--- a/include/media/ipu-bridge.h
+++ b/include/media/ipu-bridge.h
@@ -17,28 +17,13 @@
 #define IPU_SENSOR_ROTATION_NORMAL		0
 #define IPU_SENSOR_ROTATION_INVERTED		1
 
-/* Flags for struct ipu_sensor_config */
-/* The sensor's CSI-2 transmitter needs a non-continuous clock */
-#define IPU_BR_FL_CSI2_CLK_NONCONTINUOUS	BIT(0)
-
-/*
- * Sensor config specific to one or more IPUs, identified by their PCI product
- * IDs, with flags describing what the sensor needs there. Entries for one HID
- * must be adjacent in ipu_supported_sensors[], with the IPU-specific ones
- * before the generic one.
- */
-#define IPU_SENSOR_CONFIG_MATCH_FL(_HID, _IDS, _FLAGS, _NR, ...)	\
-	(const struct ipu_sensor_config) {				\
-		.hid = _HID,						\
-		.pci_ids = _IDS,					\
-		.flags = _FLAGS,					\
-		.nr_link_freqs = _NR,					\
-		.link_freqs = { __VA_ARGS__ }				\
+#define IPU_SENSOR_CONFIG(_HID, _NR, ...)	\
+	(const struct ipu_sensor_config) {	\
+		.hid = _HID,			\
+		.nr_link_freqs = _NR,		\
+		.link_freqs = { __VA_ARGS__ }	\
 	}
 
-#define IPU_SENSOR_CONFIG(_HID, _NR, ...)				\
-	IPU_SENSOR_CONFIG_MATCH_FL(_HID, NULL, 0, _NR, __VA_ARGS__)
-
 #define NODE_SENSOR(_HID, _PROPS)		\
 	(const struct software_node) {		\
 		.name = _HID,			\
@@ -149,9 +134,6 @@ struct ipu_node_names {
 
 struct ipu_sensor_config {
 	const char *hid;
-	/* Zero-terminated list of IPU PCI product IDs, NULL for any IPU */
-	const u16 *pci_ids;
-	const u32 flags;
 	const u8 nr_link_freqs;
 	const u64 link_freqs[MAX_NUM_LINK_FREQS];
 };
@@ -197,8 +179,6 @@ typedef int (*ipu_parse_sensor_fwnode_t)(struct acpi_device *adev,
 
 struct ipu_bridge {
 	struct device *dev;
-	/* PCI product ID of the IPU, 0 if it is not a PCI device */
-	u16 pci_id;
 	ipu_parse_sensor_fwnode_t parse_sensor_fwnode;
 	char ipu_node_name[ACPI_ID_LEN];
 	struct software_node ipu_hid_node;
-- 
2.56.1

