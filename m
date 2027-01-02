Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851330;
	b=Ao8qUijjy14TPqrOsbsMNTNXL6hHiJo3DKGys+qiELc1a1o5smPvCZOYUhCyhzvECkg5
	 KBOR/tuNlZwIReQcCGWazEYwE2GMiOJoUi7srD7FuJz6pfCiAxLwYL60mdkVGyYPp4OZC
	 v03n85dsRtSJmsNsZN1ti9y2NcM2TCn0VpUxh1iJH2NyinZ5VexCDcQWyQrZrNIe5P4HM
	 sZeX/LMvJ7qmYP2JC7MT119bU4hdwzcDCAgaYTPwuLRjl4IUQeZiB273QAeg9zwLkZCps
	 GpylHLGLqruCLeBjaboe6++6KCLSzWdM/nIzosf37MAAXGLHhnJH8ynbByuc18yqVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851330;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-Rspamd-Queue-Id;
	bh=TzWQlHy7z5S6Nv/X95sk879EW4VrU4xbbbgbZ5GREBU=;
	b=uzjTwPS9uI0EASE6sas8+tYfDprrWKn9cV9KjMh4JEsLDaeyuyMrqXgRo5wvPO858FTi
	 doQBHoSxXIqPmGHY6TAA8Ri/GuGygyuD9sL3tXwpjSx+ROLtzDJ/RPYVH1yPmANPqMCUP
	 vcnsFLgED3q5NoiCT3d98UVTgw0xjehAScESON79uhP9G7FK+GGTBN/AoMqy6ZT8S3eQm
	 vZVpSb4DT7mBSTz1Df13ZyKlBZmp0tvjo8NqzM7OPjVcLcoIjLAi55sAiZYGwz4atjmFd
	 3hcXQry1RkMOPHmifMyWwA23MYzcSkHiD+XC5mE9PKNeTYBSMmBZVh1TANSEBncAYgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=lpDB15mE;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F529606A31F;
	Sat,  2 Jan 2027 00:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F529606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=lpDB15mE
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k1Mfc2QbxzMmCC;
	Sat, 02 Jan 2027 01:55:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1798851320;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TzWQlHy7z5S6Nv/X95sk879EW4VrU4xbbbgbZ5GREBU=;
	b=lpDB15mE//GcS04bni8UKesX6Ijw3AjaxuFUTBlyAuCdx8FQGa0lgtYhXV/mvF/68MYCYS
	HmHNt5GtefRGwOfUUFXa02f+xkkdWBACXEglK+2ZiawqzVDDhQ+sbQ4/vV7gfa7oBa6MgK
	7dbL+5W57O8/bUozjfsDVcQ7wRHGavU1C1tXiz8Q9IWLS8jc8DNJCfOP75yOUv06sQyt6y
	KyELiZiPL8lM5rUhFznALbcDC67a/mxKEV95RmY9fk3im/PrtI7WjlsRgsyFZX/eKELfH4
	QdASmjyVwuM6LPalzBQkSQJYG0aJc8wBudxSFHay0lBk0TQ+oBxxsI2XcsWjjw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=hugo@hsal.es
Date: Sat, 2 Jan 2027 00:55:19 +0000 (WET)
From: Hugo Sales <hugo@hsal.es>
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Mario Limonciello <superm1@kernel.org>,
	Marco Sousa <marcomsousa@gmail.com>, linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <656014100.226998.1798851319580@app.mailbox.org>
In-Reply-To: <azfaOuiCn2VdvDaE@wunner.de>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
 <azfaOuiCn2VdvDaE@wunner.de>
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-Rspamd-Queue-Id: 4k1Mfc2QbxzMmCC

On Fri, Jan 01, 2027 at 05:54:18PM +0100, Lukas Wunner wrote:
> Does pme_is_native() return false on your system?  Why?

It returns true, since _OSC grants PME and hotplug. pciehp adds the card
before pciehp_suspend() disables the interrupt

> pciehp_suspend() does not wait for a concurrently running pciehp_isr()
> and pciehp_ist() to finish, so I guess that could cause de-enumeration
> and re-enumeration.  If that is happening on your system, a call to
> synchronize_irq() after disabling interrupt generation should resolve
> the issue.

I think that's too late. The PM core only suspends devices registered
before dpm_prepare() finished. In the two kinds of logs of the failure 
I have, pciehp had added the GPU before pci_pm_suspend() returned 
for the port

In the first one, the port was runtime suspended with an empty slot.
pci_pm_suspend() resumed it, and the presence check in
pciehp_runtime_resume() found the GPU:

  240.882549 pcieport 0000:00:01.1: PM: calling pci_pm_suspend
  240.883899 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  241.013394 pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping
  241.014185 pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0 after 131610 usecs

In the second one, pciehp started adding the GPU while user space was
being frozen, and registered it after the port was prepared:

  1096.991849 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  1096.996585 Freezing user space processes completed
  1097.227826 pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping
  1097.789644 pcieport 0000:00:01.1: PM: calling pci_pm_suspend

In both cases the GPU got no suspend callbacks, so nothing saved its
config space

You mentioned an AMD erratum to Marco. My laptop is also AMD, but the
port isn't Thunderbolt, it's a PCIe slot shared by the internal NVIDIA
GPU and an external one (ASUS XG Mobile). I get the same race in QEMU
with an emulated root port and e1000e, so I don't think it's specific 
to AMD. To hit it reliably in the VM, I added a test module that wakes
the port and then delays suspend by 600 ms

You also mentioned using direct complete, but portdrv sets
DPM_FLAG_NO_DIRECT_COMPLETE, so that it can restore the port's 
hotplug settings on resume

> The approach in your patch with multiple flags looks too complicated
> to me.  If you have the need to change behavior based on whether the
> system is suspending, the global pm_suspend_target_state variable
> already tells you that.  No need for a new flag.

Agreed, it could be simpler. pm_suspend_target_state has the problem
Marco described on resume, and it isn't set for hibernation. I'm still
finishing a v2 I'll send tomorrow, which is simpler

I think the late reset is intentional. bd8c9ba3b1e2 ("PM / suspend:
Export pm_suspend_target_state") exports it for drivers that need a
different suspend/resume path depending on the state, and the regulator
core reads it on resume

I tried both suggestions in QEMU. With synchronize_irq() the card was
still added during suspend, and with the pm_suspend_target_state check it
was missing after resume

is_prepared would fix the first log but not the second, where pciehp
checks it before the port is prepared. That needs ->prepare() to wait for
the card. The PM core only sets is_prepared after ->prepare() returns, so
a card could still get in between the two

For v2 I'm keeping a single flag. ->prepare() sets it and waits for 
a card that is already being added, and ->complete() clears it and
calls pciehp_check_presence(). That removes missed_hotadd,
prepare_tries and the changes to the resume path. Drivers don't probe
before dpm_complete() anyway, so adding the card in ->complete()
shouldn't delay much. Does that sound OK to you?

Marco, thanks for testing!

Hugo
