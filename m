Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464747;
	b=SERtNhOkPjt/wexsZdcTEldKLE+ldq8i0Z6l8OAnXpkKKSfuT5B7Ctb4VpEtrRLoBqXq
	 MYZvFOIRG6E+dQ2CODof5LesjJmaxPUlh6GvM8fBSjxBPKL0ZigjfQonzoLwaYfqEgZPd
	 7W0HmmorpwhKjCwnZytXcOCBm/CVzMD+Md6ork+Ab+yHMYx9bBfqfe5MoLh7nnJBOGro6
	 2reKRgSGsLTIEmawtZZ3J24sx0MkWyQqLwjLjW1dg0s4E82qkYDjqxcNoQYHKSGxCH0hS
	 fZWfNSl9+pYLdhxDy8qtcYR6AA68FwnKV08HFVX+TjQ2BCJ/p7fn2iUysqqSTXHSVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464747;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gMqeLEEoK5KOYZLfmuJJgpI18Nd5MJZ4wwq0Qx48elo=;
	b=wvlaJhNIdZyLZuKnT7wnU/W3rDeFysMgwFhfe9niuqdimlqzzCEmCKssO59PxLPBlvZA
	 zGYhJbWIW06GrEpJx0U4Rq2YK1bkK7aY64QoQ9Qr/oLiCaS3phsuldJ42wEwsmgBRZbxJ
	 lMLkOYWtbkqQx6yGt1oFtkZetCfW6IUtVs0DyxI0Ad5Wpoi4w/xcxuv6Pi5QCIFRDKZJS
	 MmNvKIEsY4dzocFj8+FuGJq10M96w+uqRNiP0affOX2BNiBhTWXxfGYgTX93B+WJEOKWL
	 V4sQehoQcSIGdMMmkDr4KFN1m0gAk9dH4XVfCP8f+mYjCuLXQxuC+VNzDqiVLQpVAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ztmt.nl;
	spf=pass smtp.mailfrom=ztmt.nl;
	dkim=pass header.d=ztmt.nl header.i=@ztmt.nl header.a=rsa-sha256 header.s=protonmail header.b=RL2hNCEe;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8526F606A31F;
	Mon, 28 Dec 2026 13:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8526F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ztmt.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ztmt.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ztmt.nl header.i=@ztmt.nl header.a=rsa-sha256 header.s=protonmail header.b=RL2hNCEe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ztmt.nl;
	s=protonmail; t=1798464744; x=1798723944;
	bh=gMqeLEEoK5KOYZLfmuJJgpI18Nd5MJZ4wwq0Qx48elo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RL2hNCEeQuJy5JlwgpsWt9iGr4y210VDGm+U3kEeJ/areGhgQeFmkBgqWrOKUHveM
	 0sCpeglKcd0bOGa1lzoujDK2kGXfIFCOaiu/9Mf6LGqOsRmhRqwQCYxVRSMkiv2Dr0
	 NOSum/zwAX6p3S6H+yOrlMqgLIMd/x75EtBP1+sFB4cUFnzdFB5V5pirRrBILRfNVI
	 q7CRbbc5ZmKKnZhPpHfAjWDKsvHCvTTi3wLoj3qv4j949IYDdTR5BqDmimv1QofVvc
	 GEsR16ET4Z0y3I4Gn5j8mmia21YQSuDzSsNX0eOk4zcAkjKqX6NLIqTGoLsQl3r172
	 Sfez5dbhsX+Fg==
Date: Mon, 28 Dec 2026 13:32:19 +0000
To: Sakari Ailus <sakari.ailus@linux.intel.com>
From: Hielke Kramer <h.kramer@ztmt.nl>
Cc: Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, Lixu Zhang <lixu.zhang@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Johan Hovold <johan@kernel.org>, Brian Helba <brian.helba@kitware.com>, linux-media@vger.kernel.org, linux-usb@vger.kernel.org
Subject: [PATCH 1/2] media: ipu-bridge: Reattach software nodes to re-created devices
Message-ID: <20261228133212.262489-2-h.kramer@ztmt.nl>
In-Reply-To: <20261228133212.262489-1-h.kramer@ztmt.nl>
References: <20261228133212.262489-1-h.kramer@ztmt.nl>
Feedback-ID: 96451309:user:proton
X-Pm-Message-ID: 06450ce056374163d702db4615799c3909734969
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
Content-Transfer-Encoding: quoted-printable

On the Dell XPS 13 9320 the ov01a10 sensor and the IVSC sit behind the
Intel LJCA USB bridge. When resuming from hibernation, the USB core
resets the LJCA device and, as usb-ljca has no .reset_resume() callback,
unbinds and rebinds it. That removes and re-creates all devices behind
it, including the I2C device of the sensor and the MEI client devices of
the IVSC.

ipu-bridge sets up its software nodes only the first time it is called:

- The software node of the sensor is made the secondary fwnode of the
  ACPI node of the sensor. Removing the I2C device unbinds its ACPI
  companion, which clears that secondary fwnode.
- The IVSC software node is set as the secondary fwnode of the IVSC CSI
  MEI client device. The re-created device doesn't have one.

mei-csi then fails to probe ("mei-csi probed without device fwnode!"),
and the camera is gone until the next reboot.

mei-csi calls ipu_bridge_init() from its probe function. If the bridge
has been set up already, find the re-created devices and attach the
software nodes to them again. Keep a list of the bridges to find the
bridge that belongs to the IPU device.

This relies on commit 071bbeab6aad ("software node: fix unbalanced
reference counting") and commit ff4e64e69415 ("software node: ignore
primary nodes in device_remove_software_node()"). Without those, removing
the I2C device of the sensor or the IVSC CSI device drops a reference to
a software node that was never taken, and the software node is freed
after a few hibernation cycles. For that reason, this has no Fixes tag:
it must not be backported to kernels without those commits.

Reported-by: Brian Helba <brian.helba@kitware.com>
Closes: https://lore.kernel.org/linux-usb/CAPwbRufPfXvUzy9qzrf52Jj2gnA3X_MW=
esDGu0nnh9CZexFQng@mail.gmail.com/
Signed-off-by: Hielke Kramer <h.kramer@ztmt.nl>
---
 drivers/media/pci/intel/ipu-bridge.c | 109 ++++++++++++++++++++++++++-
 include/media/ipu-bridge.h           |   1 +
 2 files changed, 109 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel=
/ipu-bridge.c
index 2a38c4bd8..c42f76d0f 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -1127,6 +1127,110 @@ EXPORT_SYMBOL_NS_GPL(ipu_bridge_get_ipu6, "INTEL_IP=
U_BRIDGE");
=20
 static DEFINE_MUTEX(ipu_bridge_mutex);
=20
+/* Bridges set up by ipu_bridge_init(), protected by ipu_bridge_mutex */
+static LIST_HEAD(ipu_bridges);
+
+static struct ipu_bridge *ipu_bridge_find(struct device *dev)
+{
+=09struct fwnode_handle *fwnode =3D dev_fwnode(dev);
+=09struct fwnode_handle *ipu_fwnode;
+=09struct ipu_bridge *bridge;
+
+=09list_for_each_entry(bridge, &ipu_bridges, list) {
+=09=09ipu_fwnode =3D software_node_fwnode(&bridge->ipu_hid_node);
+=09=09if (fwnode =3D=3D ipu_fwnode ||
+=09=09    (!IS_ERR_OR_NULL(fwnode) && fwnode->secondary =3D=3D ipu_fwnode)=
)
+=09=09=09return bridge;
+=09}
+
+=09return NULL;
+}
+
+static void ipu_bridge_reattach_sensor(struct device *dev,
+=09=09=09=09       struct ipu_sensor *sensor)
+{
+=09struct fwnode_handle *primary =3D acpi_fwnode_handle(sensor->adev);
+=09struct fwnode_handle *fwnode;
+
+=09if (primary->secondary)
+=09=09return;
+
+=09fwnode =3D software_node_fwnode(&sensor->swnodes[SWNODE_SENSOR_HID]);
+=09if (!fwnode)
+=09=09return;
+
+=09/*
+=09 * As in ipu_bridge_connect_sensor(), only set the secondary pointer of
+=09 * the ACPI node, not the one of the software node. That way
+=09 * device_remove_software_node() leaves the software node alone when
+=09 * the sensor device is removed: it was not added to the device with
+=09 * device_add_software_node().
+=09 */
+=09primary->secondary =3D fwnode;
+=09dev_info(dev, "reattached fwnode to %s\n", acpi_dev_name(sensor->adev))=
;
+}
+
+static void ipu_bridge_reattach_ivsc(struct device *dev,
+=09=09=09=09     struct ipu_sensor *sensor)
+{
+=09struct device *csi_dev;
+
+=09if (!sensor->csi_dev)
+=09=09return;
+
+=09/*
+=09 * Look the device up on its bus by name: when it is being probed, it
+=09 * is not yet on the list of children of its parent.
+=09 */
+=09csi_dev =3D bus_find_device_by_name(sensor->csi_dev->bus, NULL,
+=09=09=09=09=09  dev_name(sensor->csi_dev));
+=09if (!csi_dev)
+=09=09return;
+
+=09if (csi_dev =3D=3D sensor->csi_dev || dev_fwnode(csi_dev) ||
+=09    ACPI_COMPANION(csi_dev->parent) !=3D sensor->ivsc_adev) {
+=09=09put_device(csi_dev);
+=09=09return;
+=09}
+
+=09put_device(sensor->csi_dev);
+=09sensor->csi_dev =3D csi_dev;
+
+=09if (ipu_bridge_instantiate_ivsc(sensor))
+=09=09dev_warn(dev, "failed to reattach fwnode to %s\n",
+=09=09=09 dev_name(csi_dev));
+=09else
+=09=09dev_info(dev, "reattached fwnode to %s\n", dev_name(csi_dev));
+}
+
+/*
+ * On some platforms the sensor and the IVSC sit behind the LJCA USB adapt=
er.
+ * When that adapter is unbound and bound again (e.g. because it was reset
+ * while resuming from hibernation), all of its children are removed and
+ * created again:
+ *
+ * - Removing the sensor's I2C device unbinds its ACPI companion, which cl=
ears
+ *   the secondary fwnode (our software node) of the ACPI node.
+ * - The IVSC CSI device is a MEI client device. The new one lacks the sof=
tware
+ *   node that was assigned to the original one.
+ *
+ * Either way the camera is gone until reboot. mei-csi calls ipu_bridge_in=
it()
+ * from its probe, so attach the software nodes again here.
+ */
+static void ipu_bridge_reattach(struct device *dev)
+{
+=09struct ipu_bridge *bridge =3D ipu_bridge_find(dev);
+=09unsigned int i;
+
+=09if (!bridge)
+=09=09return;
+
+=09for (i =3D 0; i < bridge->n_sensors; i++) {
+=09=09ipu_bridge_reattach_sensor(dev, &bridge->sensors[i]);
+=09=09ipu_bridge_reattach_ivsc(dev, &bridge->sensors[i]);
+=09}
+}
+
 int ipu_bridge_init(struct device *dev,
 =09=09    ipu_parse_sensor_fwnode_t parse_sensor_fwnode)
 {
@@ -1137,8 +1241,10 @@ int ipu_bridge_init(struct device *dev,
=20
 =09guard(mutex)(&ipu_bridge_mutex);
=20
-=09if (!ipu_bridge_check_fwnode_graph(dev_fwnode(dev)))
+=09if (!ipu_bridge_check_fwnode_graph(dev_fwnode(dev))) {
+=09=09ipu_bridge_reattach(dev);
 =09=09return 0;
+=09}
=20
 =09if (!ipu_bridge_ivsc_is_ready())
 =09=09return dev_err_probe(dev, -EPROBE_DEFER,
@@ -1185,6 +1291,7 @@ int ipu_bridge_init(struct device *dev,
 =09}
=20
 =09set_secondary_fwnode(dev, fwnode);
+=09list_add_tail(&bridge->list, &ipu_bridges);
=20
 =09return 0;
=20
diff --git a/include/media/ipu-bridge.h b/include/media/ipu-bridge.h
index 3ef94c2b7..e0fbe7c02 100644
--- a/include/media/ipu-bridge.h
+++ b/include/media/ipu-bridge.h
@@ -196,6 +196,7 @@ typedef int (*ipu_parse_sensor_fwnode_t)(struct acpi_de=
vice *adev,
 =09=09=09=09=09 struct ipu_sensor *sensor);
=20
 struct ipu_bridge {
+=09struct list_head list;
 =09struct device *dev;
 =09/* PCI product ID of the IPU, 0 if it is not a PCI device */
 =09u16 pci_id;
--=20
2.53.0


