Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201361;
	b=uTTgxH1Kw0QbJKhH3Rczit1gSAnWBBmaRC49G8UvnIa761taJmq5ZIpMG++qb/M1cdME
	 YRNReIogP56c5PXCRYf3d8F7FTDbyRkLOEB3hpQaNgcO1hvHrmL0Aq9bM5WEzYl5Ik/ki
	 k4DYAeEjOUARg3lRbz0pX/Zt/fvxUI7TDBaRImKZGXP8ZGjzkVvATbJQDXC9PPVBt0I61
	 dnKVL8alk2yUOPFzsVBaMqwEVxNq1XTbQg8XgpUe6mE2SCMiyxZnFSHQQ1sOgxEGfFhsQ
	 NmLG6CmPfSRtTlJePVmWeM5k8g0ClHAIOHo8PUFc0Ku/LT1rC1UooqUA3seVqmVXUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
	b=3GS/L+2ZQjGG+xWZECYWk2iybSXCFd1dlJ+7ATRtFHonx8leSKsPqeLzt4wpxCA6HyW/
	 Wg7lDvR9H4RtOZor8lL1irGVrL/Rw/NMPIIsjrZmnZ8Xeq7MPNr0Ianoh0QiWlem2EDPI
	 uXsal/LTDEDtJI6DJiXocpTD0bw4ejvNksjgKFrmtipBPRr7y8kMEPoIFg+9/dz4o8i8L
	 EyO+zZKsEpDOnOfn/nBtUsGGH3PXBAB191LCrDA7LUeJe1/5pwEXfLKjIMqgfES2CST4N
	 f2lLjr4EMitzTzIzgez8M0VLoeJaW9KZPuSsNF9DrsQqKH0Nn4rEgHGWUUY+ZDhg6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0rciV5c;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6F9606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 22:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0rciV5c
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1902918e87.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201359; x=1797806159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
        b=l0rciV5c9+MLWaH3wGJuFqEEAABuy21v0YmLpjcej+Leu84SVebPLnCPxIpYb1Ngc7
         JO6ocCg6mgb0GavwU3XOqEPjRf2OIIgP3KaS/TM63c1Hvluk8PxGNWR6FvwOr2IYyrhP
         tPHIADh0YhO8EzVWLgCW847yUy1/ruFtXZb65PdHnRSfWfJn5n95GSbBu02J8FC2fsfZ
         MyHGVMJQ528pMg9urSCEBXvN2YTK76/cBZRSHl+NGKIwog6NHm/x+gvHMpvkdl4FYQyl
         3eUqQ4LYedMyk9xL4um7uqyVuy8l5y9wB94UTPdQVpBMGKaUGoQ87qt5Q9FGZXr2thdQ
         krJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201359; x=1797806159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
        b=QtC/XQjHwLSwo1boTWzSjPEUDMEJ2KmbAFMAYu6uO6U9QtYxAdWItcpZhQHbKRNaxK
         uoQ3s4vvFSOi2EZHS0ZldwdWzy+VXXhUTP+/rNl/b+5MEgqcIcU3PEXV1kDfwhnC1pHQ
         jRJpkzD6DTjyCJV8UcpXyWhLRXPWFCotRhELybDF0n9QQBGgXwKxhucl18VeZAIANIC5
         arm14oeTVavUmK4XpqBRouvUH4VsX7IivzkJIuQqsrVZ57d+0l9c/UIk4SDBFc4hZ2fG
         PsXavC6adCoTygGGwUFoZ+1AsVu0XfAS/GsL1haxY+l46Vmhz8K01vqn9P82MPOrw/q/
         D1Ug==
X-Forwarded-Encrypted: i=1; AL+hErFU4jK6/eviFuAoNLFv2e/AlseVjYYOFBsJBZIHaVdIUNogHkFaw+0Vqst9Nku/86SaCVAZQQMVIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBfnmS3wQ10z61ywfwmAbwurCb45bAbiEH1oL3HOLDrfEXNrA0
	dNyTyz1mvJXs0M1PndbqSKcy8WzLeRtv2reNqULktrT0ToZTpQfne8qe
X-Gm-Gg: AZFdTZdsmvtz4sssBz4uZIk+DvQemQr5W/wi8lA1VWQhCkEzG60jh0j9rKcsiCugxeu
	0ngcsBU9WcZ9zVwSp+ZhczD5hIl1P0z3YlLzR24ZziyiI99zH/eZdkrK2sFZVeER8OKtvMsMhyn
	zGk8wdHnEMbEiJa5TTojAX7GtmwSy49c3mFo2ser+q3sQcFczFsm+AN7jvfLFX9Hx8kRR+vfDug
	C7/oYsL7PQQJYaIF1aW3bwHsq7eBGzUFQbK/GPeCkseXGC62vlC1TpMWLe+vmJYo1Q5C8cjHxfz
	B0sGICA9UTYfPmxG9suhlTV5a9e9GqQVop02wli6D8rKap/wc4cQbV8wDtFUoV0oQK8NHg2I7hf
	9ZFKe2tnq+1YT2blnd9QxCgQ+GYIyBWC1wGbIXEDwimNNwbz7lDaQIB8G43rUD3yk4NtHCwJNtZ
	q8NMYMsowmL8nmrwLaoJhffdYA1Me7zSAKs0DZ71jA+hACLnhzIzDsqsBk2mV3nTvAGT2bfARvl
	GxYN0eR6+d8EKQBp0NPKGfsUTthUs/LpUiGkSKAOT1fe/3N+XNSgBJE+Oldr22Ie6FuUbl5o1U/
	LFbYk//xO31FcN7a+ZyH3RxdTAJTHDPDdJePLtnceaxNiK5lBsIHv6WmgNgZpFAgxD5MF4oWnkn
	bmh2WpTPSJTO/PZ01GzME2HG+8zCUpVwN7bQxsFY9v9d8FAu3U/GW0IOGZ6U4P6GPlSE/rJF28u
	Vjc3v7BlYnyuN1kHNkporKMiPbOBQ0iPSEqM0FBnR3mucdPnlmBE23
X-Received: by 2002:a05:6512:3e16:b0:5c3:a5e2:e7f3 with SMTP id 2adb3069b0e04-5c51895094fmr1112640e87.36.1797201358435;
        Sun, 13 Dec 2026 14:35:58 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf9710sm6109971fa.8.2026.12.13.14.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:35:57 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Richard Acayan <mailingradian@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 0/2] SDM670 Basic SoC thermal zones
Date: Mon, 14 Dec 2026 00:35:53 +0200
Message-ID: <20261213223553.616046-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260330165237.101045-1-mailingradian@gmail.com>
References: <20260330165237.101045-1-mailingradian@gmail.com>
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

On Mon, Mar 30, 2026 at 12:52:35PM -0400, Richard Acayan wrote:
> This adds support for the thermal sensor, for thermal-based CPU
> throttling via LMh, and for thermal zones.

Tested on a Xiaomi Mi 9 SE (SDM712) with sdm670-mainline 7.3.7. The
TSENS zones read sensible values and both LMh instances probe.

To see LMh at work without heating the phone to 95 C, I lowered the LMh
thresholds in a test DT to 55/69.5/70 C (arm/low/high) and kept all 8
CPUs busy for 5 minutes. The gold cluster reached 70 C after about 20 s
and then stayed at 69-71 C for the whole run; the silver cluster peaked
at 68 C. With the default thresholds, the same load takes the CPUs from
47 to 86 C in 3 minutes.

One thing the series leaves out: the cpufreq_hw node doesn't take the
LMh interrupts, the way sdm845.dtsi does with

	interrupts-extended = <&lmh_cluster0 0>, <&lmh_cluster1 0>;

LMh throttles without it as well (the temperature plateau was the same
in both runs), but Linux doesn't see it: cpuinfo_cur_freq of policy6
stayed at 2304000 and the LMh interrupt never fired. With the property
added, dcvsh-irq-0 and dcvsh-irq-6 are registered, the interrupt fires
when throttling starts, and cpuinfo_cur_freq follows the LMh limit
(1958400-2016000 on the gold cluster in this test), going back up
within seconds after the load stops.

A side effect I noticed with the property added: the unthrottled LMh
vote at 0x704 reads 156, so the driver reports 2995200 kHz, and
cpufreq_policy_online() logs "Running at unlisted initial frequency:
2995200 kHz" once for each cluster at boot. Nothing else changed.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE
