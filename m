Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967121;
	b=RO7at0edps35mt3Cl3KsnQeg6TlF+e3VOAsYmJzm65avAJhSlPB2ozNpufIj1U2fxUjj
	 gYUc+E7cv5Cnhs45U1OP5QO0fRx2usEvQOQWWDO986+kFAxmN5gd2F3ZLH3jR38rm+bxj
	 PEvladeS7lJYxyQkqAUkSNNmBvR2Jj+KY7e14yW9E2+ymojZl2RuXFfCozUrTYnjp/laH
	 2V+hcdHlhGEx+FDJY9a7dd+Ns7eoNmIIuWxtC7wzmiJVwtJTPX252bvV3Bfb3DE54tuuM
	 WkJV0P4oTYSNsBTQKVnrC7kxqn1qLINfeYVgC8S3w2PxX6k/jTlR43iV86hHq/4IFLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
	b=mLe5AFBxv8TdesxL4FO9z/wenNAoThKpXWNiKaLlOhjBSigh8tYrb3WIaRo98Xa/4QiW
	 LcsMK18Y9BFo4JHx0JrLKIOBqBd4Oh40kLVvz8qmu+Y+C8JrGAsTevjbLMAz6M3TFmpzu
	 /OM/Lf0W9LHGUvFhTPMd8359AokRKkDqU5rs2sfMMcxs/Fe5wrMIk0FY/eQLsxc1eoULm
	 QJTq6Iu+vFG7AWbQIojFJUnVhtOZA6BhlbtMFZ0iBcQTuMiOIFs2pNURPqIjFGe/nNy8+
	 9fQmL3nuPzp3qYEDgzJZLcDPHZqtYeyUv7FI1iX4eQvetygs5HwiEEEud7uT2HLDrbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUAQLpB6;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCF7606A683
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCF7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUAQLpB6
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso889882f8f.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967119; x=1798571919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=CUAQLpB652d+/Oxij9oZ/6/ZfzZwfssizoeqFq1EtJlruMyc6VHNhiAzfwXMj5taQU
         V4DZkWLbst9e0uCPWj2iKt73R/AEZoGP31VR5tJ7QQ3j9z55HmhUdcwzTJgHWEeBZ33+
         T9bDkydv6Bt1p+/40UcVVdDfuYCVtgSENHbcgRIlcUoFdd+KS1dKw9edbO9/+yMgRhuH
         Ke7c9ceZkA2myAqlXqNb2ztIeVAJPMLCqPnYByrx5Lrh2/PX1qOa45Oglmi3vkuf/vRW
         3oRDZsRBGbStOmK5jrf4o2QYddl2qvBL6BIUd/wLqjTXJo2C/9mdinqFdV87Gyvhtevo
         UOGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967120; x=1798571920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=2BdsyBXY+7bow/ECf41HBuzMbLUNw/xf2JfYUM9TcOma53zgIOmiwMRMTDV/ABPe0K
         2a0JdXfp71xkKwSXJV8yAU7pgkl3K8EBp5BVHDXEtxSx2le/RGEQILgApt9Ue3JnGazY
         8+Gr+iB6RVi8CRl/ZPBp99bxFpCGYFoTGZsRZ1bZuuxuKRNB9YJ3HNk5hBYNq4vSWBS2
         Ktdfo0Dvv2SRu/HOVVaFJSJUcjDnWGpmpZxF9dxPJKqKrrTK+OEI7UwyDNhPljkqqi+s
         NRjLco7N0JCT3WE/QYIiOaGV2RUWP12IPDgaDbxxUwF+FMK+e1Hr/syztpnaYdZb+v2v
         sf6w==
X-Forwarded-Encrypted: i=1; AL+hErHuPpzFNsf/tSJHIRW5CRSy4xfIYpLLSakZOiXbW0MZzVjKd5zFr3KspEkFThoHBG0FuJuMTaySrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIfAisgty2xs52Yj3EaGszQYY6yR1F2j1cebeMNbHFKBUCYYD0
	yqzUdTNwkuA0tndmOmJDqGJ0CWE6TNI8LReLY+W56UtrwxytzlSQ4EBF
X-Gm-Gg: AZFdTZdlmnStpmYmrmJu5FdLqI0dZc/AT3aDsjGeyjFY74OFlpV7l78398ewQPut0NF
	Nc52YLWgjmvheJEQR3ZSGQCIy70utDKlVry2G7IguNPPL++wTGDzZjlpV9XTC9HDcMsLEB8kuMB
	GXlvBIoxpA85FCkLXCobjryvU7fwc9lZprkTjoV3nC0dlwtiAf+j58hbLwgMpmty+NrgjDGyGKz
	7FJPRzpDtx2DDt8cKz1FOaSogMvzKgBEu9a3LdkCEDqkUFPH77nBl7dlQbTMNwgcQzQcZgwdx++
	WNLWbvImcf1f8xSXSBO9h7o+fq5A9A1HFiNcBe7JDvYxKkUTZRp/ad03VrTrnSyK8qZEwCSeKFk
	ckkpAsAzeqQQ8v8vvhUsm1dN74nhva21EUb8RLXKAM+/e1JwT2fCyIb2QlCIcjyW9OszrtKclhg
	i/ZFKMhZRCifYku4tXYtt2VU2xCEqJmqKzkaL2SRePHmMjBC+3k4m4EH/ebDPxJ/gSVmO5o6QAl
	KcpW9S9u4yUpv/UNoEbm1E+fPYnA3xFN+sk+j35brAelDgvIRvx7XBr3Cc30bk/crwSfApIekVo
	UH9iK1aINQtmbXqTqVzqLyM9RCVZTIirTpTu6308akRse4x+/8ED+JQN269lOUvw2y40Vpg1YyU
	epGPOoW9D4CjJpjkCEaOxzW+e0JKpsBTJNk/o0MC5aJU8cB/1/KEtmLoKcVJf02TDvvrW3c+2qF
	MD34juEW/MnYXrvoLRwSctKugQdZhSgNbtRYL768ajYyNhlbVcjdG3
X-Received: by 2002:a05:6000:22c4:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4f00deeee64mr5942986f8f.37.1797967119518;
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 4/6] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue, 22 Dec 2026 20:17:07 +0100
Message-ID: <20261222191825.1086039-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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
index b1093fbbc15a..d3ac8a6e3493 100644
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
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

