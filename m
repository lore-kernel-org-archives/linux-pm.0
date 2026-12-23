Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057897;
	b=1ywWsE2kIqBcvR1fnruCI3chqVOs+1Tv/IeLYqnk5WxAu6LqATDPi+yvQKdA+WF4qcLB
	 tyCsydMS4VH+/uYYxdzJOhEqlfzmHbsCOZZGSHfykXs3QYKfQ+vloH6X9/MGxcomCUp9H
	 A5k2rEYVqYH5fJATFPlYi6+rEfpmf2OUwlx1HCh8pq0YLJlleOMKf4mCa71SQfp/GMDA1
	 uIc83MeKHM9haRNJN6OLGfhqsgzwxoq5HqdGNocLqr16DHhh2ahaYbk5fYxItDBYP07Z0
	 xNPewIsYojjq2lQMhIH9YrcFjc7WleszuiYLwMKviDAyUVIcTPRXpcdXq5SXt32IX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
	b=ohqcp24y01w+rUnLjPqJvbC576qIs+2dVI3ljpKPsuv5cbDXwaXdh5sasG6VgkBgIQjm
	 kaaCZHrZQyFla4QX+sa2u1oSJGlON0xOJhHcsmnXyQhgqDSCoLGXbeDvHrCleDkQDN6au
	 bfzMtFFCL2+n/YNVFcBLUuFCxKL6R3utAu2RJ/ILY13lSRx23ImxYOg3NPK+R1mVgmftF
	 omexz+R/BZL/FWvkfIwbnqTJmLc1+KvzxOQM51UQTzSSabC68r6sxjPDLXmk1Xuw7Fe2x
	 eiyExoJAbInpFinE15+/Mn0KGz7UCRTFTqg0CiQG4uQYPnOaL2MxTQ8rCTajwNCRYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5296606A6A6
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5296606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so20787015e9.3
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057895; x=1798662695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=yle6MR42ZPCNfQ3djw2GTimH0RnKnJohK16vfjsKqnbLseVHiq7P9fyEzx3Pe+NvPv
         12xmd6RgdXy3a+G0k3WhgQBrHcaYjvjZF2JeZnrypDIt8vtOqMcbWo2qVI6NycOFTEuK
         7/lzBXlie7ZaqYoy3t6OyIPi0jd0dqp/+hlxYnYsgQ1ZfPSdemgAbhkEak+rsJ6glQMA
         brMg18WGxqzHaLXa7Z1AGN/cemufz00FZJyxeowPWbvTQjJRQne6nGHRrLL+Auvna1Ry
         iTiul3JtcdMlrNXpjQO3u617t791b5FP03SumXoPJB1BWyZhKlMZCJLUEwbmbXEv+QUM
         Td2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057895; x=1798662695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=WQB8Ti0dZqeGQGR4eFBTtxT+peAgXBDukdXLPHepHTY9Uh/jyMzC4S3FJFfcAbQJLC
         92nKW7aPHgWvXG/BsUgGazNxr43ZZXQn00l6cyVE3GeQpuOviYgtoTkUqCNFTRJ3draJ
         Y4Z4zQNZoOP2zwxrvE8TapEAQJHg87n9b3k1VmmoVBqMRd68IgjMEtPoqkWg2Qg7Y+Rf
         7KdeylBO1mcVAgvtcf7uZBVz+6hq3CdBJmxvWQbBy2Uw8c6YAxMDw5B0IFT1r7/uqJ25
         FloV1llgSdTI8rtkoaIgvTIiBr0UofEehfIY5qVD38Fa05JXFdzuZHKJoz9KgN210qR/
         VG7w==
X-Forwarded-Encrypted: i=1; AL+hErHdRkiMcV6PoRIyriy06YNYTqOup6sNtOWj1XGvB0T/7fcCnVSe7vKsekgg4fvxJUMuV46OHCAAGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyK/9n0qwEvo3Q0H3IMZUSsuc9OdvsZajRnkNO7ZQ00RWeml3b
	cFyp9y5+cl2kooV7XKCacrHYPAOeWQbqRo0VXlS3U0lh4zdS9hyYxqMA2YrBUzhxju+mgQ==
X-Gm-Gg: AZFdTZfG+Q7JNtLTvHM0+CzkiEN3tnxn7oO0qPtkXUnuHXu5hmNoqXdkfBBMCqPhdMf
	WDkPXB4vTWu9XkWkLkdSQ/gLjjcppV4XFQ1NV2rvKH7vQaWcfz88ksxiSVeiWv37hBS7yp8WgWL
	+ETiAbOyBZQsDDPdCwXRm/TpkeAvgdo/NHj9TS/JI5r61lXPYZERzsFdRJDg8t1K5LhybDiGueh
	DFqhhM33KK5URsCDOkqWC974a9BF8xPXr0JIw6PeIrsSJ7yrS1BvZmTbSg0IqmUu8fr3t+3Oe7t
	2t8NDj1h9LWvy+ddTXUGvcHPpuN87MUWOF3ot5ps7ruuREcF5GAW4z54bUxdiH3dlymohKY613J
	DL7vZ2EnrGei8AXclw7viZTMPHJkrkOVZ/2Om9qqiGaTUNtMWu4/wA5wwn6sqGqKmDwAGsrWvNM
	BWCRltMLJVnXV6DdWIbxMVQLeoi9PHcQNDzrEr9tQNu+eDswi2k3I//cvPSS+7YknCEzk0bk2tF
	0hcjZOXpC2R5M2fPJJyRW3+7z0oSYzlJPsnq3gSUmnWd1ja+WEly0R3aAlVzwB7th7qgfCHWnv9
	+rOTy29Shzg86+hpC+z6ZPhu249DI16PbEEPyd2aAXSG4D4DtAAhvD1dsbr2bXlGj4YoxqG/iGl
	Q+YIh/Cy/6M/XYj5tr9O1PyeOCam0Z5vT8A/VMt+/LUaxxypCPviRfkKXrogyOETAtLIjYK9Whr
	NlcNwsHLNa8ZHEcknpvhfA73IyhnYKAMdb7RWP9B3FrjPHjatUd+9R9zI=
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr113512235e9.16.1798057894906;
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Wed, 23 Dec 2026 21:29:56 +0100
Message-ID: <20261223203117.1652562-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

