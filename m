Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903949;
	b=SkgGB+zgByHlQg4e2SjOWqzsq9O5pWvJmx+ADji6k8S5L9IcoWU8dx4T0q17TYrxPZsD
	 ckrvXHJ/fYQvqRHZEojRavNR0cZz9ANI3D12Hry7MQokSz/a9BKmsjwdTH8M6/MhP/+xS
	 JfMYy+L87yGbtSTSVuKC7uYMlGHGjf+jRo87o4dMx3P9h1IfpLHe0mff4bezzJSA33kwP
	 Uu7VndehfUiPSTN5LKyx+0UfK4cASWGjyE7qrJD3llw0scr49I+GK9jCqEvZxAqgmcqjy
	 L0diWnN+TiBVx1+VKNazoytCHF/A9sw8b6G/Bka3DX1zSNABrB8y29rphuh2Sw5/3wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903949;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=1mk+B3Gbx7ftwJ36+vlkbb4fTpwb+a7uUPFhF0nyMv0=;
	b=N6SFRhqXCUOW2FQzqZbfS6XkQHRMCVreeLEQ+H4SlK/5bcLIz8T91niZy4uHse6J2AcR
	 S8tx085NHTBQwoezkpgj1eJ8MKkCR96WBzrfmSsk9Xgp2oqSPePWeQfIriCoyTKQXQlfs
	 gp5iy4gBVtK6dutsb1u5JSc0W6cJQS/pyfslh7DwQ02Jemjx14fhpoNxizhygdQ1KzO1t
	 g2Qpxt7lGBN4SHNpCHWQUA8S5s1I2aVHktRGdjcGGZ5IiVhl0qvNN+0sEnuDMB4OolPBM
	 ewGdrfNGcQiJsc9AdJaP7SkqhTQA9GUHCNSJ2vkuYejB52WBfiIz4yL5KvQPYwSHb6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wnkv42Nx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=n85IABEx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FCD606A330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FCD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wnkv42Nx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=n85IABEx
Date: Thu, 10 Dec 2026 11:59:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903947;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1mk+B3Gbx7ftwJ36+vlkbb4fTpwb+a7uUPFhF0nyMv0=;
	b=wnkv42Nxi9d1fnzf4F+AZaDy97mYkUj5f3LtBAF5zSeVF6d63Kf3FKMxrYrp01X3Zhoh7W
	tN2ZvPOsFgdrOvM78+MU+h7WFf4+Y1HTjvcWD7STOrg90V98ZjVvb36X5SWumN7YALKCYX
	HJPOhwtblYrN9K1Bmi7pwodp7scMoSuFfvRxL28ByoDXp30VzKGpEUy1T1JZe0/KuSTgP6
	TXTeA/yKH2Q68ST3flTOEOdn6DIk/DGiEHs3dhPNozOgVc5jFt0aeja9+Mm/1MjC1Vru+a
	Lip/Jvpvk2ZhOovrai5svShlGVMr5E9awNuFKuy/cmGbj+kIl2OwLMlhW8OtCA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903947;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1mk+B3Gbx7ftwJ36+vlkbb4fTpwb+a7uUPFhF0nyMv0=;
	b=n85IABExk6fJ1mL4xDuNpDTzi10cwrzN3WagVAqYx4IxahHwob4OV6CNtwJiWHevHkNAnZ
	DwfLvDuz0NCe8/DQ==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq/amd-pstate: Fix EPP extraction
 in shmem_get_epp()
Cc: Sashiko <sashiko-bot@kernel.org>,
 Mario Limonciello <mario.limonciello@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Mario Limonciello <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-2-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-2-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690394614.2286038.13121866689767050689.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     75671705cd2ba39a28435508c3b358cbea92e30f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//75671705cd2ba39a28435508c3b358cbea92e30f
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:48 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq/amd-pstate: Fix EPP extraction in shmem_get_epp()

On shared-memory CPPC systems, cppc_get_epp_perf() returns the EPP value
unshifted in bits 7:0. shmem_get_epp() applies
FIELD_GET(AMD_CPPC_EPP_PERF_MASK, ...), which extracts bits 31:24, so it
always returns 0.

If firmware initializes the ENERGY_PERF register to a non-zero value,
amd_pstate_epp_cpu_init() then caches 0 in cpudata->cppc_req_cached. A
later shmem_set_epp() call with EPP 0 (performance) sees
epp =3D=3D epp_cached, skips the write, and leaves the hardware at the
firmware-programmed EPP.

Return the 8-bit register value directly.

Fixes: 555bbe67a622 ("cpufreq/amd-pstate: Convert all perf values to u8")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-bfeec24a-9e2b-4c78-bad6-a4f5dc0273ab
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-2-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index b8f0824..6585300 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -278,7 +278,7 @@ static int shmem_get_epp(struct amd_cpudata *cpudata)
 		return ret;
 	}
=20
-	return FIELD_GET(AMD_CPPC_EPP_PERF_MASK, epp);
+	return (u8)epp;
 }
=20
 static int msr_update_perf(struct cpufreq_policy *policy, u8 min_perf,
