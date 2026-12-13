Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150811;
	b=UP6Jvyt0JyhFOpQ4/42NOAURj7tkJWaKyJZW1eo5XpLM2RNqO/bVUv928zKi5a0NnHKB
	 +giDgZwlVgPh/505qqo1Q+2row304a2GDNaBEls2fwDAYD9/AIjKDZ0WR9V6q/0KJhjTD
	 kkHQbgrXWqCMavoQUinaG3RCn6grKVb3m8iisymwq1gF5M8viWlHjH8nbYHIkWAmKIN1R
	 xRE6gVXk3lS2jzxYC8HgTCnX8ooSG++ICN2X1KaaeEzMgOBOAB4KhfpfoCOJKEVqNOVju
	 w3FotkV/H/rQOcEobBd81+EuLO8FHIQwuTUOUvHxaGYbCxTbQnLIwMalvifWmzxpX4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150811;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1w4httlSeiu8UstLrxDq53VyoC1fjccuM2/zG78KNNA=;
	b=hfxFcUY/ZR+6lpXGpqEe6l3Bk3nk6paOuPsdnHPYRUlizJ7XemuyjBJJbanGHCn6oydZ
	 S4XxZnndda22I7ywp3ndi+E3aoSZwaEv24rSGW11t9guKH206pGv+fGgq1gEPLDm5TsuF
	 +SzDyv+JaEuLDMbs7fwPla4Jj8q295VT/0k2UgE79tIufsMEMOFWhbfznfIm3WfvSV3fV
	 xMeUSy92vQ+KXy9KoCbYwqxKwFH4wFZg9BBz+oZU3m02+CfoMafo3c7hPr4e+47GB3hxt
	 a+Yvktu5FyWzjWYnuQgGzDLth5jWlxQUMKzKr/sXMYFg0PLvPSoj4g+QeDiQgWGsbfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heB0rKVK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123DF60A380B;
	Sun, 13 Dec 2026 08:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heB0rKVK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150810;
	b=wkW3WJgFSxZX+FrhocPqrl70ZVifpuEaiV/ZILVZocDP9gNDBquj8tBXtXs8iG/BGvOB
	 A6gD3oVAG6ajHAneEv60KwAuOYQ+mMZH78c9kVE/z6doTdcOhqO68VBcE5gN7ZVbiFlhM
	 xjKjlcU/t59tFOE1sekcoATUTsJHlOvfwk074VVNkqLTeYQWfTOzElzLBqotLpjJg1+fg
	 y2wwz3tir73eH0953IL5QnrLpJdTlPa3euSmjm67I77qYSftYsBF58a8KE7TEwst3VCt+
	 FFEcgdn1+0DNC1JgHVN1s+Di41K9yWveundn+gANrHR3SiPMmOYyPdp0Ke0gHhuLGOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150810;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1w4httlSeiu8UstLrxDq53VyoC1fjccuM2/zG78KNNA=;
	b=ZyhQ/pSAp4Ld6YDT2RFzISL1gu+P6n4eDvoEkAv/UAsj17HbTW9QK+R9Paos27dD9Qng
	 sZ6O8Pf1DcDs071METJBXb8EvDCHFrCsG1q6x7tryEYXTs54To0p6TCy4jhG/ut9qDqkj
	 QJNyYaDnIfLBeHECmA4p0/dFOOLk0oI33kB+T6BQbGEtJ6/q1EUEnsBE8FuNzGUg4tQns
	 cIxPrCMu7VrlF8kGDk+rbH27F9Oaoo7eLpCzdGQmjl/YoyAa7IXDss0ChDO/l6alf9SGe
	 xege/6IaqSxTrPub3fIvqlRoaJuKJVr0FYXo72scWi9T0ldr/es9og5Xr6FJFdzh0hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F73F1F01801;
	Sun, 13 Dec 2026 08:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150810;
	bh=1w4httlSeiu8UstLrxDq53VyoC1fjccuM2/zG78KNNA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=heB0rKVKMYAaJ4qlX1PEnRjrdVvCStAAY1hso07qf5+86+EFP4GCiAbTjJsF98SzH
	 S3Igcmf0xHzARXp3HA2VYti+JKefp6/enFTvFBATtNxR+nglwBgBB+XIAVfkR3/YZB
	 DDUeGOUIwZMWG3bwKd0egx1mlkWvtDzFsfcoElQcysuKQ6aKlr5pA6AXc6vZjSC9nf
	 jukvBfM1VtWUs6Qg0+b94NAN0UIFIQVLtDNZ+yzv2p784PKg+5qwy7mrt8exwvcjoS
	 iAHyCxHJTdDwZZnSBGDx71X+T7z1JU/Ash9OEGvvBV5ua39YJey3fxAnxMIrgaWR4c
	 9hN363LLE++2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF42E53245;
	Sun, 13 Dec 2026 08:33:29 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:29 +0530
Subject: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three performance
 domains
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAIBSF4a3EHSekPZC2Eg3MrnUbmGlFEO09r
 eEH5/w3BPSEAdrsBo8nBVptBM8z0LOyEzIao0EUouGCl0ylOdPuMB43ZhopBlXVpeQa4sd5NHR
 9va7/HY5hQb2nCDzPC+xLL51xAAAA
X-Change-ID: 20261213-aries-cpufreq-f682ba45381c
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150808; l=1188;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=u+Qv0YysBcWNapU55ArRpWiGeF3o9LtIo+VtX60qKQM=;
 b=pz+TDrPXAjVbyL66Cj6AnyT7fwxE5ffKeCMA4yDmn2y9psgAzEo5Jw/QLT7oyTdmeXjwZ4x4S
 x+vNo2A2J8rDIWz6OWUXJWaXa8k55qK3gAV8aoE2/NVfpV6zyssGtTh
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
Cortex-A710 and Cortex-X2, each with its own frequency domain and its
own register range in the CPUFREQ hardware.

Raise the maximum number of register ranges to three.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
index d0aecde2b89b..3cb32c1a84b8 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
@@ -20,7 +20,7 @@ properties:
 
   reg:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     description:
       Addresses and sizes for the memory of the HW bases in
       each frequency domain. Each entry corresponds to

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-cpufreq-f682ba45381c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


