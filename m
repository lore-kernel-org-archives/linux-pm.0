Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160952;
	b=pUSR3/Sk8oUkL0WGE/YDkwGX3SS3YZcJvqrWn+ms+fjk6CY/J48not90nLLVt17i0x6F
	 pLxMKdmvzDZsXSn5fu1YTUvNyuA631L75PToY+wE/AQ00OrE5df4XUdif8QnG+BY0E1D9
	 8US5cOOtvp4rDhUtxZfEJQl3Q0mYAShGvDGj3RsmL2ATgIRJ9CtIW6MUc1YAuH/jVDBA3
	 wYJmKKZ8ie6OnBp6T7aBTvsvUqTgZJgmwY58NavqBWx29UTYsWhtssOn8VKl2USLy+owO
	 WpPCi73vrtSGZAZTmuQQiDGsve3cVeo0SW9jeu1XZxWXfVrBHrwfuKmUfmJE5N2pLOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
	b=IsPh4kGMygn61TDu5rztfsNtAcuajB4Drtha49N5lVHhPlgboIRyHkIJArVpo7wlCFWq
	 9+xKAWqSO47J+32CxSkxgc+ycTn2dDzLO/u8Kh2Tso5VgzxD8TPmUKsi+Y1Yjjh2b4zYi
	 bONGaz5/rmc5c/a/qLsABZRK0kG/dEmFCtp9AxbRhjegZmoDLJs9HnBVt7pRvVW3uEWd9
	 lw2OS8nDRgyVDolLkCgvIX0Aj37ovHK9CHRa9/pKGKLKbc1b8lWONyzsHKn9VTLFXUgLP
	 R0XYvFvQ6KttDM7Yw02wzQ5gZarTJUSDiisBUYJvTEs6Do9fvRTnICevGvmWhBmDP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfTsDGov;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60381606A689
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60381606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfTsDGov
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so106630025e9.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160951; x=1796765751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
        b=KfTsDGovsz67SikzahtcsIv/yGFeEZPOht/ECuhJXLWxGVN8194UJ4mRRlJly3PeMN
         eNojSdBbIRUh31gS+1RDCNz+2RSnyKtLLX6Kx/NREx5kjf13e/1PFZN7kVfERde41O3q
         K4IHWge+KDLDXoN0e5LjbmZyByo737M8G0kYm/vc8asYpTxA7bAmJF2OMvbt+nzIDjQI
         hNvCz7ACpqiYiKShSeBWfMPK3NwQ6VV0VgKDQli/KOyfLRxQ42ZotXSNmEYC1kt8tfy6
         uShCcGFXlYETjlWuV60jzMn4BX/MxKukH3AHdFbU3zKOFyOeXXwwk7Lezc0dOcEb9HeN
         t/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160951; x=1796765751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
        b=Aj3ZcAq2u9sBhON5lJGRtM05p1Q65DSVvFPFRFIf9sTcOTd4x/LdUQPe34S3TRl89K
         ea5pPUYIiC11BV7To40OiXQgUrlyuqEC4I6Mz/EHJKoKem7pZwf2sRoyOnVXKKxv6t5N
         AdXHszfAaTIgYTK991sVQrUWBN8AU6zH7Mjow3bBbRByN5p/a7bMYTPOmbKNyiikiL3j
         DBrMwl10SbczWLOy7o6qVRgLtpc0eQ1nclpO8ifGiSjL4U6imB9kFPKEZfIS+Fyh3zRm
         rC3UMLUjXJdGiLunzhIEMdef7LbHVB175zq3XwOrWGxgtA7IX+ijzZFzAJ5rH8iXBEny
         p8eg==
X-Forwarded-Encrypted: i=1; AL+hErEKNL15CQpx6vtIUbyNjZwqWu+Is9iXug6UsLbrrQQGIAXe7Xt8gu6zTmnu2O/WGxHIFTdES7P+UA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/P2Fg3tdXnaMVnJu5xLpmgeRhxdBrQvrSHN0zR9IuJaA5VEkUE
	OeF4hLHs6PrFcQmPuFDiv9Oh+oBWBGLIUS9H+wS3YCnanwG4KrYqt80Z
X-Gm-Gg: AZFdTZfqqOkXD8BTynuAVRk07Ik7LjQtCeaF884Gaa+UDenWmCSmW8n4vpitP2tJKxD
	uhbWc9xQtzQTutUDx4PzPAiJq0tbxo+Xjyw3Enw4IdnWsa1W1t0MKwyEX+dDDoevqStYxduqpK3
	iuRCkJIC+SW8tqAKZvtlL9yzsYB32jvjchDS3Wbo+iAsVsR0K7LTz5wyyAYAtjdti1HNwlkLLh+
	625o6EGVEHXsgnSX/9oC8Tut7Cl4h1EQjq8AHILasDbYzKq33t0eY4frVp2molRFnJ0Rc23zJty
	BcGFgNM/mvj1kdFoHSYgvUFhnqcWUjpGk1S6ZIn2W9j15MvURXQaJXgoednwb0wyWlSnBxfKVZP
	EUkSMtkiXNGoqMx1Og9XsQi8IjNeMF4LbwwM1Rm4QkYRu8T9lXy/s+ivtvVYUgE+aFAavcPdeEk
	UU5H/E5oxdxpVnCvaBWfQnUUq9XOL+1bOqnY16PLNGdygZHERE12D7P/xn+VzdrC2+xxRS3jmZg
	N0QnfhDavSE5a2J0wbJDs4LV//uzSIchQSmK97TiUsUjgG21jg2s5F2fu//bEZf6n608xC4BCtQ
	YhzkyxQ3BSCZyI0DjtQNNcSryUxleIykvYGfYVJVzRVtuTW4idAsiJ1PnGDoc0i+FlBdcLYnwQc
	i3H21icKVPJPjhv0kyeJOFo2CkYVYWcm5e0miNRPCtDqvAi7OOlZC5qb//7iYK1SWpI/nlK8kOr
	qZCn+QI5TyeBbfzIZ84Hl7uyC4OLIn8k6N
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bb88817eb2mr785597065e9.19.1796160950880;
        Tue, 01 Dec 2026 13:35:50 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:50 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue,  1 Dec 2026 22:34:18 +0100
Message-ID: <20261201213534.343361-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Add the CPU speed bin, ring oscillator, initial voltage, and target
quotient fuse cells used by the CPU OPP table and APSS CPRv4 driver.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 81 +++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 89ea74ec6d13..3859c54b5ee4 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -328,6 +328,87 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248 {
+				reg = <0x248 0x2>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249 {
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
+			cpr_efuse_init_voltage2: ivoltage2@238 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238 {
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
+			cpr_efuse_quot2_offset: quot2-offset@23c {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

