Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491561;
	b=ZdUsgrm8V8i2xcTTi2feyhPF+5crHpKjsxIKJt0wEDspZsXSNtpRkMT/xVBtOuYPwjYN
	 bwqQK5+hiDTP58OnamM/WBDw6gj/oPPtunrr8YWvznUN/3m9rKbBK3H1tAQWDCFbqr/bx
	 HV/ud9HB6cLDiTvvdAbWKWuQ7Oiab167rZrr+Ubi7uN5yOFq4F6e6LI79MU0ZU8TlwPMi
	 8s0pcLND1sDIKM9fxoCArqnovvZo+utk/1766t8CUf5RurQbsz81unnj9hJpK1lNk9ivn
	 Bvmewb48z3Oh/Jyt2dBEWO5kU+2zto3i2Uj4lpvD58xB1C69oJ34b7AmhS+z8k4qrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDhp87P6QbZZDZlMgzLPQaX/IQYl8AUn9OfBRIeuGcU=;
	b=yI2wdEiZbp4FDp8RfyeqX+R+kKnRjIvg6drJzzClffCk2YBYx/4Z70uWp9PWxJGBfs1i
	 TimOMoV2izXhvdqcDIUZ197juWn+Rl3Li1HU9XYLiAZcaf2doJJj3pELalsT+DGwLSTdj
	 EOHzM7JlgsLrSmtBUe2kL3U6pbJ/Uxd7N3hNTE7xEggCa8Vae04GhiawcwSPsN2pF9F5F
	 4xIQcarJrPBuyM1RS+YpVVGLaB/q70wZj2ml3m74ri2n7UZEzOf93hh5v9oIELnJQbLKx
	 hqChAOk9dpW8RX+DTHFYe1Rme+St/5CAAET0DRaL3qoXETNJsaIPMmNFPrJmzv6ImFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga6VRk5v;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF468606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 20:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF468606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga6VRk5v
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso3586589b3a.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491560; x=1799096360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDhp87P6QbZZDZlMgzLPQaX/IQYl8AUn9OfBRIeuGcU=;
        b=ga6VRk5v43rghazGPTdLVyWvpZd0242q4n+f4NS2BLIjvupqfw+dYDV1IpYEDkkRKh
         DXzB/aNeV1XHy/a6Vms3LzzQIBskEwtAj4uf9M3PiMaQNB/0QBYc7Ng0d/InthsaW+rB
         GIzWGJbGujCuu+/u1AtAhwA/S4ZXMvl7LMV33HAz3YPy9Uu6c8NzDo/rj18ReIpze0ti
         5ixfShtOsUr7RPUf2jun4xnfjnLMZt4NvbqTbQB5yxmRic0bPSo7UpE3LIcF4ha7mEhv
         dwttgGmKv8+EIddZmX451K0RO/pxECmc60a9Fi8W6v4t4HHstOaXrS2p0NSCPwvj/2Ls
         DFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491560; x=1799096360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDhp87P6QbZZDZlMgzLPQaX/IQYl8AUn9OfBRIeuGcU=;
        b=TqDPvRRHBni9XkPXpq7zTnhnXNwwJX3+y0KDffWF7gojPS9x4T+kcTPH9NTG6SJBF1
         KQlLHuKEpBiQAMH9FAbyywSb4m76AVVYk7K6G5bGlGwYAI2ghj0VcOwFUv6bCRNmNeBk
         5XziQ02dXZv34cWvQg/FuTLDeCwNCfo6XKC7cSHlf87pGO48jQpDIOlsdYgBiawJcc/d
         dkVTv3fkJKZynyIypK3yNI3+/A49bEjQOLX3Jca+2rmhvp+C1z39Mw2czCTNQ1msfTaD
         OcehnA1hk25EvpjmkygkKjtrpX4sHMIots8TYgS+guMo9MPcSKCcRiWoV29ufHpu5GHq
         hdXQ==
X-Forwarded-Encrypted: i=1; AL+hErHYZcZYFQvGRJprpCVcfvjMHuU8iC59tfBy6aOZR5W1b4P0yXBIf7+uL2HnZvsF9PcqsZfhBdjbZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGk7mBzTKE+0BLknNGfrEm0lFkeAvk/+wGyeak6IW1wWGE5uWRX
	GG9tZA6afsD6WyfPhJndOMLQUxPFxY1yGG0C05F94G0mcVlJ2jgcY8Bm
X-Gm-Gg: AZFdTZcaCKKt828NIKTaTfHKpSS1HDp6jOvulqhJ+5bElovk6rpZWzpPDZufEuHfKg2
	meHe5hi7HGDnwLGnNJ+pAxpw+ejtaXdt6AhUt23dVtZsmq6KCBtK/5tu3i6fz1WPbTGAs6J9XpV
	3k9x4qaPxpTbniw7iUdjx74ypiX/7srIJ09FlnKM6feWMCfn6DwprZsg13bdoc8j0KhLFIfh6cG
	JLeAF98W/LN9BvYekMKSNxrv6aA+y29OqtNnKTEIvq/l1x0pAgE0ZeD9rjXILLxSrtskaFU6ATg
	WCoD7igZn5+f3g2lc0zwi1V1gHifgcChxw13etrl+qqWDHiTdOG1Di4EtdG3vzlnevIEo83+IQT
	6+X61bDqaYxdODBgGhUzs5Odn4LMg5LCZTfPpozpXQxj4SGI5/X4KuKOQsCVe7u3974BtdkTqYG
	mxbGYEnb/djxpfjc7H/Rpwy6ETsVl5pE+MXJsC7/32EIsGIiE2rWD7bjhfqmAStrX8IDllEJJQp
	kNTF+fR3A4iQi6tERDZHDM9GCM4GUV3vNT3GCncD3w1HRpz5R4+DAVVpoAXPiH0SLlrIdr1azbj
	YxFv930pmds/mYsFNFv6Y46oyDk+LEjrG7C3MWv8lnLCCYbHn7Eb3AM=
X-Received: by 2002:a05:6a00:92a4:b0:884:831e:d0e3 with SMTP id d2e1a72fcca58-8f274df9c55mr12150073b3a.17.1798491559854;
        Mon, 28 Dec 2026 12:59:19 -0800 (PST)
Received: from fedora ([2409:40e3:4e:ea22:8249:a55f:bfb0:d4cf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21346986b3a.35.2026.12.28.12.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:59:19 -0800 (PST)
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
Subject: [PATCH v2 0/2] cpufreq/amd-pstate: fix MIN_PERF floor, drop redundant limits refresh
Date: Tue, 29 Dec 2026 02:29:03 +0530
Message-ID: <20261228205905.23305-1-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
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

Hi Mario, all,

Sorry for the long silence since your last reply.  I had health
problems and family duties that kept me away from this for a few weeks.
Thanks for your patience.

v2 of the series.  Only patch 2 changed.

Patch 1 is the same as in v1.  I send it again with Mario's Reviewed-by
because it was not in amd-pstate-v7.5-2026-12-04 and it is not in
linux-next today.  If it is already in your queue, drop this copy.

Patch 2 drops the approach of v1, which broke kexec.  As Mario
suggested, it now rejects MIN_PERF >= highest_perf in msr_init_perf()
and changes nothing else.

On the boost question: no, I do not turn boost on and off.  The two
values in my last report come from two TuneD profiles on the same boot:

  balanced: policy->max = 4300902, scaling_min_freq = 4300902
  powersave: policy->max = 2901000, scaling_min_freq = 2901000

In both cases bios_min_perf is 255, the highest performance.  policy->min
is then above policy->max and the core clamps min up to max.

Reproduce steps (stock 7.3.6-200.fc44.x86_64, cold boot, power off then
power on):

  1. Boot the ASUS TUF Gaming A17 FA706IC (BIOS FA706IC.302, Ryzen 7 4800H).
  2. dmesg | grep "Requested CPU Min"
     amd_pstate: Found Requested CPU Min Frequency of 4300902KHz on CPU0
  3. cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_min_freq
     4300902 on all 16 CPUs, also when the system is idle.

  MSR_AMD_CPPC_CAP1 (0xC00102B0): 0xffac4218
    lowest=24 (404791), lownonlin=66 (1113175),
    nominal=172 (2901000), highest=255 (4300902)
  MSR_AMD_CPPC_REQ (0xC00102B3) at boot: 0x8000ffff (max=255 min=255)

The BIOS has no option for a minimum CPU frequency.

With this series on 7.3.11, cold boot:

  scaling_min_freq: 1113175 on all 16 CPUs (lowest_nonlinear_freq)
  scaling_max_freq: 4300902
  idle CPU frequency: 1.1 GHz to 2.1 GHz, before 2.9 GHz to 4.3 GHz

Farrukh Seyer Hasan (2):
  cpufreq/amd-pstate: Drop refresh_frequency_limits() from set_boost
  cpufreq/amd-pstate: Ignore MIN_PERF at or above the highest
    performance

 drivers/cpufreq/amd-pstate.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

-- 
2.98.0

