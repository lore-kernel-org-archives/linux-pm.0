Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156269;
	b=mH3TmI6Pi72anrx4egwzynn06NLcL9JF90CRLuhywWyNFcYmpI3bl/Ry8ktqxQ+T6EMD
	 qlckRqQ/G9iYncQwcfB5BgO40L/9iSr5ngIKB7yo9R+MFmUDtpFotnx/S7JXp2zjAiryt
	 Wk727Pwd/0kycaJd0U8D4vw390T7eVt60Nyxrz+jOh8fp58vx2aePKbbxB5yzTJUAMQMR
	 0y5g2xAdKLqJrLFPIttyId3sO9lB4Er2gekSOcZXXH+KOumWH916aQVESusRV9xkOnVSG
	 y34A+NpuT5YZ8hiI72kauxXh/TNWN3ypSM/ocTicojYMbA6NAcW8/ZX+9BUSFnYQ3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156269;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
	b=WMFRSDvm1DVVUyaYVFo1Oi3UfvbrOPFv8wumodfOETDWvs2VPd7/Xvvxjs2sr+lrICYO
	 gZvbzc74/nhv0M25mVyVNtUrxrb4gYZfxiV2m5W8bsYBEmzHjucP/JUVhm8L+bWUfHpQa
	 pJtGxXBcBACzdZpqfOLCw5ZZTCGCKFqjQ3atsf7XHuXAXeJgKEobddOguUYsYUPsi5JGm
	 FjZXKCf9fuZEUfkNUrLGOWDOEXuRglivwft/HDF7MEjbzcZcL8JTydVEUk3HeF8hY1qJ7
	 aC0Gxnf6GMm/RrVNL21CgkCSClRmvoQpgQTHEFynnVRmfbYze68oyEgpsq3pgpl24sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DD7606A696
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DD7606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd81927addso36155e9.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=bnM+qI7dAKE6ZFA/PqRpJylpcdkuL5uemr8jLiEWZ092YPyeb4UclH5PwB0JXyQmie
         uq6ta/qAUWNXeDxEkdbp03kGVPiUtW0r3VNP5aqxcjiiP159Gn5VFGuEsYNmiPv/OMXs
         zfjJIKw/cyJDd7Hrrza3sR1J88Ubs3O7ttiwK5hZ3+K9CSpEDTopeVA3xg96ZHNJ5WFo
         Xz1ClPn8ePBDNgemptVmO8zOK99vTmv9sI1zZ2mGmFNRMAh8Zdw0kEczjJcNgiutZf0m
         i7i1RgtcOJkV5ocjI32ph3JiCYlvx4ne24HQiNl6qfxwZjcLQqCbOJpyZVyPoWmpZ1I7
         g2wQ==
X-Forwarded-Encrypted: i=1; AL+hErHa3lJXr/JUHBMrl5hQxHnBvNtvq9zl/Rz2+lyDKfe2IDF1A8GHHjOXvT1Qpvx4CcxMbIkTnkqSvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/urdOvwxi/8MiJWFC/l2Gh9V6tZ9XaYUIKxdIMOPI2rLUGpPlk
	3vGDW2J/r/ZQ5JHb/AuDy2vi4y1r6xSoM7xyHaa8EM0zFZEIqsjDAWlc
X-Gm-Gg: AZFdTZe1XE5lvIKZlZyt+uJHg8l1CbaFW+ju26SG8cHto5t71BdcIePOIagX0JqSyGT
	rDTa3IVmHHD8p1gLnYCcWD59CkFIgsZfVk+5EFtEgpJavuuE5n+Syzy+fordTc+Ki/6pvvL7hIb
	qszs2rhmFLvLqK92jixDhYKnGbfHgNTLkfWXSFuT/kYrk+Mp6AzqUoqMh+T9z8doPas8yrXHiVa
	Z8BkvCVgryBZhbpuAuWEqHJjIhdBY4zVOvCMOoSItP2Kpgg2Vez6xJQBD8y5Dl6ilYj7H19LB4M
	8xPM2npwJO8EonFEB+6a19+86qPorOOduHLqxwJfA3J+BDbKhHwivR7kQWq7y0ne9PfAFXloU8C
	s0YDkuMikgp2nQ3AmdPU3EiMI7T0Hat+SddDo5DMhOln9h3lCCS0i762Vkmv2/lRqRQXAFmztS+
	FpUru89pAzK+uR/eP24LcBZIzIfa6XWKojfnpNoXR+wtTFFBYPZkP8DSTWz1q5ihaZEEptOXPz7
	kKwCnUUlvtYeRHnpMbFgRONxyk3yOzQAXMO7nRCWmC3qddb8IdIJ2/HNnDxV9Ft2TOsbl1oN/Zl
	Uyquh9c1v/q9DlighrEm02PwEi2ltO699UpgAskw8jGNaFtKVh8XPkOE4p9QX+QIAKNpoJ4eMKC
	F9QMgw7MdjQxM0Pv9BePlbA2d7KMM/TjcEF1uODAulwPVHg==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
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
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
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

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1

