Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903921;
	b=4tUkjSeMt2FwOZRv7QpgS1cogAZvT9RIRXQsoZ1ZRELpswGKcdZo7BXbrLSAYLzwAP31
	 X203PN8UgBDgmorT7E6Rtz/VyuwlX4VqMBnzljM/MerPj4cFA5rMFMMqipOk+r0e/FbWQ
	 qezn7iCcDHAq1ife2lagiKAPAhd8znsjEn9wbs1RZMRKUkQpsmervu7uX4tcNX5OAlB+M
	 dWeH+qqYR0D35pfjsMit7TxoDup/U9iR1R2b2qaTMb38inqAQjpLnR/rZP44m5T6/jkO9
	 10sHdkxAaoqVFdtTuxaM19ntnXr8mggbBWgTEEqFxUfbmsvCnOY3sSuLshsnmA80Z/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903921;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=B+33eKPIcWGiV1u/O5nlVwBLQ46IHrJCz2I0y+zGgXA=;
	b=vOv6jg7MI+5Wo2VWwHrDpG2RKO2B/daGQkNxcX4XML0NJ/OsqAw8hqQbKGTYRKa9evO4
	 0Hk7vAOiS9E1K1cTpAehJAlTx5D4oM/IDBm1OBcX7CFi4+E7CuLFIYdguPPqfoqOvP4lE
	 a5cPYPJD6sBucUxyAh/izqbLUNIdqZGNBUaZLu/tL7SNe6QnQoD541AdYY9Aj04wRMBRX
	 2CZQ/wJwjK4o5uzke+UP5ydBsfKSogeJ1we/xd+9g8NF9x9g3srKfDv4i7mllF1In/QDD
	 bL787v6tq//E8O/D28SzlR2PgyrJVF3JfvcORKrCnFDMULGu+kTQgRRdXealx2IQw1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=m3giUO67;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZDY9OARq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7C1606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=m3giUO67;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZDY9OARq
Date: Thu, 10 Dec 2026 11:58:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903918;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B+33eKPIcWGiV1u/O5nlVwBLQ46IHrJCz2I0y+zGgXA=;
	b=m3giUO67sH/3q8OMfLN2g2dzvEMmqmIPlkJMNazv//TSINRbeWDz1xnH532J8jlmaw0Ftg
	MJRWhhJBF1CP6Tch1JdjoQoJN9clDO737j34smh5MeXzzm0fHA3gQzGrlT+GV4wPfZv3j3
	qqFV6EqWYsK8wip37RgtQuZs+D0ff3dZYdWqUWwDUImmI86aYBC9kOvKRb4zEeOyof+5a5
	7b8tG19AlgGyGgL4gliJuU/Cqz7KN+Y48GRIwwUhN/RWhB/PeBt1bP6ASED4t8ljY0+3Js
	KeivaUh873ocZwvwg08FuG+D4yTZjZLFCdcPfA8pfz6BrrCS/jH1+YVE4XfeOg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903918;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B+33eKPIcWGiV1u/O5nlVwBLQ46IHrJCz2I0y+zGgXA=;
	b=ZDY9OARqfhSOCbpIlYXO8h1ByjnV2MRvwinRKSq8r+Hc45OGmHi2nel0NX7svc06pyHTK/
	xZdj2+0mk3LvGICg==
From: "thermal-bot for Danny Kaehn" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] Documentation: ACPI: Add Silicon Labs
 CP2112 enumeration document
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Danny Kaehn <danny.kaehn@plexus.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261201-cp2112-docs-v1-2-92156113ac84@plexus.com>
References: <20261201-cp2112-docs-v1-2-92156113ac84@plexus.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690391654.2286038.12622663605720496934.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0cde0a91e68d3b54cd788ade7fc0f6f038787adb
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0cde0a91e68d3b54cd788ade7fc0f6f038787adb
Author:        Danny Kaehn <danny.kaehn@plexus.com>
AuthorDate:    Tue, 01 Dec 2026 12:35:04 -06:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 19:12:29 +01:00

Documentation: ACPI: Add Silicon Labs CP2112 enumeration document

The hid-cp2112 driver supports describing the CP2112 and its I2C and GPIO
functions via ACPI, but there is no documentation of how the device is
expected to be described.

Document that the CP2112 is described as a child of the USB port it is
attached to, with child device nodes for its I2C controller (_ADR 0) and
GPIO controller (_ADR 1), and that the I2C bus speed can be set with the
"clock-frequency" property. Include an example ASL showing an LM75
temperature sensor on the CP2112 I2C bus and a hog on a CP2112 GPIO.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://lore.kernel.org/linux-input/autpMnQT8t0Ecu-m@ashevche-desk.loca=
l/
Signed-off-by: Danny Kaehn <danny.kaehn@plexus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://patch.msgid.link/20261201-cp2112-docs-v1-2-92156113ac84@plexus.=
com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/firmware-guide/acpi/i2c/silabs,cp2112.rst | 123 +++++++-
 Documentation/firmware-guide/acpi/index.rst             |   1 +-
 2 files changed, 124 insertions(+)
 create mode 100644 Documentation/firmware-guide/acpi/i2c/silabs,cp2112.rst

diff --git a/Documentation/firmware-guide/acpi/i2c/silabs,cp2112.rst b/Docume=
ntation/firmware-guide/acpi/i2c/silabs,cp2112.rst
new file mode 100644
index 0000000..efc218b
--- /dev/null
+++ b/Documentation/firmware-guide/acpi/i2c/silabs,cp2112.rst
@@ -0,0 +1,123 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+Silicon Labs CP2112 HID USB to SMBus/I2C Bridge
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The CP2112 is a USB HID device which includes an integrated I2C controller
+and 8 GPIO pins. When the CP2112 is permanently attached to a USB port, it
+can be described in ACPI so that devices connected to its I2C bus or GPIO
+pins can be enumerated and reference it like any other I2C or GPIO
+controller.
+
+The CP2112 is described by a Device () node under the USB port to which it
+is attached, with its ``_ADR`` set to the USB port number. The USB HID
+driver shares this firmware node with the hid-cp2112 driver.
+
+The I2C controller and GPIO controller are each described by a child
+Device () node of the CP2112, identified by their ``_ADR``:
+
+=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
+``_ADR``  Function
+=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
+0         I2C controller
+1         GPIO controller
+=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
+
+I2C controller
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The I2C controller node (``_ADR`` 0) acts as the parent of any I2C client
+devices on the CP2112 bus. I2C clients reference it as the ResourceSource
+of their I2cSerialBus () resource.
+
+The bus speed can be configured with the ``clock-frequency`` device property
+in Hz, from 10000 to 400000. The default is 100000.
+
+GPIO controller
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The GPIO controller node (``_ADR`` 1) is referenced as the ResourceSource of
+GpioIo () and GpioInt () resources of consumer devices. The GPIO controller
+is also an interrupt controller, so its pins may be used with GpioInt ().
+
+The ``gpio-line-names`` property and GPIO hogs are supported as described in
+Documentation/firmware-guide/acpi/gpio-properties.rst.
+
+Example
+=3D=3D=3D=3D=3D=3D=3D
+
+The following ASL describes a CP2112 attached to port 1 of the root hub of
+a USB host controller, with:
+
+- the I2C bus configured for 400 kHz,
+- an LM75 temperature sensor at address 0x48 on the I2C bus,
+- GPIO 7 hogged high and named "FAN_RST".
+
+::
+
+    Scope (\_SB.PCI0)
+    {
+        Device (SE9)
+        {
+            Name (_ADR, 0x001D0001)
+
+            Device (RHUB)
+            {
+                Name (_ADR, Zero)
+
+                Device (CP2)
+                {
+                    Name (_ADR, One)
+
+                    Device (I2C0)
+                    {
+                        Name (_ADR, Zero)
+                        Name (_DSD, Package () {
+                            ToUUID ("daffd814-6eba-4d8c-8a91-bc9bbf4aa301"),
+                            Package () {
+                                Package () { "clock-frequency", 400000 },
+                            }
+                        })
+
+                        Device (TMP0)
+                        {
+                            Name (_HID, "PRP0001")
+                            Name (_CRS, ResourceTemplate () {
+                                I2cSerialBusV2 (0x48, ControllerInitiated,
+                                                400000, AddressingMode7Bit,
+                                                "\\_SB.PCI0.SE9.RHUB.CP2.I2C=
0")
+                            })
+                            Name (_DSD, Package () {
+                                ToUUID ("daffd814-6eba-4d8c-8a91-bc9bbf4aa30=
1"),
+                                Package () {
+                                    Package () { "compatible", "national,lm7=
5" },
+                                }
+                            })
+                        }
+                    }
+
+                    Device (GPIO)
+                    {
+                        Name (_ADR, One)
+                        Name (_DSD, Package () {
+                            ToUUID ("dbb8e3e6-5886-4ba6-8795-1319f52a966b"),
+                            Package () {
+                                Package () { "fan-rst-hog", "FRST" },
+                            }
+                        })
+
+                        Name (FRST, Package () {
+                            ToUUID ("daffd814-6eba-4d8c-8a91-bc9bbf4aa301"),
+                            Package () {
+                                Package () { "gpio-hog", 1 },
+                                Package () { "gpios", Package () { 7, 0 } },
+                                Package () { "output-high", 1 },
+                                Package () { "line-name", "FAN_RST" },
+                            }
+                        })
+                    }
+                }
+            }
+        }
+    }
diff --git a/Documentation/firmware-guide/acpi/index.rst b/Documentation/firm=
ware-guide/acpi/index.rst
index cd29e18..4235afa 100644
--- a/Documentation/firmware-guide/acpi/index.rst
+++ b/Documentation/firmware-guide/acpi/index.rst
@@ -23,6 +23,7 @@ ACPI Support
    apei/einj
    gpio-properties
    i2c/i2c-muxes
+   i2c/silabs,cp2112
    acpi-lid
    lpit
    video_extension
