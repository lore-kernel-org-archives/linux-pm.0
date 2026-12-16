Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416053;
	b=i2iAzKw8CMVdTJfzwwHEw4OSPxS03edJHVhoaG4/Y1ImAI85LIKnkc0s/FTxzSyIuRw0
	 mjsdqCz1hlG3mGuaSOoMB448qQx/dxgEnfCCKXns8yGlI3la3teXRmyvTrm2WsEgFGyNF
	 iQajvuC9rq7elhajbbLfqUSCkf4yMRDFgzWOzywuSwAANulndBk1UVE7BwYpZm3hi881j
	 bG0tAECXas4fmld/Kwtm9k6qv9+0vqlJkCipGbaoXawkUDbUtOnHT9jPXaRF0G3F/nm39
	 eq3QLnGcCg9Mp7CK9DrFaqdF/RVMaKe2Dhp6I/CIFXMl+f+fr6HUvg6gwn87ZpSQkzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416053;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/A9wu9TQDHqaHyHxLQA6pvd1+/iWqMGGSorP8QIJNaA=;
	b=L8uwNBsCs1rGJh+6PR2nOw0bWmUMlER375DpyzSZoKwNcib9Mk0kqFLAg504Zw8LEAGH
	 cZDgRASQBUdDcS5yKuF8npHR4VMYtRUo5TgViB4dn03EixpWPfrnELfPDpbaCVhResdAg
	 KqaHHgZ24SfDaQIDLCM5joMLMvlKAuMn2DPEq3Tz2D2C+8mUZlO5RdYsn849PBxr3NKqZ
	 kz7HPz4oLf9X/XH6vRsIT64ljPyFMBk9DD/vcbtCz0vye/fBcXAhJnqT0Ohha2oRY7lWU
	 UXMTcZk1UKoeD5gnSzKa5AzHw6yIJOvQ/1Jzc+8AcFwHzjrBI6VzBNJfGpQCELVMotg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WASUt692;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2CD606A33C;
	Wed, 16 Dec 2026 10:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WASUt692
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797416052;
	b=UV8TpH4Rm1XCs7WYE//kEioEwF0ekoyzAXxC1DmGRr05Xwk9R0rUHileK64uWBnvYHe4
	 kKNCJb/nTur67uKkYp+MMGjHU4Ka4R+tydQGd31xH2ZINzh5ZxrbDf0kfgP80wESYin3Q
	 2VwuPfvQTH23xSsBile3OzvwBVzl2bcHRgA8ACtaTwnIOx5TMBCCbCcFaLMW50pMsPy5Q
	 rAeZRsdCNXQVmG/JKFbK3jwj6D86TbAZ69osIZ/ekpezdOzBRuEaKlFEA3aa6KckleGNc
	 H9lDToONrSwKnuO7PGXgqFeBXrOQ9o6+EB6qQdcGSev3dajimpieXZcPl/sHYaE1dkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416052;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/A9wu9TQDHqaHyHxLQA6pvd1+/iWqMGGSorP8QIJNaA=;
	b=utEIGm9xlpHxBu2o3YdjGdRBbbvrZgiloJ8G5M417gp6ayHt8uJhHnPSZ7d9nbI0Os/d
	 Pqn3bsky9tCr2Fb2rd1H+p56MQhso4xv73wzdY/VEvmFeG78sFU6CAenq6q+nXkqPcKuk
	 hlKmCu4ngLNpL6B12Qf789J6UOkBCKpNoDgd3ZdzWC1dZaj1RP7EkEW+XsGoNweb0qY5C
	 Liu96DbX4OAc2lcAqOFOTQjjNuOw92sB7ZoqHg/H7smev1Nza6qc5OzOFwdmjUysyXcuo
	 T4pP8O6u5ixkdld4+qetUNrlc0ZMG+ByuWb6rchYFPKxw+dKShsrCGItRT36Cq0kgtw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 208421F00936;
	Wed, 16 Dec 2026 10:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416052;
	bh=/A9wu9TQDHqaHyHxLQA6pvd1+/iWqMGGSorP8QIJNaA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WASUt692V37EbXC6n5xSGQhNNrTryQuZSR/87j4Jd7AyVqTrX50R1fcJ0Dd3+sM3E
	 9wm+U+iU/H6AaIkNiKSvv+63ALytwVkvtxf2jf9huHezY90EG9vPnuWdK8ukGDPEvt
	 HrsGuEDGIJIiPif+aaD3D71Xfz4DmspYN16yB5B7gIjZdByz7SHAZB3ssalfGnmYTx
	 obm33K8XodpAstu6/ezxv2sVIIdce01ER8gs5ufOuHKGAOkjqgAeq3Ivc6PGU2ecAP
	 FlUKisMHGGGs5jAUQsnzE4ZpnhOTp/IQoCFG2wo2E94cF4LJayuB8RyYcearSeigBq
	 u3Uu3LhHl2zrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 766F9545F5;
	Wed, 16 Dec 2026 10:14:11 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 16 Dec 2026 10:14:05 +0000
Subject: [PATCH v6] arm64: dts: amlogic: c3: Add tempsensor controller node
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-c3-thermal-v6-1-a839b6fcf8a0@amlogic.com>
X-B4-Tracking: v=1; b=H4sIAGxkImsC/23PzYrDIBSG4VsprsdBTzwaZzX3MXThz7ERmqaYE
 qaU3PuYwkCkXX7C83J8sJlKppl9HR6s0JLnPF3q0B8HFgZ3ORHPsW4GAlAY2fPQ8dtAZXRnHlJ
 MwoH3CYFVcC2U8u8z9nOse8jzbSr3Z3uR2+vbzCK54NqoZJ21Ulvx7cbzdMrhM0wj20IL7DBAg
 6FiD9BJrzwZS6+4+8dagrAN7ioOPmllsQc04RWrHZaiwapiitjHKIzy8c3ZuMfYYNz+nEAJVJq
 01i1e1/UPSQl1MpoBAAA=
X-Change-ID: 20250718-c3-thermal-cfdf0a2bbf52
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Liming Xue <liming.xue@amlogic.com>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416048; l=3929;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=AYljvuUxwoORJ4PzZSloHNPS5qd2yBbJBt5C8ZpjUeU=;
 b=vmsw9Jryrv6RD0/tuDaNM+8EgjDBoTlXdjlMpwGCa9SGwD5O0u4QhBLSTU8Nn6Inpu5MTypiX
 EpZiAmq9yjUCJ5Lb5vmBqSnj8Mke5VEA/nwPfPqdN3XUIodIUnfFdvs
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the CPU temperature sensor node for the C3 SoC.

Use amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback
compatible, allowing the existing T7 thermal driver implementation to
support C3 without additional driver changes.

Co-developed-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Add Amlogic C3 thermal compatible string, and device node. Use
amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback compatible.
---
Changes in v6:
- Modify reg size from 0x50 to 0x68, these regs (0x50~0x68) are defined but not used in fact.
- Use '-' insteadof '@' about trip node name, because it not contain reg property.
- Since binding commit applied, drop it in this version.
- Link to v5: https://lore.kernel.org/r/20261215-c3-thermal-v5-0-6f240546e666@amlogic.com

Changes in v5:
- Add tag co-developed-by of Liming.
- Add thermal-zone node to guarantee that the thermal sensor node probe succeeds.
- Link to v4: https://lore.kernel.org/r/20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com

Changes in v4:
- T7 introduced the use_sm method for accessing data, and C3 now follows the same approach as T7.
  This allows the existing driver to meet the requirements without any driver changes.
- Accordingly, the related binding and DTS changes have been updated, and the driver patch has been dropped.
- Since the changes are relatively substantial, the previous tags have been removed, and the patches need to be reviewed again.
- Link to v3: https://lore.kernel.org/r/20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com

Changes in v3:
- No code change, only rebase code and add reviewed-by tags.
- Link to v2: https://lore.kernel.org/r/20250722-c3-thermal-v2-0-b2231b4be79e@amlogic.com

Changes in v2:
- Modify the binding file according to Rob's suggestion.
- Link to v1: https://lore.kernel.org/r/20250718-c3-thermal-v1-0-674f9a991690@amlogic.com
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..1817998b4a66 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			cpu_tsensor: temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal",
+					     "amlogic,t7-thermal";
+				reg = <0x0 0x20000 0x0 0x68>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_SYS_TS_PLL>, <&clkc_periphs CLKID_TS>;
+				clock-names = "bus", "core";
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,secure-monitor = <&sm 1>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;
@@ -1127,4 +1140,33 @@ c3_isp_in: endpoint {
 			};
 		};
 	};
+
+	thermal-zones {
+		soc_thermal: soc-thermal {
+			polling-delay = <1000>;
+			polling-delay-passive = <100>;
+			sustainable-power = <272>;
+			thermal-sensors = <&cpu_tsensor>;
+
+			trips {
+				cpu_switch_on: trip-point-0 {
+					temperature = <60000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_control: trip-point-1 {
+					temperature = <75000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_critical: trip-point-2 {
+					temperature = <105000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+	};
 };

---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20250718-c3-thermal-cfdf0a2bbf52

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


