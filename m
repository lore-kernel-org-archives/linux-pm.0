Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305717;
	b=jlU7Iscg62BHhPIabccOKX0kfUdhtGRzt8Lcnm13AeKuKh5F+CafkSGaoMc5nTLapETo
	 ETiawq+yCt0eo0SyuzP5S/c0SAkm3T2E18ZdA/7jUUJsvB4mpVh66FriMAz8s451VEfXi
	 C41A3a6i/WUfr42efUR4C2hGX6y9iYHqjgBtIUAevPyYNavNvZo2r3eRF9DbAVocsGOLa
	 mijYFr/rx03KWry5hFpVz40ftt0QbIoueoiDxxeyl3zf7J3lOe+Tfa/cCqMmrihf8rQK5
	 vO9T5twtu+3bnnN83KXR9lH/hGhTJctVMB7V2/7Mpb8FKSlWFu4eJRi9Qh5KCX3VSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0i37mgEjf7olJF56xD62RdzhShsi5+uJrIGWTZ0QEe0=;
	b=YQ7HAd+2AmMtHL2VVUlcFWAaYhLmdTpebGonwmjoF7GM2nzS+St4n2FrIx44snijesxE
	 gQPpCRKa3EfZBim5Sot7SaIDBg66QqrphyX/TrlP2cSU2cTWPM1I31e2o/tm+c2wgaLNU
	 Lr7fky8BMQ1BTPbGsme8HkqogWekVS2uxm7AMHV1DUiIsQ5e2oBo+K1yXHKryUveLVBpi
	 uB2FOdYQd7Ac62dwzt7AzrEH12NSxCA/KeCOTxUC1vSpinCMvHxTlhwkoQhDSA0ZWVYoj
	 AzclT9iPgUiGUQ6Lw/KndcFv37s+6Zomah70SkndIfuwpndk0ckbFFkEY/2sGOL6a9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNJv6eNh;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37747606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 17:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37747606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNJv6eNh
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1870865a91.3
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 09:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305716; x=1798910516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0i37mgEjf7olJF56xD62RdzhShsi5+uJrIGWTZ0QEe0=;
        b=sNJv6eNh+IYEEzascLOaGqZUfc6JDbo9tpxBstqcGdcb90oZMMtnLXgiWt6lLxaTMI
         jR4ZF7FGoILyxrpuWi4+oxNbUhrcbSqg1OMBY62VjIabXA5Z5TAynbWuIMKxK9ly5JaT
         6rW69o9sQhpHpFNTNqbyCBDAXoy9q+nAiMXfWGiKAMKZGBPULj++eiQveXHpGpimz3E4
         GemPPcMflt3sCfF3F4lM4yIm2XC3o1IMLjBQiIkGo/6jRonnbCDYi7jSTWux85Ui/6Ed
         rt79kUuLoy50ERx3Utj8kARRa36+DMSsUs/24F1nKYfP1wPU55JoXgJ3RGbcQo1QQE0o
         6tZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305716; x=1798910516;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0i37mgEjf7olJF56xD62RdzhShsi5+uJrIGWTZ0QEe0=;
        b=wNSFnLtnkObj/6LKHrr/MNjGMEKDjKUcfszILA4BiIYtXEtjHIsSsuQTERc45z4SQX
         5O6dRGNdZk7IPxuVzl3t5CMZd8WSw+W2Zz3/kaJKbR4WxoOXExfbIKkG9o4GBVdkK0JB
         EvfuQKWGdvgglUFgbOU5boWkZNv5z16QBqRiCugkZPZ7VfKLkluzxb429BscxpocaEGb
         +azG2Wz08Nos2cRHyiTNZiHaZLJDOXLiPawFMWbmZ3Gb8IeSNJqH7CB7k1b3etM6tc/G
         hOM/IPupXWq1kQ424KK3zq17gFNgB9GppP6s6IQubJdWLS+FsT7aid+vOegVYETSMzEi
         bA+g==
X-Gm-Message-State: AB4q+uG+gGTEhNKa4rfNhc2xEmuNEqJ0IXaDPypNfUKOTYaLU5drn4sD
	W3cckhvmv58xO2meA5jK4+5CBbnoKlY23W0m4Cvi90BJSaZxVRnbcbPRkhYCkPnI
X-Gm-Gg: AZFdTZfb3hjbvRk1P+LJKBfLKjsw+nKtvi/cqjDnXmpSOwzsblkSWHGi4a+raOq6zC+
	Q7uu0ERAM6Vl1ybmjGGsCZh7NldDXF3pokma533mCAGJVw0xf8MKbcBWIUWpIslBNrydko79ZOx
	Td+oY9tqNUsFqV712wQisBO7kh6Ilmf+e0M5h9C0b1X9faawsR5CxpHO6db6/8KAjbCF3PfO/HT
	Q3MgL9szaOIpmD9ec7JUQASjBtic5H+KsvGvZT8HsiRWoXu4d0z1knHrvZ3z1YgsmH7wu2F2vN0
	k0LXC+NHZRZ8iFIKSRi4HU5YfmF3Yfba3V83z0VXKo/FGneFkboArl5ELXKcKwR4+uokeWo93M8
	KEvHb6Nv9IJvk70zWBVXQ/M1RbKqhZCv8to+azUXbPRQD+SF6Q/9xqEydvfDPMWk4OOmdweYcGq
	jCHqGAQ1YLK7MhplTDQCXPyhfxHIx1OgVq8UO98W6ufh/y3wE8R6npCUMThe0St2Bue6LBC7dLr
	rjaMWzQGW2FTyPab8aJMHMLU/BCXc5uoqzDARKfaJP4iNfDcXSPytYmzxwODhl1WuKuRA+8NSiu
	iQ7hUWxfrId5dtFpUVjtjEKqUsOYGV5VQBfsqb6C8fHOibQjCWlfF/rvV80+4Y3+P1cTiFimtV3
	UtMgDjGfufyCr6kJ2ws/A4pR5jDsZcQHKzLr8INscHJtLYCxClrpOnvHIRsscTLUZ3bBseg==
X-Received: by 2002:a17:90b:5101:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3bbbb7d3e49mr11184977a91.39.1798305716473;
        Sat, 26 Dec 2026 09:21:56 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce44d36f221sm8699389a12.15.2026.12.26.09.21.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:21:56 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-pm@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Nishanth Menon <nm@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] pmdomain: ti: fix device node leak in probe
Date: Sat, 26 Dec 2026 22:51:33 +0530
Message-ID: <20261226172147.4575-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

for_each_node_with_property() takes a reference on np each iteration
and drops it on the next one. The two allocation failure paths return
from inside the loop, so np is leaked.

Put np before returning fixes it.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    v2:
      - v1 was not applying anymore after the devm_kzalloc_obj() conversion,
        so rebased it on next-20261221. Fix is same as before.
    v1: https://lore.kernel.org/all/20261001162755.50666-1-sinha.aryan03@gmail.com/

 drivers/pmdomain/ti/ti_sci_pm_domains.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index efff66bf6..101636b8e 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -272,14 +272,18 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				}
 
 				pd = devm_kzalloc_obj(dev, *pd);
-				if (!pd)
+				if (!pd) {
+					of_node_put(np);
 					return -ENOMEM;
+				}
 
 				pd->pd.name = devm_kasprintf(dev, GFP_KERNEL,
 							     "pd:%d",
 							     args.args[0]);
-				if (!pd->pd.name)
+				if (!pd->pd.name) {
+					of_node_put(np);
 					return -ENOMEM;
+				}
 
 				pd->pd.power_off = ti_sci_pd_power_off;
 				pd->pd.power_on = ti_sci_pd_power_on;
-- 
2.46.0

