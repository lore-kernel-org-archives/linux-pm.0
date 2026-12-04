Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394233;
	b=GI0QP7Omawl1E9BZcWxUzAHqp8kw+2VkZoxdxvmS9Cy5ipZbW766YHSMXVwUJ72bn8lc
	 xNPX9XJhmUHJ2SxetB6B69OLChns6mcCOzgVlBHC6wtvIV1ojVESGTwddIlfI1CXzO26w
	 LnZSfOfE4ggf7VrG31pFlp0UjTTOF6WFG+5vQj30aucTu2LG97bBlRRFrOkFxmrCMuzI6
	 Wb4xKfvTFaIy//tyotkQ95r7WLCGmvKsuyq3fHNo6RPuHbiIZ4K4Uy5SOq1qvIrbogwrp
	 MhLHjkm1BcAYe88wQhxQ4kHGW3pgpCIl3DLkG/oYJ6dTm2f2sxcrt5mxtAxWp7n/Q3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
	b=mbDdFSTpmpcPKtHNwYM+cLCSKCdHIMMi3fJ2mPn19QcyrpAnMuTu6Lstxoo3bdngw/Ol
	 SOHFeVAOBzLyGk2Hwb2KpBfl8+ifYtxMPxhtExk3Eqa4TBp+R9yHCbXt8SaNmveUTSe3N
	 F9NFwfugA/suRic4AP7ObmB5eSN/qhFeeDhMZbWuuKLc4O8T98QJqTKvOILOqb5YRICSM
	 BLebatdobhZWhy7rbRgEmShjyECqdroSRIKBvWmnozVA+88oChbb2hhqpAzwsZlhi+VrO
	 QDiF0TGnzzBHSYu04TxGIVKvARHvOJIsvFdhHd9eDMxO7YzuDjvkOE6DE/pgkhgaoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuJFO3qU;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF13606A32D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuJFO3qU
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b271e573adso458678b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 06:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394233; x=1796999033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=HuJFO3qUP+Nu8rwzospMJlmeyLq4jlJDGTzJX41oe84uoF/3JoMBiif7YwqvgWu6f9
         rGzGWxwju2Nixi3RR8q+xYS0Lc0FPHpeQEzEzAjoCjAkPJtRq4LI8mJvhsTZ5at6xLsw
         oqBpdhA0vrAr/FMVmaDiVXFiuLYlbBpNsivt6XzEYlbWlN0CVSgClvmkDG8P7Vcbd6Cd
         ZPX0TMYTy6evy3ltV4C4Gbcc1Hrmt48p2mpE3PDQaHmerngnDzUfNMFdaKnUHefMjqPj
         JaS9tz8nP1Suhv2urbEY+DgS1BSilurAGjVPSSUqaT1GIoYxlo19W93asCNrGirwQTQP
         Yr1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=IfptYcI2+hj6oYAoEVYT3frAe834f3t4dXIUMeRp/d+3htDCSPfTQx+9eWu9dxN3J7
         NH5BC0CBXW8Gw7ororEunoJWiSKDveDb2ByYHLcPJd9zjVhO1iiwsC/7Fq+g+deMrFNX
         wh0npRr5UeBi8lQi1yF+uK39Fsgho9EBCyMR+DLcat6ffsbXVf8YboVTWmJR8/gCwRqW
         9CVf74ZH4CSdJgpeF116ixJ83X50fn78ho2IJ/IZb7NUatuHN5WT9Q42wIo3E3jWZ1rs
         7IDLVQ9WcNR8lNZVAaS8H0IqTGjE9JF/lcoY/JdlU1kVkOb+qNfSQoRzn8x2rsIRk7w9
         TWUQ==
X-Forwarded-Encrypted: i=1; AL+hErE+zBsXuqNkbeEUrh2UsH2ACcZU7xP+NtKRMvzL04PNYgQXlZPBtu8sTS2ZCx/vaiffTgK9RhjdJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+YXzbkJJCOcJTN9Q7xBVCSPBO4EU+CblHc1zQqKoBKCxE4F8k
	pvRLnuptyn+zs5mlRes1WpszlD8fsBOViCbIAXfcziTHwa7ku3Ie/PrW
X-Gm-Gg: AZFdTZcrbJ0/5Gv1PVqSDDpc409YHDtQg3LWXN1NgcAoIK2PDT2dpHrBjl0BUouOKMY
	Bl4ZNHiflg9NqfSHW7tpGdaSxwAGxKZUszGvQmBxQBw1IB0tYbXs4Q/jJFseuRGUn/j2zbXeHFs
	jDWpN6+9UVLxQkpaU0IxLtFwY0rJP/BWVUmQIH8kudgrHx9b+GmfWRiv/FicTVKJ7eAgWUtYtJg
	nNR6aY3Gn9xddQrP569m54dGq0AWG+jASRJFJri7KZRckmHXRhUKHTa5cZXgauRVxzb2Q8bO1WA
	CBL0TjW70TzHVggkzeYuwMrfRel0Z+LxXXsJtmCkuzRX+hY5DtzD65g0FRE5gIsve32cbMFkCBt
	7Yhj86FC9Bm+73daBxczki7ixmCaGn4uWQ/5bNxvB4GerHnzB0sMJRE3uHDEzMeJAVxqrI1ywd4
	2DF2XvgfYdW4o5dYBoTb0g2aOyouker/9b1DfWGllXKv8PFd2e/NDs5fpr7xPiQsk+RixjgJYBU
	nicoBoh5q/rDwxczjsEjRpr4DMpEK20M9EYrHS2DTYxUhmRRyWBmZoVKY1qfaCvMh1q1Nl4Alvw
	IhV0DwX34c+DqUKbtVjufn7C1sxyCjs=
X-Received: by 2002:a17:90b:1d0d:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b5e06075cbmr1830116a91.34.1796394232589;
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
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
Subject: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Fri,  4 Dec 2026 22:23:12 +0800
Message-ID: <20261204142313.137015-4-duge1256@gmail.com>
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..a40a278acc09 100644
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
@@ -894,6 +931,20 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupt-parent = <&saplic>;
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

