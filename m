Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903969;
	b=JF5xUHTci3Xbjn2VRt+D7L8+Yk4xMhmNMTlzJHLhMKnpmbLT0UJtWNLGTB/azjeLP9YM
	 p4QruDbrCp65ApVUMCZs4gWRe4EINpPM7KO6ynjZ2UGmmr/Oj4+s7MB+ER/agjOFfMFsq
	 ZTgsi0o/GVBpfFHOVn99mzeSE+XBpV6oOGITUwFJbOj0bKOrVa3jC+JWEBy5LeBOIqMqa
	 39PVz7NRiBBh5bS25BSg2YZNEDPUq2OhPvUYhs5Zh0iI9JvmgBi8nhUdUPuebaLfIph1O
	 A3AllUa4+y9UKj4KAdYEQ9lOa5WMMKMVduaDbHtL1qxrT07nAbkaW+z7SzD973NZ00w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903969;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Cgn8DRYbsUExN+vihJSbCzsMo5u9ofFS0CWrB+r88aw=;
	b=n60TCPteR8D+GmVfJyAQE3SDuGP/2RcJUlGJ9BlWkGsAjTfr9EBLq7ji4utc9us+BOkz
	 v8Ad8HU2mWyqQA6DgYPhnkZBM5s9p8bXtgnOpQOTJbh0nRjxF4SuoV84hd4FKgPY+2UhN
	 W1g7ulMlLnmhjVY10T2B6p+fS2iUI6Wb91zSNsS17EqbY28ir6fiwI4GdY54qQ8HKeVyn
	 rCie32EVv2WJD/1sev0tZYoU0Ryt9XnB6reYxDDaGSDZh4z5sq1Eddw1zXc2TXnJZoHPD
	 kpSPJd3dvc51nli4j98ojvgviai1JDIs7zImodIYwsI71cWUT3rQX8UNOHWKeXaZqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1PRpl2pV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tDAA678z;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7991606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7991606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1PRpl2pV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tDAA678z
Date: Thu, 10 Dec 2026 11:59:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903966;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cgn8DRYbsUExN+vihJSbCzsMo5u9ofFS0CWrB+r88aw=;
	b=1PRpl2pVVqgYgjgjMwJQmu6yxpYX/50bLFdoTLAxPSHZVf4XtZucGlqlveDm6No3uwKc0q
	loUGwUvM+p3YyIa62QJCXBFvWZ+zr+S+bGa58paIDauxco5ZbuN2plhZWUlJXxA8TagKHl
	il/NekWMBGf08CTTUGP8HoFdLGoNg4yB9uwkm80aPnNC6oCu8i/M7wfIG89kwlBV9r93eJ
	Mn9qgO4YVjiVCL/TSOEcEvUJfO+58d7trhg7+SJMDeY/OQxW8FONPVgY16ZTEu8DD2lVhB
	S7khZAJxLC1FhoUJNc9H4m1QusdLruzhWRJMVTd0KK2IKy67FHHGHwnRaxWDGQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903966;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cgn8DRYbsUExN+vihJSbCzsMo5u9ofFS0CWrB+r88aw=;
	b=tDAA678zbyd8VDduoZYLII9wl5qka/kt22h3/u6BFC2C/NBjjluC/J/H4Sq3VY6W3wMss6
	kw/k0sJURrG4eNAQ==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: acpica: Fix typo in the
 IOVT_IOMMU table definitions
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 Bibo Mao <maobibo@loongson.cn>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Ce20e813ff50db584712f86edd2bb8c672ad755e3=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Ce20e813ff50db584712f86edd2bb8c672ad755e3=2E17951943?=
 =?utf-8?q?29=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690396432.2286038.2012759469711594163.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0031cf5106f65d6c16440c12cee21e4f0b089f37
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0031cf5106f65d6c16440c12cee21e4f0b089f37
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:19:03 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: acpica: Fix typo in the IOVT_IOMMU table definitions

Change MAGAGE to MANAGE in ACPI_IOVT_IOMMU_MAGAGE_BY_SEGMENT.

Link: https://github.com/acpica/acpica/commit/dee9a9e3c797
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Reviewed-by: Bibo Mao <maobibo@loongson.cn>
Link: https://patch.msgid.link/e20e813ff50db584712f86edd2bb8c672ad755e3.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/loongarch/iovt.c | 6 +++---
 include/acpi/actbl2.h         | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/loongarch/iovt.c b/drivers/acpi/loongarch/iovt.c
index 1e97669..e891170 100644
--- a/drivers/acpi/loongarch/iovt.c
+++ b/drivers/acpi/loongarch/iovt.c
@@ -42,7 +42,7 @@ static void __init iovt_enable_acs(struct acpi_iovt_iommu *=
iommu)
=20
 	/* IOMMU V1 only supports PCI device management */
 	if ((iommu->header.type =3D=3D ACPI_IOVT_IOMMU_V1) ||
-	    (iommu->flags & (ACPI_IOVT_IOMMU_PCI_DEVICE | ACPI_IOVT_IOMMU_MAGAGE_BY=
_SEGMENT))) {
+	    (iommu->flags & (ACPI_IOVT_IOMMU_PCI_DEVICE | ACPI_IOVT_IOMMU_MANAGE_BY=
_SEGMENT))) {
 		pci_request_acs();
 		acs_enabled =3D true;
 	}
@@ -151,7 +151,7 @@ static int __init iovt_add_iommu(struct acpi_iovt_iommu *=
iommu)
 	}
=20
 	/* All devices in the segment are managed by this IOMMU */
-	if (np->flag & ACPI_IOVT_IOMMU_MAGAGE_BY_SEGMENT)
+	if (np->flag & ACPI_IOVT_IOMMU_MANAGE_BY_SEGMENT)
 		goto skip;
=20
 	if (iovt_validate_entries(iommu) < 0) {
@@ -280,7 +280,7 @@ static int iovt_pci_iommu_init(struct pci_dev *pdev, u16 =
dev_id, void *data)
 		if (dev_id =3D=3D np->devid)
 			return -EINVAL;
=20
-		if (np->flag & ACPI_IOVT_IOMMU_MAGAGE_BY_SEGMENT)
+		if (np->flag & ACPI_IOVT_IOMMU_MANAGE_BY_SEGMENT)
 			goto found;
=20
 		list_for_each_entry(entry, &np->ep_list, list) {
diff --git a/include/acpi/actbl2.h b/include/acpi/actbl2.h
index 1dafb2a..fe767fc 100644
--- a/include/acpi/actbl2.h
+++ b/include/acpi/actbl2.h
@@ -928,7 +928,7 @@ struct acpi_iovt_iommu {
 /* Masks for Flags field above */
 #define ACPI_IOVT_IOMMU_PCI_DEVICE		(1<<0)
 #define ACPI_IOVT_IOMMU_PXM_VALID		(1<<1)
-#define ACPI_IOVT_IOMMU_MAGAGE_BY_SEGMENT	(1<<2)
+#define ACPI_IOVT_IOMMU_MANAGE_BY_SEGMENT	(1<<2)
 #define ACPI_IOVT_IOMMU_HW_CAP_SUPPORT		(1<<3)
 #define ACPI_IOVT_IOMMU_MSI_INT_BYPASS		(1<<4)
=20
