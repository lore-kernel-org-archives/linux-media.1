Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.216.25.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108539;
	b=swluRfD/kQVw5LxUhRfShtN44wrZshSr1w68hfvct4R0OZs+pWFNAsRZf6rSju8mIZhR
	 7oCLiYI+Pv4TMySt18pbru9IzbKJWecIjs4VjBwruHyIhpxODfRyrMjki2qKZEPROMGcq
	 29sTU3VlVAd2uQnQepvgSm6U71X1NjoGUj6XZFKW6p5IvYbuI6dyWQ24EfZAEr3BXvtx2
	 IV+ZMZitBi7ta063SfmctyundJ2p5T57G76XUPTVWN3oD5NspOfujyANqsNB4okzPa34h
	 hePUD74TnNJoAJqnS5StSgfBAWv/XorCda3tNCh/J2LbseyZYBxjW3fMUMgOtWi1LvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108539;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8STCTKSyJst2d/0XGitwVkTX8A3eKcwcWjcgPDfBFx4=;
	b=495/ViL5lneRBRtuY6AToNzaX9V63JpFDszztLjtX+rQNI/Q9/l4mJ/+nb4ErBo5n283
	 WVGWdnh5dbyb6AGobA8OfxJB1zr69y5FfuWVLmKWr1ghgVKyrie+DrdhmPFWpeU4OfZZ/
	 x+lrm201FVt6ucLDGPcO1Al6kYWo6u6eNu0KFkQjENYp0piwcPo5RstFSkf0nQaOMp9/3
	 LU7BWMSqdx6RzVW9rSfFyfB/+Xfk9qnqvhiUT98/B99Ie9dkW7hq8+2uSWnz0+2toO6nT
	 eAE4SqrMYST60082Iua8sdcUsLgzcBxdqX4ec0FM2+fg167t0rnQeFMjhZsr3A7Gg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=preining.info;
	spf=pass smtp.mailfrom=preining.info;
	dkim=pass header.d=preining.info header.i=@preining.info header.a=rsa-sha256 header.s=201909 header.b=US9cLhnQ;
	arc=none smtp.remote-ip=95.216.25.247
Received: from hz.preining.info (hz.preining.info [95.216.25.247])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC19C606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 20:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC19C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=preining.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=preining.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=preining.info header.i=@preining.info header.a=rsa-sha256 header.s=201909 header.b=US9cLhnQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=preining.info; s=201909; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8STCTKSyJst2d/0XGitwVkTX8A3eKcwcWjcgPDfBFx4=; b=US9cLhnQL0ZPljis9OFs8e4Eg6
	jIq5yoTzU2GbrazxOV8Q7H7ey95TDt9gCsNaGI/TbHIgctZ0KojKtVapqdq6Gg6I5YIEUgV++AHRo
	Pru1u/yNT4YWM14oa3RSumQeLRk7EPZM//raoy67mUQg696ALrD09X3oWVt4yFTWcYyNXaPDUDrPY
	NtVllEG51/Fjr4Mn1ImANhEpLUx+OXtBjFrHzdKJaE69CuRC5JQGwAda54fI0KU13RuT/hZ3spxEw
	yK6k6/H6979sIyWcxdrABS35kdlIe0KChgRvfjEYNTab/fHQAElczK7jW01gPdNqndH/8bshqxsYS
	V6OpDUtQ==;
Received: from 078132089207.public.t-mobile.at ([78.132.89.207] helo=burischnitzel.preining.info)
	by hz.preining.info with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <norbert@preining.info>)
	id 1xcU1G-000Rvt-2l;
	Sat, 12 Dec 2026 20:48:38 +0000
Received: by burischnitzel.preining.info (Postfix, from userid 1000)
	id 4670822E24E5; Sat, 12 Dec 2026 21:48:37 +0100 (CET)
From: Norbert Preining <norbert@preining.info>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	Antti Laakso <antti.laakso@linux.intel.com>,
	"Sapre, Sarang" <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>,
	Norbert Preining <norbert@preining.info>
Subject: [PATCH] media: ipu6: Fix firmware re-authentication on system resume
Date: Sat, 12 Dec 2026 21:48:37 +0100
Message-ID: <20261212204837.91246-1-norbert@preining.info>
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

After a system suspend the IPU6 firmware is not authenticated again, and
capturing fails until the next reboot:

  intel_ipu6_isys.isys intel_ipu6.isys.40: isys port open ready failed 0
  intel_ipu6_isys.isys intel_ipu6.isys.40: Device close failure: -16

ipu6_resume() calls pm_runtime_resume_and_get() on the psys auxiliary
device before authenticating, and this fails on every resume:

  auxiliary intel_ipu6.psys.40: Failed to get runtime PM

ipu6_resume() then returns before calling ipu6_buttress_authenticate().

The psys device has no driver, the auxiliary bus has no PM callbacks and
the IPU6 bus PM domain only has runtime PM callbacks, so the PM core sets
power.no_pm_callbacks for it. As psys is runtime suspended when the
system suspends, it takes the direct_complete path: device_suspend()
disables its runtime PM, and only its own device_resume() enables it
again. That runs after the resume callback of the IPU6 PCI device, an
ancestor of psys, so runtime PM of psys is still disabled when
ipu6_resume() tries to resume it.

Set DPM_FLAG_NO_DIRECT_COMPLETE for psys. Its runtime PM is then only
disabled between the suspend_late and resume_early phases, and is
available in ipu6_resume().

Also initialise the psys MMU hardware around the authentication, as
ipu6_pci_probe() does: the CSE loads the firmware through it, and its
state is lost when the IPU6 is powered off during system suspend. While
at it, print the error code when resuming psys fails.

The problem was analysed and this patch was written with the help of an
AI coding assistant (Claude Code with Claude Opus 5.5), starting from the
symptom and working through the kernel logs, the IPU6 driver and the PM
core sources, and testing on the hardware described below the cut.

Link: https://github.com/intel/ipu6-drivers/issues/465
Fixes: 25fedc021985 ("media: intel/ipu6: add Intel IPU6 PCI device driver")
Cc: stable@vger.kernel.org
Signed-off-by: Norbert Preining <norbert@preining.info>
---
Tested on a Lenovo ThinkPad X1 Carbon Gen 10 (IPU6 8086:465d, OV2740
behind an LJCA USB bridge) with v7.3.8 and deep (S3) suspend. Without
this patch every resume logs "Failed to get runtime PM", and capture
fails until reboot. With it, the resume logs "CSE authenticate_run
done", and capture works: frames captured after one suspend cycle, and
a video call in a browser.

Only the combination of both changes was tested. Whether the MMU
initialisation is needed is derived from the probe() sequence, not from
a test of the direct_complete change alone. Not tested: s2idle,
hibernation, other IPU6 variants, and the patch on the media tree
itself; it applies to media next with offsets only, and ipu6_resume()
and the psys setup are unchanged there compared to v7.3.8.

On this machine the camera also needs a fix for the LJCA USB bridge
driver, which has no reset_resume callback and is force-unbound on
resume. That is a separate issue and not addressed here.

 drivers/media/pci/intel/ipu6/ipu6.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6.c b/drivers/media/pci/intel/ipu6/ipu6.c
index b20088a..8142c2f 100644
--- a/drivers/media/pci/intel/ipu6/ipu6.c
+++ b/drivers/media/pci/intel/ipu6/ipu6.c
@@ -497,6 +497,15 @@ ipu6_psys_init(struct pci_dev *pdev, struct device *parent,
 
 	psys_adev->mmu->dev = &psys_adev->auxdev.dev;
 
+	/*
+	 * psys has no driver and no system sleep callbacks, so the PM core
+	 * would use direct_complete for it and keep its runtime PM disabled
+	 * until after ipu6_resume(), which needs it to authenticate the
+	 * firmware again.
+	 */
+	dev_pm_set_driver_flags(&psys_adev->auxdev.dev,
+				DPM_FLAG_NO_DIRECT_COMPLETE);
+
 	ret = ipu6_bus_add_device(psys_adev);
 	if (ret)
 		return ERR_PTR(ret);
@@ -962,11 +971,17 @@ static int ipu6_resume(struct device *dev)
 
 	ret = pm_runtime_resume_and_get(&isp->psys->auxdev.dev);
 	if (ret < 0) {
-		dev_err(&isp->psys->auxdev.dev, "Failed to get runtime PM\n");
+		dev_err(&isp->psys->auxdev.dev, "Failed to get runtime PM: %d\n",
+			ret);
 		return 0;
 	}
 
-	ret = ipu6_buttress_authenticate(isp);
+	/* As in probe(): the CSE loads the firmware through the psys MMU */
+	ret = ipu6_mmu_hw_init(isp->psys->mmu);
+	if (!ret) {
+		ret = ipu6_buttress_authenticate(isp);
+		ipu6_mmu_hw_cleanup(isp->psys->mmu);
+	}
 	if (ret)
 		dev_err(&isp->pdev->dev, "FW authentication failed(%d)\n", ret);
 

base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
-- 
2.56.1
