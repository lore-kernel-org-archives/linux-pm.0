Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130773;
	b=cStuh3gu6bTkSxs0hj80G1bmlRxOvZqwS/fYdAYMPfHs6b/cXUSsZHQ8YAzGRkCB9Zho
	 ZzSD3j+qMXPl/fqPuW3bKa9GIGUYGb/Qa6MFvs2rndOvNNjVfArVExFENYL/Oi17c/8ZS
	 MxTC7Zdh3RtUbqcLWkgwIlz4u6hLYadVy8eCijGuV82m52z9BbPtsgU5XbqWA451/2Rd6
	 eRbLHXYOb278uupKafBsf2GKzVYVHW+AHviwssMAh9gucQig4YnISPPhyVHdcivnUX99H
	 AcduvTis5ErdGqR9QTC63IVLR3/+RaTkbKvhXtXo/GPx0+pvVc59q/WhDPCK7W4+lsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
	b=sxf8/FBqV8mmnOdzfqef3pFIFyk2t3B5DWxrHAgbWP0bOy75EP2vhMFjJGU7H+j84t8e
	 ICuyHIjEs0Jm7nEh/WGS9RgXGSugsgkFcnsRTEtMJYHy1S0EqYYWJ2GL0h5La0IsiBwFZ
	 8Pnz/RoNzyje4CmohvBdthx6clUH25O8ogdTIHAYSQTA2wfkGxcXBUhyJ74t9SFKFOp2z
	 4x+p8kMJAzAmthzM+T0AgBwxlepygBL+UCibp1N+NIcKhXldnVq/MyZzQbWWU+WJM5qyn
	 6lCDhGS5tw7A/DM080t6heM7Dh1heBeVvfCTyaWPgM8A/cU8nUHqfA//QlbIwjsObhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D601WN5/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F29606A6A9
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F29606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D601WN5/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso28284465e9.3
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130772; x=1798735572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
        b=D601WN5/U6QKKFSDNc3a+qmESNUJ/ZPIECSvIEfNJ1tI5+NEIU9Qx80Dzxc3UypxIg
         cNXJQNX83y00vRRvxlT6ujNZTMyHp8B6DEKZ09hMEr/bFCtOgGfB3r+GJE92Bz8Tu3Qn
         3px5gHqnl78TkjA6HKO5c3V98HFj3KtXvkGAXakYKNV/3TRxOJ4PT9nBwk9iGzpNZdU5
         KwaGa/QHyRzKxUy/falSLTiCql8npVDIM9YaiwkwLgJJcHJcMr7FGgdv5tFW1FgOt9Sa
         EdjoZLa36UBgAinSUBBN96jUj018sVja/vq6s+wp8VeWBG0Fmym0bBdO3ksZZdVmc6rp
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130772; x=1798735572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
        b=PIWhn9ETBX5BGiMZTuKsMUQFhYZDn3s+R0AFWW1gGnouN2iCazdqp1boKSyQV+ycGi
         7b9zf8LAAxMHMUSGH0GasB8hwUPFzFulV0jcod+kweU0QGDfJ1MQ5c6IkR11tgqN4Nt4
         FvCzcYPFReEigaEVYmFJkDrsy1O9lfJbunnGgEMpmvUqGyDKfpPumhfAms/KgKQ/N4lt
         GrbDgcugr7aimgA3zX1jdPJ9RvCbYPWV6+bwcaxejYJuM/ydTKxy3Gk2bm3VPOl+oRdf
         ECJquldrm5IRiTsVKc50gFdNsz4x4T/kkO54V1W+oGMGzWdhv3oFXl0h0+y7QOFqW8dz
         0QqA==
X-Forwarded-Encrypted: i=1; AL+hErEUbJdDaZgW5LqMelDe7yz2vBd2zZBsMalMlS/aoL918qC+q8WUGhBs79omTvOloQTAlZ9K16YOrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcLNya/ZJKaEkaq0uEDbhwgPP64P/LwbcrD+ROiaEt3o5dh2r9
	98LhLnG1MD51e6VFbU/m1XYcgM0oYNoTXUn2cb6rvwIpNyE4BpU7ncZU
X-Gm-Gg: AZFdTZfJKZdVdkUsGmQmB8A1v5gZLD45zifzUgoEYT8rjUpyKLBDwC7miS6LJyo0ZLy
	VaOhzPoA7riQXNKHYwsJnu9ac6Cb4kp34oNXcZr4HDjyrhNeyUngsXUMl5B1e33RkZCsWH1dDOU
	iK7YeSaLuNJaqI6E3uDxBZn+XMrWEKX9nIWnyRAsfLFpZmR2h2V7HJij5p+5uye1eQ8rG0eIznh
	2V7E3XgyKR+8KCJwgfTWkAVlmryCQgOzUxX8zYTTlWlIuZHaeRhxMx1ZVm7H9XJ7sQI79nNhB46
	MQu7S04IRlgI084zP91JpGpa2OC0enKb98h/8qRhul6BTa4wZcbPUkKeg0hBSNO0LVuxaM1GH/P
	1gVjJXKhfpHfcrOcJCZaJ3wHEc4JKZWD5yUtCY5ZafvSm9mLImOed2HmVXm7Kkrl2GwDkac04eS
	+qNVuqW5Gk6cpakoVarzukC1jOAb5oz9CmY9UNs/1UuN/vdtSRDdS0aXJFB+hyCgw6v4SSj5IGK
	Rq5NjDcsvaIr1ARZCUG+mVbTiUNgBcKkn+j5Qrr3mGCRUSPJJs3rgzalYqQe5PaIDou9FumZjR5
	Q1+hwcFzB6B0ovWgC5i2NdAePE81hccrtO3+cPfLsNRc2sVpDXJeFS70/LY2vmXNSQ3rpiWHQ55
	C7n4CR1O7PY1ZfyMTF31/0G0cM3xEZaYYRN9qg22M02YF2mndwEwZrBAVHl9Vy2ABFhEeBEraZI
	TJUzLw09kL27yBx7QEel2yG0bzkMEc4sEfUUk6bJ12r4aeaKavnesYaiQ=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr179088345e9.17.1798130771575;
        Thu, 24 Dec 2026 08:46:11 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:11 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Thu, 24 Dec 2026 17:44:36 +0100
Message-ID: <20261224164554.970498-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v3 https://lore.kernel.org/r/20261223203117.1652562-6-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-5-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

