Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156286;
	b=3+PR1QIQuRxdvL8MaYtYGmCwWUWDBryd2cm7tLX2ODT2KgfFe1O0ZLzE6IRGwamv+ihC
	 /FewXdt5BheRlDnirv5BXXsRatPh6cM4Uy7sVCzBbE7S5CNhR8DdzOw3Sz89g23FbBaFa
	 FRQXMTsQ99D55TDtvjfS3B5ASgrS6JzNs0Qt9i8AUVa8liWsEPqclE32yY1caxI1q038T
	 UwgKTWBh2B9pPU9wnbrPlhsPfM1N8IpmjFXrYIXw4B5I/wlTtO5Cw3dmhUja+rOLgvqgU
	 /J7gB63yCnVaqkUjRJnvk17XsQCQeGO2TH6Lki/ktz81AyOl/xd/zgv5sg2l6V+dMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
	b=3F7PnVR3P7hljPakkJ+wxKHnaC19e/uz7awUtPcH+3RZ7wa7fMhqhk9iXx69wZcmxa/z
	 XouaLs4smWtgX4obLvxc3I3xguM+0QOSq7l2aYibFbzcEfV7ENEsnlCq4BCaSOeJyJ2yZ
	 C5P5WMpZ5jQVjvfCEVE8FYUZVI79H2c4P5H8zUAazBBdHpxEQxyZ9HI48XguB+7fzh3ff
	 zFXYk7zXjOaNgbrAhyAwKg2Mhkp1zv6/H0ZQCZr6AZpQfG97ALuki3kebWb20UjZoeLqB
	 LkSNY/CHEGMmW9XcBZZ56A4A8PO0P5q5X1tNDRwS5XooM6nerADNNnhfkxm/l5iJSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C8B6086927
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C8B6086927
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd813865a0so783315e9.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=XqpsuOZExThk8VGk/McRSXROyZjwEtMu7fbD/rlV/xN1vryjSi8/uKIXOBCuPRNXbL
         enPcdJakkiMa1NizV9AA9ZG81Xc1s4mYL9SXMjm5SNcAYJ7FQtC82qpTX390ZEoeLKGM
         /MMKzZfcqyAHP4/491IvFEGhPf2jvSAaLSM5BPgQMG0dXGfcfHgnFhAaYA17FkCZeZYF
         GAoLL6KVnH2MzpB7Yen4a5rUVicjmspOSX+AtlQ/t+z/mIG0O0H3UbwbjMA0Yk7kRzqw
         qnHrzQoCYjWonY+ADcuPOHjypMYRCrML3RMAJKZqqzYOKWotHp21n3FLoaslChBu2djx
         eZgg==
X-Forwarded-Encrypted: i=1; AL+hErHIXGA/G1wAKFrfanl7rJEMmeXm7Lwg+Fja8Cf7LeMtzlAFMfInZyTXXqL6mQIA2nruKvRZShICDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z89/tU7Cu9deWyHFsdTlOpILgu2QUEb1IM5S2FQD0bVOMXXn6xy
	abJZDavxZh89Xqt816XrlAlmqAbbxTNniRih+uHJxYFj3Y858vTQUG7Q
X-Gm-Gg: AZFdTZfZpntzqopBpfNqj0pX71VCM9LGDaKYIq22BxnwG+5N2LNkXntBMb/th1gmnMj
	9qfqmGW9+5z+/exczcoBLSvkfOsgw3WxO8sWDzkkyzVrocwAot99MvQabQ88UiT38Cbl1Xnbv0T
	5nSeK7NTUWrKKDHO0CV2EkoHIrJpW0CXcQ3WzIAGg9TivcVYqa827iV3qsls4rZKoxrVfLdUR0Y
	vC7daYjEEmIyu+tgTJGi3A8zvreSHSaFNAISEWc/L7Dx369qkT7sdy9N2KNMLRYlsVSA4/pszYm
	JoZ+HxQVu/8cTjlmZTUO761nvNiQxwYsiJnlXDbCJmIhgWql4xz8ILEHF7GL+Qto6cwECcYOHzH
	miSUeoQHGVGuzKe2PEdf60jKiifX1Xx6WrS7HLRwPQfO0q7PQe9zH1zpjJ+5sF67//Ni0CJR3Lu
	5CUebFNrCo3fQ+mj6xXo991/VR3Hs8NozhC/sjJuV7tMvJzyn24vdlPo8snI7JopS8Qm0hzyRzV
	vAOvfUTHRdHT9ubZn6AiLmiNMW3/JK25z+Ll/uXwsOA/VnZqI6KQ9nyLIJKdBUMKvZr6+v0vVjr
	3ie6oZSE9J2rMgzTJmWCg6m3F85SYjjq/yyzHNWTMi+JgA4Ilfh2vYRriGpi6rmHzhVuR+K2m+X
	2VIFP/dzQZmQSWTlRxI027sAz
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

