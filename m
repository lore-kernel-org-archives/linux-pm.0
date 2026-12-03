Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303298;
	b=TCqDaWILzcCsZgq09eB3aLYNkQelvtGE5DC2cqcNl14r+vWO4Vfev+ZMvT4XUgeX9xqy
	 b4MuRU4hI7rzwQEuGfcxkUU0kH2AsaLcshxJ7L5kR0T+mK1DEz7G0FTMcEZClHLJa6ExZ
	 DPx1KG/p03Oie3CqMEC0XxlmubESATfQ9U289+VWLo5M+9fNGF1AghG/8rv/ysylvjtJN
	 jgXoGuc/6nlhR6eNdixI9CZfque5Gqc1FTdoodIJ0+SQD2fWkbq5/bWtV6Ct1+pqQU1rb
	 Q52xPYYZO7tptMS9g0Ly5jSrZ3xQ4B6Gybjcg+Mqn/FxhyQ2Kp02npjryyxhCaBaqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2CtxWY1BDFx6HBtc3OKbHAd1oynmrJQ7kLaJfQ2UDHk=;
	b=NNd0lgFVI3rIetfsY6KsPScJX6Ip1BUw/75csczyYpm2f5gzZSxxBVNZazn33W/vrQdY
	 jSsLXg66yituGlaQTdA9d48VWIq4O6AsC+BRlYAfIIggXzLHagNHrfG2JyI1SuagySmVT
	 VpWG+lKndhNXXCPd7wycVvWQQtcZWaU7AxPSB+9fjVSRu9IQMVlh31H0A4+1bDEtYWW+0
	 8KxRClvyHPvmlwDkdrVych9n+jkq8tpxrVgx9IO8Dn0H7ZPCEPSmD+zcqSBqUb4YUQX5M
	 O03ztqsyIjQ1L5M2OKylwvalE/7xyts2kD7pY3X/8BDBhuv4f/Z/7vWkKemCD5DddYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfV85Fwk;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F1F606A32C
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfV85Fwk
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59e19b33bso2373003c88.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 05:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303297; x=1796908097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CtxWY1BDFx6HBtc3OKbHAd1oynmrJQ7kLaJfQ2UDHk=;
        b=QfV85Fwkq38iE7jJZP7XzZj+kKTt7eA/U/7GTJLuUJCDZ6c8GhABOqX8nQdD0RK40/
         9NOr/kyaunie/GWBisAul25bkrN+G5KHOD+nw6HWiRuW1yptVtq4qDtqc58Gs1r1LxdK
         G2ntww0lc6ivwS1WccleE1YvYq+JSvm5bnaIY5rB3zyighIOgtlneqEmV1aTcxSXX4CQ
         34y2GLve+r0JC1BRswr4G9Cbwu5irqzbNVtSaucKcNr9lIYNxvV92YEal59eAMNkvyi7
         rg3XqNJUPSrPNIv65mRB575h9gSlkJK6kZ1orhF+KTOf1/E3m7p+wsWLMfL5wJXdPIeg
         up+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303297; x=1796908097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CtxWY1BDFx6HBtc3OKbHAd1oynmrJQ7kLaJfQ2UDHk=;
        b=gXGRm+g1DmSdej3IvGCjLSHTWuycDCX/Ivr7qyaxiiZhfxEql1aB829eTFvSxTtZ8S
         Bw8qFSv5DJUhKv6L/tv6UNpMIeeWiYUO1uJi/m0cT6RSo791Aa6YnNzHpl4+1Zez0HrQ
         NVONEA4BywVZXBtKBQaaZgByktK3E0Vnnc2lqyxqVcA0ZnF0DbKwJyQNYOeRbFPMNQk5
         jchnaxlxdguSpDGfah53jg64hHezb+vBiafEet0jy926/M9kqGUKZtgRdjJI+hXMUE+v
         XwNIRq1AvY8xCV9jnQi96mJoZET8qFdV3s29EcS52d7IYR0wA+QTCix9BDdrk6YtjRXs
         Ln8g==
X-Forwarded-Encrypted: i=1; AL+hErHTzhd2enbW770dVCnly0waAzK8nIlhSKS+kqRVtRhTq+T7kSkOf25avnP/0WNlLDATe57hRuG2Sw==@vger.kernel.org
X-Gm-Message-State: APuU4Z98VovDqDqYZqoSR7677S8FP2Ai1nUPWGuN2Gan5ZwPD2dfIqSa
	FH7ycDKqmkVZBVhDFgMn6b5sH77P/584QSiYQL5ab0Z3BFb3KjstqfIT
X-Gm-Gg: AZFdTZfMdu69GZEINtqQ/FdkY0hbiH2CuZGBKh3k9KSiZwqn4E10gOvaMggg0p2dfa7
	BlFhD9wWi/tLOGDE7jTsL71dmUiIN1MbJ2bCEVtwn6fLwzZ9xxQrV9y9M8EY7JjbzpfsMzHW7ZU
	f91fwizXoTp0F2Oaq3QuyZh2dLQ4VWPZNzB6Vy3iH+mpCbmSDmbSXVtd1dTAQRbX1SGtgPam5GI
	GgPB6QIBfuG130pImzV3qCXXN7PjciR4nbOAsklXOEswRAL7D1uUuMMtr9zxTh2ZkrNRoOyMrpt
	VkyA12C8u6wP/gyJy2LQ6pkpg2SfwVGTJurg57ZEvt/tsaP1t7wX6YqrE3lMwufrFxS64RBA/q5
	zSzDIyN9L2cktvqs60rc614H2X4YCEX0cNAaLD/tFoYW59QUYS8fvVzxNMkE7PgmRV7CLgSxoAV
	7Xw6+EXbUfiScpE9TYgk7rzBSbb+CMSkYvvr1TTk6DcaFCjHgn/zmospxaMV7zCLwZ1XWImi4R7
	vx6llzkNfOMv3SLq2JpS37Um6C3nFa1hVQYfsBLU0N/0SCx4ZrWHW21/bXS2uqUsQzZWyKkQWp8
	pKC1vsbhiPrjHpCqNh5NpubnYq4sYEZ+b9E=
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr42954997c88.30.1796303296592;
        Thu, 03 Dec 2026 05:08:16 -0800 (PST)
Received: from fedora ([2409:40e3:504b:902a:9687:c84e:8a5:c3d1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm122052333c88.6.2026.12.03.05.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:08:16 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Subject: [PATCH] cpufreq/amd-pstate: Do not cache bios_min_perf from populated CPPC_REQ
Date: Thu,  3 Dec 2026 18:37:57 +0530
Message-ID: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit 0e850278016e ("cpufreq/amd-pstate: Remove the defensive
check for bios_min_perf"), msr_init_perf() unconditionally reads
MIN_PERF from MSR_AMD_CPPC_REQ into perf.bios_min_perf.

That assumes MSR_AMD_CPPC_REQ only holds a BIOS-configured minimum on
boot, which breaks on warm reboots or crashes because amd-pstate does
not reset the MSR on reboot. On a Ryzen 7 4800H, warm rebooting after
running performance policy leaves MAX_PERF and MIN_PERF at nominal_perf
in MSR_AMD_CPPC_REQ, so msr_init_perf() treats the stale MIN_PERF as a
BIOS minimum and amd_pstate_verify() sets policy->min to nominal_freq
(2901000 kHz) instead of lowest_nonlinear_freq.

Only cache perf.bios_min_perf when MAX_PERF and DES_PERF are both zero
in MSR_AMD_CPPC_REQ. Checking only those fields instead of the whole
register rejects stale limits from previous boots while still accepting
firmware that sets a default EPP alongside the BIOS min option.

Fixes: 0e850278016e ("cpufreq/amd-pstate: Remove the defensive check for bios_min_perf")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
---
 drivers/cpufreq/amd-pstate.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 4bedfbfc18b6..69bfeb923a53 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -533,7 +533,8 @@ static int msr_init_perf(struct amd_cpudata *cpudata)
 	perf.nominal_perf = FIELD_GET(AMD_CPPC_NOMINAL_PERF_MASK, cap1);
 	perf.lowest_nonlinear_perf = FIELD_GET(AMD_CPPC_LOWNONLIN_PERF_MASK, cap1);
 	perf.lowest_perf = FIELD_GET(AMD_CPPC_LOWEST_PERF_MASK, cap1);
-	perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
+	if (!(cppc_req & (AMD_CPPC_MAX_PERF_MASK | AMD_CPPC_DES_PERF_MASK)))
+		perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
 	WRITE_ONCE(cpudata->perf, perf);
 	WRITE_ONCE(cpudata->prefcore_ranking, FIELD_GET(AMD_CPPC_HIGHEST_PERF_MASK, cap1));
 	WRITE_ONCE(cpudata->floor_perf_cnt, FIELD_GET(AMD_CPPC_FLOOR_PERF_CNT_MASK, cap1));
-- 
2.56.1

