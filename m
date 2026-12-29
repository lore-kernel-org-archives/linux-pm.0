Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571231;
	b=LHRHGBbfyryiSo8Kwyl6XDZCv+UbCyl44FVH7BFpC2dHcKuojQ1RoXvmGqZNMc4BXK6Y
	 gwzQibu5O3Oh8gbsTSXnd5viBlXBJFdEj04Eri0WnlnwfU9Lc+26QLmVIv7Z6gG86tN+t
	 PXUoEmhGl27oA1fYHSf71i/bmUBw1TWoiC9PAeEJzuP0CmIctyK6pojJkkeCs1Znm7alN
	 o1B3CVOLuOFRF4TvowydI7ZNoF4WLxWj0Z7gOf22VrthndAlQwpNcS/6K7vYan30LqFnP
	 SfLSuzl4jCCp/UMdOYljRf0LJEFI3MJbRHthv7nIC3dE+MjRD2TBAvTnozYJzZQz9aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CUWc2BF6v0RLLNcX6upb+mL4MAdR9iaYhy520YEdx8A=;
	b=RUn7xCw+cA4wfBTRuzRFbCdPUlmWHlwz4ZWWMFqK6rx8Dx0NaCdmnwRNSoy2rjpglzdM
	 UVAz/SC1xsN/RKk78Am6jkNfuu3HadbugM27UsN5DsnqHdXcTBQTwja3V/1XE2RxAAikc
	 10USuetFmMRRI7IdpMtWNKMOq3qeHUU1aqndfKmmxguc7pbBOfZdaoTcKETKoLHi67oxG
	 B15W16dGqwtSLZIqSB9yrmPdqyc/WIP4RS8v+ISCuHGTIIlxAX8eqCFeRPGKYonb2NShs
	 0Nxom+BAc7fiw9kN5TSoD/+CVH4nDPuzz1SLaaiqCZOPyk9922odea9g2NK3ooMWXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=fail reason="signature verification failed" header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=jxP4jg74;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D04606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 19:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=jxP4jg74
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 62670498b231ff0e6ebbfa1a;
	Tue, 29 Dec 2026 20:06:52 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798571212; bh=ai6EDQAUzV+cmY0Puo/bqcwdcJLHA7dpiC4P3uxCs3o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=jxP4jg74SZqzBJyLdooGarDMvweSlVh45CqZtw45NXjOOGleeNSUVxxRg2TXLuK86
	 08O0sA1zNuC/zXAhTI11TUrH7ffa63WVGdKRXBgHt3MQbSRz7dzCZaFst26VAfpI3j
	 hgc9OpfoADbvq/QCtnjog4bZUHjhnwg4OAON5TQZCZa0hauYHnQXvzSnvfcFcyYZP0
	 FnfrpJr17JNoxQZsdxMvYwvRHTPUxAsRR8uyXvXu/qe7cht9UP6CKRQOHEU0rFQrnE
	 sJja1kY/Tys0sGQl/eetqXL0P1pbWctMvTxbMju/iwpU1YSPT4hSYhgRoFMKmK/Shw
	 OXdbB/LrvN4TA==
Received: from [127.0.1.1] (nat-118b.starnet.cz [109.164.49.118])
	by smtpd-relay-5dfd47847-5hm4h (szn-email-smtpd/2.1.9) with ESMTPSA
	id 282d479e-a70f-43c0-aec2-8f32a5370cb5;
	Tue, 29 Dec 2026 20:06:38 +0100
From: =?UTF-8?q?Miroslav=20Mr=C3=A1z?= <mraz.miro@seznam.cz>
To: Ulf Hansson <ulfh@kernel.org>
Cc: =?UTF-8?q?Miroslav=20Mr=C3=A1z?= <mraz.miro@seznam.cz>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: governor: Do not truncate the cached idle state index
Date: Tue, 29 Dec 2026 20:06:37 +0100
Message-ID: <20261229190637.4183287-1-mraz.miro@seznam.cz>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_default_power_down_ok() caches the index of the state it selected and
restores genpd->state_idx from the cache as long as the constraints do
not change. The cache is a bool, so every index above 1 comes back
as 1.

cpu_power_down_ok() only searches downwards from genpd->state_idx. In a
CPU domain with three or more idle states, the states above index 1 are
therefore skipped whenever the cached result is used.

This was noticed on a Samsung Galaxy A52 (SM7125), whose cluster domain
has three idle states. With v7.3-rc5 the deepest one was never entered at
runtime within 5.5 hours, only in s2idle. A v7.4 based kernel with this
fix, and other changes for this phone, does enter it at runtime.

Store the index as an unsigned int, the type of genpd->state_idx.

Fixes: e94999688e3a ("PM / Domains: Add genpd governor for CPUs")
Signed-off-by: Miroslav Mráz <mraz.miro@seznam.cz>
---
AI assistants helped to find the bug, write the fix and draft the
description. This version was prepared with GPT-6.3 Astra and
Claude Opus 5.6.

Tested: the objects that use the field build without warnings (W=1,
arm64). The phone runs a v7.4 based kernel with the same change. There was
no A/B test of this change alone.

 include/linux/pm_domain.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index a58550490..04289a0e1 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -180,7 +180,7 @@ struct genpd_governor_data {
 	ktime_t last_enter;
 	bool reflect_residency;
 	bool cached_power_down_ok;
-	bool cached_power_down_state_idx;
+	unsigned int cached_power_down_state_idx;
 };
 
 struct genpd_power_state {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


