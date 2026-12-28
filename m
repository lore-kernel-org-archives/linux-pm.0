Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491603;
	b=jm8tztGwydmcBcsHZCbp9XVNuothLUBalqIVvd7Zv5tzj1qjkjd8c5e95/5TZq3E3tKy
	 W/XBi0W+SF8D30FKJN0j6gNFI3rsBIWQdNRRvcaamDXlRhSTQ42hqOZ0MAtFgoEmUzB8O
	 t4SMUtbLMa3LrO0qfyZC+4pwoKyzaoGbtLm25TGDMi6s/zFWljpxYyH2iRHVwxvEVI+PQ
	 zKXG+pBzJuSG/igLop6DfL+Mu7ARIgyFrs4pklWiLKKdjIm+MLLJIOPc3khMDVXjd8zdS
	 l6z1MBHvnJdBLLuMjmgHQVrokLXPhJx+ZoQSVMOFhGmlJTJ0RxtzVYiogNJfYptO77Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OTEusX3QKLfCzHVg3fGrOxf7Ap5vAuxA/SFHe0T6zWk=;
	b=Fq1SrwOcVbtJ2Cbcvt2WD3O2BIkKg3J43VMCz5QFXpmPs2BiO8BBLiAQbYK99SgiJZis
	 tqzZiTfeqInsWRNpHUc+uvdi+a0F49WxsLzg/JffIpWjr1lj4th48L5AiUV4/dbTgqIJj
	 RA+toY3sen1ouo200ukOgJ3UeOEUB1/xa3JwU9v/2/Xe2Jm3spWCwkIgUCrz/awVNM8o3
	 NQospv/B4euMQmeRcdYv7mLNsFequeXAlvQTAJTYmaBr9EfkoUpimsR2FbIg0b13M2qyP
	 PbMPDLLRzFEWhV9m9V8ho5Lbtr8MYQOTPkpx0bDkqzoryQGv+YcrrtoYJBqP06y+bCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQqy7Zgh;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD54606A683
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 21:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD54606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQqy7Zgh
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso3795607b3a.0
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491602; x=1799096402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTEusX3QKLfCzHVg3fGrOxf7Ap5vAuxA/SFHe0T6zWk=;
        b=iQqy7ZghuFCDI7s0f5VlEkQVllCcEOMqfDmiGN6Jog4sq7NDk1ZEYoqEDIoTS3TqcK
         E8pAbjf+AZja0jV7CyIBBr5k+zST7yxtQ4S/iTzcF08tbr9HaYxC/WVhHjlTr5roxnAf
         jli/qzqgTPeZrCIprQN6vGxL1nEFlVCf6yZF3znjVQ5zKKPwxPUyBIZuss6cl24Bohpz
         VEx5edC7d6aiOtDiJonhqxpKG1pJ8rSLUDblOUgGxVLQuXwSy/xtHyFdv1n/Z5/p6CCM
         aR2oiSCqlhSzfIMAWVIUSIBYrrMn6Ub0DlWMhYbsz+/LvGfHP9bnl31G82uce4NDxGHA
         M3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491602; x=1799096402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTEusX3QKLfCzHVg3fGrOxf7Ap5vAuxA/SFHe0T6zWk=;
        b=LgLmd/IYWRSKWxBxQ7TDCutCjvOUuEZ+nM2rczlV3eLQMI/mutRRmmRQcDRmn/AQyW
         raD9SSk5zJmJ8mNjyhFdsQx1igbgHcG2rTrb2MLTNrrgsVIvUy4fwveHhW9Lmic3lJIP
         8UTIvG8g+GN6uqXjOtF9n7ysTp+7vMsCIFv9wWL/GALsn514IwveD4fSMyaeHqemb7mF
         6UBIpxEUf2nnY6A6MRUFRbhPnNKVZQB0gBmkxFe/A6WI54nLmZMbLJBnAJ6JgWGYnHD7
         SfP/WNoiRLU4N8qiHyPcUMD0gdKrFzezb42La8z+IoQ+Tqm19zxZtW43UJT8n7iWimkQ
         8ykQ==
X-Forwarded-Encrypted: i=1; AL+hErEVIxO+JiJ9983xl4UO2LqzqRwIeRsd2pWhO/dJr0Pt/crOq5RV6jHFOVhKzLsdy40agjZ1ObLlEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF67iVX7oe7MhswdAMKX/jgSoej6Ie+0HABqGZN/LKOQjxShPCi
	AoEzLbU1huHpuRB04LpsLW6jyygO1PWhl4GSlKjqnNpgx5sP++KbAzJ0
X-Gm-Gg: AZFdTZc2RmeaPKVCjUHuELMQC+7bnxQB013upTMwtWeBipLIVoEtDx0tG1yRmMeWwpA
	teNZSy/6sWhqVmXK0maa9Pl4mYzqLgJDbb7HnoQJhovrAzc2uWIl6XUHAcfQ9M6uzCu4jLSY2Gf
	u/ds1wdeC5BP+fLPMI++kDeHqf56NAS81Vi/s2UK7RxfpA3cFXHW2L2KrcXjtMilO9bDMPxutRu
	dW/qQ35O5VIB5bxmvwiBklscqEe6yQI9/0eMGac2Av+EWTHWurIBR9xk6tifQp2eZIJ/10ffAL0
	OPLDgkqO5CqkHx3BB/OsTMbCmSa1eRmGFi8JFT6hf5JMPl6bhXwr/Ux4vihuhZuU64tsgs4MdLa
	VpVmy0iatlzJjNLFOZlaZuJeYQGsRp1IZWzSKe2Nwu9Hte4u7XeKvohgLg4YDn34LtotBiLAVIO
	KT329MlT3pTc4/lIziO1BX09bGxG4segvv5dpQS8sqmOaGNDKZQLXsWV1TiB+rRWKyRYYAvB6PW
	3YtHWqsAM5Hf3YeQToBSq3JTKVUSR7mYZiX9Pkh5skAw3nDeyxYAsP2E8uW/RwLmHU3nLC+zd/u
	1I4MHqD2YFhM5yWtsHq8F2Wz5XGplXXgGiL9gH/PtxXiTtV6dkRBpHE=
X-Received: by 2002:a05:6a00:600b:b0:8c9:4ad:abec with SMTP id d2e1a72fcca58-8f274d79adamr17577031b3a.29.1798491602108;
        Mon, 28 Dec 2026 13:00:02 -0800 (PST)
Received: from fedora ([2409:40e3:4e:ea22:8249:a55f:bfb0:d4cf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21346986b3a.35.2026.12.28.12.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:00:01 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] cpufreq/amd-pstate: Ignore MIN_PERF at or above the highest performance
Date: Tue, 29 Dec 2026 02:29:05 +0530
Message-ID: <20261228205905.23305-3-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205905.23305-1-farrukh13hasan31@gmail.com>
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
 <20261228205905.23305-1-farrukh13hasan31@gmail.com>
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
check for bios_min_perf"), msr_init_perf() reads MIN_PERF from
MSR_AMD_CPPC_REQ without a condition and stores it as bios_min_perf.

On an ASUS TUF Gaming A17 FA706IC (BIOS FA706IC.302, Ryzen 7 4800H)
the firmware leaves MSR_AMD_CPPC_REQ at 0xffff on a cold boot, so
MIN_PERF is equal to the highest performance.  amd-pstate accepts this
value as a BIOS request for a minimum performance and sets policy->min
to the highest frequency on all CPUs:

  amd_pstate: Found Requested CPU Min Frequency of 4300902KHz on CPU0
  scaling_min_freq: 4300902
  scaling_max_freq: 4300902

The CPU then stays at its highest frequency, also when it is idle.
This BIOS has no "Requested CPU Min frequency" option, thus the value
is not a request from the user.

A MIN_PERF value at or above the highest performance is not a valid
minimum.  Ignore it.  A MIN_PERF value below the highest performance
continues to set bios_min_perf, as before, including a value that the
previous kernel left in the MSR on kexec.

Fixes: 0e850278016e ("cpufreq/amd-pstate: Remove the defensive check for bios_min_perf")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261203130758.38506-1-farrukh13hasan31@gmail.com

---
Changes in v2:
- Reject MIN_PERF >= highest_perf in msr_init_perf() instead of
  ignoring a populated CPPC_REQ.  v1 broke kexec because
  amd_pstate_suspend() leaves MAX_PERF and DES_PERF non-zero.
- Link to v1: https://lore.kernel.org/r/20261203130758.38506-1-farrukh13hasan31@gmail.com
---
 drivers/cpufreq/amd-pstate.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index d2d7c11..71362c5 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -508,7 +508,7 @@ static inline int amd_pstate_cppc_enable(struct cpufreq_policy *policy)
 static int msr_init_perf(struct amd_cpudata *cpudata)
 {
 	union perf_cached perf = READ_ONCE(cpudata->perf);
-	u64 cap1, numerator, cppc_req;
+	u64 cap1, numerator, cppc_req, min_perf;
 
 	int ret = rdmsrq_safe_on_cpu(cpudata->cpu, MSR_AMD_CPPC_CAP1,
 				     &cap1);
@@ -533,7 +533,8 @@ static int msr_init_perf(struct amd_cpudata *cpudata)
 	perf.nominal_perf = FIELD_GET(AMD_CPPC_NOMINAL_PERF_MASK, cap1);
 	perf.lowest_nonlinear_perf = FIELD_GET(AMD_CPPC_LOWNONLIN_PERF_MASK, cap1);
 	perf.lowest_perf = FIELD_GET(AMD_CPPC_LOWEST_PERF_MASK, cap1);
-	perf.bios_min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
+	min_perf = FIELD_GET(AMD_CPPC_MIN_PERF_MASK, cppc_req);
+	perf.bios_min_perf = min_perf < perf.highest_perf ? min_perf : 0;
 	WRITE_ONCE(cpudata->perf, perf);
 	WRITE_ONCE(cpudata->prefcore_ranking, FIELD_GET(AMD_CPPC_HIGHEST_PERF_MASK, cap1));
 	WRITE_ONCE(cpudata->floor_perf_cnt, FIELD_GET(AMD_CPPC_FLOOR_PERF_CNT_MASK, cap1));
-- 
2.98.0

