Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993918;
	b=Rs1IsVI4hYR6EJOk6YnFSt2yHO2MPN2OAe7P7l6NXDBY7mqOp9f1pqjEcShyisN0GYBQ
	 fvm1j3plmG4lfeaRL9axGgTFfyh8Ni3S+lNyZMx/+VSRKrpAH/IIzGYkKGnA4Cv7e1viH
	 7Tr5vy+Oh+jKzB5W7e4mtlFaPm5GfdIXcxLug+a0Eqy9tykshmIViOvtzlhD4BQL3N1tf
	 RX6NGm4T0sJ2GKSa5YTum0Kq68DPPOPMPQPxJExEtuiiauFIGrXyufmvVyTgi/WdTP5II
	 jfVucLX5hMP0t7RQG9u/pV7BJp8odjSVRBdXm806AJhXAi0P6X/iMfJaFSIhnAZbirQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
	b=E1cSfNe/3F8uHEnfsFHCViZn8SzNDtkfYFOkpou41wikIroi7pmjR/vqmA7RiplRRPvU
	 DrV0nwLgzlUExplpwkzCVPZmkHxwpIiG6MCJs8CyL+VcpLa+OF8M0vFuxvTw83u0ZL+3F
	 liGQoo5YuykJht8T9YCDAJmgR4+ML1d+Va1FmlccHRbFdQ1PwkkFNySJU+xpH4DVM4wO3
	 LU5NSzmShAjCna4H4ypObp3DbQh0+NBeCqvFOy0T/hUEJFAP789+q3Wgmz8MwvGkvpxUh
	 i2KzqQdOf9jr1CCCxCTM8yJnl12bB5yuPftz5pfXs9Ds2la196/cRzs1gKR+LieBV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtIBiYF3;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B73606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 12:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtIBiYF3
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04bea9a93so7136975ad.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 04:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993917; x=1797598717; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
        b=QtIBiYF3tfR02eEwvm6SOO6YMZEKo9+lSQi6ffRo52xtjB6UwHV9S43FuhBVz8Ha/Q
         X5ugRPt9Yqymno633jsUIrMG7kjCWHjmRIODU6xVknt4XCMtHMmVFgHUsl1PHP4xNJME
         8M6i7LbB0jl54lLxPniWHu01asFECLdPPibNM5WC31Yw3vttFdRsaFlGNBts3EX0WcpP
         kyg3E5paUAHZRvelQmcCgyaG3+oXdiP+wS8i2aBJaMHAve4SyKWye64JMG3eA1rM8W8h
         WKBkXWJo/KsFwVV6gd1otnnAcEzk4LjCDxuTYAg/lXeaxGL/lkIWWY4bvOop/+A+8ica
         IQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993917; x=1797598717;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
        b=JIxweXZl3SqiEFjm/EWGRH7UyTMGzd29BR+D61BKdNszdCzbO2Gw+FnprGjC6Z/UKi
         Zs8jSmvsSJnKKQhA0HGr/r1rvN7MtjFkHOvCwKac/Bffb6/R9bPSN4tOULhuGn7zKt1I
         dUpCTPaArmv38xU+FD+hNqNgT9wDMDXOqvenwqnu3hep/UUrCxZ5rav7mMY+Mp8iKfFA
         lgia78TOk585vVMuTqgIeXKLuPWWzOzJ/Bhoxa+MIVcw9OU8IGID5YC7zCx+04R5rda8
         qPvcXaOUXZPxnZzIuJcT/EqBGygEwNoHFl02UC3P1GQ9p3HjbwMRVryyUautu4CrUCxP
         3kjA==
X-Forwarded-Encrypted: i=1; AL+hErFInMwckMDec7bpln0SQqzTmZ7t/1Na7iQ0lcVeyaSX4oZKaTcAGhVGuEgrs1k7EQIKt5uOZmwmXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHuUcEwSZvHqomSHvJNuhGRtAY6zAMbly1KGOQCpJscwfQZy1y
	cVyBk873B5pAgPfJkwRm/zsJu5I2RbSomgbuXYgND9XoHRmQfk1i/3nc
X-Gm-Gg: AZFdTZdm/xV4gREnPl5G4CMda7uAXCZKKeMRCLYPiACP30XfjAm8QTd19Tvwt8bhy0V
	dBKe25IxhSve/aw4keG/VDG4RV2Ms9NAHMGFPlfDxrJIl9gYokxA9wTispi4Myatgd9M9rJVF9x
	TELrewoSvxBMGjlXE48gGhLlqlt4SqGqLrJHAQPfeHmskhKxO9gxWqWIcttijc9PCCdvGhCd3ls
	27oBuNcIuE7PiBZ1AIoR7qPog28Pzwa4kTe1oNFxMparR8kEfwofcqqzAzdJi0s9prgqNbzIHw7
	RH6ePv/3bshd2NK5PmV0LJ5ObDskVOZ8ftMQCWIMcAtgCRr8KHspp9QZxsNuFn9Eb98347cBcFu
	AEpgEEztktY4vcGgz75CgXz3OXUgN7HfICooT8X5lnVNCuFfg+xkSNUc4ckszJj7GH+PKHi9crp
	pWbKJ2fM/chwx8fz8IQKJASpVVn8hHn9CEE29S6yZPgkN7AE/bKyLYrF/CZd1LAg5C1uClpmHYw
	P5pHLzyFaEeYEZR7Tu7vpa+HDjjtDA0h8R37aH5Gq6kNeABNICEU7+vhlK3JfrUFLDKx169Mawf
	4p8q8eQFzyhiMLsXXXQHRlxyLLcpP0qN5sZ99ZQ5pDOkXFRZr7p2PLFygpMQI3GF0ikmRDmG6Nz
	U0PzzEqbEMBJT5r0AwhewH0KMs53kmWw2RMgIV1C2Wk4o0/Qc+sMgzV8J
X-Received: by 2002:a17:903:fa3:b0:2ef:f662:6bb9 with SMTP id d9443c01a7336-2f47b57ad2emr29236995ad.5.1796993917319;
        Fri, 11 Dec 2026 04:58:37 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99129esm17561045ad.34.2026.12.11.04.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:58:36 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@kernel.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To:
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
References:
 <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
 <179696968787.51584.15403150573113214875@gmail.com>
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Date: Fri, 11 Dec 2026 21:58:33 +0900
Message-ID: <179699391397.41904.12634234885209554362@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

I retested the November 27 kernel on the same GK-W7X with firmware 2.18.
Both runs used the same kernel image, DTB and initramfs, with the
cluster state enabled and no PSCI workaround. I used the power button
to suspend and wake the machine, with the RTC alarm disabled.

With the original command line, the MSM display driver was active and
both UCSI ports had power-supply entries. On wake I saw the Huawei
logo, and the boot ID changed, reproducing the November 27 failure.

I then added only modprobe.blacklist=msm and confirmed that simpledrm
was driving the display. After about 61 seconds in suspend, the login
screen returned with the same boot ID. The cluster's genpd S2idle
counter went from 0 to 1 and Rejected stayed at 435. UCSI initialization
had also timed out before suspend in this run, so the comparison does
not isolate MSM as the cause.

The November 17 image also resumed with a cluster S2idle increment.
These are both local 7.3.4 builds. I still don't have an upstream
regression range or a trace of the PSCI argument in the failed run.

I have the machine here and can run further tests. If there's a
particular kernel revision, configuration or trace you'd like me to
try, I'd be happy to test it and report back.

Best regards,
Lee Youngjoon
