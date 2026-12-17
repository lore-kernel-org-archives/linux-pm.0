Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543953;
	b=HUv5U5tDnW3qGddJ6w6bulCyrhWr7L6qFll9gbbusV2a578eWdMmO75jsbCgeR7m0C/+
	 6Q6M2MFtB7H2ZVyHKtbPkB9+HLUNriXaWq8/wrHz+uVPfTSAWa2KiXG+iy+BXSv6QfgX1
	 5SjNs92uv7KUJuTHpAU2hyHUpf+wkIHUS41Rn7KNoOwsJJ0yOqPDBFViQEBG7SCavL1En
	 quIrhdGoVmcMYcf/Nmb6DkaMnzfDVsmTGnt0JReB8PJDuIkH/+MIG07D4nIBrwd0BHIVL
	 dGqVvBxdSSsyXrtpNE1H1non+bVl8RzXT1u+heAdrHs2xaxqw3vWvg0o9MBP2wVMthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
	b=o2mUoAie+Eqfac+6AVEi9siXUCVyNmdDPWXAErgSkovTiKcXJGDMZ+MtO80cheGTX7lG
	 il0APAGgRW7HsexxgmBhVIHXKdIwz/0fw19Zn2iL7abevJoLKSZW6FCK06fs446UCtMPW
	 qyeT42tGoiL7jjbD9LAPW//cC+fuH6J1PTADxW2OFvmRHD/IBV29RGJG+fmUz61O469C9
	 PqTh4t1Vj/ZS3z8oaZy9TJP7IkJdzX93Bhjpo1briyUWtdsli31flphO4ivWM0Zauvy5l
	 vfAxsgTVkwr5hXA4dix3gGpk95rr/UWH0CRbEF9xPijvJXIMBsTpM6AF/3tNpyFJHow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A46606A339
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A46606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-721c2283c94so1418635eaf.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 13:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543952; x=1798148752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=NOC6pjMNbdxSk7ZU/N+gjgvWJ9BT0sSZBjpzY0rfIggUjTGW4L22vhz4OAZ2mzvC0Q
         EzaxGcAkpIREHieWerN9aU4qA1frIKrJ3hbetZasL0+djqZqKmuYi6mrBBiplkeVdlhz
         +b9ysdLfZrL658+PE4r1TGw4YmRN6d1iKliG/M26GmizGug1bj8w0QYgXIbRNzOIYgc2
         h73DyHPe3lU/ku55asJ2t+86oap9ndbnmhENPakTp2kktXqjQv9jT0VgVJyGNUdg3ni3
         ridsIoo810b8NOdQWvYbZnNUDMdRFYM/OVI9QxeDzeFurnMgT+f1sztAZYFkA97jOSTn
         rOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543952; x=1798148752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=BZuoeTChQPLQ9pUyRNAZCgTHi5/AYPWKsxkQuM0Tq0chNgEA5HhIpx/UwIBKZQPGm6
         ruFU7ztm5BBZ7KZ6waNw2LiXT2YNKKBqslUQRfYPfzXYHCcDQti/pNAvtVwo/qAQho/+
         +qBuLFgi52kOYczKosMbdwogzI7Dm+fh6cvDflJvsGR2HCz9zFTBx7Eld0HhOrRKqA+H
         Ok1qpqkY0z+4R8CVQg3BDN2UWckWPFmOv7e36Aoa0JewlJxXmnrGe0wEBmRGqriaUT6Z
         rCHrRcxHT9/fdXNbyOAdy0bFwXenhWw/Co/CfoFuYd6D+4Wd5pIUWEGxlrX4rnP4tRk1
         RL9w==
X-Forwarded-Encrypted: i=1; AL+hErFV4O+mfa0SDbPiw9alYh/U7cLVjjWVDipQ2rRfmH2LlQa1CLc+diz7IRCJNVo36pXlVf+rWCGd0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJKZ2S91qvJuR5VNml+5Ak0B51W0kRvbU6OMnGUvi/QJzVWi2B
	v+imJoSNEb/OueoE1/0gOWsimLICh66rqkXilSCVsANGFtxYpMeWuCcAAuDldqJndD+4iQSLS2g
	aRpSDz8r8c3WgBN5uXdKkIloGpevI2tlifA==
X-Received: from ilb21-n1.prod.google.com ([2002:a05:6e02:5315:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1fa:b0:582:4f94:d9ce with SMTP id 5614622812f47-583c00d34a8mr105556b6e.35.1797543952146;
 Thu, 17 Dec 2026 13:45:52 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:51 +0000
In-Reply-To: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org> <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com> <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214551.2086490-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
	Lyude Paul <lyude.paul@maintainer.cc>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
	John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ryan,

On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
> I did have to clear it in a small bounded loop, because the pending PME=
=20
> doesn't raise an interrupt here. If Root Status is 00030009 on resume,=20
> clearing it once gives 00010009, the port's interrupt count doesn't=20
> change, and the port keeps waking up. Clearing it again fixes that.
>
> One question though: pci_pm_bridge_power_up_actions() only runs when=20
> resuming from D3cold. From D3hot, could this lose a PME that the port=20
> reports on behalf of a conventional PCI device? If that matters, would=20
> you limit this to D3cold if it were you?

On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
PME Status once lets hardware promote the queued PME into bit 16
immediately. Doing a small bounded loop under data->lock makes sense =E2=80=
=94
just re-check PCI_POSSIBLE_ERROR(rtsta) and
FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(port) on each
pass so a queued downstream PME isn't swallowed.

For D3hot vs D3cold: pci_pm_default_resume_early() already sets
port->current_state to PCI_D0 before pm->runtime_resume runs, so
pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
want to preserve conventional PCI PMEs from D3hot too, you could call
pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
after dropping data->lock (guarded by `if (port->subordinate)` since
RCECs also bind pcie_pme). It only touches non-PCIe children with
PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
async workqueue races.

Thanks,
Priyank
