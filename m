Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836564;
	b=U0mn02ylfoadrmE0b37to4ETvmXDSooV0i6BMnEYfu5rZH2hvhlujR3Ol54Wnlqbg/is
	 Cjhr1yK7jD1Z0yrj+2b/nJxDikSSSNG1GUch69uesSMg5JSvRzSiBCFGXtb2LM9hyE3wD
	 hFgPjqfPe5kfRtDa6xp+2psgMPN9sl3aqmhim36Br3qmFJaQQVt7M/PkNuLM3lsxmgZNy
	 55QlTeOL4YQUbUIull+w1i+f536w+Cqwn5JgoWLZQexrISuUGldmtDPQSXQ8bTC1S6zEj
	 sQgguBSJ0okW6RgjVkW8eh80C78/oDNCtDaZBnEZkjCYw5NsvwVBNaYvqW6MYHICyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836564;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eGD50sxsHagZ/ycnbIO0R3x3+uQy+Q8YeM+9nr+AF5Y=;
	b=PlU+SXJq/AOsB1HsV6CdJaZpCtfuvSz0mqyPoUFDAYgiHVaAXo+I9nhfGIojiZELI+6L
	 hIXwyeGnztjDIlYO7dKr7o4S2uOOOlNZJtsJ7XvrZGAE/DAjgNZ2AKijP8WVpEJ/lzr37
	 SfINzPaO7ZuXn0tBR8qgKDkjPYFehBnbNZFhuNqbf1JjcDGA+mKkfvk3hsoGZR600hQbx
	 LPW0jaoUkewXkF1r9Mg6Q4JzLiK1oEu3nHBItgC2gW+VS6mhGiX9AghheZfkAzSv7u2mg
	 WXTiEP45xa6/XzT4xqE57EBqaPcPacxPJdoF/rldUD3yX+cihpQwSw81Cl9pNgZcDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D2D606A31F;
	Fri,  1 Jan 2027 20:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id EDDE44F40;
	Fri, 01 Jan 2027 21:49:14 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id CEEFA600A24F; Fri,  1 Jan 2027 21:49:14 +0100 (CET)
Date: Fri, 1 Jan 2027 21:49:14 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Marco Sousa <marcomsousa@gmail.com>
Cc: hugo@hsal.es, bhelgaas@google.com, rafael@kernel.org,
	westeri@kernel.org, superm1@kernel.org, linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
Message-ID: <azgRSk8DMX1fopMk@wunner.de>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
 <azfaOuiCn2VdvDaE@wunner.de>
 <CAHRsBfbgfPMpKtX9zzu6oarFhQAPg2EfasqjRiMJO83+5xkCqQ@mail.gmail.com>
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
In-Reply-To: <CAHRsBfbgfPMpKtX9zzu6oarFhQAPg2EfasqjRiMJO83+5xkCqQ@mail.gmail.com>

On Fri, Jan 01, 2027 at 02:02:09PM -0500, Marco Sousa wrote:
> I tested Hugo's patch (applied cleanly onto v7.3.6-arch1, exact
> diffstat match, local usb4-dock-pre-enum workaround disabled,
> pciehp.dyndbg=+p) on my ASUS Zenbook S 16 (UM5606WA, AMD Ryzen AI 9
> HX 370 / Strix Point, BIOS UM5606WA.321, 0000:00:01.1 [1022:150a])
> with an HP Thunderbolt Dock G4 (8086:0b26 + igc 8086:5502).

My feeling is that you're dealing with an AMD-specific erratum
and I'm not familiar with their hardware or privy to their
internal discussions, so I don't feel confident to propose
a solution.

> 1. Why this happens even with pme_is_native() == true: 0000:00:01.1
>    is runtime-suspended in D3cold with the docked PCIe switch already
>    behind it. pci_pm_suspend() calls pm_runtime_resume() ->
>    pciehp_runtime_resume() -> pciehp_check_presence(), which queues
>    pciehp_ist.

I don't quite follow.  The Thunderbolt port is runtime suspended
when entering system sleep?  So is nothing attached?  Why doesn't
it stay runtime suspended via the "direct complete" path?

And then it is runtime resumed and discovers the dock and enumerates it?

> 2. Caveat with pm_suspend_target_state != PM_SUSPEND_ON: in
>    kernel/power/suspend.c, pm_suspend_target_state is not reset back
>    to PM_SUSPEND_ON until platform_resume_end() (line 550), which runs
>    after dpm_resume_end() / pciehp_resume(). Gating
>    pciehp_handle_presence_or_link_change() on
>    pm_suspend_target_state != PM_SUSPEND_ON would also drop the
>    pciehp_check_presence() call from pciehp_resume() unless deferred
>    past platform_resume_end().

So I don't know why pm_suspend_target_state is updated this late,
it doesn't seem logical to me but I'm worried changing that may
cause problems.  Perhaps Rafael can provide more insight.

An alternative might be the is_prepared flag, device_resume()
specifically resets that to false before invoking the ->resume()
callback to allow children to be added.  The flag is marked
"Owned by the PM core" but maybe introducing an accessor
is acceptable.

Thanks,

Lukas
