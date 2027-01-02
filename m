Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857207;
	b=OZ1XHMe5ZbzmJ73nX8CvN0bJJnLFMYFA5E+LDhZHYKtdSimVRhWme3CxdAzz1PB0BCF5
	 cL3pioKg9gnL/p1noW0P8V6/ObWX+58AlZ+sOiripSl0ZLknlkScdc3ucJOGDRCA3r1gH
	 yYppR/ampwHxoxzFzg90UnEwss1P6n4KF97Th3INdh29I5XM1LkAIb5xsUo7X0EXx4PWL
	 AELS4p7df9X83gVS7dOnABf3LuTbjhBz1pDMyALA9aUVKZBSL5TiU1IkGQyuddxEgFEcQ
	 I0RT/zMUnCCFCoy3duvcgjnAvBIe97TaVllvWj1OiJLUoUqYuWJ1adQqtDpyV60Uqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xteHV58rUx2p8dSiLn3NDQVYDPRCGD9ep0jO7KNlvw8=;
	b=UFioQ3GHY+CmKls+qvdf+x/etn22iPVPuCWhLrCXchSLRG7SDkC308mM0hCMadILju2j
	 7Hzgcvuv0qSlLhi+yPHwej8mzJBlY+zzriyv7vfXLapzb7I+9E0dUxeGrjL8qNM9/Po1a
	 g/TslSbsUamHP43LCsiVui+psuBspTVgQCkhC2j5ia5dOxb8GuQCfft06JrgwCJfOv5jg
	 LII11KAgirs1fb+clQBjoT+Zc8psMSHPyZEg4FTsAtM9oqPdx1vsJws3QsHzaAvGIwUg0
	 Qxl3B3JHq55WuaeYsu909+L1JJNK80dPoD8Jm1W9IGnmTnkZZM4zA10j97QqydXy4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Hr1tzp;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC926606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 02:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC926606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Hr1tzp
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5306244f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 18:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798857205; x=1799462005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xteHV58rUx2p8dSiLn3NDQVYDPRCGD9ep0jO7KNlvw8=;
        b=h6Hr1tzpVXrTuN9YAWv7YsSc38bY+ZZMZ7mpNa+jwjO3QRkTMC32CYOvXszMqG+rX2
         L7tkN0iSE0vhbJtsZyd5Ir34s4SXJjHE+z3+dAURvGw8p5EZtqq2fc54XQPx0UuoO1VO
         yGLq7SQ1dmBfzbEDIXgfTTclIRyA0lcAUVLaQBRL06+6Y1ChA9oZTIO2T7sqW6yYfFkR
         dcwr9TSRk7DImu0ACbFdCsqjqHoP22w2x56N7wpwa72QlooOFMk8R1hmT/+bum+7/Hwe
         RAvIC5Mjg/TM49+LlcgjAHt2i69MYqhOGisjliAUV6hV3Sg6ZKZuAU4H1SzUdmdKXr9i
         RGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798857205; x=1799462005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xteHV58rUx2p8dSiLn3NDQVYDPRCGD9ep0jO7KNlvw8=;
        b=yYm2mTWtgXuiXgF8yGuztLQn34cfoD8erktgLbbX1YdBKN9uuCZOCu+yk1gfUaDpVB
         5SpemFGXBtdD2iXuBe/ObZy5so36OBUJ/ZbZ6xUqh6BzoX3Y5sG029hQfHQ1x0/4C4Ex
         Cbzhg/pM9HJNHnNNz+5xtcsLfGO0ZlC7dDfJHseIHYAVZ+83CAW+rjAnNt2Z3NPBKAtr
         htg9WebesPYfk2ZdhC1s4OK2ZY1uIky/92cU3LVfDyEuE2SqlgMKNypFOpZ6Itt+hR9v
         4v16Lpj6+XvvWzlz33f331hrwMfAHew/iZispiCyxV6LaJnQ2d+5K14ZTjdiYWxasaul
         CBHA==
X-Forwarded-Encrypted: i=1; AL+hErGYBnyNdqJsU8R40SyG/vrqdRx5CzyfC4TZhE72P3CaLgXAiKW7YbSiM0TGPTwQ1v+FDQSY4Ua6pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEfxsQPtFJgXyG7ZobrqTDtna0YYijy7oILWQORufuUdjA7OLR
	2GHwKiHVtrbHSDOu6W5Q7UfWhhIyVif2CBNdnSfqM6EvZiZ352k+6mc+
X-Gm-Gg: AZFdTZdcpCNzEZHc9lu8l3bRn3vwu3jyFwT9WpEPZfVcbdMM9a2ngkIRVt+rt502Y/2
	ikB4AYZnoAqzbO2pR2Ei1dkgb8h4L+V1Y5N0szc0L/Ibm0j2Dh+uljrpliNHF5aPH0GYF2By6Cb
	uUsaytpbDrtMt6GFzCpyZXoZsebJCIKBvN27O+IjTRKZGRGisRyiHYUF1MqLUb/LaRyBXUaGguK
	J06e0Tahq5D0uOcY9b7UFBkfz356EKOxGYM1agiUKoM0vMY973/QHAU/hrttytnWJlYbwb5/Xb1
	t9igfjhrgD+BgysJ9VtuV9iL7CjfF3CEASbzvvzWp9fKzk8ClH7ne/LNYMHAISiyzx3eQCdhi0E
	FYVz/Lx8u6ipY4oMX3QMgGRH+mTd3WYwa4bAy8Jp3P0bwFdyF3NZVm+Iwph76rkHWgNonYTj++8
	uKjJsoDene2Zb96r9i3Etn2/zHtDJ7KsYjloG8/M3VokAp7LBiehX60+kApclUDJZtMuVpyhQBf
	PBK5m6JXLgjDeZb7rqSj7OJrvmHGEYj2vZhzy9S1rSbbLzP5EMOhvrC+i8NQNRF+F8iOMW8rZFi
	UdLHpcInbzBxDyT2Cj7fM8gqEf+fWqm30wRXccgefohkgZKRnHRs7Uf9
X-Received: by 2002:a5d:6f0b:0:b0:4f1:580e:44d7 with SMTP id ffacd0b85a97d-4f1580e4668mr34933478f8f.50.1798857204861;
        Fri, 01 Jan 2027 18:33:24 -0800 (PST)
Received: from [10.80.0.99] ([151.49.194.117])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm32779016f8f.22.2027.01.01.18.33.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 18:33:24 -0800 (PST)
Message-ID: <61399ca2-2fbe-4d0c-bd8f-9464d124898a@gmail.com>
Date: Sat, 2 Jan 2027 03:33:23 +0100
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
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
To: Hugo Sales <hugo@hsal.es>, Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Mika Westerberg <westeri@kernel.org>,
 Mario Limonciello <superm1@kernel.org>, Marco Sousa <marcomsousa@gmail.com>,
 linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
 <azfaOuiCn2VdvDaE@wunner.de> <656014100.226998.1798851319580@app.mailbox.org>
Content-Language: en-US
From: Denis Benato <benato.denis96@gmail.com>
In-Reply-To: <656014100.226998.1798851319580@app.mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 1/2/27 01:55, Hugo Sales wrote:
> On Fri, Jan 01, 2027 at 05:54:18PM +0100, Lukas Wunner wrote:
>> Does pme_is_native() return false on your system?  Why?
> It returns true, since _OSC grants PME and hotplug. pciehp adds the card
> before pciehp_suspend() disables the interrupt
>
>> pciehp_suspend() does not wait for a concurrently running pciehp_isr()
>> and pciehp_ist() to finish, so I guess that could cause de-enumeration
>> and re-enumeration.  If that is happening on your system, a call to
>> synchronize_irq() after disabling interrupt generation should resolve
>> the issue.
> I think that's too late. The PM core only suspends devices registered
> before dpm_prepare() finished. In the two kinds of logs of the failure 
> I have, pciehp had added the GPU before pci_pm_suspend() returned 
> for the port
>
> In the first one, the port was runtime suspended with an empty slot.
> pci_pm_suspend() resumed it, and the presence check in
> pciehp_runtime_resume() found the GPU:
>
>   240.882549 pcieport 0000:00:01.1: PM: calling pci_pm_suspend
>   240.883899 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
>   241.013394 pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping
>   241.014185 pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0 after 131610 usecs
>
> In the second one, pciehp started adding the GPU while user space was
> being frozen, and registered it after the port was prepared:
>
>   1096.991849 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
>   1096.996585 Freezing user space processes completed
>   1097.227826 pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping
>   1097.789644 pcieport 0000:00:01.1: PM: calling pci_pm_suspend
>
> In both cases the GPU got no suspend callbacks, so nothing saved its
> config space
>
> You mentioned an AMD erratum to Marco. My laptop is also AMD, but the
> port isn't Thunderbolt, it's a PCIe slot shared by the internal NVIDIA
> GPU and an external one (ASUS XG Mobile). I get the same race in QEMU
> with an emulated root port and e1000e, so I don't think it's specific 
> to AMD. To hit it reliably in the VM, I added a test module that wakes
> the port and then delays suspend by 600 ms

Hi all,

I stumbled on this while I was looking for something else.


Maintainer of pd/x86 asus-related drivers here and I want to say
that the xg mobile does have ACPI support for hotplug, but for
some reason it's not hotplugged in linux (I suspect because
some ACPI signal is lacking some handling but I'm not sure)
so I hacked the pci rescan into asus-armoury.

Ideally that would not be necessary, but so far it is.

Maybe the fact that it was pci-scanned-added is useful for this issue. 

If there is someone who can try to understand what's going on
with that it would be great!

I haven't noticed these "should not be sleeping" on my ROG ally
with xg mobile, do you need me to check?



> You also mentioned using direct complete, but portdrv sets
> DPM_FLAG_NO_DIRECT_COMPLETE, so that it can restore the port's 
> hotplug settings on resume
>
>> The approach in your patch with multiple flags looks too complicated
>> to me.  If you have the need to change behavior based on whether the
>> system is suspending, the global pm_suspend_target_state variable
>> already tells you that.  No need for a new flag.
> Agreed, it could be simpler. pm_suspend_target_state has the problem
> Marco described on resume, and it isn't set for hibernation. I'm still
> finishing a v2 I'll send tomorrow, which is simpler
>
> I think the late reset is intentional. bd8c9ba3b1e2 ("PM / suspend:
> Export pm_suspend_target_state") exports it for drivers that need a
> different suspend/resume path depending on the state, and the regulator
> core reads it on resume
>
> I tried both suggestions in QEMU. With synchronize_irq() the card was
> still added during suspend, and with the pm_suspend_target_state check it
> was missing after resume
>
> is_prepared would fix the first log but not the second, where pciehp
> checks it before the port is prepared. That needs ->prepare() to wait for
> the card. The PM core only sets is_prepared after ->prepare() returns, so
> a card could still get in between the two
>
> For v2 I'm keeping a single flag. ->prepare() sets it and waits for 
> a card that is already being added, and ->complete() clears it and
> calls pciehp_check_presence(). That removes missed_hotadd,
> prepare_tries and the changes to the resume path. Drivers don't probe
> before dpm_complete() anyway, so adding the card in ->complete()
> shouldn't delay much. Does that sound OK to you?
>
> Marco, thanks for testing!
>
> Hugo
