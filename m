Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549699;
	b=RYlT2eIjEd7HaOohH/fW0ZzNsaMYZ6lrdw06SRXhZDkx1cxgO0bb3cgPHUiqIkeRwjYC
	 I9zLEAcbJJR55YbrKxmyxSrdt37WP7l7A9aA2VRFkHcKOcy6xSLJKNjGAyUBjL4BwDunp
	 1oJySQvj+oVvqM9d6dOea6M/0oJDZAfShYVberLcA5ixMOtWukwmC4U/i7+BbDHepcjqD
	 If/IE2FCQfBXqEvmeQk6O3k4j+6e78GnFBQstikGkWJOsYXOQJLYg/JtqUIwtr3DX0Ve6
	 mCck3WltHBi40VRiTstEFwf4oNrf3YGSI1tdjQi/Tbb/8jgh3YR56eQAWpoAU1+e0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
	b=nJzETvnSclpJj7OWv+jdWrEMzLas1W3RY0P8v01+3e99bFn+6jx8OjUtHDIwU+I2jBxk
	 Ot6GWqGj0INN6x6/rg0oPbFQLxXD97sUuW94MVmYUuzh6N+3f+USFo62w/ffNiu8DzrSa
	 gi43auNT1hYb5YYnjUlBxgQEPgI+rq38qDg+vw9lNI6uWFDBDES29xoBc3bHF3N1aaPHf
	 MhwlofbB5+s0s8ninbc/kmHTn0e9Wcs2LLioHH7DP459gjfDBzxCgRS16Svdj1FG9dCyv
	 CwDnMThOkIDag2eu40KQp9mI3L6MdrYu5cEzzsDNUWh8pDbzmfFyivVMvWiyGWAYNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzWmt9Zh;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D9606A331
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 23:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0D9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzWmt9Zh
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso458850eaf.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 15:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797549698; x=1798154498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=zzWmt9ZhYtOV7Ddkyozlr4c7kR4ZNycI7wvArWVFqZm5NcdaTw8OuuKgMFPYI5MjGX
         z9D7LObVStjuYSFJTwR0w+6XTnKBc4v3oX6aboKpNabOOHmRqhfAZaafnGiVdTN0I9SV
         lOTLRso2OaTN6o2NkIpH7+nLYYeWLNznD5P5Bf97j7l69FRLDHRRmHvdc79syr9ap6zM
         Kz0rZ2k1745cNJj8l4NpDPSB/LH75VaFr9kZId+4TeyRTR9KYbHYDAtnVp99mTB2NjuQ
         bqGSqhvBbxOZ5QsIdyy+2Ic+kxX7Lo+GR7Bev0K4ASlZMHBiLserEG2mAPzR+HCa0bhs
         dS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549698; x=1798154498;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9RHuiaI7mP7iM2mOyseCVPoqQCbYgj3832BFVjesik=;
        b=e8cbChBTGaymiKZoqKXTyPJuP0rVMSI148UFcA2XIe+M83r3plbS8VZpoUZoWF5vmE
         KsLMuScA+Leab3q0XCO3BXMln3BtpoMM7INLL5Cwvwj8yTj8wUuRdKWqmFYxDmqm/HEC
         iUWELhr36VII1+hrIF5lfAInvIA18SpIZrNc5TrjqYtc27JOguXuWGYSb4l0HzskBkFx
         Afy4ubc4JbkBbpANRmOw89K1FyjpgcgU1p1L+G0n3vcWezDnJyofQESINkxANxZ6xB3e
         BGqez2q36XTORnPnorGtxGHVxeVJ6WgJlIP1N3gCP8kuEurQo61WXarS8CUTUIr148JN
         S+Bw==
X-Forwarded-Encrypted: i=1; AL+hErHGgKYsH9fKS85KIF8w3e9IGcz/QdB/rrXK+z0Uvf7AKMY87GFwwYem+Vefi37qtsFEDK0RMimiOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Vwvj0dV5Kgbv9iVY8Njdef7zJW7zbMGdrBATXYHsU1J5JB2W
	JIBaImUoz9gRbUKtS9dj/129qCblxM0uSoBBs4bNumxB/iop/DVPTMeU
X-Gm-Gg: AZFdTZfgHHCQZXFlr/t9dgbr1aq4JXBwCAW5Sj0UfHvwmgKSqjQbWbMwblKhH3IiguX
	YOmzleEVpmnt8FkgGy5bGHe3ZLg7DRruOD8QA04ekfafHznVVdFnT/F8QJKtpoZcv0Zh/34IKqK
	T2n5kQb42OnOE4BZG2iyQhTSdh9z67tuiE/E+skWDrQquO2TnPj5V2Rdp1dJcMocP5zG/M/jMLX
	EQDiHl9Wd7uAT+aKMWdappiIAZzxSmY0lSw5+7JcxVLLfzORu5sOC5/hNzurn2AvTRmM8sJP293
	ZJEZTPPSEkzdP25RpDDhDmslGmp0djv9NWhEbk+TX/NYC+rnukaCKfA1kT/6YIqdXUagyh3tqnV
	0PSeDDb9gwSD7NZveEuolbCL7jL2XieA6YD9is1KmAddpzWxI/JvRpIfrjfKp45RZUj7YiAKl3Z
	8NPJJAfYU3kGmhFLmNpMSYHArM+9u6GU2Qi06wD/kGc8PlwrYS/0uNYcOZEUpJikzLyA9k+iphk
	wOIZjChEDrIE2x7jCakF0o/M9aTRYRnb2hHq2YdwU6ETPDyAO5BVrh7DlyIGSc12ht1ekHQ9P05
	TSQxZi1KFl8NsK1mUdC41+i1KgajPcMXntzEAAMWmw+R+zrhRuEBYi2Un7Nx7JkakME=
X-Received: by 2002:a05:6820:5284:b0:720:ab02:c5c2 with SMTP id 006d021491bc7-725dde2b1d8mr2144745eaf.31.1797549698457;
        Thu, 17 Dec 2026 15:21:38 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617e1b6sm10035223a34.13.2026.12.17.15.21.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:21:37 -0800 (PST)
Message-ID: <a207123a-197e-4dd3-af21-2097080c6f11@gmail.com>
Date: Thu, 17 Dec 2026 17:21:33 -0600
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
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
 <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
 <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217214551.2086490-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 3:45 PM, Priyank Rathod wrote:
> Hey Ryan,
>
> On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
>> I did have to clear it in a small bounded loop, because the pending PME
>> doesn't raise an interrupt here. If Root Status is 00030009 on resume,
>> clearing it once gives 00010009, the port's interrupt count doesn't
>> change, and the port keeps waking up. Clearing it again fixes that.
>>
>> One question though: pci_pm_bridge_power_up_actions() only runs when
>> resuming from D3cold. From D3hot, could this lose a PME that the port
>> reports on behalf of a conventional PCI device? If that matters, would
>> you limit this to D3cold if it were you?
> On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
> PME Status once lets hardware promote the queued PME into bit 16
> immediately. Doing a small bounded loop under data->lock makes sense —
> just re-check PCI_POSSIBLE_ERROR(rtsta) and
> FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(port) on each
> pass so a queued downstream PME isn't swallowed.
>
> For D3hot vs D3cold: pci_pm_default_resume_early() already sets
> port->current_state to PCI_D0 before pm->runtime_resume runs, so
> pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
> want to preserve conventional PCI PMEs from D3hot too, you could call
> pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
> after dropping data->lock (guarded by `if (port->subordinate)` since
> RCECs also bind pcie_pme). It only touches non-PCIe children with
> PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
> async workqueue races.
>
> Thanks,
> Priyank


Thanks, that makes sense. v2 clears it in a bounded loop and then walks 
the bus as you suggested, only when a PME was cleared. Resuming from 
D3cold already takes pci_bus_sem in pci_bridge_wait_for_secondary_bus() 
and pci_resume_bus() so this doesn't add a new kind of nesting. I'll 
send it shortly, now that I've tested it fully.

Best regards,
Ryan Brue

