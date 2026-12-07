Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601749;
	b=DB8AzldEYlKdpZLcgPOdTJAIsEf/CbqCl7+Sy8xRzDkAoYk2wxzm6XR1Vb0muffAaL6r
	 8yYGyikcOCgJylPswhbaB4SVXpCC6JuGEIx8epNws012p/FQe9IMlVxJDVtt9vfjg4Uqt
	 dpuplr2yehq9zUb8Mj6MVrtidDnZlijIDnDvaGgRM3Fdhx5uTtHPlm+BEq4VZcglu1KKU
	 KUVXxdtqHhLN1TbqEoD3b7wwzl7Ry3FR6U1fGE4EXdXBwRbiOQ9GbsbnxeZUzJ2ikkRq8
	 1z/FCzgfslQzw9VE6dADQEAG95uEeDtQcFl83Hfxm1ge6yAEzcg9IywLnwrRGnZ1Vsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
	b=LzcrvlBsbFTLYe/OYmjqh5NwfciQb1zRk5JR4YAVIwwKDKTMlIKu0hRrx29MZSa20vyO
	 8p8wZCpoFzylB3Is7y4JU3NPKZe8XmQS6L1vHwlZIJ1XxdOqVkfB3hNykBhXIkXxOKi82
	 Lfla4mI0ZK7unPaRYlBrS0cX5jpt5nEM8oOHOf7rx+BlV2d+uBYbdgSv1pfoNDv0mqZJ3
	 gsIMB0snszU7XxX6tHPluNxDkgxnNVJcn2cb5bpkoZqxjv16UaH5o2f4tkksC+TOH3zkJ
	 5i6C0gzdDVGAHRNjrncKwlfr09AiSRBMyp1mlYzHmFfoYSNrw2KNGfowwKXVs4rZqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1g04oVK;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD437606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 00:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD437606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1g04oVK
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949680e6d82so301887385a.2
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 16:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601748; x=1797206548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
        b=B1g04oVKi7MTN7ZzdeW77q7D+2IjJIy14hTSph+ndmKTiTL+u7BnhqYJJAEm20H76z
         RvDP9Hf9/DFvebJw2hrrpT7P0GCpf353a3eABJVKUBjTGCnyq1dOImKkMEJrDugHrOde
         2Oea78kzcMY44kdERssnHg0jDE79KVvEFnJb3UJyJF2kenxTK2NoBcNTxUNwZDGaq1N4
         w2vqUItS1lMRFj3vo+0etx4useYIDgRUB1BUY92JQh3Ro/ZVBlDJY2aDZAZHxV+r3kbk
         27A7uLWMObiod4j89IHB3mAdFWqtvZvhppYHSydFFUrJOOx6/6WcplKDIUI7bby/vXvO
         xN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601748; x=1797206548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
        b=aN7uEGEr83nc15I1vyqkKizJFLvvaPWLWh8f/eK/PODOHo1aLy4FpjrM5pHiJonMLB
         AKNFOK6NCwPpWQWHbJNLKh7kSrNmRaP6gt0T1oB1lo8WNTJEF5SR8dsn/H+DWu2LA3ky
         IwQywxyZGdYInWo/mzPfzrzN3CjfKWFoWf2n6DSjXgHlDKu4jwtUZAoATMWAfM0X/FyE
         B++puEFQx35HQ7o+e1j1FeBg/g9dDxTTWMT9N7n2t9Np9GwpN9dGK2gKKMciAC3JW4VQ
         1XrUp3T3eza9xzQZ8pO097Q7yrBAFCyacefpoUY8qZpWnvTPAdVO/HvPPdxg8hMIHmo/
         hjfQ==
X-Forwarded-Encrypted: i=1; AL+hErGZRNcpOQ0KaRxj/dVA2eiBv2HtYh1ljkFYIVgFxz8Hlc/B0hjekSucs+CIBcmo0YHfYvu4gno9Lw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+bflh4yhi+LX5C8OOgFg28z9cqZ8VklRphz68R6SAI/tqrsCqk
	P0bWe6UI+Lfs1DGPqSC9meqXj2wvm1z/q3WeKwrt35os03PwgFvtntpg
X-Gm-Gg: AZFdTZc++I6ilxc8szHXLbXjuXZXyxI/+cr++MCvTCPuuU2uzTvtWcUZqNSficWa7N/
	mPMu0e/6CpFjsmStMhZs8EwQwQ2vP+paFS25hGvgpiR51U/XTVs5zZSi/qY7feR6EoCJBf8hBa3
	bOq2FG+FP50yERWTyLALAUZ2kXsWfyK/IAQcGGQZOTf++BF5kbHurw+UPgmYUSVg9yW5MuJkUpi
	kObKFIhmVOqxT4GKmEobC/vJ1otKw2Yg1XexeHoKRJCkJZ67hZX/fqWYUJS8ADHbcr59Ze0uhXb
	Z1HbRTlBpfL7D4rKrRPhsNXDjkLkK7ITLUe4iHX7oOg9aNvhh5zSJExxLHXp8eUIrFpTNtc6m2F
	xl0u4QpO0wAfmL3b/Op5GUkIH4/oGMunIBLIQdR+5SHhq3JblmDunfucFByXlbff58rlXpRyVEu
	CXZ55P/4mY7H5/nq55P/4Ayz7GtwVjgKhJSzrXXrpUTBuCH93S4hETIWifBXLghqwFlf3/6xElu
	Qc1hroxpcYf3Njf0uHZvNrRC24KG4lM7JootjWSmj2SpeRXDlb9AmA8rdpKMwoes56lqXdy6+VV
	Qocxrdx5z/6DU6LHv3esdEpIyr5tqhpUUNF8Sr/GaBoh93rrtYanx5h6fWKSE5qBcdmnBgrxGe9
	0SDzP3FD7nIgukB68KJE/k1UCzbcXobFTrvhL3rLhId9XGY0=
X-Received: by 2002:a05:620a:4451:b0:949:6841:60d4 with SMTP id af79cd13be357-94a827e0aeemr1342520585a.24.1796601747375;
        Sun, 06 Dec 2026 16:02:27 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5166c5sm789111085a.37.2026.12.06.16.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:02:26 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: vincent.guittot@linaro.org,
	sudeep.holla@kernel.org,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	viresh.kumar@linaro.org,
	zhanjie9@hisilicon.com,
	pierre.gondois@arm.com,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	rafael.j.wysocki@intel.com,
	okerixx@gmail.com,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v3 0/2] sched/cpufreq: fix schedutil's boost frequency handling
Date: Sun,  6 Dec 2026 19:02:13 -0500
Message-ID: <20261207000213.13667-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com> <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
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

Hi Ananthu,

Following up on my earlier mail: I have now run this series on the
same machine (Microsoft Surface Laptop 7 15", X1E-80-100,
scmi-cpufreq).

The kernel is a distribution build of 7.3.6 that carries v3 as a
backport. Per its changelog it also refreshes cpufreq pressure once
capacity parsing is done, because capacity_freq_ref is now above
policy->max at boot on DT systems. I did not test v3 without that
addition.

Test: schedutil on policy4, on AC, openssl speed -evp sha256 (16 KiB
blocks, 10 s) pinned to CPU 4, with boost 0, then 1, then 0 again:

  boost  time_in_state ticks   throughput     scaling_max_freq
         at 4012800 kHz        (1000 B/s)
  0      +0                    2426139        3417600
  1      +997                  2838657        4012800
  0      +0                    2423797        3417600

So schedutil now requests the boost step (+17.0%, the ratio of the two
frequencies), and scaling_max_freq returns to the non-boost maximum
when boost is switched off. cpuinfo_max_freq reads 4012800 in all
three steps.

With the caveat above about the extra change:

Tested-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com> # Surface Laptop 7 15" (X1E-80-100)

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
