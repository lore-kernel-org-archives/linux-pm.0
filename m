Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232957;
	b=PANhkovCKUpVDe80zf3rzTUOtrm06xT5WAcUcT5i+u3wE13kuQ2ZOT3CB3SCJAfPEBYa
	 vw0VZM07qWXdPALkQXljNalgLSTKEDVQTJH9KmTZb08jPbVHWpPbXkQN0ABKYn/RlmFdu
	 ciirzjgyB8ebk4nMT6tIXBWebzcKSWlvehLuT4pWFBDbCCGYeVPVibwX0eQO3AQjuVfwG
	 f3AyyQZrlTqOukvdLKS5cesF+sYTsjsW+5N+P7qmqqcXLgYq70sDMwhQqLMQAaLwrscX6
	 Ac0XD56L44ry2ecreFtlHBpMa0q2mFbqJ/5vCebnaSvoQfWb53DSpXMxb/6DSfdMOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=30+77CbIAb6ye8AEqVDjAYEjKA7vCw1cD0dxSzb08g0=;
	b=pvc3gfZbVwYl/+pgEzSNwPcFIhH8Mn8zpDM2Gd3sQvRAwyh20BhBkBDOpiloLUW6LvSM
	 sDcocZR3nNkLD3xaWP1YI2IDvCHUWBQnC7SBTpGZ+AZo4V4wQdOtOIaVwR/5M4lpIpdb2
	 Ile7nmicGPEdPt3Heuem7wC3OlahhEe39uYcUuB74UcQB7+9aNGjFFONy++LaSWbORFBg
	 mPC1dwH7i2d3jds8rsb4N9EHg8WFayiQgUT21BpnlJ0732Pa1qDrcvuqyhfS6HcXKkJtY
	 LVumn2C+jBl3r7auxFEs4Ps0BTMvL3xRspCG1SZyNsgTw3sGzhY3/6LwBCDoCjgaTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SS2UtusH;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A423F606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 07:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A423F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SS2UtusH
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so17666905ad.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 23:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797232956; x=1797837756; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30+77CbIAb6ye8AEqVDjAYEjKA7vCw1cD0dxSzb08g0=;
        b=SS2UtusH+q141DzR//0Kb8zY0oH/SsZ9VNTvcI9MBmDEVdYHJYTEle91e7Hdopqf1w
         j1OcHSmX1IXKSOlxF/Tuyze/0mV3tlwAB8XvZ6VOC20UyLR+an5Ug9Qrb8/ec1/cksDA
         1CXkam5u397+gp+tlZjha0GhmSGb0UJkzm1RCpbZ+6nKTWl1SjTmXtBM85Q1mXYaRaKK
         S7r1LjXOCGeVdcwmZyNnVFmFA3LFASk2u6zVyl+/PGAKS7VxCSny7VLnlpmCCek19q36
         o2r6rc2Mtq33oEYTC/KENlq32+FYpAgoRnksHyNIC1+6r47kVKgMHQjoWSwnembTwvFR
         hlqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232956; x=1797837756;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30+77CbIAb6ye8AEqVDjAYEjKA7vCw1cD0dxSzb08g0=;
        b=NoUWVo/6IWUyl0ABFZsf5+UMUvIOGtBked4+26/yMxNjTC4juvlay/xrz3S3mZK6qK
         m094aczF6Ctr2ncgoVo+az2SeofNxmi9Fop/P4LeHHGH5zmRG1ohBx7dxI8GYqW+G1Ma
         jk4HPEGvmFSob4NNMuayViCNBWV1CmyyOl0YlDhrKqmySqYKUyadsg640hwLACpKe02V
         YThU92u4DvIRpOA/82wYuKpHSXXB46dQfCYuFxHLsQV/vvdztYIODHGLQQVf+QM1oeri
         pqHrewnp8rj0QaDD803xoOUA5LmqIWom7RXeLt35LutGg5ns3n/2iuVNWtZVlxAmWwBK
         8pMQ==
X-Gm-Message-State: AB4q+uGuOL5Ckz507SxcG2hKmnqjs+tX9bCUL2wCiSNH2rZ/AN0Jftym
	DLEBAX0OK/9CrXf0IX1ZsuxJoYGAPuhR7BBqwjRcuCDaQAtOmmhhnyhOO7BwKrYeVAg=
X-Gm-Gg: AZFdTZcrVebcPqdnTnzXxLXrMWwPFdYdW2R8a1Ju8e3PEdDOYlIkjWTMkNZshqJcj+Q
	eYoi14F8i50/2Wpt+4t2RcdhUMGJI6GBlYr2FYd4y9vp1DwwvdepK4YYUVmhWbFkjLuYVi4BEXl
	pPIXwZoP8+LUkxLtUmfbbbCOaDochkACXOZ5yCGYodpN/xj0fCesbmeUOjjW+21+iA9DT+mLmin
	PcvDks2bhN4i9XupwnVMYxywh7pDNU4k1cA2koAZNj7k93i5/Dzl9YTkH6mHJQ9M0hrE89+mm2w
	PefUC5kf+ns+s7KMqL1Bn6kghYh4MqTGYAc0Cz3UHBsAdxKXDMWVZKjE4ojx7ZjM+rykYhAHQh/
	7Oui/AYKCigGM0/YWhPqeipMVcYsx30o82MouNeWLcMqts3g5+ApMy9NW59Ggc9hZRPtlvD586f
	1G0aPTnUwXWx6zMi9YgzifaT05H1VeFKKqj59FuzoYOcbAfAl9rZgW5YxeTXPEzR0+DfGeICLkj
	e/tVZpi321pw1NcDCSzcYtK9WllJ2fDuLGaWrh60O4fqYHIdCsrJ1tWVrpixShlawwFpcHKKYZo
	ZwBhTuXkNdZh2pi9BHOEW7h2FMiSJw==
X-Received: by 2002:a17:902:ce8d:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f49f5684fcmr45599965ad.56.1797232955638;
        Sun, 13 Dec 2026 23:22:35 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b72bsm34627685ad.19.2026.12.13.23.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:22:34 -0800 (PST)
Date: Mon, 14 Dec 2026 12:52:32 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>
Subject: [GIT PULL] OPP updates 7.5
Message-ID: <ax-ZOHY_yEJ4J7L5@vireshk-B250M-D3H>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vireshk/pm.git tags/opp-updates-7.5

for you to fetch changes up to 5337bcb955a95c147463757fa3339cf203d1aa7a:

  rust: opp: Handle NULL OPP in `config_clks` callback (2026-12-07 14:26:08 +0530)

----------------------------------------------------------------
OPP updates for 7.5

- Rust cleanups (Bilal Hashim, and Maurice Hieronymus).

- Improve OPP DT bindings (Rob Herring (Arm)(.

- Minor fixup in OPP core (Ziheng Wei).

----------------------------------------------------------------
Bilal Hashim (1):
      rust: opp: clone cpumask before adding OF table in from_of_cpumask()

Maurice Hieronymus (1):
      rust: opp: Handle NULL OPP in `config_clks` callback

Rob Herring (Arm) (1):
      dt-bindings: opp: Allow 'clock-latency' with dynamically populated OPPs

Ziheng Wei (1):
      OPP: unlink opp_table from lazy_opp_tables before freeing required_opp_tables

 Documentation/devicetree/bindings/opp/opp-v1.yaml |  4 ++--
 drivers/opp/of.c                                  |  6 +++---
 rust/kernel/opp.rs                                | 31 ++++++++++++++++++++++++++-----
 3 files changed, 31 insertions(+), 10 deletions(-)

-- 
viresh
