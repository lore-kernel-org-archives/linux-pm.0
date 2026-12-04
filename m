Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394216;
	b=ja2WNlJ1YvtpQIro2usecXouWQ7Un21rBWXvOL0wdQe2RXmZyxFOiz6z8yUNkBxbrHWu
	 pQKayPq2LdNe7u1miReu9Jn628yVfCl5L6Dt5oqEbeVPuB4c6d8cGIi7Lmv60Yqi0HXS2
	 1ocU2bfjBkOUcUAYK5IOhu7CPpgZ6moiLy0/JUHo7jQmCU8qpa8Abcv0jbWXCweQanXrB
	 FIL6dKO3y/QftOpFsQsAH5ScJDEqhJGF/BhvZOSbPbD+WI/KUGYNvl6NLm/M5HpJX+Ixi
	 pXwG5rv56V69oyHZOhRxVUpjkzYQJafTJORfvTHd0P3Ljm/BdmXIyfBHntpUQjrXK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
	b=Wj7nR3oALwtRsuGxWZjrmboISn6DevlxXVMpmolkSoKUFCwsf3gApY3j4hDK8U6RxxQ5
	 ZhdW/c8uCimRTISptv6E9FdY11HBynu6BuhP0WW5Htx66uQUIkeFVz7IZ5VK1LK6T75t6
	 vMNOmT8MPxcPpZdZ4Z6+8p+RRmkuiLUj2G9ZmEGzmaiNcMWkfzxFd74NSdczbyGGlHA+t
	 khhkjVYWG6qKPcRKROjGOIxm/cVbLAEn4CGYZge/z/f/FV84Gynk2Sy9TL4hxLnBsTGkk
	 SjrSZgJeRJU5yzEGH8pk5hwdHCDLckJDwGpzVQzwL9+0yUgY78ZkCqrkeg/ZC+JD+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BvBQrX;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1901606A334
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1901606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BvBQrX
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so499437a12.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394215; x=1796999015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=u8BvBQrXcoMurie3hZw/QI3aOLnDZBWdQqPmcJtKA92i3n67JStccnr9zETCJfiLF9
         03Dkk6L5udp9935/s6Q3JXxY2StkGrRcEz5nGj3YZ9KL5QTAoUe+/uo3RydlRmKeZKlp
         6QH2WBIy+yfJSvXo6WjIMxy0WAtUqJkTM1/BVHrg23nchZ1vmRTel6CwNvf3O78Hy7aq
         eFyk1o9qUN08P5z/5SiMaHhe/os6vMzlCCAOxcAx77nKqaAisMv4az72FGcQHHJN6ZoM
         9NCTv4i6IVxobxtqfFzkiTVpPnpaLrh4Ldxc7vJFbggBYqP2JID8yt1C9TuTNpscWq1H
         dPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394215; x=1796999015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=MSOOSw0WlNdpDUhR2JR2C/kJQqKdI4dAEe/xxDSOzqKXdHUJrVm7HG00wQIH4HD2fU
         bUhnlKDnf9CtszCkO7ug3ttbslEt3Qx1xQdKWtr0ssiUYKmABxjrx61+eCgZluMdBmki
         7thG443/bKnaoBI9Ju7ZH7UP1Gcg3hWQqKGfd7jS3WnDz7lUFJBBpiNXx0yUPH/qOlNK
         CvOid/VZ/AxMyXHzpiZZnjW0S6501scZjnL1D2rcGpPlBlTHw7fA+VXPVnQA7QkSqYCF
         fH3h9UqCaT3iqDmqLBW7Yk2ec7enMJQ1E/5Y9rEsMaa23MbohSe3wwV78HLa8tQfR8DI
         ycpg==
X-Forwarded-Encrypted: i=1; AL+hErFl9qDzYwe7SsfWI42Ik6gFLIXwiSxzHaLT78cwFgqL369EzF+FUsG9B438cjDzrj/sHPQv+nbh5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBRIsZrORLwwyhimOuQAsH5ur3LkOgAVd2OqlER31pi31SsLmN
	e5fFGp0kqloLiTWu/PntdZFMieokuiC6Vc8iDyPgb4HrBt5/5UwZbjYj
X-Gm-Gg: AZFdTZdmxGxmXJIdXjn22lhMp8tdVpy8dfjAgKL4pc3hu3FmlE8D+Jv2l91irjReJVz
	K0wKA3g05ZjfSU8+Y5vX9ysaJbY5uWIq2ZqbLrvSVOODAa2MGAtPZVRVXpV/hfxBrAITHdmjXIC
	2zk/SrFAjEPewtduMzdZkqnzTTJVH/zRlCcliUUpwuQOP5HYf8roVWsE//gPFiwyJmh1ZE9olfw
	1inwvF/cNMOexpgYda3Ybx5LgRuoqomZHYxUzpuaXUof5Bu5rCDG4odZf5vyB1XYwk/sCDINsaS
	1tEsaRKya/jr8/XSGPW/XVSPw/cJCxFHma6YGF2T0bcn9lhlGC0ifhFHwzUJuOvlZYVM9FfqwGm
	v4OcqUdOsEVWLfR/c5cA10nzxUkpf7dhlYgUNrfDOctSLZ2atZqABV37wrQYuYfrKTM8Hfugdca
	LJkPUrc8qzR6tzijeCdoKrOYGJUClahpLR7KxOwh9x4vRLIMV4Ha8EwzvDHEybG52X5+4SaFjb5
	CMEb5rfp+usdzl6eSbDZVwCAKpWZER6xcpUcW+99rsH3nRoJ2A7PjTvVStRNERUhrrIFkLybIAM
	9l4R9kf09IiRC8kSMSN7HXarZ2IUHLXNy3pv9lt95WJhshXFjzJz
X-Received: by 2002:a17:90b:528a:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b5e0604fd2mr1879034a91.26.1796394214872;
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Fri,  4 Dec 2026 22:23:10 +0800
Message-ID: <20261204142313.137015-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 82 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 87 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..9eb72512bdd6
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,82 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        interrupts = <61>;
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

