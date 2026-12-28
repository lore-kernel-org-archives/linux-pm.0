Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469724;
	b=EBd1mUmTmxTThvBxJ09hxUhwsGWhfBtwpxyAFEHCMRSqhOVOUEAoO8DBPL2cpN7qB4aF
	 d7qe3BlOxO897NKczMa2+iuV/0/ouzlhTk+6c7OCKdPQlKFVL7wOPYsPuEUKt/B7pX9xg
	 c98YFF2TbS0XQsUNvVqiFeYBbe44OY611EQjlYRXyQ5pCwgy36OPpa0C/XV4RZgeRsH6Q
	 N4qHerEB2LQUefJC6D7dgXZkM9eEx5FuhbqpPP5ixGuXYniZsVwCxxb7yoHd6flYamghQ
	 LWJLmQkbFSFvGoj33vD9ot4008k2XynO7XL29crzzv7EEW3S9KbOjOuzDBwl7I0T+gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
	b=EXS0G6ocH0lBgvs2Gp5X8VQ3IRKjkb9aeg5MXIRdeQR8nURphQx4xhFtA6OYtFBGE3Lt
	 v5+CQbo9X5nkgCCjYx3Z0XzFQGLWj6fVltiDjCpbSnkpDkM/qQs0zrf8F95RwE/wBhKp7
	 75OKZ43BsBjYQwv/zXTwfcC8oHtuLo4awQoOy4uNXbiUsNRR4MJQEQ9zngqFKGicrK2A/
	 nuEowkSfv0oyPA7McVFT+JcvKKt5AijhyTfpBFOR1bscb3WQcGvc0ZFryvbYPCyxKcvUV
	 hZDYyOyaEF/2TggD+EAl+FlY7SFN9EqaiQKBIUNMGvDOcVGk1cDN82LNzbJnCZcTM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFW9C9rc;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3AE606A691
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A3AE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFW9C9rc
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1729206a91.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469724; x=1799074524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=RFW9C9rcQIUFxOen2QzmP0P9a1JaafGw0fLFYH17YHYRYs79wbqGIGZlBMo0R0Ru4I
         +lp1nmP4vRM2zVUxWjhcQKvnrvQ81PVg9A+0hq8eF4PiGZUTNKdB095afRzty6fotnnk
         YxNtSDPqlE43AEvi1TgYdBfnaeKx0OSbCuxCFkKChbHtomv6wqXV5XLDeec8Sh8ziQTS
         Zj0NIRZYRm9zeuNQELpsLBwHvqeSUXb/44iPb0U8Hn6DWeaO/7bfvB0XB1fe9t7H7sK+
         Ha0bOtdiSQhVli6PbwYqJZIBBWIyp4kbtsPD++yvtoTm3cOpycYwVOCfdhjbbaDDXt30
         3dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469724; x=1799074524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=FTjrtsMRF7nibu1JmUF0Xp8HVICgSd17I/TKQRqntvSY7mgSbGMuHUHVfsHyuXb43V
         NmoGipn4EzmXBmzogp8qgWE+/43F9g/g7m8alqa4b9IFzqFiA9nasxow85KOLLWgJZJq
         i8KwX0szbwIvp3q2pSqnIc/WmirHFhjxn7/CLJdbUd9dVwX51Mj0rBTpK+poyd8/J3oc
         rB8bmfPVL90ufx/4AxpHroZWLp5cdHUI8iSII1aGwLKyIFGUaQInJt1U29AVsWFHmNVU
         j9XgjzL5OTjxdYWENFivxDPTWrjLHt8grRwX20bTfTKlr57e1ol97XU0VQJzpNCaNcDi
         7y6A==
X-Forwarded-Encrypted: i=1; AL+hErGhgqGR7er5eR004Yjpd+XXG3txxVJpHhayF8JBI4ar2u/u3IbsUBg4SDoLPjM+5Dda+RAcqJPBLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIHgL7EFPlSlyWe2l7PcGe1hzmXcwjB3W8QI3R09ll+gKoXB17
	uM988DgkRaoF78uCjp36vBpxbLeyPniSDOQnMk97s5A16ajmGDST0Pmq
X-Gm-Gg: AZFdTZded+cn1V1mZWuJnYc8I/8CcsbhAucXn48P/FkW1XjUtI6B5kYGxz54Au+dcp9
	WI/YaLAdjbZ/Ta/l+i7RjSa48QJkueP24D2tT/T0IoyO4F6ECmgB4+1CG09QlYKv3HJzzUI2+8y
	do0Em9kRKdGhkNQ159JYwASt0ll2Lv4ryj3oJkXekJBhUSsvjUe32iaeTVaaqU2Av/fGc62Snmf
	54LddpWtHYP0lOVQtmQmIziPWKBlgvR/qGpI16J6+odId5Hr/bwP2tyDJdVJsWrDpekzMgJ36n/
	Cm1mNtyVxVrMAKH/TpA39u7Y4MCR/i+sZ88JdgJvHnupVw4gKcLQM4AFYa8jRtDCxVv/8dNmp4K
	aggWRj3QpzYpBbcnfX9CE0EtyioV0Osq0wYy4AhE4cO/RRp4PRaJw4I5fgKZSaqPIi6/NFyZ9Cz
	c0/huGCLe3i0Ty66ovdHykzlCDiSZhy7r0IKFRVvv83qlYTzp1CeiCJOxHhDMQE38U5MC2WEoA1
	W7nV3aAReccwgaKz1e9TlluRq4EBQpYwNKms+Zl3vRu8Zr/SX7QYHLHrf9w7GMOFJ7c/LZ1mKix
	rMG8wHUYuMb5MxT5UV9JY5Bh6B0r1JhPBfSWk8N/MsWLBy6N43k2/3AB9RX3xLT5xjsr9/w=
X-Received: by 2002:a17:90b:4a8e:b0:3bc:2c13:6574 with SMTP id 98e67ed59e1d1-3bc2c136dc7mr8150656a91.48.1798469723521;
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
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
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Mon, 28 Dec 2026 22:54:34 +0800
Message-ID: <20261228145434.47765-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Tested-by: Shuwei Wu <shuwei.wu@mailbox.org>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..630f92e95adc 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -433,6 +433,43 @@ osc_32k: clock-32k {
 		};
 	};
 
+	thermal_zones: thermal-zones {
+		soc-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 0>;
+		};
+
+		vpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 2>;
+		};
+
+		gpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 3>;
+		};
+
+		cluster0-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 4>;
+		};
+
+		cluster1-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 5>;
+		};
+
+		cluster2-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 6>;
+		};
+
+		cluster3-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 7>;
+		};
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		interrupt-parent = <&saplic>;
@@ -894,6 +931,19 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&syscon_apbc CLK_APBC_TSEN>,
+				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+			clock-names = "core", "bus";
+			resets = <&syscon_apbc RESET_APBC_TSEN>;
+			nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+			nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+			#thermal-sensor-cells = <1>;
+		};
+
 		i2c6: i2c@d4018800 {
 			compatible = "spacemit,k3-i2c", "spacemit,k1-i2c";
 			reg = <0x0 0xd4018800 0x0 0x38>;
-- 
2.43.0

