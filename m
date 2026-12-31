Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730543;
	b=cmLkDmdznDDsGGtOUGJqN2hhZ8XwY7Kr2vqNhJ85GyfU7tKOStcvDO6V1h/PBfb/8CUK
	 xF2bOShbw3Isv1NXWjQixQXngfR6c7GLS8H4Wyadsw8dU04MMKiWppgz1tV8upLIiyx68
	 pBVvLus2gvkMiLnyXAZa1FpEzkEOXiH42RTb7mzptRPyLwjzPK8y6UOnh0GfOp8Wsr9S8
	 Tq+2G2DFO0mk1SU9J61fPOy84+HK+NLzayqc0bZ5C4KIGxhGGvl0RCSB2B1vy6tA8ksZI
	 SPVNRC0XcBAxsiqrCCE3zwKZpM/DtXzTBsZz4GxjWYMwHH/mUNDfP4r+/dKBQiIe5Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730543;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klIV9pUqMM0EpcJ2fRIjKHN2pZojgMZt8YluIDan4nw=;
	b=esn7C8sylTowSmSMmFRHierZ+p24sMbj4Sp1f/amu3wM0O6YZhC9bPTrOrJrWlXy4eCE
	 IXOJkNa5AkzgU6DN5ylJCYTFmofkrnfcVdkg+FBTxjdGD0EqsH66S389YtEy3mqPEjzWA
	 DJQWF1SW3pnKXCYsv3rYHSzCTI4tEG8uSNSYQzs/1GEfh+OKmn2nvEpXQWbU3MznLi2Kf
	 T38A6YD31rg1NDHTbJ4OEVLkW2DwCrwAt9FjOZrzS5SBTeuTLJ/P2K6izr9RYnqsSsnwG
	 qZkKzEa8c1Re/qn6plShQL+Ny0d+IqWn75CR4LhkAJslr+IoiM+FZB26CCnp+xuYVvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDTcbwd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4EA606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 15:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDTcbwd+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798730542;
	b=CubHTWcVi2bCdhnNj2atFX62+IXQkPDZ98v6evTwnTJViJV6AYYgI5In/k0lUHAQMhui
	 NM+0eivsPdDKNMfNlkehWi6hg1bLhxprMERvFT4IxsEasAs3LM30yyHc0e91R6hDCLsjM
	 xIT9YloMqnB94iNPA9ztALLvCVBo+BgIWdntqJDlBPQZyz9CE2D1nDIeVt9dAIkf5Ul3q
	 wnYGSEXi9JRiImNg6Lj02ofzqxk74GR+4v2V7kfAGLDoK4ALdIghOfdElkJkPTSJJ1rix
	 ApZrFXiVTdWGQB1NNNh7mg98UQXBz9wPi8ID9BJiGQUZgNxnn2h8NhRwkKS9kXVtuFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730542;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klIV9pUqMM0EpcJ2fRIjKHN2pZojgMZt8YluIDan4nw=;
	b=UrA6LcBOJa4kVvyZlvWlIRna1GvO/KMBJ9VlrhfcG8S3C6VnteBOsTPukq6OS2z2H8TU
	 Ev02q+maXbBbuGLPFJd6ePAy6ZsxHhN8J9JsxrLgxo9coMcvxkJk5LTC2645HLlQeaMGz
	 hhQ49wBUEKi4KdeYzjovz7uNt85F+s6ckT60YjfUYSVfdoqvCRQCe/B4WzA9M6MqPOJ2p
	 eMBEnCjGclNGbxX3qpiC5CLGDhM0OrkocQL2fAQ/B4+6LLP5CAdMTlUqjI/yua0WYqY0P
	 cAVRJ3aHFzEGQG6Zdie6nnsQbyQM99wpKQ5kFiP9rwo6EfPTyRJPISSc+slXofn2yaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 302991F000C4;
	Thu, 31 Dec 2026 15:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730542;
	bh=klIV9pUqMM0EpcJ2fRIjKHN2pZojgMZt8YluIDan4nw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lDTcbwd+I4h90H24IE5gfMdBzFLVu5UuajaSjrScP5AJdGSwR1G4P7r/l9iqfY4vC
	 XDU0LIc+jDDZpEXJB1cQTKMVdbfiXtmmmhVvq6qN9Zpj+Wc7/Q0L/YaZmvfSkCQKYh
	 gn2dNa3h0M4LfHH/2gYTJTjmepkEws5Vbn369i7XOR3jK441B1Ndrv5f53aMIx+3S2
	 3QOHtR40nKulUsEVBeOJsemrGCAwgFzay8e/Abgi5y8SsIcqMHFqPpIrZhLKMN/01D
	 zrNegl7guOSfK84LYBgO8EcgpIWQghNmDOF2lNbU0FkoO38Z2QX/F8CB7lZzuWT8nf
	 C63iMILzO0zQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B07E758F0A;
	Thu, 31 Dec 2026 15:22:21 +0000 (UTC)
From: Chanwoo Park via B4 Relay <devnull+pcw1658.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 00:22:22 +0900
Subject: [PATCH] intel_idle: add Wildcat Lake support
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
Message-Id: <20270101-intel-idle-wildcatlake-v1-1-074c8b5ca52c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQrCMBCE4auUfTaQrGLRq4gPaTppV0OUJLWF0
 rsb7eM3MP9KGUmQ6dqslPCRLK9YYQ4NudHGAUr6amLNrTbaKIkFoY4BapbQO1uCfUJ5y8eLYT5
 1/kz1/E7wsvzDt/vuPHUPuPKr0bZ9AduB3oJ6AAAA
X-Change-ID: 20270101-intel-idle-wildcatlake-fa2391224bf6
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>, 
 Len Brown <lenb@kernel.org>
Cc: linux-pm@vger.kernel.org, Chanwoo Park <pcw1658@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798730541; l=1476;
 i=pcw1658@gmail.com; s=20261231; h=from:subject:message-id;
 bh=/lAG+YWHWuCRaK24SGRah6/1Yo3dSCFhJxMx+7mSI60=;
 b=SOK0zslrHyKDJfOVsQLBSF4+d65zmHTmCFHe1TWRbzCLFyYN4+BQmL3Qj/2qWY53rxBDGILDm
 ANIcUctGZc9BZVuWFREOBKyyIggD8A6nn1PZRK687ZJZm5dpq5wuNaS
X-Developer-Key: i=pcw1658@gmail.com; a=ed25519;
 pk=nhPk1g8Olo1Anc9sKGQp99ThZKX06Z4+sUzzZslmvmU=
X-Endpoint-Received: by B4 Relay for pcw1658@gmail.com/20261231 with
 auth_id=2066
X-Original-From: Chanwoo Park <pcw1658@gmail.com>
Reply-To: pcw1658@gmail.com
Content-Transfer-Encoding: 7bit

From: Chanwoo Park <pcw1658@gmail.com>

Wildcat Lake (INTEL_WILDCATLAKE_L) shares the Panther Lake C-state table
(idle_cpu_ptl), but is currently missing from intel_idle_ids[]. Without
this entry, intel_idle falls back to ACPI _CST, losing C1E, omitting
CPUIDLE_FLAG_TLB_FLUSHED on C6S, and using uncalibrated C10 exit latency /
target residency values.

Add INTEL_WILDCATLAKE_L mapped to &idle_cpu_ptl.

Tested on an HP OmniBook 5 (Intel Core 5 320 / Wildcat Lake): C1E is
restored, C10/PC10 residency and S0i2.2 sleep work cleanly with reduced
idle power draw.

Signed-off-by: Chanwoo Park <pcw1658@gmail.com>
---
 drivers/idle/intel_idle.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index c23706f0a..993dbb66d 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -1717,6 +1717,7 @@ static const struct x86_cpu_id intel_idle_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_ALDERLAKE_L,	&idle_cpu_adl_l),
 	X86_MATCH_VFM(INTEL_METEORLAKE_L,	&idle_cpu_mtl_l),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L,	&idle_cpu_ptl),
+	X86_MATCH_VFM(INTEL_WILDCATLAKE_L,	&idle_cpu_ptl),
 	X86_MATCH_VFM(INTEL_ATOM_GRACEMONT,	&idle_cpu_gmt),
 	X86_MATCH_VFM(INTEL_SAPPHIRERAPIDS_X,	&idle_cpu_spr),
 	X86_MATCH_VFM(INTEL_EMERALDRAPIDS_X,	&idle_cpu_spr),

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-intel-idle-wildcatlake-fa2391224bf6

Best regards,
--  
Chanwoo Park <pcw1658@gmail.com>


