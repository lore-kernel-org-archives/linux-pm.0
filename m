Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798615794;
	b=EUIEcPd4v43xyFHd8jr8WPLWQ6Z4z1XbCG5wOdGfkuWjeoJrArDMhTgWXck/LEfc1W6V
	 ew9pK8CjDJMG6CxOLmdXp46qbXEUicDh7cxrfPlYiIpPo5U/8RjdXihpEYy60UGNaFEEP
	 uk6+gZmuACAW9Ix0f6K4T4K5dOCehopdDb2qMYzEKRoJN0iUUih/0gQal1qpBlJPQs8fu
	 jfvYqhtBjTYKwH39wVOTthnCpqpFGm0ScGRJjNGmOkMSZvr1RwDJKpF7zYkNqZEv5kVEE
	 w+8SoiKCWYH1IlmIlj9+yGMB4Kv9YtnVMnPupN1dm6ccPB0QDXT5MGnjboyCW+mA9Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
	b=xQjiigCXS0HNcFih20QIJMVmEH4VCj/agmsm8/TMfkdLXYlEEjGgYMC1JXtI59uN9hKr
	 MXukxBaU+RcQmfvYmUgsTDoMcSq6Pjm5XhaGZXOlgA+H0EvAc6/6NEiFrevOchTIwM0Kg
	 JP/vuVRnJZX0NgJT7knxODlatbfyEOCmgeMAl9HKW6T/Rf94vwRcg1QiEHtJZvI/EDCt4
	 mA3czq6+HObw20G73sg59fgRCLzzh0c3gUlCbl2kJ5Jz8sWqtjcBwAgknGxzOQdgvQFb5
	 VubdmC/0+jno+/ejjsU24L9LOl1J49WGOyCC5/3IsiCc/THOkncPZxtxaUbBH3eNM3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="amav/PlU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58898606A68E
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 07:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58898606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amav/PlU
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so821680166b.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 23:29:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798615793; cv=none;
        d=google.com; s=arc-20260327;
        b=BMIE7SS0je3KkDe10sY8iwJ7EK/co3NmyozSGg8AGTH6K6rrAy2p+r9crgKjFSaoxv
         Z7vvL3UZoFPnR/K6GguSKU6sOpYpYN+ZpxJ2fiR6j68lPvrlqXhCqogcDTmJG4ruC/nf
         zPnxrRfMAv0LfhCAYncJY+2/31lCrnYtSU3zn2vwWS7HIinI8calWzX3wul4Bh+83623
         JCsFMSyubjdAztTdefJDAGLN3b4CTHkuFOzJVVuc64G+aIvsP8TpdsiTyHpBvc5nPgRn
         fBebcZ61Pd3q5zylOIf7LvljlpKVpNpmZHg2r/Kbgl/VR5uWstXd4iZAVch55CGFMa33
         +jHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
        fh=9rVqiwmLmQHn7wq7Klh6slWHMomSE0OYhXTviySlVwY=;
        b=jGWsd6vX/Jg1qXTUS/epzFWLTsLpzXhwTzsTvratHe7bB5yKHbX1Wevw1fqgfS8QwE
         GSTn6rpTYvAr7/ECFvlzybeHR45pHa5zVOWVEWNHsr+a6oEnEmkzLOPKirjqsWM0viMW
         dsLUnkG2zsIV7KzlHqruB+xOwjjFnQ9QF/CwtQDTYkuPvmZCC4laC9RmT3rPBeeLeUR+
         hvLNe51B1k++0XQoISO2yHR3oTNF/IcLnmmQ2RGT4XYRnYy6CC2NC2JwzhnMVR5St5bK
         hvNVTjrm8HkojLf33bX89xPK5ayWLCsyEH2D2C8UU9AB90a9kLVmO+P4uD0eW34PsKYw
         THgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615793; x=1799220593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
        b=amav/PlUsfFpY939u6NdNu0O2RJ0C2pMskKC6PL3QXbKpJsHoA3llZloIuOj987xNY
         K07+J38y6uEbKsIVym99HkT1xXHyM64M2SIWEBr2NnDPFiCVFsEf2ATib4Pgn/+gGhgC
         H+jooKgQswOe0IYabnQsZYb9+tmrsVRVQ3m6Y4eDoeffAofC9VzHvlfEX1dJ0oeDrbPa
         LXjmxCE2nbqMUK3WUlPdzzRiD9vpm9Cq1uhK35peu7HrxKq91WrujvrAIx5Jc2e2bFah
         eRBkhs7bcaMbbUjC6AcsoZsAlVuzaqz0iiZ876ekdBFcqPNrIXqoGbQHWPc1CuKsC1HV
         0snw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615793; x=1799220593;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IO4edcHOQDZL1uzT3nZPuFjGlDRrx7N2t4FYigd3THk=;
        b=B2ZgWLGHRNeSZrEyyo3YiJOCJREP7vo/qmq7txSChVr9u+q2ZBfXfzCSYzZUnzmSV1
         lo9lWlwBJCH0mVZTWsL83A0YZaR9IELhVe5H/dYs5Xr1UKBOT0A/Fn8JlwekSVhs4Mqs
         woIRGxX2y3m3ZoBv3yZBZe4IdFs9Fn7ZO2MpuenOANfosGF8YoRY4s5KY+uy2ACjDbgx
         NM40ahgvkMX5vRQQ2SlR9Xgk7dMBKX8bpjFNlbs8yQuShSMycbmCF50+DqulZLf6/fgF
         Ur4ACAD/6C8tZMxd7TpkXMNmrp3HwrvvB5INbxSuJohwE1XLkkjDnq0uuwVapTidbIUC
         6hKA==
X-Forwarded-Encrypted: i=1; AL+hErFukSqGqU4/BE8eiVA+oM1xYOs2s48d8adIDUfgU7rbfcQFFuQIB7lNGK+5E8Vh43J9I09bWBm8pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHf9NQbbkIm04ux5AIe+UgLRyHu4hBULAYozi2cl8TuYbJBzduG
	arjRvn8mrEvUsyGQs8PZ6KQJ97PxxhzG312xWjXD/8ehlBcmKFBA9Xg2yt4N+VmJBRShM7M16fT
	kdtCUfDPPoOt7uaObdvbXVCsjy5k1Nh4=
X-Gm-Gg: AZFdTZfKMgsskUg0DbOCEKcU8uUe5SDDfes+A46cVdd/K4h511mdESgSAr1fSxGKQAt
	HzJv6P1Iq8Xq2f71cxWzzYxHBFt7g1VSO+V1Mq+yX2pZEmoINpNUTMSz1GJo0YrwEEAnCpzPHW/
	/0+6n+K5RgGtX6iX+hKfOCvZGWi9KlvrzNLzvM2izvGY+W8yoPXAHQ3AUTO6ChHHD+iRtJ6E3at
	SzithsuHwbfaOjJXLytQOB7HgNEBwz9gTYTh07DLCQa7bY/tna4asSwWHzFuMrUhrLkykIxCq+b
	qzDVKOr1NhdNQXhrm4e+0ID5m4bZxwYvpGLx1BAhi9Qf22QuFEkKjTSVhvxgMSaqkvn8BjJOMIA
	7Phqr/3el7NMqxfipHND6WiT6HOuI4+St5c7Ahp2tu8vixFMsH2w6HVeXysh5M3iy4akmng46W6
	Ni1d1ulQ8FpwtliQ==
X-Received: by 2002:a17:907:3f8d:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c59ea8013a7mr1594108866b.12.1798615792368; Tue, 29 Dec 2026
 23:29:52 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 01:29:51 -0600
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org> <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
Date: Wed, 30 Dec 2026 01:29:51 -0600
X-Gm-Features: Aa3M54quFIdIg4iFuASJgMbjFQ1kIRM-7Kq-9sAooeBhR7C9CQ399BfTn_fEi48
Message-ID: <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: superm1@kernel.org
Cc: westeri@kernel.org, lukas@wunner.de, bhelgaas@google.com, 
	jcurzone@gmail.com, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario, Mika, Lukas, Joe, all,

Following up on my [PATCH v3 0/3] test report, I prototyped and tested
two approaches on v7.3.6-arch1 (local usb4-dock-pre-enum workaround
disabled, gpe1A=0 throughout) on my ASUS Zenbook S 16 (UM5606WA, Strix
Point, BIOS UM5606WA.321, 0000:00:01.1/0000:00:01.2 [1022:150a], FADT
PCIEXP_WAK=0) with an HP Thunderbolt Dock G4 (8086:0b26 + igc
8086:5502):

  - Option 1: drivers/thunderbolt -- asynchronously resume linked PCIe
    ports via pm_request_resume() on host PCIe tunnel changes.
  - Option 2: drivers/pci/pci-acpi.c -- return false from
    acpi_pci_bridge_d3() for AMD USB4 Root Ports when FADT
    PCIEXP_WAK=0.

Short result: Option 1 passed cold boot, awake hotplug, and real
s2idle with zero idle power regression and zero kernel warnings.
Option 2 worked on cold boot and awake hotplug, but kept both Root
Ports and both NHIs stuck in D0 during runtime and s2idle, and hit
three kernel WARNINGs on s2idle resume.

Side-by-side comparison
-----------------------

Option 1 (drivers/thunderbolt -- tb_acpi_resume_pcie_ports()):
- Cold boot (0000:00:01.1): PASS. 0000:00:01.1 resumed D3cold -> D0 in
  0.05 ms after PCIe tunnel activation (10.648 s); pciehp reported
  Link Up at 10.657 s (8.9 ms); 0000:01:00.0 + igc/enp96s0 came up at
  1000 Mbps. Unused 0000:00:01.2 and NHI1 (0000:c6:00.6) stayed in
  D3cold.
- Awake hotplug (after unplug -> full D3cold on 00:01.1, XHC3, NHI0):
  PASS. Replug resumed 00:01.1 and brought Link Up in 9.5 ms
  (enp96s0 UP), gpe1A=0.
- Real s2idle (rtcwake 15 s, no workaround): PASS.
  Last S0i3 Status: Success, Time in S0i3: 14274566 us,
  pm_wakeup_irq: 9. Both 00:01.1 and 00:01.2 entered D3cold cleanly,
  0 kernel warnings, enp96s0 stayed UP, and dock DP stayed on DP-9.
- Note on the inline diff below: the tested binary hooked
  tb_tunnel_pci() and tb_disconnect_pci(). For the RFC below I routed
  teardown through tb_deactivate_and_free_tunnel() (case
  TB_TUNNEL_PCI:) and called it from tb_disconnect_pci() so surprise
  unplug from D3cold is also covered. That revision is compile-tested
  (acpi.o, tb.o) and checkpatch-clean (0 errors, 0 warnings).

Option 2 (drivers/pci/pci-acpi.c -- acpi_pci_bridge_d3() = false):
- Cold boot (0000:00:01.1): PASS in 0.3 ms via native IRQ 33.
- Awake hotplug (replugged onto 0000:00:01.2 / NHI1): PASS in 0.26 ms
  via native IRQ 34.
- Regression 1 (runtime idle power): 0000:00:01.1, 0000:00:01.2,
  0000:c6:00.5 (NHI0), and 0000:c6:00.6 (NHI1) all stayed in D0
  (runtime_suspended_time = 0 ms) throughout awake uptime, even when
  undocked, because the consumer->supplier device_link from 00:01.x
  prevents NHI0/NHI1 runtime suspend.
- Regression 2 (s2idle): Because pci_bridge_d3_possible() also governs
  system suspend, neither 00:01.1 nor 00:01.2 entered D3cold in
  s2idle. S0i3 still completed (13526947 us), but on resume
  irq/34-pciehp fired "Slot(0-1): Card not present" mid
  pci_pm_resume_noirq and triggered three kernel WARNINGs:
    1) free_irq(): "Trying to free already-free IRQ 148" via igc_remove
    2) pci_disable_device() WARNING
    3) amdgpu link_set_dpms_on_post_enable_link() WARNING (the DP
       tunnel also shifted DP-9 -> DP-10 across resume)

Summary table
-------------

  Metric             Option 1 (thunderbolt)  Option 2 (pci-acpi)
  Cold boot          PASS (8.9 ms)           PASS (0.3 ms)
  Awake hotplug      PASS (9.5 ms)           PASS (0.26 ms)
  Idle D3cold        Yes (00:01.2/NHI1)      No (all 4 stuck in D0)
  s2idle / S0i3      PASS (14.27 s)          PASS (13.53 s)
  D3cold in s2idle   Yes (00:01.1 & 00:01.2) No (neither)
  dmesg WARNINGs     0                       3 on resume

Does the drivers/thunderbolt pm_request_resume() approach (Option 1)
look like the right direction upstream, complementary to Mario's
[PATCH v3 0/3] D3 PME IRQ cleanup?

Joe, if you have a chance, I would be interested to know whether the
patch below also resolves awake hotplug on your Strix Halo ProArt
PX13 (BIOS HN7306EAC.314).

Thanks,
Marco

-- >8 --
From: Marco Sousa <marcomsousa@gmail.com>
Date: Wed, 30 Dec 2026 08:28:00 +0100
Subject: [PATCH RFC] thunderbolt: Resume linked PCIe ports on host
PCIe tunnel changes

On AMD Strix Point and Strix Halo platforms (1022:150a, FADT
PCIEXP_WAK=0), tunneled USB4 PCIe Root Ports advertise
HotPlugSupportInD3=1 and latch PMCSR.PME_Status internally on PCIe
tunnel transitions, yet no wake interrupt (native PME MSI, ACPI GPE
0x1A, or PM1_STS[PCIEXP_WAKE_STS]) is delivered while the Root Port
is in D3cold.

When the software connection manager activates or deactivates a host
PCIe tunnel, the linked Root Port remains stranded in D3cold: on
awake hotplug downstream PCIe devices never enumerate until config
space is touched, and on s2idle the mid-suspend runtime resume of the
Root Port triggers a pciehp hot-add race and hard hang.

Add tb_acpi_resume_pcie_ports() to asynchronously request a runtime
resume (pm_request_resume()) of PCIe Root/Downstream Ports whose ACPI
"usb4-host-interface" property references the NHI. Call it from
tb_tunnel_pci() on host-router PCIe tunnel bring-up and from
tb_deactivate_and_free_tunnel() for TB_TUNNEL_PCI teardown (and route
tb_disconnect_pci() through tb_deactivate_and_free_tunnel() so both
explicit disconnect and surprise unplug are covered).

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222327
Signed-off-by: Marco Sousa <marcomsousa@gmail.com>
---
 drivers/thunderbolt/acpi.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++
 drivers/thunderbolt/tb.c   | 14 ++++++++----
 drivers/thunderbolt/tb.h   |  2 ++
 3 files changed, 68 insertions(+), 4 deletions(-)
---
diff --git a/drivers/thunderbolt/acpi.c b/drivers/thunderbolt/acpi.c
index 53546bc47..6dbe76f3e 100644
--- a/drivers/thunderbolt/acpi.c
+++ b/drivers/thunderbolt/acpi.c
@@ -110,6 +110,62 @@ bool tb_acpi_add_links(struct tb_nhi *nhi)
 	return ret;
 }

+static acpi_status tb_acpi_resume_pcie_port(acpi_handle handle, u32 level,
+					    void *data, void **ret)
+{
+	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
+	struct fwnode_handle *fwnode;
+	struct tb_nhi *nhi = data;
+	struct pci_dev *pdev;
+	struct device *dev;
+
+	if (!adev)
+		return AE_OK;
+
+	fwnode = fwnode_find_reference(acpi_fwnode_handle(adev),
+				       "usb4-host-interface", 0);
+	if (IS_ERR(fwnode))
+		return AE_OK;
+
+	if (dev_fwnode(nhi->dev) != fwnode)
+		goto out_put;
+
+	dev = acpi_get_first_physical_node(adev);
+	if (!dev || !dev_is_pci(dev))
+		goto out_put;
+
+	pdev = to_pci_dev(dev);
+	if (pci_is_pcie(pdev) &&
+	    (pci_pcie_type(pdev) == PCI_EXP_TYPE_ROOT_PORT ||
+	     pci_pcie_type(pdev) == PCI_EXP_TYPE_DOWNSTREAM)) {
+		dev_dbg(nhi->dev, "resuming tunneled PCIe port %s\n",
+			dev_name(&pdev->dev));
+		pm_request_resume(&pdev->dev);
+	}
+
+out_put:
+	fwnode_handle_put(fwnode);
+	return AE_OK;
+}
+
+/**
+ * tb_acpi_resume_pcie_ports() - Resume PCIe ports linked to @nhi
+ * @nhi: Pointer to NHI
+ *
+ * Asynchronously runtime-resumes PCIe Root/Downstream Ports whose ACPI
+ * "usb4-host-interface" property references @nhi. This ensures tunneled
+ * PCIe ports do not stay stranded in D3cold on platforms where PCIe
+ * tunnel bring-up or teardown does not deliver a PME/GPE wake event.
+ */
+void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi)
+{
+	if (!has_acpi_companion(nhi->dev))
+		return;
+
+	acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT, 32,
+			    tb_acpi_resume_pcie_port, NULL, nhi, NULL);
+}
+
 /**
  * tb_acpi_is_native() - Did the platform grant native TBT/USB4 control
  *
diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 4e5d0578f..cebc3c1f4 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -1760,9 +1760,14 @@ static void
tb_deactivate_and_free_tunnel(struct tb_tunnel *tunnel)
 		tb_reclaim_usb3_bandwidth(tb, src_port, dst_port);
 		break;

+	case TB_TUNNEL_PCI:
+		if (!tb_route(src_port->sw))
+			tb_acpi_resume_pcie_ports(tb->nhi);
+		break;
+
 	default:
 		/*
-		 * PCIe and DMA tunnels do not consume guaranteed
+		 * DMA tunnels do not consume guaranteed
 		 * bandwidth.
 		 */
 		break;
@@ -2276,9 +2281,7 @@ static int tb_disconnect_pci(struct tb *tb,
struct tb_switch *sw)

 	tb_switch_xhci_disconnect(sw);

-	tb_tunnel_deactivate(tunnel);
-	list_del(&tunnel->list);
-	tb_tunnel_put(tunnel);
+	tb_deactivate_and_free_tunnel(tunnel);
 	return 0;
 }

@@ -2322,6 +2325,9 @@ static int tb_tunnel_pci(struct tb *tb, struct
tb_switch *sw)
 	if (tb_switch_xhci_connect(sw))
 		tb_sw_warn(sw, "failed to connect xHCI\n");

+	if (!tb_route(down->sw))
+		tb_acpi_resume_pcie_ports(tb->nhi);
+
 	list_add_tail(&tunnel->list, &tcm->tunnel_list);
 	return 0;
 }
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 4373336d9..5eb823b6f 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -1510,6 +1510,7 @@ void tb_check_quirks(struct tb_switch *sw);

 #ifdef CONFIG_ACPI
 bool tb_acpi_add_links(struct tb_nhi *nhi);
+void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi);

 bool tb_acpi_is_native(void);
 bool tb_acpi_may_tunnel_usb3(void);
@@ -1523,6 +1524,7 @@ int tb_acpi_power_on_retimers(struct tb_port *port);
 int tb_acpi_power_off_retimers(struct tb_port *port);
 #else
 static inline bool tb_acpi_add_links(struct tb_nhi *nhi) { return false; }
+static inline void tb_acpi_resume_pcie_ports(struct tb_nhi *nhi) { }

 static inline bool tb_acpi_is_native(void) { return true; }
 static inline bool tb_acpi_may_tunnel_usb3(void) { return true; }
