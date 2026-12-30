Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592668;
	b=d/fKAvcdYaXAX51HHc5yYDOLn7rCbhxI3jJAEOUP4kfVR57uU64lAcQQbRKWvfmF2LC5
	 jvsMPWAJr52GxV0irdyzUT2GcQngTsA5nukosiesKYmNCyQV8MSeVhqMP0rbiaa1CTBZv
	 VTHbLFlmh7jhgL4R9U4fEip9GayPc991LaBI5hxE83Tqg/AH4vi2gl2yqB5Jv97fHAIJz
	 CUTmH/p+4ALnHkUfOgl8XgZ83Cr353+OGdK/qo+RDeZe4P2kL/brBGDkR2cMIeeOElpFm
	 c+tPp46oQ7EHdw0aqzoZZ2ukXvZy93t/uXRB1tDzQtQ6vyLmIU8pQakHslJ5u0ltmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592668;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LIIBpVVxiUDw3KBEVym+1atXZb+QB9HFIc6ImTIKYvY=;
	b=zTvlSKWZZnyfzdz8h5ic1gWF69mxNwhQTTjiQ7mTj3FRzkPKEHEvgLLe44WiXiq1jk19
	 Pu8zuyFUy5sramVFXvY6Nev8nnU+JkHI2T+/Zg5eM9VlBciAANLFTNQR60x0kfAnpFUo0
	 IVJ8lh/euZYAB2xciZnN0YH8crmMhke8BUdpmmejnNyWbVwVx95wG/ROnKdc0s5cwF8Kz
	 Jyiqcf24zVEITtiS5LDlLEZKmQdzArZO4OLqEvl5+zmkIkVC9CHiaN0fX0RBIzlXD7S79
	 mCX+0pT0u/v4lfv78sdsWh0Yrgg3nLdaTf3hV85uNUm4Q3g1BWVPzxkVpDnYH6oc78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dshBTEJc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C26606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 01:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dshBTEJc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376B21F000D9;
	Wed, 30 Dec 2026 01:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592668;
	bh=LIIBpVVxiUDw3KBEVym+1atXZb+QB9HFIc6ImTIKYvY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dshBTEJcx87dsSsGN/ci3A6yHiIUzQA5ezL/zBy3ZSqq5ttuEBvcf1edKLtkrL+4m
	 /uLZuG6bKVSc29fprq/Gxmis+7k/JcYIXq4Bn4V5KccLIDTH4J9jxt9mizdSkjzu0X
	 sHhVxNkJOn9E59wEMKI5TaudpqnNRQNksoyDLP32axNCywYAFgrYYbAhCPffGcTNhw
	 OX0zmJKvtn9fmhfIoM6miIHxSbX29v86vZUd8pjwb+6Onl787E3PzkEmXf/lr0YGrn
	 wjTv4lPFKeI+0TEA8rUpY9HW2oHwbHK4s1i1OZN6W6h8TodK0/wvAGUTjQa4QLkR+d
	 yNUU8gkdG/vzg==
Message-ID: <bfd4e1b6-a79d-4e3a-8e92-5c8ae60e82bc@kernel.org>
Date: Tue, 29 Dec 2026 19:04:26 -0600
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] cpufreq: amd-pstate: Ryzen 7 5800U stuck at 1.9 GHz until
 s2idle
Content-Language: en-US
To: Sergei Serdyuk <sergei@redleafsoft.com>
Cc: linux-pm@vger.kernel.org
References: <CABb-vWECfpvExH0DWazcAfdSm4nac5UjNR1P+AcagOMSY4asMw@mail.gmail.com>
 <db9a0545-adb0-4f8f-a250-2368a6eaca3a@kernel.org>
 <CABb-vWHpOpHbsCYhag2rXSqo8-PPSk9wfhJLh-RNVf1sPCt6xg@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CABb-vWHpOpHbsCYhag2rXSqo8-PPSk9wfhJLh-RNVf1sPCt6xg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/26 18:26, Sergei Serdyuk wrote:
> Hi,
> 
> I tested the Ubuntu mainline v7.4 build you suggested:
> 
> https://kernel.ubuntu.com/mainline/v7.4/
> 
> The issue does NOT reproduce in this test.
> 
> I booted a separate minimal Ubuntu userspace from USB on the same
> physical laptop, with amd_pstate=active.
> 
> Kernel: 7.4.0-070400-generic
> BIOS: F.18
> Microcode: 0x0a500014
> Driver: amd-pstate-epp
> Governor: powersave
> Power source: AC
> Secure Boot: disabled for this test
> 
> Before suspend:
> 
>    scaling_max_freq: 4508086
>    boost: 1
> 
>    CPU   Busy%   Bzy_MHz   PkgWatt
>    2     99.95   4430      22.44
> 
> After suspend/resume:
> 
>    CPU   Busy%   Bzy_MHz   PkgWatt
>    2     100.00  4433      21.13
> 
> Most interestingly, reading HWCR bit 25 immediately after boot:
> 
>    rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c
> 
> returns:
> 
>    16 0
> 
> All 16 logical CPUs have the CPB disable bit cleared, both before
> and after suspend.
> 
> On Ubuntu's 7.0.0-56-generic kernel with amd-pstate active, CPU 0
> had this bit cleared while CPUs 1-15 had it set, and effective
> frequency was limited to approximately 1.9 GHz until suspend/resume.
> 
> The original ACPI BIOS errors are still present on 7.4, despite
> boost working correctly.
> 
> Since this test used a separate minimal userspace, I cannot yet
> conclusively attribute the improvement to a kernel change alone.
> 
> Are you aware of any changes between 7.0 and 7.4 that might explain
> the different CPB initialization behavior?
> 
> I can test intermediate mainline versions or run additional
> diagnostics if that would help identify the relevant change
> and potentially facilitate a stable kernel backport.
> 
> Thanks,
> Sergei
> 
> 
Well happy to hear it's solved with a mainline kernel.  I don't know of 
a commit off hand that will change this.

It could be distro patches that cause the problem.  You can check with 
your distro.
