Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156291;
	b=fz41aqNDuyvaJAXNuPFgCrUBj7MeDLeR84aLFlcyLdptOLwH6pNu6Az5X0r0TxYItUZ3
	 CTT2gdwiQszTzFt2iNk3Qqm4X/7REcjxJCw9g989Z0hrpLWnyX4vlj1YO2ho74+k35mdy
	 82oIKv/f6OHy/nNwcM8Phu0UEjycQRltR+opRaKDlBTond/lnJBwZv8rLQ2eF2TCIkwdP
	 hUqIQbN9V32MrqZ0EqD1S+qtnFJ1izLVkM5ZzRXfq7BLjeeTRBNolwHIVkLZX+2pC2EHw
	 XzqE46a/TGF1yketKd93C8UfJbrvDgt7kV4e48cKXibuspjHhjQqLHH9jXUmc/MIAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156291;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
	b=sQ9ATj9cwZ2NHyIQLlhPJC91jR3ZvpddkxOmBUKRauqR4+k6SPaPbHfCZ7oQm/+IuiQ0
	 UoKm5lznke/IKNWsrrgeY7U66pXalhKI9spajGJH9UAuwe5PySZxtwjfv/Ei7awss6d99
	 DSAofP4gViH7hUOaf8eNdgCecF6uyENr82hr1PNFq/J35poFxktqBaJ3jA9zRpG2+CUd8
	 UPxaRjj2HXZHLdhI9JJGGWhOke1TDDgL26LpqP/tKVaCXBjnEln9f2is932QNCNlHScN7
	 7JjYLcFN0PMgCFrxPfuENHtoQmLeCDeTl//0Eb+P7yk+PSmmMDm+Xa1wyMNpy/nMxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4A2606BF03
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4A2606BF03
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27727245e9.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=ytOTBMOr71iLbX9hMHzYeEAjANBLa1BpYFjveLPe4wCCBFmnnKxWsJnBFkG6hGPSfS
         c+SVYjhDm9okP963SXI8IAuwFqdaFU2T055g4p6sItgYhEUFG+pfsu7253RV/TgAYQvu
         zmDpoecCIHANAhC2aPxZ7/XHrPXRMjaZO74/qq/LA1heJkd1HitFvO1+FtQxBowytjNT
         szQO7JUBfY5GtjBDDVQ6UjI6eLaMMaPMEOvutAO8uZgomKlfdI6GIg6JJVyZmJNjMacR
         dQxT9WMPiYFwKcZXYRsbElCKr/hFUpNE1Sb1BdJjRcPRifI0YHWQ7Qqs6/bLA52uqM7d
         fHCg==
X-Forwarded-Encrypted: i=1; AL+hErHMyiPKAn2/duTAGLfO5p5No0hxKe/GTL0ufWXdjla/C/haxB30lV0M204B743ZRAq6poHcdBGBuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9WK78WIPewbCjpNVOAPQZEP0l6eCLlrkdlfVgTEs4tJaJp2zXD
	jpc2Z5KNT6kunwLqd/7dSoKU2B0uWBWXmr5jlc+eOypmOQLcTspSMXvG
X-Gm-Gg: AZFdTZfxhYLFIhCaC0ZVoUjJfuvzXFz9n9Z74Xsdxp4QZCrPebdikx8DRd7LthvNTU2
	4Dm8/tT9bGLgNxcuhJU2Px+ToV4ehuAYLZmeX48O/DYyMTIqAobvFycTLhAzvrV6HOQUaKF0jzS
	poN9ZdV321DJR76zvIHuOziilQfoGpDYGSqIwD3VbYD5Dw0prUW3puEN+JbrAODi3aGGykxR9B3
	MFEUa8Hfjh7LDmhidd3cGjcBaEstPJVqnJsm4BOIeLDvbYhoqaIH8iXgaBRcD8WJCCE8yI/5aeA
	wxXwA5R3BWtFyYjPa6HQQFhw0QH+1R4OU/+b9dcMUCxOcLDljR5VAF/3buyswzLvbt0VKIIGaD6
	jSpficFk+LNL0CuD8sGHQbAKbcIIVhoTC306NTr7OblLMO5KeuWOF+1QhTGBLCL54HQ2Qqacqfg
	kz4wy/BN46ZHyjzjSSTZajqs3hEE87+nRWLZRNNCdqR+lXR8DUJDADK+QjaJMnHdg+35IHxwsci
	xNttUEMYAgeTzd3OHqGFrGFG2fbNyPdf37WTG9ePw0+t0IK8FJ3rmzZ6xd2bHo3w+UO08WmRXh9
	qX5x/N3s2oyntvUg4ItX263u2Pfrc5cCAUgHGguxn+n+xqtbkYFNnJ8t9aZkxpoCJ9iICJr6XpJ
	VB4/KP0E5LiB3J6lekdQPa3FO7xMYLLs3ahO8b455yTocMw==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1

