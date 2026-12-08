Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757118;
	b=v/9rBj4Sw7FFHP66YIGlwhJC8RYDWnGG0KLUlZhFS1+ftjTNFx7umeZWI78MeAizBBnV
	 c6tBRzlSm6owEOQIeqflct9f+HauxrRq3VaHYRPNjDS5ohk084be6gDEzf9JF3ZDscun3
	 XzPftJiHzUDDJvRVuI11LsWi3A0Q95cl3GXhuc67EjyWYRpZpfs3ps3Zto1bvVKnw5tKX
	 Fb3VdKbsIFiLB6xM1bqFDhqzl2eNXNe4u6LMcXYO3CjbnNWC3rmcWg4gu5PKZfOfOUxZs
	 8RTikzvi+1ZwYsb84ZwCTTljqmIZqblzgEg5WnNdf1s+kPbjIHC2l40zvPMUAEuj/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
	b=dTgQKcuYZ0cermp9p/2xg7/QAcZ4KjKlpcY/G3YpmCEFfyDN5B3+VSMs4oDTshOFWJ2q
	 Fx2KweZeBKGJsIK6w73eiuVSpK568AFDDtIwhB8SehkyX/YUlg8aqzWL1DWD5hdKj88/Z
	 mAMB5Mfp9BXumkKjUbBJd9KOjADnzUPM7k84q+cVTvgygWMuwVityyvHIza2yzA7nYJZu
	 HuMP8trGN5FBp+A4otwArNSh5A8mRnNrHPpuSRRAfTCwYpJWnem4uTA2BYNmPOXLS+RDK
	 s47TOtXJ6W+0i5s5bT1rqrH27wbBB+MjHYEsx0hBN6J3vgA0AqQBm84WaIiW8sNONyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaiEScTO;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7AC606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 19:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaiEScTO
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db763cec7so180042d50.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 11:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757117; x=1797361917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
        b=IaiEScTOXL2NopvAtw1UIhpCK/XujD82ujkhr87OKq2uxWinVsv23k5P0deTIiqgUX
         4KSomGuVEbav5veMQJlptebVQbespKXTjJjdWxvxSCuaPrQ4MevVfxMn3p10wyQKT01T
         Y7MlJN4jevJRJIDsRuzyYqXjc9QjKsqSaMEbzzAHY3njRrC+mB5TX6q/u98lMlwLAoaJ
         nESmtjLhul0bsROQQTmD6zvoFV0mSMrSqP1YWOgCSr7FW9KrVJnWw9kK+kfuNPRZKypc
         gZ5OEidjpcm5wXYzC3cAQ11lxVQwn/x36rF4xprdUOMizPeTjxxOgNtFuKI5smno1axb
         XbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757117; x=1797361917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
        b=CwKZoLWa56qwUyEn8ip72xmmnmSclS9S1Vkz9jka5dtUNDv9xKI3XA2DvlILIZSzPo
         Y/rO3c7VDd7IHJtk3QvHJacs94nK5VW2Bs9RaVPeKkzqgDHzD9FcoF/kp4bwFXMFSiGF
         OxVRfULXZ1tujxZssjHFZ/x4HKAWELDP2w0Yl5EpX8XBFQq8rpIsLtXo7C1LHBxqf6YK
         6+iI4vh5fasm+xkWPJFAl2BgxuZGPOmge45EJM4p1SA6eD5c3ohDebI+ttvnkXQeyVhl
         HsrnXPtwdHUZ8B0o5Q3xmrl2UWM7bJ+/aWBxNAIzbN0Psh2XQp65jUxkrzzNmA2IuDCk
         fSIw==
X-Forwarded-Encrypted: i=1; AL+hErF0gaKFjBJSSROrVHTTq0vLPKQ66RRyf+qnogt+DiVYj5QZhTW8QGT9akSgJ1bhiYELHe2TDM0acA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7LTEKbPLOCGQ67FsJaDdg/vD9Ietpk05s6Nym8NYt74PWzqov
	RPXQ3lksfPT6D/yCLNDbo33vVlEIdYA/S3eJYyRaMQBeS5hAOvqY4Od3
X-Gm-Gg: AZFdTZc06y8hpXz/Q2Zdb57t8901pzouDw8NCqRxT+eMvcxwAfJEBkqDTrIh3Zi0Tmb
	o1ytw1Mt9vj3VapkH4mVzx27gdeI7fnBofAz+PzQvvCK5okTs6owZigb261Z2Tk4VBi8P1j/c/i
	/XAy9iKCGH8pMXYNvAS/vw+0Sg9xsyAWvR35K3LExc5IKSDqeV2s6bWLhg667XmSAumbRWy6i3K
	F9VK5aoupyzZ3Q0Y8mVVwhkjvRJVFAQD0I7+w/wZFXAjPciYU3zydRocxJi6Hv0LTf0s1T+64aB
	5tUdsUjjl6pAjg7CJqWknclqY+tOvbCodbp8XywGMOeO7kM61HhUqPNbh51LSRHT2U50PgryDQG
	6/AURNltkoE3q05XlAtKhbCt4g5oLFi+BSVnGAU8KphW9tjD7Ecslp2Q4H2d45m/YQ8xYjZjLCz
	7RStn7t0bcg6OoWDUZg0Vym/pb5Jl96JKhIm8LEWkmAZOrmAPGKUnx11sXKrrq7+zsHnj+0l1BJ
	P3Fb8fNjeuROZMuQlUFmBPjGATpEMVzBehOKW5OsIuCEIUOmSPqJw5mWa1QVK2FuRyQLeRNzESf
	kOc4EWHT7eZiN/fUOLUY2mHCybEiiK7LPWivZdh3b5kLvlTWqfYJyPQRoB8uzYQ3lCqqMqFVR/1
	2ZUkwsrnehYa90bw+bgnIa5qocI6TKNJ7/VYgEAFUcdhGwJhsuWZ1qLRrO41y
X-Received: by 2002:a05:690e:1509:b0:679:887f:a2af with SMTP id 956f58d0204a3-6802db14520mr11099d50.126.1796757117044;
        Tue, 08 Dec 2026 11:11:57 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb49esm216439d50.10.2026.12.08.11.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:11:56 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [BUG] x1e80100: SCMI perf fast-channel level requests closer than ~500 us are lost; CPUs stay at the lowest OPP
Date: Tue,  8 Dec 2026 14:11:52 -0500
Message-ID: <20261208191152.1085756-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axhBw5Dn3V5I5dj3@pluto>
References: <20261208040333.303678-1-felipe.infante.de.castro@gmail.com> <axhBw5Dn3V5I5dj3@pluto>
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

Hi Cristian,

On Tue, Dec 08, 2026, Cristian Marussi wrote:
> Nice analysis ! I have no clue if the FW has such a limitation on the
> FCs minimum update interval (but it is plausible) and my guess is that
> yes you will need most probably a Quirk at least up until this FW version

Thanks for looking at it.

I will send an RFC quirk then. What I have in mind is small: when the
firmware reports no rate limit for the PERF_LEVEL_SET fast channel, set it
to 1000 us in scmi_perf_domain_init_fc(), so that scmi-cpufreq passes it on
as transition_delay_us the way it already does for a reported value. In my
measurements 500 us still lost 1 request in about 1500 samples and 1000 us
none.

> I suppose such a Quirk will be probably be forever even if/when FW guys
> will fix this and start reporting rate_limit_us.

Understood. Since the quirk would only fill in a limit when the firmware
reports none, a fixed firmware that starts reporting one would keep its own
value, so matching "0x20000-" forever should do no harm in that case. A
firmware that fixes the drop without reporting a limit would keep the 1000 us,
which costs some responsiveness and nothing else.

Two things I cannot answer from here, for the Qualcomm folks on Cc:

  - Is there a known minimum interval between fast-channel level writes in
    this CPUCP firmware, and is 1000 us a sensible value for it?

  - Is it specific to X1E80100? I can only measure a Surface Laptop 7, so I
    would limit the match to "qcom,x1e80100" unless you tell me X1P42100 or
    others behave the same.

I will test the patch on this laptop before sending it.

Thanks,
Felipe
