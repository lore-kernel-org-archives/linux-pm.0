Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485067;
	b=DNuKjQidMfbwdOIUXkKQMRGHtSGpP1k/rSOrwU09YSKsNi86Wk7pND/s6z0qEKNGsuXe
	 k9ibSCLflutJBHpdIogePcFeiBfeJz+U06N54pkGUf1WRGWAeiM06+oHLNSZydpIbW/wp
	 EjdGlTGSgw1XGDY767ZslCxCrTMfg2ok/OQHYQfc/Mb7AAjwZcdwL5fVmZ5fBPkv8V8Ou
	 2nqfIhimTOht69wpzv+iYtU/vItdgzVuWULnmXORCivgrMz8anEPzq39er3vXT1kqjA+K
	 /9B8iWxXrGb78bMSqAd6DJx7a1VsYgl9vJq0RYDoUL2N016a9Fjf8Poj5fTUWrydC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
	b=rCOy+Y/0nWcoWMesNKX/j2C5bMyFljImw1yVzSuFQtyNOdLh4GeZXRCaWMrYqMDG1jBs
	 pJ45Ul6z8u+l9w097kBoRwrHjEV87djaa72TzqlC4kuZ/DXvWy4seZW/NvP0C4bJlKpC/
	 5O1M/8y59eIFXry1vID6e4xg972Ov6T6Yx4PKFKfS5pOYQ5iyF55eym9+abVIGj0iF8j+
	 WyEL0EFaOj6HC9eRKQpfrrugaJl65Fe7EYFS88gvofA+aR98yapWIDRYeBJY7miNxuea+
	 SJwa11CJ6Zt41vg3QUtU2hlAPdqbZSR6ZgaVpglmyKF7JpzaUV6zYL7MUDC06y3a44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=pSjvMciJ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73510606A688
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73510606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=pSjvMciJ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so1707369f8f.2
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 07:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485066; x=1797089866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
        b=pSjvMciJrf1icRSprhDXJjsGGImcNJc446I0ii1IOlT8hSC/mZ58RXVUl/zgCwplD2
         f+bRwf0KgSrQVlZByCQm6cpAhLp6qyOG1dXO3C5Vp6ipxPwveoXsXnT6yHLvexbxZH+a
         vk/cNtGDiDN+yNmVorKnWTjlbi9i1zyb0v83WUk0SIInjDFidfxWjCQxjIXED3JIB2dq
         U8IW0aS4EQqOYx/0TsQxVjz/S6g/LCO/ttLqQDPMyYj3ofYMiEjAhYGEVXA3WvhUoH06
         /FKqorBhTg3nq3O33ltd7d2Dg+HiuxpKTYoRokxYaj2WhIt4WdpGEhvDTPrj/VL+tfTK
         A1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485066; x=1797089866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
        b=YiHppKDneOyQm/Iza6mBPck2M59TTD1afRzhTDdIeHIVBDOb6eEy0WR8zUzK8iM9WF
         DhIcA6G74jTNqW2+NkrM8ZpIPaGfXgVaUIkmfvVaELZl9ac6euekru9xPetCTqvAZisv
         ozClMa6dEs+ghrvcqq2SHxem4I9KdvwIVp2+0CiLepMT/LxC2YO4zC17alX2WJktyxLl
         iKHxyjv2i5vWdqHdD9fBfJ+/UO0rWdPdpDhKA3Ver0Ps+nYjTTfHGTgNK5koGPwpQnrM
         rb8t5z8/Bt9Dftwsqgq20vjMlO2GevF8SQ9SU29IrOUduyM3SkO7WHhC2ApEFNDuYI+N
         TgRA==
X-Forwarded-Encrypted: i=1; AL+hErGEkDUKNGMhagVj0ejQimHfH6ERuzXn6BUdtCDMZLmJyr2OdV4cPNQ01CacdVWn3LKWoyLLhCpaRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIkboOHzgSCxNDgF2k/UQm3B4sBhoChJ0vFBqxh4hs/JrXMHqW
	dNxSICwS12YjlJuYYh8eZjM9Sblm4LsG68V+vxZDcGLLfWYlt+V380XnTik3P0Sld0M=
X-Gm-Gg: AZFdTZdJ1ZvOdlUmCuWgfK1/ZOBTLLAbqpSho030ZyCpVMggaA1jEaKFKTd9SnBPfXA
	Vh8xhtKdvOZqKxH57oNZ64mWDR3co/RhqydW0hp9Bgk/3E0fq0jykzQf5YdJUcrD0kXS0tgi2Hr
	TczUcv/gKqzQCP1ZpIscFNLkIgJPcGs9v6pjsfzRLVa/u9NaXZXIHzscMvN/GLmqz6fE35pjSws
	pahEYoeFwLiNf1MfTGLVfcTej5m4soDppct5BBeXDOggBQ8LasfscilhSeR3j9ArZ+lrXZfoEPP
	aiXjhYxjDlCni5aNarFRaHQrATTDp+1Pc+hzshecXabiAgB+o4CbgOsWKDhNRRPDCzdPyibmE5D
	RnPCVFZ/cI2mgU9SdJpDJt2vGRKf7z6Zm9nIDmTyG8ZVugOLNQv8+yh4F9tWDojKQ3PKijqJ9yC
	BGGizW64R9U6iK/LhnAJVRGAU59orMzW0/vx5F11XwaMCoCvyS7Ni9sHBVZKvptOKNcHAm2pQL/
	LhCGlSoA5uWhmtgLlLAEmDmsMR7zb1U/ygajilm4Ndq+H3lCchlxgE0H8xo6t2MWxEK1tBFX5AH
	q7w1rHZzjPpt7hEfMeGTQoVH2qEl5/sjkbWkq/Y67OGe+xDfhnWXjzJ/Q6Q4orU=
X-Received: by 2002:a05:6000:290c:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4d1e8db79f9mr12327731f8f.17.1796485065846;
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/7] dt-bindings: power: supply: axp20x-battery: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:23 +0100
Message-ID: <20261205153625.21329-7-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's charger is programmed from the monitored battery and its
registers differ from the other models', so it gets its own compatible.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../power/supply/x-powers,axp20x-battery-power-supply.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
index a90d558e7..6a0a0c3f0 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
@@ -21,6 +21,7 @@ properties:
       - const: x-powers,axp209-battery-power-supply
       - const: x-powers,axp221-battery-power-supply
       - const: x-powers,axp717-battery-power-supply
+      - const: x-powers,axp2101-battery-power-supply
       - items:
           - const: x-powers,axp803-battery-power-supply
           - const: x-powers,axp813-battery-power-supply
-- 
2.39.5

