Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613238;
	b=Zf/ezboj4NWPr0R6om8+/xFkf/PvXujHsTmsdpLxQ2auzzCyeHnyhqFW3r8WbaCHPQBA
	 lI+kq3meCvjpUpXyg1PMMnfADGJRPkoK8TL68sj+s8rcJD5BfMzMo9jAVAzb+lNI+VUP7
	 D8dLYp1uSJPB2D83ZN9S+aHkn+mwXSl82ONB//4QZKTJ3cqNZ6KA4TsIiWDzR3CXHLdFN
	 tpxxP6PT8zV0wJeUFV8s7Eowehx6oMzFGiUuk/P/ng+3+vR3mD3D+jWX/xFG7Co/egmJy
	 KRP55MG6+LEnlkMgNj8Md0YEMGAAcMaqAWn7wldOh6mzLxfvFzswtT05AfZUQfMOPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
	b=tElZ4C8SYAzNQNj2IpUWzy1ri0dZz4bl7KLwSRqUOYz1Gp1vLOUI4ufCMhkS4sh38Ibo
	 JbR6+ZabhZFvKMRWZdLeP8tPPWbTy7x4S6CljSyZvPwvwvSkizqt8GDT0tMidk0hyzIHW
	 rRZc4tivYzahVNXdZCO5o+km9C5mA4SatGSdbjtYduI+GZnBPBd1JSyj1++5xzVbJVt53
	 aqi0GvJ8WlwebrWkU7Z6e/jcV0XnqF70Bt1SQrLRj7Hc9m7PMbSrwQtoHrvH/jlKIt0eq
	 LMkC55aCZwmgFbMYlg+4rugwDsO5y0tPND0s8fVbg9GUvOSorrhXNP7hFGbqOnhdrGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L/6FVZBi";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1714606A69F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1714606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/6FVZBi
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so19411655ad.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613237; x=1798218037; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=L/6FVZBisbe68MGfBaJ1HKWB5ZYE299EqI9pM9DQHr/nYG6NqIcXXalkOi20B1fiRx
         wq3idRzRt4A7zCf+GDUGUR3FkkCit99VLLCRxYhy54RcWLKsK3ND3ISqZimwG0SbO+V6
         mZX+u1bmPR1lL8cFZeg5LDNAtwDMgZ+2zdGVoNNqgyAg8aiiU8feuKCokUnJz11eI+hk
         24fH9HIKNy7WX+1OFjt34VHsrkEPKB+vtGZcTjc5i/L09OWlK/ZDkbKuiIWuqGBXb25l
         JuZ7Db66QZzSaQESNceIt28wKah4BwyIXSyxUhwtpK9qS6so//uCbz8IpuyWDkvh6Jet
         NUGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613237; x=1798218037;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvOUrzggAj8hHsfEf5xy2ISK7UQmc6G05R5FlI6vNjg=;
        b=UfQhVLZQIFastP9L6uOk69P4saremuYFggDmZhOhdRbsZ8cH35+1sokxvm5sp0PNsY
         XEXHXqmShDo64UyYEJcrZIwqy3osmxAD8os5tGp4fI/eAjir8EH4Tiak8zGC8Y8piabA
         1Wg52X+PyQBinIvdRDwPhlLUS/NdkH2WFcfMxIefDcJ34iO0dqDoY2cvatxT5+BcuAP5
         DHbC9uQZ4QIJzVFqm3DymA2iMqK0UqgVSqdRTRWOqyJyvvmZxYb5HIgggwa37dnhLXs+
         C6NPrQRbMKnEH608mnq9lpEUTSZmh+B0ZKqL6ik4Io/emGMcSBYwwhjmoCD8o7wjAArS
         rH4A==
X-Forwarded-Encrypted: i=1; AL+hErH0Hr/vNefnhYeJGiQddZZyTNVcWhahMVHB7PJy6V1zeeOJ3kAh6lkdECfR7IvPgXKl8HbPCWcmUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESXOoHALuQp4APkgS6C4QAiIwndG59TopH3/QCfeaj5SWYNpf0
	C8rGPuQP/QVShh1KpD2LNiV2ly5DAkbhRknjBDaIf01O0EWQbYrZZM54/5KH+XxzSBep9+j5i1X
	psZXV0I7J8l1tcAX8r/JF0Ms10VrTW5VfBQ==
X-Received: from plrx20.prod.google.com ([2002:a17:902:b414:b0:2f4:1500:9ada])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e88b:b0:2f5:6ea3:162b with SMTP id d9443c01a7336-2f56ea316dcmr25980745ad.10.1797613236749;
 Fri, 18 Dec 2026 09:00:36 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:36 +0000
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170036.1261217-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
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

Hey Ryan,

Thanks for v2. I'm holding off on a Reviewed-by for now since Sashiko
flagged a few real issues in `pcie_pme_runtime_resume()` that need fixing:

- Taking `down_read(&pci_bus_sem)` inside `runtime_resume` can deadlock
  with `pcie_do_recovery()`, which already holds `pci_bus_sem` across
  `pci_walk_bridge(..., pci_pm_runtime_get_sync, ...)` (and unlike
  `pci_pm_bridge_power_up_actions()`, this runs on D3hot resumes too).
- During D3cold resume, downstream bridges haven't restored config space
  yet (and failed link-ups mark children disconnected), so
  `pcie_pme_walk_bus()` -> `pci_check_pme_status()` can read 0xffff and
  treat it as an active PME since `pci_check_pme_status()` doesn't check
  `PCI_POSSIBLE_ERROR()`.
- If clearing the stale PME promotes a queued downstream PCIe PME
  (non-port Requester ID), or if `PCI_EXP_RTSTA_PME` stays set after 10
  passes, the loop breaks out and leaves `PCI_EXP_RTSTA_PME` asserted.
  Checking `PCI_EXP_RTSTA_PENDING` instead of unconditionally doing
  `udelay(1)` under `spin_lock_irq()`, and queuing `data->work` (with
  PMEIE disabled) when a non-port PME / pending bit remains or a bus
  walk is needed, would cover both the spec timing and the `pci_bus_sem`
  / downstream PME gaps.

On Krishna's points: `pme_poll` only polls `PCI_PM_CTRL_PME_STATUS` on
suspended devices not in D3cold so it wouldn't clear `PCI_EXP_RTSTA_PME`
on the Root Port, and a `DECLARE_PCI_FIXUP_RESUME` quirk would affect all
systems using that Root Port VID/DID (or bring back a DMI list) without
synchronizing against `data->lock`.

Note also a small pre-existing edge case now exposed in
`pcie_pme_probe()`: if `request_irq()` fails, `data` is freed without
calling `set_service_data(srv, NULL)`.

Thanks,
Priyank
