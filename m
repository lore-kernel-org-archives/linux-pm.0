Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822469;
	b=BzRQ6Yl1e1x1o0hg4S6V1aqswgwpTb8qHtVOZOa4KvFvrMJ1Sdjq8z0+xsCmhuQ2QoTV
	 EWQkbnnqRt8fUwP7e68DVcyP2w7KsU7YAojB4oidV2YxCKLszMEX3EL7CpAaee8XSkEwV
	 kwZGbGbbZQ6MRz1SM3UT9w8ls1+O0Z6aUlsVlRIuvAGgBzHvMrDMe6qsY2eUwQd70o9cL
	 nn0YBz8Hnunrq06f4Z3aTDeLaCOvjLxfHB7p6NnspqALyAihvf2sc6KCYQ2D3kLneauCc
	 g7IrGQxVzZsWNiBPc4FtSSBmOQV9K5TJwHtxC8rGEAruPv+THksiDbN6wsEkoRwzRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822469;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x1tV5d1IUg/xKprg04XuzOkPQZ4t7roqO3nEI44G5xQ=;
	b=QpH0IuAJDZnRCd1LuM5gRthWU6AqWHa26Wz2UHxtKyi1yQcLvR9Wr0pEU/1UwDtwvHUQ
	 AiclqEEDUyOV+ZcNTEOjyBTyW22Sbo7URx5bxJ2yP3jKigu1IoU2PvxTU2anaIVDGofoM
	 I5LLJce/NMfyeHcVCET2HDEQ1ni3CWx01yFOY0/aH0IKcYaC6XeoTpyGiPjckHlToAbkF
	 VhQFJk1xbsyj79zqVu6X1jvL89ctqhkswllDWgFYRcqc4GgkMoGj8GTXMHhVga3ibToVC
	 xnXss2xOPxwJ+FG2mnrmbP6zgPKFr1vCrptuRQYQxSWbLb4CYWGAmyVkSPcZ4dv9viw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E32E606A31F;
	Fri,  1 Jan 2027 16:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E32E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id ED480501D;
	Fri, 01 Jan 2027 17:54:18 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id A19D8600D2C4; Fri,  1 Jan 2027 17:54:18 +0100 (CET)
Date: Fri, 1 Jan 2027 17:54:18 +0100
From: Lukas Wunner <lukas@wunner.de>
To: hugo@hsal.es
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Mario Limonciello <superm1@kernel.org>,
	Marco Sousa <marcomsousa@gmail.com>, linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
Message-ID: <azfaOuiCn2VdvDaE@wunner.de>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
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
In-Reply-To: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>

On Thu, Dec 31, 2026 at 09:18:51PM +0000, Hugo Sales via B4 Relay wrote:
> If a card shows up while the system is going to sleep, pciehp can add it
> below a port that is already being suspended. Nothing saves the new
> device's config space, so if the port goes to D3cold, its BARs are zero
> after resume and its driver fails to probe

pciehp_suspend() disables interrupt generation if pme_is_native().
So device de-enumeration and re-enumeration should no longer happen
after that.

Does pme_is_native() return false on your system?  Why?

pciehp_suspend() does not wait for a concurrently running pciehp_isr()
and pciehp_ist() to finish, so I guess that could cause de-enumeration
and re-enumeration.  If that is happening on your system, a call to
synchronize_irq() after disabling interrupt generation should resolve
the issue.

The approach in your patch with multiple flags looks too complicated
to me.  If you have the need to change behavior based on whether the
system is suspending, the global pm_suspend_target_state variable
already tells you that.  No need for a new flag.

pciehp_handle_presence_or_link_change() de-enumerates the device,
then starts re-enumeration if the slot is occupied.  If the goal
is to await de-enumeration, but avoid re-enumeration, the latter
could be skipped by checking pm_suspend_target_state != PM_SUSPEND_ON.

Thanks,

Lukas
