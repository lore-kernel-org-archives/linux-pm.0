Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903824;
	b=ua5ujJPsgKr81Poa7v2SJcHQHOdR6HDx1mLacnqPenfVCVAoQFFka28kPk1XIM2KGygR
	 M9QZIc4bnUVxnPESv/vPcJwezyrHcSO9Uf9Ef+6bLztoP9kL1SD/m1KFn6DSEES5Rm5vh
	 LW6b+KchFR8i4YVhRkzvFKN2y9bYxjGmnKpjeg1deQJipdnvljqd8DFft2lzlXQjhTQlz
	 nUvPB5R92OldCwIMTaUTimLLCYV8yyb57VQi6ftY+ZX4XSmG3GGY9FqfBSb/W1jMAFenm
	 f6jY8XweiaiEdnqiBHoLfqMsYsZUPNL/YZawiU5rfyc4jA61waU7px0gIyPkKXAjWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903824;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=AdtNNqZRqsRpyAb8JzMs2VQ32rbnyCszt6CR9GChuxk=;
	b=lzdahqNmYFskiKeeTEf5STrHwQyBsVGDy3X+YTLSFuBa0kgXS1sXP7BxqhAfG/IiFUVk
	 7xOuIz/hDsX32PDawaH+owynErWr6+uuzAFPqul3eBbB1z4uFZGt3A0olcQ/DDkhQLGML
	 F5H/orFpx6aEWT5aPGe5YH0cBC+PDFJDja7lkqEjr6nFQA29rIMjDZB+kJBY53P6xW00X
	 JqwIweHCCYCI8XeULVhmaXH3Zie4cB/4rSyltQZmQ0vaot4yxNWerzxzTzY5wDkvSeIuR
	 TZdMvjsrub1mJx4i5YH1IVIRuiwYzW+1tmUA7rw5JuztxwIUgaPWnE/NDGWyHwyJaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ON0njCQV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GZnlTkNx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4F3606A31D;
	Thu, 10 Dec 2026 11:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ON0njCQV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GZnlTkNx
Date: Thu, 10 Dec 2026 11:57:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903822;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AdtNNqZRqsRpyAb8JzMs2VQ32rbnyCszt6CR9GChuxk=;
	b=ON0njCQVQOtwLrGNfHKlsTgeGcHpMB94wnRmQN8G8/ZJBqIMS9NgmsRnkH1kV+jyD8DIqV
	z9PCHf2tsNjZ24sibBeGLw57xh+lPVPeu3gsplTz2EOeLPLgQIMtoB7T8Kt8A1fZJT9dDZ
	h7YGK3me1PFaSVIEhNU4gW6YqKvpo0Xy4UMdwDSko0+JRNU/wvp/9t11zt7HRKCwWOGtli
	VEpNwc9dRgyzjmdzkzpncUyUX4kiHc7c0iGb0p7e0SzWyvI9y/GR/wpFX+nzNDgSUmErss
	RQqE02kmQxrfH2Kcj3uTfoeusGXYXzIs9JBNnFx/Jg2WxIJDMapOsbZV1qR5ZA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903822;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AdtNNqZRqsRpyAb8JzMs2VQ32rbnyCszt6CR9GChuxk=;
	b=GZnlTkNx6FbmtpIW1awIZGzjqbkzpLHJfCVpuqXBVNOuDwTiHt/Wf+16BLy7Caoy2rTziy
	KlTUcfR5mMOsC1Cg==
From: "thermal-bot for Svyatoslav Ryhel" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/tegra/soctherm-fuse:
 Fix shifted_cp extension
Cc: Svyatoslav Ryhel <clamor95@gmail.com>,
 Patrick Fischer <admin@tsv-stahl-riesa.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, stable@vger.kernel.org
In-Reply-To:
 <20261128-upstream-soctherm-t114-v2-1-abba0b143037@tsv-stahl-riesa.de>
References:
 <20261128-upstream-soctherm-t114-v2-1-abba0b143037@tsv-stahl-riesa.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690382117.2286038.1803544708963078813.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     612c66774012ba285e6989b3a0ef2779b7a7442d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//612c66774012ba285e6989b3a0ef2779b7a7442d
Author:        Svyatoslav Ryhel <clamor95@gmail.com>
AuthorDate:    Sat, 28 Nov 2026 00:44:38 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 17:46:01 +01:00

thermal/drivers/tegra/soctherm-fuse: Fix shifted_cp extension

The shifted_cp value in tegra_calc_shared_calib() should be passed to
sign_extend32() similarly to how shifted_ft is handled. This omission
caused malfunctions in the GPU and memory thermal zones, which was
observed on the Tegratab.

Tegra124, Tegra132 and Tegra210 are not affected: SHIFT_CP is in the
low six bits of their fuse word, so sign-extending the whole word gives
the same result. Only Tegra114 has SHIFT_CP in bits [15:10].

Fixes: 48fc33b95159 ("thermal/drivers/tegra/soctherm-fuse: Prepare calibratio=
n for Tegra114 support")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261128-upstream-soctherm-t114-v2-1-abba0b143=
037@tsv-stahl-riesa.de
---
 drivers/thermal/tegra/soctherm-fuse.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/tegra/soctherm-fuse.c b/drivers/thermal/tegra/so=
ctherm-fuse.c
index 8d37cd8..2de1d0c 100644
--- a/drivers/thermal/tegra/soctherm-fuse.c
+++ b/drivers/thermal/tegra/soctherm-fuse.c
@@ -102,7 +102,7 @@ int tegra_calc_shared_calib(const struct tegra_soctherm_f=
use *tfuse,
=20
 	shifted_cp =3D (val & tfuse->fuse_shift_cp_mask) >>
 		     tfuse->fuse_shift_cp_shift;
-	shifted_cp =3D sign_extend32(val, 5);
+	shifted_cp =3D sign_extend32(shifted_cp, 5);
=20
 	shared->actual_temp_cp =3D 2 * NOMINAL_CALIB_CP + shifted_cp;
 	shared->actual_temp_ft =3D 2 * tfuse->nominal_calib_ft + shifted_ft;
