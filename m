Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903922;
	b=TmjZW+jl6Hcb2t7O6QlwgT3rdrE9+GbUX9gmcjKSjDizIXDmdkP3SCUKEbnPoQGlox3s
	 iUtRd5OhGAr8tfei2A5s57odUa8P4KZXun5r19UM/Ap7KcQS4RaIPq/M4L4dM7ieciIlB
	 KO+3+sIQpwm4TV1f1wVcSw22GYWN9EK2F29+RkD6mMRl0uAwanOk4xKnI6XwPmCDXELjz
	 MjFlcKbwG8R+3CR8obFamGywc5+Rkye+uypp/5EMtWP0yrKD3WY1OJQuEhzwoxLE9POwt
	 8fgkiZS8sJ5/MjAcrsTgrUCcs+hvRlkhmKSJhyeaNidtW5tJPM4lL1Ey1rDxZD4PXuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903922;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jwxyF8HvlrADOpXn11zFKI660BFe9pBmi+tGJofYtMo=;
	b=K9oNjMpzBavF56FHdQ/sLOLbTUSW4aicno94xWiuJ5WqW1NX/9mwYsboqjR6GbfGnbyO
	 8UJfOj5A2VmGmHCpObAgRjNPQpKDbJoIG1b+JnQeTXY5s4f3DdLhi5Rq3UCqu23xJ/8WT
	 kKmRTj/5BogumGd60vrkDfMRGLBBZVa2W2S0IoAd0TueJ9cZyPonqLa6cnBCRVpi0RfIb
	 f3+cwestIaKpf3q26sCv9D2yC9c19OiNYWclgmfYjET2w+NAIQHURDxbNX7ok47VNOmnx
	 UyAzytQhn2tFWe81O4ubVPlkwOyjSRq/xDRUJDn8/LfjvjWXHpFHrtOfBaRnVlYDPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ndQXwHAH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ejuuBjzU;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F77606A334
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F77606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ndQXwHAH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ejuuBjzU
Date: Thu, 10 Dec 2026 11:58:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903920;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jwxyF8HvlrADOpXn11zFKI660BFe9pBmi+tGJofYtMo=;
	b=ndQXwHAHoKQwNKm+NdbPOobD2De4iO50L7CW+jkTcif7uaDfe3CW7ibQPqKaXLFOBbfULj
	8Tg4eAPK4jRebhCpCQQQZV6CZNUepzCxhfMhcXXQIpiHnIrjV/BelxGE5iGGExFei9+n1Y
	S+24r8BTJnhCdyVXMQ/MZBNGhXYcCZ1IX4qCK9ZJCK409fywFSZT42oxRWwUJ4dE0kwiV0
	VUxzZt7tyETBMfMnv2AOU51D9qFAx76kiQl1pPf4MnA3GWFR8PD3FHlQDmU0sv0cI+tRYj
	6E7nb+rm5RPU/tyPQhDexFhImuaD2mxw4qdGaDGu6D+q16S+sTDjkpeIFIvEnw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903920;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jwxyF8HvlrADOpXn11zFKI660BFe9pBmi+tGJofYtMo=;
	b=ejuuBjzUB1ZNZRJC9jW3I2uuCd1s+ClLmZW+EAsTtGy1j997WdWpCmmTDSPucJwnal1cnq
	dc+iZ2x58fTDXEAQ==
From: "thermal-bot for Danny Kaehn" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] Documentation: ACPI: Move i2c-muxes to
 i2c/ subdirectory
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Danny Kaehn <danny.kaehn@plexus.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261201-cp2112-docs-v1-1-92156113ac84@plexus.com>
References: <20261201-cp2112-docs-v1-1-92156113ac84@plexus.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690391851.2286038.15159514423234985130.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8c551b877e78a72def0800e8cc08e0e32ca6e705
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8c551b877e78a72def0800e8cc08e0e32ca6e705
Author:        Danny Kaehn <danny.kaehn@plexus.com>
AuthorDate:    Tue, 01 Dec 2026 12:35:03 -06:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 19:12:29 +01:00

Documentation: ACPI: Move i2c-muxes to i2c/ subdirectory

Move the ACPI I2C muxes document into a new i2c/ subdirectory of the ACPI
firmware guide, and update the index accordingly. This provides a place
for upcoming documents describing how to enumerate specific I2C-related
hardware via ACPI, which will follow the DeviceTree naming scheme.

No content changes.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://lore.kernel.org/linux-input/avN2zfSvXs3OOFX4@ashevche-desk.loca=
l/
Signed-off-by: Danny Kaehn <danny.kaehn@plexus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://patch.msgid.link/20261201-cp2112-docs-v1-1-92156113ac84@plexus.=
com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/firmware-guide/acpi/i2c-muxes.rst     | 61 +------------
 Documentation/firmware-guide/acpi/i2c/i2c-muxes.rst | 61 ++++++++++++-
 Documentation/firmware-guide/acpi/index.rst         |  2 +-
 3 files changed, 62 insertions(+), 62 deletions(-)
 delete mode 100644 Documentation/firmware-guide/acpi/i2c-muxes.rst
 create mode 100644 Documentation/firmware-guide/acpi/i2c/i2c-muxes.rst

diff --git a/Documentation/firmware-guide/acpi/i2c-muxes.rst b/Documentation/=
firmware-guide/acpi/i2c-muxes.rst
deleted file mode 100644
index 96ef401..0000000
--- a/Documentation/firmware-guide/acpi/i2c-muxes.rst
+++ /dev/null
@@ -1,61 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
-ACPI I2C Muxes
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
-
-Describing an I2C device hierarchy that includes I2C muxes requires an ACPI
-Device () scope per mux channel.
-
-Consider this topology::
-
-    +------+   +------+
-    | SMB1 |-->| MUX0 |--CH00--> i2c client A (0x50)
-    |      |   | 0x70 |--CH01--> i2c client B (0x50)
-    +------+   +------+
-
-which corresponds to the following ASL (in the scope of \_SB)::
-
-    Device (SMB1)
-    {
-        Name (_HID, ...)
-        Device (MUX0)
-        {
-            Name (_HID, ...)
-            Name (_CRS, ResourceTemplate () {
-                I2cSerialBus (0x70, ControllerInitiated, I2C_SPEED,
-                            AddressingMode7Bit, "\\_SB.SMB1", 0x00,
-                            ResourceConsumer,,)
-            }
-
-            Device (CH00)
-            {
-                Name (_ADR, 0)
-
-                Device (CLIA)
-                {
-                    Name (_HID, ...)
-                    Name (_CRS, ResourceTemplate () {
-                        I2cSerialBus (0x50, ControllerInitiated, I2C_SPEED,
-                                    AddressingMode7Bit, "\\_SB.SMB1.MUX0.CH0=
0",
-                                    0x00, ResourceConsumer,,)
-                    }
-                }
-            }
-
-            Device (CH01)
-            {
-                Name (_ADR, 1)
-
-                Device (CLIB)
-                {
-                    Name (_HID, ...)
-                    Name (_CRS, ResourceTemplate () {
-                        I2cSerialBus (0x50, ControllerInitiated, I2C_SPEED,
-                                    AddressingMode7Bit, "\\_SB.SMB1.MUX0.CH0=
1",
-                                    0x00, ResourceConsumer,,)
-                    }
-                }
-            }
-        }
-    }
diff --git a/Documentation/firmware-guide/acpi/i2c/i2c-muxes.rst b/Documentat=
ion/firmware-guide/acpi/i2c/i2c-muxes.rst
new file mode 100644
index 0000000..96ef401
--- /dev/null
+++ b/Documentation/firmware-guide/acpi/i2c/i2c-muxes.rst
@@ -0,0 +1,61 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+ACPI I2C Muxes
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Describing an I2C device hierarchy that includes I2C muxes requires an ACPI
+Device () scope per mux channel.
+
+Consider this topology::
+
+    +------+   +------+
+    | SMB1 |-->| MUX0 |--CH00--> i2c client A (0x50)
+    |      |   | 0x70 |--CH01--> i2c client B (0x50)
+    +------+   +------+
+
+which corresponds to the following ASL (in the scope of \_SB)::
+
+    Device (SMB1)
+    {
+        Name (_HID, ...)
+        Device (MUX0)
+        {
+            Name (_HID, ...)
+            Name (_CRS, ResourceTemplate () {
+                I2cSerialBus (0x70, ControllerInitiated, I2C_SPEED,
+                            AddressingMode7Bit, "\\_SB.SMB1", 0x00,
+                            ResourceConsumer,,)
+            }
+
+            Device (CH00)
+            {
+                Name (_ADR, 0)
+
+                Device (CLIA)
+                {
+                    Name (_HID, ...)
+                    Name (_CRS, ResourceTemplate () {
+                        I2cSerialBus (0x50, ControllerInitiated, I2C_SPEED,
+                                    AddressingMode7Bit, "\\_SB.SMB1.MUX0.CH0=
0",
+                                    0x00, ResourceConsumer,,)
+                    }
+                }
+            }
+
+            Device (CH01)
+            {
+                Name (_ADR, 1)
+
+                Device (CLIB)
+                {
+                    Name (_HID, ...)
+                    Name (_CRS, ResourceTemplate () {
+                        I2cSerialBus (0x50, ControllerInitiated, I2C_SPEED,
+                                    AddressingMode7Bit, "\\_SB.SMB1.MUX0.CH0=
1",
+                                    0x00, ResourceConsumer,,)
+                    }
+                }
+            }
+        }
+    }
diff --git a/Documentation/firmware-guide/acpi/index.rst b/Documentation/firm=
ware-guide/acpi/index.rst
index db9eb72..cd29e18 100644
--- a/Documentation/firmware-guide/acpi/index.rst
+++ b/Documentation/firmware-guide/acpi/index.rst
@@ -22,7 +22,7 @@ ACPI Support
    apei/output_format
    apei/einj
    gpio-properties
-   i2c-muxes
+   i2c/i2c-muxes
    acpi-lid
    lpit
    video_extension
